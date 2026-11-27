# Implementation Plan: Admin CMS cho Trang Khám Phá (Guest Explore)

> **Trạng thái:** Kế hoạch (Chưa triển khai code, chưa commit/push — phù hợp thực hiện sau mốc demo ngày 29 hoặc từng chặng khi sẵn sàng).

## Overview

Xây dựng trang quản trị **CMS cho Trang Khám Phá (`Admin → Trang Khám phá`)** giúp Admin chủ động điều chỉnh nội dung hiển thị cho khách vãng lai (và người dùng) trên [HomePage.jsx](../../../smartrecipe-frontend/src/pages/HomePage.jsx) mà không cần sửa code hay deploy lại Frontend. Toàn bộ 4 khối nội dung hiện đang gắn cứng (Tâm điểm, Chủ đề ẩm thực, Góc Bếp Trưởng, Hero & Bố cục) sẽ được đưa về quản trị động qua API public tổng hợp `GET /api/v1/public/explore-cms`, vẫn giữ cơ chế **fallback về dữ liệu mặc định hiện có** nếu DB chưa cấu hình.

## Architecture Decisions

1. **Không sửa bảng `recipes` hiện có:** Thay vì `ALTER TABLE recipes` thêm cột `featured`, cấu hình Tâm điểm lưu danh sách `pinnedRecipeIds` theo thứ tự ngay trong bảng `site_configs` (key `explore.spotlight`), còn backend tự lọc chỉ trả về các công thức đang `PUBLIC`. Cách này giữ `recipes` sạch, tương thích an toàn 100% với `hibernate.ddl-auto: update` trên TiDB và không ảnh hưởng các test/query công thức hiện tại.
2. **Gom gọn thành 3 bảng mới:**
   - `explore_topics` (`id`, `topic_key`, `title`, `subtitle`, `tag_label`, `image_url`, `filter_type`, `filter_value`, `display_order`, `is_active`, `created_at`, `updated_at`)
   - `editorial_stories` (`id`, `category_label`, `title`, `excerpt`, `content`, `author_name`, `author_role`, `read_minutes`, `cover_image_url`, `is_active`, `created_at`, `updated_at`)
   - `site_configs` (`config_key` PK, `config_json` TEXT/JSON, `updated_at`) dùng cho `explore.hero`, `explore.layout`, `explore.spotlight`.
3. **1 endpoint public tổng hợp + Redis Cache có fallback:** `GET /api/v1/public/explore-cms` dùng `@Cacheable("explore_cms")` (đã được bảo vệ bởi `CacheErrorHandler` trong `CacheConfig.java` nên Redis có lỗi vẫn đọc thẳng TiDB không bị `503`), mọi thao tác ghi của Admin đều gắn `@PreAuthorize("hasRole('ADMIN')")` và `@CacheEvict("explore_cms")`.
4. **Cắt dọc theo từng phần (Vertical Slicing):** Mỗi phần hoàn chỉnh cả Backend API + Test + Admin Tab + nối `HomePage` theo từng lát cắt độc lập, luôn giữ hệ thống chạy được sau mỗi task.

## Dependency Graph

```text
3 bảng mới (explore_topics, editorial_stories, site_configs)
    │
    ├── Public Read DTO + ExploreCmsService + GET /api/v1/public/explore-cms
    │       │
    │       ├── Task 2: Hero & Layout Config (Admin API + Admin Tab + HomePage)
    │       ├── Task 3: Spotlight Recipes (Admin API + Admin Tab + HomePage Bento)
    │       ├── Task 4: Visual Topics (CRUD API + Admin Tab + VisualTopicCards)
    │       └── Task 5: Editorial Stories (CRUD API + Admin Tab + EditorialStoryBanner)
    │
    └── Task 6: AdminLayout Nav + Route + Preview & Final Polish
```

---

## Task List

### Task 1: Backend Foundation — Entities, Repositories & Public Read Endpoint

**Description:** Tạo 3 entity (`ExploreTopic`, `EditorialStory`, `SiteConfig`), repository tương ứng, `ExploreCmsService` (tổng hợp dữ liệu kèm giá trị mặc định an toàn nếu DB trống), và `GET /api/v1/public/explore-cms` (mở `permitAll` trong `SecurityConfig`).

**Acceptance criteria:**
- [ ] Khai báo xong `ExploreTopic`, `EditorialStory`, `SiteConfig` và cấu hình TTL cache `"explore_cms"` trong `CacheConfig.java`.
- [ ] `GET /api/v1/public/explore-cms` trả HTTP `200` cho khách vãng lai (không cần JWT) với cấu trúc `{ spotlight, topics, activeStory, heroConfig, layoutFlags }`.
- [ ] Khi DB chưa có dữ liệu CMS, endpoint vẫn trả cấu trúc hợp lệ không null/500.

**Verification:**
- [ ] Tests pass: `.\mvnw.cmd test -Dtest=ExploreCmsServiceTest,ExploreCmsControllerTest`
- [ ] Security check: xác nhận chỉ `GET /api/v1/public/explore-cms` là `permitAll`, mọi route `/api/v1/admin/explore-cms/**` yêu cầu role `ADMIN`.

**Dependencies:** None

**Files likely touched:**
- `smartrecipe-backend/.../entity/ExploreTopic.java`
- `smartrecipe-backend/.../entity/EditorialStory.java`
- `smartrecipe-backend/.../entity/SiteConfig.java`
- `smartrecipe-backend/.../repository/ExploreTopicRepository.java`
- `smartrecipe-backend/.../repository/EditorialStoryRepository.java`
- `smartrecipe-backend/.../repository/SiteConfigRepository.java`
- `smartrecipe-backend/.../dto/response/ExploreCmsResponse.java`
- `smartrecipe-backend/.../service/ExploreCmsService.java` & `ExploreCmsServiceImpl.java`
- `smartrecipe-backend/.../controller/PublicExploreController.java`
- `smartrecipe-backend/.../config/CacheConfig.java` & `SecurityConfig.java`

**Estimated scope:** Large (nền tảng cho các slice sau)

---

### Task 2: Slice 1 — Quản lý Hero Banner & Bật/Tắt các khối hiển thị

**Description:** Cho phép Admin sửa tiêu đề Hero, nhãn badge, mô tả ngắn, khối CTA khách vãng lai và bật/tắt từng khối (Spotlight / Chủ đề / Góc Bếp Trưởng / Món mới nhất), đồng thời nối `HomePage.jsx` đọc từ CMS với fallback về text gốc.

**Acceptance criteria:**
- [ ] `PUT /api/v1/admin/explore-cms/site-config` cập nhật `heroConfig` và `layoutFlags`, tự động xóa cache `"explore_cms"`.
- [ ] `HomePage.jsx` hiển thị nội dung Hero theo CMS và ẩn đúng section nếu Admin tắt cờ hiển thị tương ứng.
- [ ] Giao diện Admin có tab **"Hero & Hiển thị"** chỉnh sửa và lưu thành công kèm toast phản hồi.

**Verification:**
- [ ] Tests pass: `.\mvnw.cmd test -Dtest=AdminExploreCmsControllerTest` và `npx vitest run src/pages/__tests__/HomePage.test.jsx`
- [ ] Manual check: đổi tiêu đề Hero ở Admin → mở tab ẩn danh `/` thấy tiêu đề mới ngay.

**Dependencies:** Task 1

**Files likely touched:**
- `smartrecipe-backend/.../controller/AdminExploreCmsController.java`
- `smartrecipe-backend/.../dto/request/ExploreSiteConfigRequest.java`
- `smartrecipe-frontend/src/services/exploreCmsService.js`
- `smartrecipe-frontend/src/pages/HomePage.jsx`
- `smartrecipe-frontend/src/pages/admin/AdminExploreCms.jsx` (khung trang + Tab 1)

**Estimated scope:** Medium (4-5 files)

---

### Task 3: Slice 2 — Quản lý Món Tâm điểm (`#1 Tâm điểm tuần này`)

**Description:** Cho phép Admin chọn chế độ `AUTO_TOP_LIKED` hoặc `MANUAL`, tìm công thức `PUBLIC`, ghim tối đa 5 món và sắp xếp thứ tự hiển thị tại khối Bento Spotlight đầu trang Khám phá.

**Acceptance criteria:**
- [ ] `PUT /api/v1/admin/explore-cms/spotlight` lưu `mode` (`AUTO` / `MANUAL`), `badgeLabel` và danh sách `pinnedRecipeIds` đã kiểm chứng.
- [ ] Khi trả ra public, backend tự loại bỏ mọi công thức không còn ở trạng thái `PUBLIC` (ví dụ bị ẩn/xóa sau khi ghim).
- [ ] `HomePage.jsx` ưu tiên hiển thị danh sách món Admin ghim khi `mode === 'MANUAL'`, ngược lại dùng query Top Like cũ.

**Verification:**
- [ ] Tests pass: `.\mvnw.cmd test -Dtest=ExploreCmsServiceTest` (case lọc công thức `PRIVATE`/`DELETED` khỏi spotlight)
- [ ] Manual check: chọn `MANUAL` + ghim 1 món ở Admin → trang `/` hiển thị đúng món đó ở vị trí `#1`.

**Dependencies:** Task 1, Task 2

**Files likely touched:**
- `smartrecipe-backend/.../dto/request/ExploreSpotlightRequest.java`
- `smartrecipe-backend/.../service/impl/ExploreCmsServiceImpl.java`
- `smartrecipe-frontend/src/pages/HomePage.jsx`
- `smartrecipe-frontend/src/pages/admin/AdminExploreCms.jsx` (Tab Tâm điểm)

**Estimated scope:** Medium (3-4 files)

---

## Checkpoint 1: Sau Tasks 1–3
- [ ] Toàn bộ `.\mvnw.cmd test` đạt 100% pass.
- [ ] `npm run lint` (0 errors) và `npx vitest run` đạt 100% pass.
- [ ] Khách vãng lai mở `/` vẫn render đầy đủ kể cả khi chưa cấu hình dữ liệu CMS trong DB.

---

### Task 4: Slice 3 — Quản lý Chủ đề Ẩm thực (`VisualTopicCards`)

**Description:** Cho phép Admin thêm/sửa/ẩn/xóa/sắp xếp các thẻ chủ đề ẩm thực (tiêu đề, phụ đề, badge tag, ảnh bìa qua URL hoặc upload Cloudinary, từ khóa lọc) thay cho mảng `TOPIC_ITEMS` gắn cứng.

**Acceptance criteria:**
- [ ] CRUD APIs `/api/v1/admin/explore-cms/topics` (`POST`, `PUT /{id}`, `PATCH /reorder`, `DELETE /{id}`) hoạt động đầy đủ và xóa cache `"explore_cms"`.
- [ ] `VisualTopicCards.jsx` nhận danh sách chủ đề từ CMS (chỉ lấy mục `isActive = true` theo `displayOrder`), fallback về `TOPIC_ITEMS` nếu mảng rỗng/lỗi mạng.
- [ ] Bấm vào thẻ chủ đề mới tạo trên `/` lọc đúng công thức theo `filterValue` cấu hình trong CMS.

**Verification:**
- [ ] Tests pass: unit test CRUD Topics ở backend + test render `VisualTopicCards` với danh sách động ở frontend.
- [ ] Manual check: thêm 1 thẻ chủ đề mới hoặc đổi thứ tự thẻ ở Admin → trang `/` cập nhật đúng thứ tự và lọc được món.

**Dependencies:** Task 1

**Files likely touched:**
- `smartrecipe-backend/.../dto/request/ExploreTopicRequest.java`
- `smartrecipe-backend/.../controller/AdminExploreCmsController.java`
- `smartrecipe-frontend/src/components/recipe/VisualTopicCards.jsx`
- `smartrecipe-frontend/src/pages/HomePage.jsx`
- `smartrecipe-frontend/src/pages/admin/AdminExploreCms.jsx` (Tab Chủ đề)

**Estimated scope:** Medium (4-5 files)

---

### Task 5: Slice 4 — Quản lý Góc Bếp Trưởng (`EditorialStoryBanner`)

**Description:** Cho phép Admin tạo nhiều bài viết bí quyết nấu nướng (tiêu đề, chuyên mục, tóm tắt, nội dung chi tiết, ảnh nền, tác giả, thời gian đọc) và chọn 1 bài đang kích hoạt (`isActive = true`) để đưa lên banner trang Khám phá.

**Acceptance criteria:**
- [ ] APIs `/api/v1/admin/explore-cms/stories` (`GET`, `POST`, `PUT /{id}`, `PATCH /{id}/activate`, `DELETE /{id}`) bảo đảm tối đa 1 bài ở trạng thái active (khi activate bài mới sẽ tự tắt bài cũ trong cùng transaction).
- [ ] `EditorialStoryBanner.jsx` hiển thị bài active từ CMS (vẫn mở modal đọc nội dung chi tiết khi bấm *"Đọc bài viết chuyên sâu"*), fallback về bài mặc định nếu chưa có bài active.

**Verification:**
- [ ] Tests pass: unit test `activateStory` đảm bảo tính duy nhất active trong DB + frontend test mở modal đọc bài viết CMS.
- [ ] Manual check: tạo bài viết mới ở Admin → bấm kích hoạt → mở `/` và bấm đọc chi tiết hiển thị đúng nội dung mới.

**Dependencies:** Task 1

**Files likely touched:**
- `smartrecipe-backend/.../dto/request/EditorialStoryRequest.java`
- `smartrecipe-backend/.../service/impl/ExploreCmsServiceImpl.java`
- `smartrecipe-frontend/src/components/recipe/EditorialStoryBanner.jsx`
- `smartrecipe-frontend/src/pages/admin/AdminExploreCms.jsx` (Tab Góc Bếp Trưởng)

**Estimated scope:** Medium (4-5 files)

---

### Task 6: Tích hợp điều hướng Admin Panel, Preview & Hoàn thiện

**Description:** Gắn trang `AdminExploreCms.jsx` vào router và menu sidebar của Admin Panel, bổ sung nút **"Xem trước trang Khám phá (Guest)"**, tái sử dụng `ConfirmModal` khi xóa topic/bài viết và viết test cho trang CMS mới.

**Acceptance criteria:**
- [ ] [AdminLayout.jsx](../../../smartrecipe-frontend/src/pages/admin/AdminLayout.jsx) có mục menu **"Trang Khám phá"** trỏ tới `/admin/explore-cms`, được bảo vệ bởi `AdminGuard` trong [App.jsx](../../../smartrecipe-frontend/src/App.jsx).
- [ ] Thao tác xóa chủ đề/bài viết đều hỏi xác nhận qua `ConfirmModal`.
- [ ] Có nút mở nhanh trang `/` (tab mới) để Admin đối chiếu ngay sau khi lưu.

**Verification:**
- [ ] Tests pass: `npx vitest run` (bao gồm `AdminExploreCms.test.jsx`) & `.\mvnw.cmd test`
- [ ] Lint & Build: `npm run lint` (0 errors) và `npm run build` thành công.

**Dependencies:** Tasks 2–5

**Files likely touched:**
- `smartrecipe-frontend/src/pages/admin/AdminLayout.jsx`
- `smartrecipe-frontend/src/App.jsx`
- `smartrecipe-frontend/src/pages/admin/AdminExploreCms.jsx` & CSS module
- `smartrecipe-frontend/src/pages/admin/__tests__/AdminExploreCms.test.jsx`

**Estimated scope:** Medium (4-5 files)

---

## Checkpoint 2: Hoàn tất trước khi Commit / Push
- [ ] Chạy đầy đủ `.\mvnw.cmd test` (Backend) — 0 failures.
- [ ] Chạy `npm run lint`, `npm test -- --run`, `npm run build` (Frontend) — 0 errors.
- [ ] Kiểm tra trên DB local khi Redis tắt/bật để chắc chắn `explore_cms` cache fallback mượt.
- [ ] Chỉ commit & push khi người dùng xác nhận xong toàn bộ kế hoạch kiểm thử.
