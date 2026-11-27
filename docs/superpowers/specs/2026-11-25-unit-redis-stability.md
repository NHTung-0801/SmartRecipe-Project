# Đặc tả ổn định quy đổi đơn vị và Redis

## Mục tiêu

Chuẩn bị bản triển khai gần ngày nộp: số lượng nguyên liệu và dinh dưỡng không bị tính sai âm thầm; Redis gián đoạn cho kết quả dễ hiểu, không làm vượt giới hạn lượt AI.

## Quyết định

- Giữ `baseUnit` hiện có của nguyên liệu là `g` hoặc `ml` để quản lý kho. Không đổi schema, DTO công khai, thư viện hoặc dữ liệu sản xuất trong đợt này.
- Khi có quy tắc riêng cho nguyên liệu và quy tắc chung cùng cặp đơn vị sau chuẩn hóa tên, quy tắc riêng thắng, bất kể thứ tự trả về từ DB. Quy tắc chung cho `quả`, `bó` là ước tính.
- Tính dinh dưỡng bằng **gam** vì các chỉ số nguyên liệu là trên 100 g. `baseUnit = ml` không được coi như gam; cần đi qua quy tắc thể tích → khối lượng của nguyên liệu.
- Nếu không có đường quy đổi ra gam, không mặc định `1 đơn vị = 100 g`. Với công thức đã lưu, trả dinh dưỡng `null` để giao diện hiện `--`; không xóa hoặc tự sửa công thức. Khi lưu gợi ý AI, giữ quy tắc hiện tại: từ chối đơn vị không quy đổi được.
- Redis vẫn là khóa liên tiến trình cho lượt AI, kho OTP và cache. Khi Redis lỗi, các luồng phụ thuộc Redis trả 503 rõ ràng; không bỏ qua khóa hay lỗi xóa cache, vì khóa dự phòng thiếu kiểm chứng và cache cũ có thể xuất hiện lại khi Redis hồi phục. Cache dự phòng đi tới DB là đợt riêng nếu cần khả năng phục vụ trong lúc Redis ngừng.
- Giữ `/actuator/health` độc lập với Redis như cấu hình triển khai hiện tại; theo dõi Redis bằng kiểm tra riêng. Không bật lại Redis trong health tổng hợp trước khi xác nhận chính sách health của nơi triển khai.

## Điều kiện đạt

- Test quy tắc riêng/chung ở cả hai thứ tự DB; `100 ml` dầu có hệ số `0,92` cho `92 g`; đơn vị không hỗ trợ không tạo ra số dinh dưỡng bịa đặt.
- Thử Redis Docker thật: cùng user không gọi AI song song, user khác không bị chặn, khi mất Redis các luồng AI/cache/OTP trả 503 rõ ràng và hoạt động lại sau khi Redis hồi phục; luồng chỉ dùng MySQL vẫn hoạt động.
- Backend test, frontend test/lint/build, kiểm tra thủ công giao diện và CI đều đạt trước khi cập nhật bản triển khai.
