# Kế hoạch ổn định luồng gợi ý AI

**Mục tiêu:** Sửa bốn vấn đề đã xác nhận ở luồng AI mà vẫn giữ luồng gợi ý, lưu công thức và giới hạn lượt đang hoạt động trước ngày nộp.

**Phạm vi:** Backend Spring Boot và frontend React trong hai Git submodule. Không đổi schema, thêm thư viện, đổi API công khai hoặc chỉnh cấu hình triển khai trong đợt này.

## Kết quả khảo sát

- `AiServiceImpl.saveAiRecipe` đang bắt lỗi quy đổi rồi giữ nguyên số lượng nhưng gán `baseUnit`; nhánh nguyên liệu mới cũng gán `g` mà không quy đổi. `UnitNormalizationService` đã có quy tắc chung và ném lỗi nếu không tìm được đường quy đổi. `saveAiRecipe` có `@Transactional`.
- Test `overridesAiUnitWithDatabaseBaseUnit` hiện chỉ kiểm tra đơn vị, không kiểm tra số lượng; test tạo nguyên liệu mới cũng chấp nhận hành vi cũ. Cần sửa test cùng mã nguồn.
- `AiSuggestResponse` trả `prepTime`/`cookTime`; `AiRecipeCard` đọc `prepTimeMinutes`/`cookTimeMinutes`.
- Ô chat cuối `AiSuggestionPage` tách chuỗi không có dấu phẩy theo từng khoảng trắng; backend chỉ nhận danh sách nguyên liệu, chưa có API hỏi đáp.
- Giới hạn 10 lượt đang đếm log thành công trong DB. Chuyển nguồn đếm sang Redis ngay trước ngày nộp sẽ đổi hành vi và có thể làm lệch số lượt trong ngày. Redis đã có sẵn cho OTP/cache; Gemini có read timeout 30 giây.
- Backend test đã chạy đạt. Frontend lint chạy nhưng có cảnh báo; Vitest local chưa khởi động được do lỗi native Tailwind/`spawn EPERM`. Frontend CI hiện chạy lint, Vitest và build, nhưng có nhánh dự phòng `npm install` nếu `npm ci` thất bại.

## Các bước triển khai

### 0. Chốt đường cơ sở

- Ghi lại kết quả `mvnw.cmd test`, `npm run lint`, `npm test -- --run`, `npm run build` trước khi sửa. Xác định lỗi Vitest local là vấn đề môi trường hay tái hiện được trên CI; xác nhận CI dùng được `npm ci` từ lockfile, không chỉ nhánh dự phòng `npm install`. Không dùng trạng thái test chưa chạy làm bằng chứng hoàn thành.
- Giữ nguyên ba file SQL chưa được theo dõi ở repo gốc. Mỗi thay đổi dưới đây ở đúng submodule, mỗi bước có thể hoàn tác riêng.

### 1. Sửa dữ liệu nguyên liệu khi lưu AI — ưu tiên cao nhất

- Viết test thất bại trong `AiServiceImplTest`: nguyên liệu đã có với `2 quả` quy đổi thành `200 g` theo quy tắc; đơn vị không hỗ trợ thì không gọi `recipeService.createRecipe`; nguyên liệu mới được quy đổi trước khi tạo công thức; giá trị `amount` không hợp lệ bị từ chối.
- Sửa `AiServiceImpl.saveAiRecipe` để luôn dùng `UnitNormalizationService` khi đơn vị AI khác `baseUnit`; không bắt lỗi rồi đổi nhãn đơn vị. Với nguyên liệu mới có `baseUnit = g`, quy đổi số lượng bằng quy tắc chung. Nếu quy đổi không được, trả lỗi nêu tên nguyên liệu/đơn vị. Việc tạo mới và lưu công thức nằm trong transaction để lỗi không để lại dữ liệu dở dang.
- Chạy test AI, test quy đổi đơn vị, toàn bộ backend test. Thử một công thức AI có đơn vị quy đổi được và một công thức có đơn vị lạ; xác nhận DB không lưu sai số lượng sau lỗi.

### 2. Sửa thời gian hiển thị

- Thêm test component dùng đúng DTO AI mẫu, khẳng định `prepTime = 10`, `cookTime = 15` hiển thị `25 phút`.
- Sửa `AiRecipeCard` đọc đúng hai trường backend; giữ các trường khác và đường lưu công thức như cũ.
- Chạy test frontend, lint, build; xem trực tiếp thẻ AI với dữ liệu mẫu.

### 3. Làm rõ ô nhập cuối trang

- Chọn chức năng nhập **nguyên liệu**, chưa làm API chat mới. Giữ nguyên một cụm có khoảng trắng, ví dụ `thịt bò`, như một nguyên liệu; chỉ tách bằng dấu phẩy hoặc thao tác thêm chip. Sửa placeholder và nhãn để không hứa hẹn chức năng hỏi đáp.
- Dùng chung hàm chuẩn hóa danh sách cho ô cuối và tab `Tôi có...`; test các trường hợp `thịt bò`, `thịt bò, cà chua`, chuỗi trống và trùng lặp. Không thay đổi API `/ai/suggest/custom`.
- Chạy test frontend, lint, build và thử hai đường nhập trên giao diện.

### 4. Chặn gọi AI đồng thời theo người dùng — triển khai riêng cuối cùng

- Giữ DB log làm nguồn tính lượt và giữ chính sách hiện tại: chỉ gợi ý thành công mới trừ lượt. Dùng khóa Redis nguyên tử theo user bao quanh **cả kiểm tra lượt, gọi Gemini, lưu log và commit transaction**. Khóa có token sở hữu và TTL lớn hơn timeout Gemini; chỉ chủ sở hữu được giải phóng sau khi transaction kết thúc.
- Yêu cầu thứ hai cùng user trong lúc yêu cầu đầu đang chạy nhận lỗi riêng “Đang xử lý gợi ý”; frontend hiển thị thông báo này, không gọi là “Hết lượt”. Hai user khác nhau vẫn gọi độc lập. Không đổi `GET /suggest/pantry` trong đợt này.
- Kiểm thử đồng thời khi còn một lượt, lỗi Gemini, transaction rollback, khóa hết hạn và Redis mất kết nối. Nếu không chứng minh được các tình huống này trên môi trường test tương đương triển khai, hoãn riêng bước 4; ba bước đầu vẫn có thể nộp độc lập.

## Điều kiện trước khi cập nhật bản nộp

- Backend test và frontend Vitest/lint/build đều hoàn tất trên CI; không có test mới bị bỏ qua.
- Thử thủ công: gợi ý từ tủ; gợi ý từ nguyên liệu nhập tay; lưu công thức; xem đúng số lượng/đơn vị/thời gian; thử đơn vị không hỗ trợ; xem lượt còn lại.
- Chỉ cập nhật commit trỏ tới hai submodule ở repo gốc sau khi từng submodule đạt kiểm tra. Giữ các commit riêng để có thể hoàn tác đúng bước gây lỗi.

## Tiến độ thực hiện

- Đã triển khai bước 1–3 trong working tree của hai submodule. Backend test, frontend Vitest (27 test), lint và build đã chạy đạt trên máy này; Vitest/build cần chạy ngoài sandbox do giới hạn `spawn EPERM` của môi trường công cụ.
- Bước 4 đã được triển khai bằng khóa Redis theo user quanh hai API gợi ý. Dịch vụ `redis-cache` trong Docker Compose đã được khởi động, kiểm tra healthcheck/PONG, thử dừng–khởi động lại rồi dừng về trạng thái ban đầu; kiểm tra token ownership bằng Redis thật xác nhận token không sở hữu không thể xóa khóa hiện tại. DB log vẫn là nguồn đếm lượt.
- Đã bổ sung test backend cho khóa, controller và lỗi Redis; toàn bộ backend hiện đạt 70/70. Frontend hiện đạt 27/27, build production đạt và lint không có lỗi nhưng còn cảnh báo tồn tại từ trước.
- Chưa xác minh xuyên suốt API–MySQL–Redis cho tình huống còn đúng một lượt, rollback sau lỗi AI, khóa hết TTL trong khi request thật đang chạy hoặc Redis mất kết nối; chưa thử thủ công toàn bộ luồng trên giao diện và chưa có kết quả CI. Bước 4 chỉ được xem là hoàn tất kiểm chứng sau các kiểm tra đó. Redis mới được thử là container Docker cục bộ, không phải dịch vụ Redis của môi trường triển khai.
- Chưa commit, push hoặc deploy. Các file SQL chưa được theo dõi ở repo gốc được giữ nguyên.
