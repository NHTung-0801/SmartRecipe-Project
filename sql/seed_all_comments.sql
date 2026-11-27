-- ==========================================================
-- SEED DATA: BÌNH LUẬN SO LE ĐA TẦNG CHO 22 CÔNG THỨC MÓN ĂN
-- An toàn 100% với TiDB Cloud:
-- - Sử dụng subquery tra cứu trực tiếp ID người dùng & ID công thức
-- - Tự động liên kết parent_id chính xác cho các bình luận trả lời
-- ==========================================================
SET NAMES utf8mb4;
USE `smart_recipe_db`;

-- ==========================================================
-- Công thức: Salad ức gà xé sốt sữa chua mè rang
-- ==========================================================
-- Bình luận #1 (Gốc - bởi @trang_bakes)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'trang_bakes' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Salad ức gà xé sốt sữa chua mè rang' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Sốt sữa chua mè rang tự làm thơm béo ngậy mà không sợ mập, ăn cùng ức gà xé và bắp cải tím giòn sần sật cuốn dã man anh Đăng ơi!',
    NOW() - INTERVAL 8 HOUR,
    NOW() - INTERVAL 8 HOUR
);
SET @parent_c_id_1 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Sốt sữa chua mè rang tự làm thơm béo ngậy mà không sợ mập, ăn cùng ức gà xé và bắp cải tím giòn sần sật cuốn dã man anh Đăng ơi!' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #2 (bởi @haidang_fit)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Salad ức gà xé sốt sữa chua mè rang' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_1,
    'Chuẩn luôn Trang ơi, vừa healthy vừa nhiều đạm cho bữa tối. Thêm chút dầu mè rang nữa là thơm lừng luôn!',
    NOW() - INTERVAL 7 HOUR,
    NOW() - INTERVAL 7 HOUR
);
SET @reply_c_id_2 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Chuẩn luôn Trang ơi, vừa healthy vừa nhiều đạm cho bữa tối. Thêm chút dầu mè rang nữa là thơm lừng luôn!' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Thịt bò áp chảo măng tây sốt tiêu
-- ==========================================================
-- Bình luận #3 (Gốc - bởi @giabach_chef)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'giabach_chef' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Thịt bò áp chảo măng tây sốt tiêu' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Bò thăn áp chảo vừa chín tới mọng nước, măng tây xào tỏi giòn ngọt, quá hợp làm bữa tối sang chảnh cuối tuần cùng ly vang đỏ ông bạn!',
    NOW() - INTERVAL 12 HOUR,
    NOW() - INTERVAL 12 HOUR
);
SET @parent_c_id_3 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Bò thăn áp chảo vừa chín tới mọng nước, măng tây xào tỏi giòn ngọt, quá hợp làm bữa tối sang chảnh cuối tuần cùng ly vang đỏ ông bạn!' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #4 (bởi @haidang_fit)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Thịt bò áp chảo măng tây sốt tiêu' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_3,
    'Haha cảm ơn anh Bách! Bí quyết là chảo phải thật nóng rồi mới cho bò vào áp chảo nhanh để khóa trọn nước ngọt bên trong anh nha.',
    NOW() - INTERVAL 11 HOUR,
    NOW() - INTERVAL 11 HOUR
);
SET @reply_c_id_4 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Haha cảm ơn anh Bách! Bí quyết là chảo phải thật nóng rồi mới cho bò vào áp chảo nhanh để khóa trọn nước ngọt bên trong anh nha.' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Yến mạch ngâm qua đêm trái cây tươi (Overnight Oats)
-- ==========================================================
-- Bình luận #5 (Gốc - bởi @lananh_healthy)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'lananh_healthy' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Yến mạch ngâm qua đêm trái cây tươi (Overnight Oats)' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Món này tiện thật sự, tối chuẩn bị 5 phút sáng ra có bữa sáng mát lạnh đủ chất ngay. Mình hay cho thêm hạt chia ăn rất thích!',
    NOW() - INTERVAL 15 HOUR,
    NOW() - INTERVAL 15 HOUR
);
SET @parent_c_id_5 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Món này tiện thật sự, tối chuẩn bị 5 phút sáng ra có bữa sáng mát lạnh đủ chất ngay. Mình hay cho thêm hạt chia ăn rất thích!' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #6 (bởi @haidang_fit)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Yến mạch ngâm qua đêm trái cây tươi (Overnight Oats)' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_5,
    'Hạt chia kết hợp với yến mạch và sữa chua Hy Lạp là combo đỉnh cao về chất xơ và tiêu hóa luôn Lan Anh nha!',
    NOW() - INTERVAL 14 HOUR,
    NOW() - INTERVAL 14 HOUR
);
SET @reply_c_id_6 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Hạt chia kết hợp với yến mạch và sữa chua Hy Lạp là combo đỉnh cao về chất xơ và tiêu hóa luôn Lan Anh nha!' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Sinh tố bơ chuối giàu năng lượng (Pre-workout)
-- ==========================================================
-- Bình luận #7 (Gốc - bởi @trang_bakes)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'trang_bakes' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Sinh tố bơ chuối giàu năng lượng (Pre-workout)' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Uống ly này trước khi tập gym 30 phút cảm giác người tràn đầy năng lượng, vị bơ béo ngậy ngọt dịu tự nhiên rất dễ uống!',
    NOW() - INTERVAL 10 HOUR,
    NOW() - INTERVAL 10 HOUR
);
SET @parent_c_id_7 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Uống ly này trước khi tập gym 30 phút cảm giác người tràn đầy năng lượng, vị bơ béo ngậy ngọt dịu tự nhiên rất dễ uống!' ORDER BY `id` DESC LIMIT 1);

-- Bình luận #8 (Gốc - bởi @giabach_chef)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'giabach_chef' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Sinh tố bơ chuối giàu năng lượng (Pre-workout)' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Cho thêm một muỗng bơ đậu phộng xay chung nữa là bao đậm đà luôn Đăng ơi.',
    NOW() - INTERVAL 9 HOUR,
    NOW() - INTERVAL 9 HOUR
);
SET @parent_c_id_8 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Cho thêm một muỗng bơ đậu phộng xay chung nữa là bao đậm đà luôn Đăng ơi.' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Bạch tuộc nướng sa tế cay giòn
-- ==========================================================
-- Bình luận #9 (Gốc - bởi @haidang_fit)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Bạch tuộc nướng sa tế cay giòn' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Công thức sốt sa tế này thơm nức mũi anh Bách ơi! Nếu nướng bằng nồi chiên không dầu thì set nhiệt độ và thời gian thế nào chuẩn nhất anh?',
    NOW() - INTERVAL 18 HOUR,
    NOW() - INTERVAL 18 HOUR
);
SET @parent_c_id_9 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Công thức sốt sa tế này thơm nức mũi anh Bách ơi! Nếu nướng bằng nồi chiên không dầu thì set nhiệt độ và thời gian thế nào chuẩn nhất anh?' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #10 (bởi @giabach_chef)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'giabach_chef' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Bạch tuộc nướng sa tế cay giòn' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_9,
    'Nồi chiên không dầu em set 190°C nướng trước 10 phút, sau đó mở ra lật mặt rồi quét thêm lớp sốt nướng tiếp 3-5 phút là vừa giòn tới, không hề bị teo nước nhé em!',
    NOW() - INTERVAL 17 HOUR,
    NOW() - INTERVAL 17 HOUR
);
SET @reply_c_id_10 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Nồi chiên không dầu em set 190°C nướng trước 10 phút, sau đó mở ra lật mặt rồi quét thêm lớp sốt nướng tiếp 3-5 phút là vừa giòn tới, không hề bị teo nước nhé em!' ORDER BY `id` DESC LIMIT 1);

-- Trả lời tầng 2 #11 (bởi @haidang_fit)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Bạch tuộc nướng sa tế cay giòn' ORDER BY `id` DESC LIMIT 1),
    @reply_c_id_10,
    'Bạch tuộc nướng này hàm lượng protein cao mà ít chất béo xấu, cuối tuần anh em tập gym tụ tập làm món này nhâm nhi đổi vị quá chuẩn bài luôn anh Bách.',
    NOW() - INTERVAL 16 HOUR,
    NOW() - INTERVAL 16 HOUR
);

-- ==========================================================
-- Công thức: Sườn heo nướng tảng sốt BBQ mật ong
-- ==========================================================
-- Bình luận #12 (Gốc - bởi @tranvanba)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'tranvanba' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Sườn heo nướng tảng sốt BBQ mật ong' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Bác thấy dẻ sườn nướng mọng nước, không bị khô xác là nhờ khâu bọc giấy bạc nướng chậm 45 phút rất chuẩn bài đó cháu Bách. Nấu nướng như vậy mới giữ được vị ngọt của thịt.',
    NOW() - INTERVAL 20 HOUR,
    NOW() - INTERVAL 20 HOUR
);
SET @parent_c_id_12 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Bác thấy dẻ sườn nướng mọng nước, không bị khô xác là nhờ khâu bọc giấy bạc nướng chậm 45 phút rất chuẩn bài đó cháu Bách. Nấu nướng như vậy mới giữ được vị ngọt của thịt.' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #13 (bởi @giabach_chef)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'giabach_chef' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Sườn heo nướng tảng sốt BBQ mật ong' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_12,
    'Dạ cháu học hỏi từ kinh nghiệm nấu nướng truyền thống của các bậc tiền bối như Bác Ba kết hợp chút sốt nướng kiểu mới đó bác! Cháu cảm ơn bác đã ủng hộ ạ.',
    NOW() - INTERVAL 19 HOUR,
    NOW() - INTERVAL 19 HOUR
);
SET @reply_c_id_13 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Dạ cháu học hỏi từ kinh nghiệm nấu nướng truyền thống của các bậc tiền bối như Bác Ba kết hợp chút sốt nướng kiểu mới đó bác! Cháu cảm ơn bác đã ủng hộ ạ.' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Cánh gà chiên nước mắm tỏi ớt
-- ==========================================================
-- Bình luận #14 (Gốc - bởi @trang_bakes)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'trang_bakes' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Cánh gà chiên nước mắm tỏi ớt' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Nước sốt mắm tỏi kẹo lại bóng bẩy nhìn thèm xỉu, ăn với cơm nóng hay chấm bánh mì thì hết sảy anh Bách ơi!',
    NOW() - INTERVAL 14 HOUR,
    NOW() - INTERVAL 14 HOUR
);
SET @parent_c_id_14 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Nước sốt mắm tỏi kẹo lại bóng bẩy nhìn thèm xỉu, ăn với cơm nóng hay chấm bánh mì thì hết sảy anh Bách ơi!' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #15 (bởi @giabach_chef)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'giabach_chef' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Cánh gà chiên nước mắm tỏi ớt' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_14,
    'Món này làm mồi nhậu hay đồ ăn vặt cho tụi nhỏ đều hết nước chấm luôn em nhé haha.',
    NOW() - INTERVAL 13 HOUR,
    NOW() - INTERVAL 13 HOUR
);
SET @reply_c_id_15 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Món này làm mồi nhậu hay đồ ăn vặt cho tụi nhỏ đều hết nước chấm luôn em nhé haha.' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Tôm sốt bơ tỏi ăn kèm bánh mì
-- ==========================================================
-- Bình luận #16 (Gốc - bởi @lananh_healthy)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'lananh_healthy' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Tôm sốt bơ tỏi ăn kèm bánh mì' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Sốt bơ tỏi sánh quyện chấm bánh mì giòn rụm ngon mê ly, tôm xào nhanh tay vẫn giữ được độ giòn ngọt tự nhiên.',
    NOW() - INTERVAL 16 HOUR,
    NOW() - INTERVAL 16 HOUR
);
SET @parent_c_id_16 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Sốt bơ tỏi sánh quyện chấm bánh mì giòn rụm ngon mê ly, tôm xào nhanh tay vẫn giữ được độ giòn ngọt tự nhiên.' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #17 (bởi @giabach_chef)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'giabach_chef' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Tôm sốt bơ tỏi ăn kèm bánh mì' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_16,
    'Cảm ơn Lan Anh nhé! Nhớ cho chút xíu nước cốt chanh vào cuối cùng để sốt có vị chua nhẹ cân bằng độ béo nha.',
    NOW() - INTERVAL 15 HOUR,
    NOW() - INTERVAL 15 HOUR
);
SET @reply_c_id_17 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Cảm ơn Lan Anh nhé! Nhớ cho chút xíu nước cốt chanh vào cuối cùng để sốt có vị chua nhẹ cân bằng độ béo nha.' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Đậu hũ sốt cà chua nấm đông cô
-- ==========================================================
-- Bình luận #18 (Gốc - bởi @haidang_fit)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Đậu hũ sốt cà chua nấm đông cô' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Món này tuy giản dị mà bắt cơm dã man. Nấm đông cô tỉa hoa khéo léo nhìn bắt mắt như nhà hàng chay vậy bạn.',
    NOW() - INTERVAL 22 HOUR,
    NOW() - INTERVAL 22 HOUR
);
SET @parent_c_id_18 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Món này tuy giản dị mà bắt cơm dã man. Nấm đông cô tỉa hoa khéo léo nhìn bắt mắt như nhà hàng chay vậy bạn.' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #19 (bởi @lananh_healthy)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'lananh_healthy' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Đậu hũ sốt cà chua nấm đông cô' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_18,
    'Cảm ơn Đăng nhé! Món này làm nhanh trong 20 phút mà giàu đạm thực vật, rất phù hợp cho những ngày bận rộn hoặc muốn ăn thanh đạm nhẹ bụng.',
    NOW() - INTERVAL 21 HOUR,
    NOW() - INTERVAL 21 HOUR
);
SET @reply_c_id_19 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Cảm ơn Đăng nhé! Món này làm nhanh trong 20 phút mà giàu đạm thực vật, rất phù hợp cho những ngày bận rộn hoặc muốn ăn thanh đạm nhẹ bụng.' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Canh nấm hạt sen táo đỏ thanh lọc
-- ==========================================================
-- Bình luận #20 (Gốc - bởi @haidang_fit)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Canh nấm hạt sen táo đỏ thanh lọc' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Bát canh này ăn thanh mát nhẹ bụng thật sự, nhất là sau mấy ngày tập nặng ăn nhiều thịt cá. Hạt sen ninh bở tơi rất bùi.',
    NOW() - INTERVAL 24 HOUR,
    NOW() - INTERVAL 24 HOUR
);
SET @parent_c_id_20 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Bát canh này ăn thanh mát nhẹ bụng thật sự, nhất là sau mấy ngày tập nặng ăn nhiều thịt cá. Hạt sen ninh bở tơi rất bùi.' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #21 (bởi @lananh_healthy)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'lananh_healthy' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Canh nấm hạt sen táo đỏ thanh lọc' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_20,
    'Cảm ơn Đăng nhé! Hạt sen còn có công dụng an thần và giúp ngủ sâu giấc nữa, cực kỳ tốt cho việc phục hồi thể lực và cơ bắp ban đêm đó.',
    NOW() - INTERVAL 23 HOUR,
    NOW() - INTERVAL 23 HOUR
);
SET @reply_c_id_21 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Cảm ơn Đăng nhé! Hạt sen còn có công dụng an thần và giúp ngủ sâu giấc nữa, cực kỳ tốt cho việc phục hồi thể lực và cơ bắp ban đêm đó.' ORDER BY `id` DESC LIMIT 1);

-- Trả lời tầng 2 #22 (bởi @trang_bakes)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'trang_bakes' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Canh nấm hạt sen táo đỏ thanh lọc' ORDER BY `id` DESC LIMIT 1),
    @reply_c_id_21,
    'Hôm nào em phải nấu thử nồi canh này cho mẹ em uống, mẹ em mất ngủ mà lại thích các món chay thanh đạm như vầy nè chị Lan Anh ơi.',
    NOW() - INTERVAL 22 HOUR,
    NOW() - INTERVAL 22 HOUR
);

-- ==========================================================
-- Công thức: Bò thăn áp chảo sốt tiêu đen măng tây
-- ==========================================================
-- Bình luận #23 (Gốc - bởi @giabach_chef)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'giabach_chef' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Bò thăn áp chảo sốt tiêu đen măng tây' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Sốt tiêu đen sánh đặc cay nồng, áo đều miếng thịt bò mềm tan thơm phức. Món này làm đãi tiệc gia đình vừa sang vừa ngon!',
    NOW() - INTERVAL 11 HOUR,
    NOW() - INTERVAL 11 HOUR
);
SET @parent_c_id_23 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Sốt tiêu đen sánh đặc cay nồng, áo đều miếng thịt bò mềm tan thơm phức. Món này làm đãi tiệc gia đình vừa sang vừa ngon!' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #24 (bởi @lananh_healthy)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'lananh_healthy' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Bò thăn áp chảo sốt tiêu đen măng tây' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_23,
    'Dạ cảm ơn anh Bách! Tiêu đen giã dập vừa phải giữ được độ thơm cay nồng ấm đặc trưng đó anh.',
    NOW() - INTERVAL 10 HOUR,
    NOW() - INTERVAL 10 HOUR
);
SET @reply_c_id_24 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Dạ cảm ơn anh Bách! Tiêu đen giã dập vừa phải giữ được độ thơm cay nồng ấm đặc trưng đó anh.' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Salad bơ dưa leo sốt chanh tươi dầu mè
-- ==========================================================
-- Bình luận #25 (Gốc - bởi @haidang_fit)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Salad bơ dưa leo sốt chanh tươi dầu mè' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Món salad thanh mát chống ngấy cực tốt, chất béo từ bơ và mè rang rất tốt cho tim mạch và da dẻ.',
    NOW() - INTERVAL 13 HOUR,
    NOW() - INTERVAL 13 HOUR
);
SET @parent_c_id_25 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Món salad thanh mát chống ngấy cực tốt, chất béo từ bơ và mè rang rất tốt cho tim mạch và da dẻ.' ORDER BY `id` DESC LIMIT 1);

-- Bình luận #26 (Gốc - bởi @trang_bakes)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'trang_bakes' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Salad bơ dưa leo sốt chanh tươi dầu mè' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Màu sắc tươi xanh nhìn mát mắt ghê chị ơi, trưa hè oi bức làm đĩa salad này ăn là nhẹ người liền.',
    NOW() - INTERVAL 12 HOUR,
    NOW() - INTERVAL 12 HOUR
);
SET @parent_c_id_26 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Màu sắc tươi xanh nhìn mát mắt ghê chị ơi, trưa hè oi bức làm đĩa salad này ăn là nhẹ người liền.' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Bún gạo xào nấm và rau củ thanh đạm
-- ==========================================================
-- Bình luận #27 (Gốc - bởi @tranvanba)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'tranvanba' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Bún gạo xào nấm và rau củ thanh đạm' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Sợi bún gạo xào tơi không bị nát dính, rau củ vẫn giữ được độ giòn ngọt tự nhiên. Cháu Lan Anh nấu món chay rất khéo tay.',
    NOW() - INTERVAL 26 HOUR,
    NOW() - INTERVAL 26 HOUR
);
SET @parent_c_id_27 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Sợi bún gạo xào tơi không bị nát dính, rau củ vẫn giữ được độ giòn ngọt tự nhiên. Cháu Lan Anh nấu món chay rất khéo tay.' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #28 (bởi @lananh_healthy)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'lananh_healthy' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Bún gạo xào nấm và rau củ thanh đạm' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_27,
    'Dạ cháu cảm ơn Bác Ba nhiều ạ! Bí quyết của cháu là chần bún xong phải xả ngay qua nước lạnh rồi trộn chút dầu ăn để sợi bún dai tơi xốp ạ.',
    NOW() - INTERVAL 25 HOUR,
    NOW() - INTERVAL 25 HOUR
);
SET @reply_c_id_28 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Dạ cháu cảm ơn Bác Ba nhiều ạ! Bí quyết của cháu là chần bún xong phải xả ngay qua nước lạnh rồi trộn chút dầu ăn để sợi bún dai tơi xốp ạ.' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Thịt kho tàu nước dừa trứng cút
-- ==========================================================
-- Bình luận #29 (Gốc - bởi @trang_bakes)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'trang_bakes' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Thịt kho tàu nước dừa trứng cút' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Bác Ba ơi, màu thịt kho lên màu cánh gián tự nhiên đẹp quá ạ! Bác có bí quyết gì để kho nước dừa nhiều mà không bị chua và nước không bị đục không bác?',
    NOW() - INTERVAL 30 HOUR,
    NOW() - INTERVAL 30 HOUR
);
SET @parent_c_id_29 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Bác Ba ơi, màu thịt kho lên màu cánh gián tự nhiên đẹp quá ạ! Bác có bí quyết gì để kho nước dừa nhiều mà không bị chua và nước không bị đục không bác?' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #30 (bởi @tranvanba)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'tranvanba' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Thịt kho tàu nước dừa trứng cút' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_29,
    'Chào cháu Trang! Bí quyết của bác là dùng nước dừa xiêm tươi, lúc đun sôi bùng thì hớt bọt thật kỹ và tuyệt đối không đậy nắp vung kín nhé. Nước kho sẽ trong veo và ngọt thanh đậm đà.',
    NOW() - INTERVAL 29 HOUR,
    NOW() - INTERVAL 29 HOUR
);
SET @reply_c_id_30 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Chào cháu Trang! Bí quyết của bác là dùng nước dừa xiêm tươi, lúc đun sôi bùng thì hớt bọt thật kỹ và tuyệt đối không đậy nắp vung kín nhé. Nước kho sẽ trong veo và ngọt thanh đậm đà.' ORDER BY `id` DESC LIMIT 1);

-- Trả lời tầng 2 #31 (bởi @haidang_fit)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Thịt kho tàu nước dừa trứng cút' ORDER BY `id` DESC LIMIT 1),
    @reply_c_id_30,
    'Cháu vừa làm theo công thức của Bác Ba trưa nay, thịt ba rọi mềm rục béo ngậy, trứng cút ngấm đều nước dừa ăn bắt cơm dã man. Cả nhà cháu ai cũng khen!',
    NOW() - INTERVAL 28 HOUR,
    NOW() - INTERVAL 28 HOUR
);

-- ==========================================================
-- Công thức: Cá kho tộ đậm đà hương vị miền Tây
-- ==========================================================
-- Bình luận #32 (Gốc - bởi @giabach_chef)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'giabach_chef' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Cá kho tộ đậm đà hương vị miền Tây' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Kho cá bằng tộ đất với thịt ba chỉ lót đáy thế này chuẩn vị miền Tây luôn Bác Ba ơi, nhìn nước kho keo lại là thấy cạn nồi cơm rồi!',
    NOW() - INTERVAL 32 HOUR,
    NOW() - INTERVAL 32 HOUR
);
SET @parent_c_id_32 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Kho cá bằng tộ đất với thịt ba chỉ lót đáy thế này chuẩn vị miền Tây luôn Bác Ba ơi, nhìn nước kho keo lại là thấy cạn nồi cơm rồi!' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #33 (bởi @tranvanba)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'tranvanba' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Cá kho tộ đậm đà hương vị miền Tây' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_32,
    'Đúng rồi cháu Bách, kho nồi đất giữ nhiệt lâu, thịt cá săn chắc lại mà không bị tanh nát, ăn với cơm cháy thì tuyệt đỉnh.',
    NOW() - INTERVAL 31 HOUR,
    NOW() - INTERVAL 31 HOUR
);
SET @reply_c_id_33 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Đúng rồi cháu Bách, kho nồi đất giữ nhiệt lâu, thịt cá săn chắc lại mà không bị tanh nát, ăn với cơm cháy thì tuyệt đỉnh.' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Canh chua cá bông lau thơm cà
-- ==========================================================
-- Bình luận #34 (Gốc - bởi @lananh_healthy)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'lananh_healthy' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Canh chua cá bông lau thơm cà' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Nước canh chua thanh dịu ngọt từ me chín và thơm, ăn vào ngày nắng nóng này đúng là giải nhiệt số một Bác Ba ơi.',
    NOW() - INTERVAL 34 HOUR,
    NOW() - INTERVAL 34 HOUR
);
SET @parent_c_id_34 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Nước canh chua thanh dịu ngọt từ me chín và thơm, ăn vào ngày nắng nóng này đúng là giải nhiệt số một Bác Ba ơi.' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #35 (bởi @tranvanba)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'tranvanba' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Canh chua cá bông lau thơm cà' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_34,
    'Bác cảm ơn cháu Lan Anh! Nhớ dầm me riêng lấy nước chua cho vào từ từ để điều chỉnh độ chua ngọt vừa miệng nhé cháu.',
    NOW() - INTERVAL 33 HOUR,
    NOW() - INTERVAL 33 HOUR
);
SET @reply_c_id_35 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Bác cảm ơn cháu Lan Anh! Nhớ dầm me riêng lấy nước chua cho vào từ từ để điều chỉnh độ chua ngọt vừa miệng nhé cháu.' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Canh sườn non nấu bí đao ngọt thanh
-- ==========================================================
-- Bình luận #36 (Gốc - bởi @haidang_fit)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Canh sườn non nấu bí đao ngọt thanh' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Nước canh ngọt lịm từ sườn hầm, bí đao chín tới không bị chua hay nát. Món canh chuẩn vị cơm mẹ nấu ngày xưa!',
    NOW() - INTERVAL 36 HOUR,
    NOW() - INTERVAL 36 HOUR
);
SET @parent_c_id_36 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Nước canh ngọt lịm từ sườn hầm, bí đao chín tới không bị chua hay nát. Món canh chuẩn vị cơm mẹ nấu ngày xưa!' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #37 (bởi @tranvanba)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'tranvanba' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Canh sườn non nấu bí đao ngọt thanh' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_36,
    'Chào cháu Đăng! Lúc hầm sườn nhớ vớt bọt kỹ để nước trong veo, bí đao thì cho vào sau cùng đun 5 phút là vừa ngọt mát nhé cháu.',
    NOW() - INTERVAL 35 HOUR,
    NOW() - INTERVAL 35 HOUR
);
SET @reply_c_id_37 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Chào cháu Đăng! Lúc hầm sườn nhớ vớt bọt kỹ để nước trong veo, bí đao thì cho vào sau cùng đun 5 phút là vừa ngọt mát nhé cháu.' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Bánh chuối nướng cốt dừa thơm lừng
-- ==========================================================
-- Bình luận #38 (Gốc - bởi @lananh_healthy)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'lananh_healthy' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Bánh chuối nướng cốt dừa thơm lừng' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Bánh nhìn vàng óng mịn màng mê quá Trang ơi! Nếu mình muốn ăn kiêng, giảm bớt đường cát và thay bằng mật ong thì bánh có bị nhão không bạn?',
    NOW() - INTERVAL 40 HOUR,
    NOW() - INTERVAL 40 HOUR
);
SET @parent_c_id_38 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Bánh nhìn vàng óng mịn màng mê quá Trang ơi! Nếu mình muốn ăn kiêng, giảm bớt đường cát và thay bằng mật ong thì bánh có bị nhão không bạn?' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #39 (bởi @trang_bakes)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'trang_bakes' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Bánh chuối nướng cốt dừa thơm lừng' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_38,
    'Dạ được chị Lan Anh nha! Bản thân chuối sứ chín muồi đã ngọt tự nhiên rồi, chị bớt 30% đường bánh vẫn dẻo quánh và thơm phức ạ 🥰',
    NOW() - INTERVAL 39 HOUR,
    NOW() - INTERVAL 39 HOUR
);
SET @reply_c_id_39 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Dạ được chị Lan Anh nha! Bản thân chuối sứ chín muồi đã ngọt tự nhiên rồi, chị bớt 30% đường bánh vẫn dẻo quánh và thơm phức ạ 🥰' ORDER BY `id` DESC LIMIT 1);

-- Trả lời tầng 2 #40 (bởi @tranvanba)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'tranvanba' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Bánh chuối nướng cốt dừa thơm lừng' ORDER BY `id` DESC LIMIT 1),
    @reply_c_id_39,
    'Món bánh chuối nướng này làm bác nhớ ngày xưa má bác hay nướng bằng than dưới quê, thơm nức cả xóm. Cháu gái khéo tay lắm!',
    NOW() - INTERVAL 38 HOUR,
    NOW() - INTERVAL 38 HOUR
);

-- ==========================================================
-- Công thức: Bánh quy bơ hạnh nhân giòn tan
-- ==========================================================
-- Bình luận #41 (Gốc - bởi @giabach_chef)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'giabach_chef' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Bánh quy bơ hạnh nhân giòn tan' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Bánh nướng thơm nức mùi bơ, cắn vào giòn rụm bùi béo hạnh nhân. Nhâm nhi với tách trà chiều hoặc cà phê là đúng điệu luôn Trang!',
    NOW() - INTERVAL 42 HOUR,
    NOW() - INTERVAL 42 HOUR
);
SET @parent_c_id_41 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Bánh nướng thơm nức mùi bơ, cắn vào giòn rụm bùi béo hạnh nhân. Nhâm nhi với tách trà chiều hoặc cà phê là đúng điệu luôn Trang!' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #42 (bởi @trang_bakes)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'trang_bakes' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Bánh quy bơ hạnh nhân giòn tan' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_41,
    'Dạ em cảm ơn anh Bách! Bánh này để trong hũ kín có thể giòn ngon cả tuần luôn đó ạ.',
    NOW() - INTERVAL 41 HOUR,
    NOW() - INTERVAL 41 HOUR
);
SET @reply_c_id_42 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Dạ em cảm ơn anh Bách! Bánh này để trong hũ kín có thể giòn ngon cả tuần luôn đó ạ.' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Bánh Mousse chanh dây thanh mát
-- ==========================================================
-- Bình luận #43 (Gốc - bởi @haidang_fit)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Bánh Mousse chanh dây thanh mát' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Vị chua thanh mát của chanh dây kết hợp lớp kem phô mai béo mịn tan trong miệng, ăn tráng miệng sau bữa tối không hề bị ngấy chút nào.',
    NOW() - INTERVAL 45 HOUR,
    NOW() - INTERVAL 45 HOUR
);
SET @parent_c_id_43 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Vị chua thanh mát của chanh dây kết hợp lớp kem phô mai béo mịn tan trong miệng, ăn tráng miệng sau bữa tối không hề bị ngấy chút nào.' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #44 (bởi @trang_bakes)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'trang_bakes' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Bánh Mousse chanh dây thanh mát' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_43,
    'Dạ cảm ơn anh Đăng nhiều nha! Mousse này làm lạnh sâu ăn như kem mát lạnh giải nhiệt mùa hè cực đã luôn đó ạ.',
    NOW() - INTERVAL 44 HOUR,
    NOW() - INTERVAL 44 HOUR
);
SET @reply_c_id_44 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Dạ cảm ơn anh Đăng nhiều nha! Mousse này làm lạnh sâu ăn như kem mát lạnh giải nhiệt mùa hè cực đã luôn đó ạ.' ORDER BY `id` DESC LIMIT 1);

-- ==========================================================
-- Công thức: Trà đào cam sả thanh nhiệt sảng khoái
-- ==========================================================
-- Bình luận #45 (Gốc - bởi @giabach_chef)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'giabach_chef' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Trà đào cam sả thanh nhiệt sảng khoái' ORDER BY `id` DESC LIMIT 1),
    NULL,
    'Trưa hè oi bức mà có ly trà đào cam sả mát lạnh này giải nhiệt thì tỉnh cả người. Công thức pha chuẩn vị quán luôn Trang ơi!',
    NOW() - INTERVAL 48 HOUR,
    NOW() - INTERVAL 48 HOUR
);
SET @parent_c_id_45 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Trưa hè oi bức mà có ly trà đào cam sả mát lạnh này giải nhiệt thì tỉnh cả người. Công thức pha chuẩn vị quán luôn Trang ơi!' ORDER BY `id` DESC LIMIT 1);

-- Trả lời #46 (bởi @trang_bakes)
INSERT INTO `recipe_comments` (`user_id`, `recipe_id`, `parent_id`, `content`, `created_at`, `updated_at`)
VALUES (
    (SELECT `id` FROM `users` WHERE `username` = 'trang_bakes' LIMIT 1),
    (SELECT `id` FROM `recipes` WHERE `title` = 'Trà đào cam sả thanh nhiệt sảng khoái' ORDER BY `id` DESC LIMIT 1),
    @parent_c_id_45,
    'Hihi cảm ơn anh Bách! Bí quyết nhỏ là lúc đập dập sả đun nước sôi thì tắt bếp và đậy kín nắp ủ 5 phút để giữ trọn tinh dầu sả không bị bay hơi đó anh.',
    NOW() - INTERVAL 47 HOUR,
    NOW() - INTERVAL 47 HOUR
);
SET @reply_c_id_46 = (SELECT `id` FROM `recipe_comments` WHERE `content` = 'Hihi cảm ơn anh Bách! Bí quyết nhỏ là lúc đập dập sả đun nước sôi thì tắt bếp và đậy kín nắp ủ 5 phút để giữ trọn tinh dầu sả không bị bay hơi đó anh.' ORDER BY `id` DESC LIMIT 1);

-- Báo cáo số lượng bình luận sau khi thêm
SELECT 'Tổng số bình luận hiện tại' AS 'Thông tin', COUNT(*) AS 'Số lượng' FROM `recipe_comments`;