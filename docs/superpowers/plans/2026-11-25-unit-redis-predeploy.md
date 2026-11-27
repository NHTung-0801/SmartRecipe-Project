# Unit and Redis Stability Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Ngăn số lượng/dinh dưỡng sai âm thầm và giữ các luồng quan trọng có hành vi rõ ràng khi Redis gián đoạn.

**Architecture:** Giữ đồ thị quy đổi hiện có, thêm ưu tiên quy tắc theo nguyên liệu và phép đổi ra gam cho dinh dưỡng. Redis vẫn khóa lượt AI, phục vụ cache/OTP; khi Redis lỗi, các luồng phụ thuộc Redis báo 503 rõ ràng và được kiểm tra khôi phục, không thêm cache dự phòng thiếu bảo đảm về dữ liệu cũ.

**Tech Stack:** Java 21, Spring Boot 4.1, JPA/MySQL, Spring Data Redis, JUnit/Mockito, React/Vitest, Docker Compose.

**Spec:** `docs/superpowers/specs/2026-11-25-unit-redis-stability.md`

## Global Constraints

- Không đổi schema, đường dẫn/DTO API, thư viện, dữ liệu sản xuất hoặc ba file SQL chưa được theo dõi ở repo gốc; riêng lỗi Redis được trả 503 thay cho lỗi chung.
- Thực hiện trong `smartrecipe-backend` trước; frontend chỉ sửa nếu kiểm tra giao diện cho thấy cần thiết.
- Tách thay đổi quy đổi và Redis thành hai commit có thể hoàn tác riêng sau khi test cục bộ đạt. Kiểm tra workflow trước khi đẩy nhánh chạy CI; không triển khai khi các điều kiện cuối kế hoạch chưa đạt.

## Review Focus

- Quy tắc riêng `ml → g = 0,92` phải thắng quy tắc chung `= 1` dù DB trả thứ tự nào: Task 1.
- Nguyên liệu có `baseUnit = ml` phải đổi sang gam trước khi tính dinh dưỡng: Task 2.
- Đơn vị không đổi được không được trở thành `100 g` hoặc số dinh dưỡng giả: Task 2.
- Redis mất kết nối trong khi đang gọi AI, đọc cache hoặc OTP phải trả 503 rõ ràng và hoạt động lại khi Redis phục hồi: Task 3–4.
- Khóa Redis hết TTL trước khi yêu cầu AI xong không được bị chủ cũ xóa nhầm: Task 4.

## Task 0: Chốt dữ liệu và đường cơ sở

**Files:** Chỉ đọc `unit_conversions`, `recipe_ingredients`, `IngredientServiceImpl`, `RecipeServiceImpl`, `application.yaml`, `docker-compose.yml` và trạng thái Git.

- [x] Liệt kê đơn vị thực tế trong công thức, nguyên liệu có `baseUnit = ml`, quy tắc riêng trùng cặp với quy tắc chung; chỉ dùng truy vấn đọc trên bản sao/DB thử, không sửa dữ liệu triển khai. DB thử ghi nhận 5 đơn vị đang dùng, 16 nguyên liệu `baseUnit = ml` và các quy tắc mật độ riêng `ml → g`.
- [x] Ghi lại số công thức sẽ mất hiển thị dinh dưỡng nếu bỏ phép mặc định `100 g`; sau khi loại fallback, test xác nhận đơn vị không có đường quy đổi trả `nutrition = null` và không tạo số giả. Chưa có truy vấn định lượng đầy đủ số công thức cũ bị ảnh hưởng.
- [x] Chạy đường cơ sở: backend `mvnw.cmd test` đạt 70/70; frontend Vitest đạt 27/27, lint không có lỗi (chỉ cảnh báo có sẵn), build production đạt.
- [x] Kiểm tra workflow của hai submodule: CI chạy trên nhánh/PR; triển khai tự động chỉ gắn với `main`. Chưa push nhánh thử.

## Task 1: Ưu tiên quy tắc quy đổi riêng

**Files:** Sửa `smartrecipe-backend/src/main/java/com/smartrecipe/smartrecipe_backend/service/UnitNormalizationService.java`; test `src/test/java/com/smartrecipe/smartrecipe_backend/service/UnitNormalizationServiceTest.java`.

**Interface:** Giữ nguyên `toBaseUnit(BigDecimal quantity, String inputUnit, Ingredient ingredient)`; trong đồ thị, quy tắc có `ingredient_id` ghi đè quy tắc chung cho cùng cặp đơn vị đã chuẩn hóa, kể cả cạnh đảo.

- [x] Viết test thất bại: dầu `100 ml → 92 g` khi DB trả quy tắc chung `1` trước quy tắc riêng `0,92`, rồi đảo thứ tự; kiểm tra đường đảo và alias.
- [x] Chạy riêng `UnitNormalizationServiceTest` và xác nhận test mới thất bại đúng nguyên nhân.
- [x] Sửa tối thiểu cách dựng đồ thị, không đổi hệ số seed hoặc các quy tắc DB.
- [x] Chạy test riêng và toàn bộ backend; đối chiếu kết quả với ít nhất một nguyên liệu khô và một nguyên liệu lỏng có sẵn.

## Task 2: Tính dinh dưỡng từ khối lượng thật

**Files:** Sửa `UnitNormalizationService.java`, `RecipeServiceImpl.java`; test `UnitNormalizationServiceTest.java`, `RecipeServiceImplTest.java`.

**Interface:** Thêm `toGrams(BigDecimal quantity, String inputUnit, Ingredient ingredient)` dùng cùng đồ thị/alias với `toBaseUnit`; `calculateNutrition` chỉ dùng kết quả gam. Nếu thiếu đường đổi ra gam, trả `nutrition = null` cho công thức đó và ghi log đủ tên nguyên liệu/đơn vị; giao diện hiện có đã xử lý `null` bằng `--`.

- [x] Viết test thất bại: `100 ml` dầu, `baseUnit = ml`, `0,92 g/ml`, `884 kcal/100g` phải tính `813,28 kcal`; test gam giữ nguyên; test đơn vị lạ trả dinh dưỡng `null` và công thức vẫn đọc được.
- [x] Chạy riêng test mới để xác nhận thất bại đúng nguyên nhân.
- [x] Thực hiện phép đổi ra gam và bỏ fallback `1 đơn vị = 100 g` trong phép tính dinh dưỡng; không sửa dữ liệu công thức đã lưu.
- [x] Chạy test backend và kiểm tra dữ liệu trên DB thử; dữ liệu có quy tắc mật độ riêng cho các nguyên liệu lỏng đã được giữ nguyên.

## Task 3: Thu hẹp tác động khi Redis gián đoạn

**Files:** Sửa `smartrecipe-backend/src/main/java/com/smartrecipe/smartrecipe_backend/exception/GlobalExceptionHandler.java`, `src/main/resources/application.yaml`, `docker-compose.yml`; thêm test cho mã lỗi Redis.

**Interface:** Lỗi kết nối Redis ở cache/OTP được trả 503 có thông báo tạm thời; AI đã trả 503 qua `AiServiceException`. Giới hạn `spring.data.redis.connect-timeout` và `spring.data.redis.timeout` bằng giá trị cấu hình được. Không bỏ qua lỗi cache, không bật `management.health.redis.enabled` trong health tổng hợp.

- [x] Viết test cho `RedisConnectionFailureException` và ngoại lệ timeout Redis quan sát được từ cache/OTP: HTTP 503, thông báo dễ hiểu, không lộ chi tiết kết nối; lỗi không liên quan giữ mã cũ.
- [x] Thêm handler Redis riêng trong `GlobalExceptionHandler`; giữ nguyên `CacheConfig` và chính sách khóa AI/OTP.
- [x] Thêm timeout Redis ngắn, có thể cấu hình theo môi trường; Docker Compose thêm `restart: unless-stopped` và healthcheck `redis-cli ping`. Healthcheck dùng để quan sát; không coi nó là cơ chế tự khởi động lại.
- [ ] Thử xuyên suốt khi Redis đang chạy, tạm dừng và khởi động lại trên DB thử: AI/cache/OTP trả 503 khi Redis ngắt rồi hồi phục; endpoint chỉ dùng MySQL vẫn chạy. Đã xác nhận container Redis khởi động lại khỏe và `PONG`, nhưng chưa chứng minh đầy đủ các API.

## Task 4: Kiểm chứng khóa và toàn luồng trước triển khai

**Files:** `AiGenerationLock.java` và test của nó chỉ sửa nếu kết quả kiểm tra cho thấy cần; cập nhật tài liệu tiến độ.

- [ ] Test đồng thời khi một user còn đúng một lượt: chỉ một request gọi Gemini và ghi log; user khác vẫn độc lập; lỗi Gemini hoặc rollback không trừ lượt.
- [x] Test khóa TTL hết hạn/token ownership: token không sở hữu không thể xóa khóa hiện tại; test unit và Redis Docker thật đều xác nhận.
- [ ] Kiểm tra API và UI: gợi ý từ tủ, nhập tay, lưu món, số lượng/đơn vị, dinh dưỡng, thời gian nấu, lượt còn lại, thông báo 409/503. Unit/component coverage đã có cho thời gian, nhập nguyên liệu và 409; chưa chạy toàn bộ thủ công trên browser.
- [x] Chạy lại backend test, frontend test/lint/build cục bộ; backend 70/70, frontend 27/27, build đạt. Chưa đẩy nhánh thử/CI và chưa triển khai.

## Hoàn tác

- Nếu Task 1–2 gây sai số hoặc làm nhiều công thức thiếu dinh dưỡng, hoàn tác riêng phần quy đổi/dinh dưỡng; giữ các sửa AI và giao diện đã kiểm chứng trước đó.
- Nếu Task 3 làm Redis khỏe nhưng cache/OTP gặp lỗi mới, hoàn tác riêng cấu hình và handler Redis; AI giữ chính sách 503 an toàn cho giới hạn lượt.
