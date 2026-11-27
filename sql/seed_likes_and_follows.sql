-- ==========================================================
-- SEED DATA: LƯỢT TIM (LIKES) & THEO DÕI (FOLLOWS) CHO NỀN TẢNG
-- An toàn 100% với TiDB Cloud:
-- - Dùng INSERT IGNORE để chống trùng lặp dữ liệu
-- - Cập nhật đồng bộ cột `like_count` trên bảng `recipes`
-- - Kết nối mạng lưới theo dõi chéo giữa các đầu bếp
-- ==========================================================
SET NAMES utf8mb4;
USE `smart_recipe_db`;

-- ==========================================
-- 1. MẠNG LƯỚI THEO DÕI (FOLLOWS) GIỮA CÁC ĐẦU BẾP
-- ==========================================
-- @haidang_fit theo dõi @lananh_healthy
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'haidang_fit' AND u2.`username` = 'lananh_healthy';

-- @haidang_fit theo dõi @giabach_chef
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'haidang_fit' AND u2.`username` = 'giabach_chef';

-- @giabach_chef theo dõi @tranvanba
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'giabach_chef' AND u2.`username` = 'tranvanba';

-- @giabach_chef theo dõi @haidang_fit
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'giabach_chef' AND u2.`username` = 'haidang_fit';

-- @giabach_chef theo dõi @trang_bakes
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'giabach_chef' AND u2.`username` = 'trang_bakes';

-- @lananh_healthy theo dõi @tranvanba
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'lananh_healthy' AND u2.`username` = 'tranvanba';

-- @lananh_healthy theo dõi @haidang_fit
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'lananh_healthy' AND u2.`username` = 'haidang_fit';

-- @lananh_healthy theo dõi @trang_bakes
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'lananh_healthy' AND u2.`username` = 'trang_bakes';

-- @tranvanba theo dõi @lananh_healthy
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'tranvanba' AND u2.`username` = 'lananh_healthy';

-- @tranvanba theo dõi @trang_bakes
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'tranvanba' AND u2.`username` = 'trang_bakes';

-- @trang_bakes theo dõi @tranvanba
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'trang_bakes' AND u2.`username` = 'tranvanba';

-- @trang_bakes theo dõi @lananh_healthy
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'trang_bakes' AND u2.`username` = 'lananh_healthy';

-- @trang_bakes theo dõi @giabach_chef
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'trang_bakes' AND u2.`username` = 'giabach_chef';

-- @Hoàng Tùng theo dõi @haidang_fit
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'Hoàng Tùng' AND u2.`username` = 'haidang_fit';

-- @Hoàng Tùng theo dõi @giabach_chef
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'Hoàng Tùng' AND u2.`username` = 'giabach_chef';

-- @Hoàng Tùng theo dõi @lananh_healthy
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'Hoàng Tùng' AND u2.`username` = 'lananh_healthy';

-- @Hoàng Tùng theo dõi @tranvanba
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'Hoàng Tùng' AND u2.`username` = 'tranvanba';

-- @Hoàng Tùng theo dõi @trang_bakes
INSERT IGNORE INTO `follows` (`follower_id`, `following_id`, `created_at`)
SELECT u1.`id`, u2.`id`, NOW() - INTERVAL FLOOR(RAND() * 72) HOUR
FROM `users` u1, `users` u2
WHERE u1.`username` = 'Hoàng Tùng' AND u2.`username` = 'trang_bakes';

-- ==========================================
-- 2. LƯỢT THÍCH (RECIPE LIKES) CHO TỪNG MÓN ĂN
-- ==========================================
-- Lượt thích cho món: Ức gà áp chảo sốt bơ tỏi chanh
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'lananh_healthy' AND r.`title` = 'Ức gà áp chảo sốt bơ tỏi chanh';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'giabach_chef' AND r.`title` = 'Ức gà áp chảo sốt bơ tỏi chanh';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'trang_bakes' AND r.`title` = 'Ức gà áp chảo sốt bơ tỏi chanh';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Ức gà áp chảo sốt bơ tỏi chanh';

-- Lượt thích cho món: Salad ức gà xé sốt sữa chua mè rang
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'trang_bakes' AND r.`title` = 'Salad ức gà xé sốt sữa chua mè rang';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'lananh_healthy' AND r.`title` = 'Salad ức gà xé sốt sữa chua mè rang';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Salad ức gà xé sốt sữa chua mè rang';

-- Lượt thích cho món: Thịt bò áp chảo măng tây sốt tiêu
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'giabach_chef' AND r.`title` = 'Thịt bò áp chảo măng tây sốt tiêu';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'lananh_healthy' AND r.`title` = 'Thịt bò áp chảo măng tây sốt tiêu';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Thịt bò áp chảo măng tây sốt tiêu';

-- Lượt thích cho món: Yến mạch ngâm qua đêm trái cây tươi (Overnight Oats)
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'lananh_healthy' AND r.`title` = 'Yến mạch ngâm qua đêm trái cây tươi (Overnight Oats)';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'trang_bakes' AND r.`title` = 'Yến mạch ngâm qua đêm trái cây tươi (Overnight Oats)';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Yến mạch ngâm qua đêm trái cây tươi (Overnight Oats)';

-- Lượt thích cho món: Sinh tố bơ chuối giàu năng lượng (Pre-workout)
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'trang_bakes' AND r.`title` = 'Sinh tố bơ chuối giàu năng lượng (Pre-workout)';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'giabach_chef' AND r.`title` = 'Sinh tố bơ chuối giàu năng lượng (Pre-workout)';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Sinh tố bơ chuối giàu năng lượng (Pre-workout)';

-- Lượt thích cho món: Bạch tuộc nướng sa tế cay giòn
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'haidang_fit' AND r.`title` = 'Bạch tuộc nướng sa tế cay giòn';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'tranvanba' AND r.`title` = 'Bạch tuộc nướng sa tế cay giòn';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'trang_bakes' AND r.`title` = 'Bạch tuộc nướng sa tế cay giòn';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Bạch tuộc nướng sa tế cay giòn';

-- Lượt thích cho món: Sườn heo nướng tảng sốt BBQ mật ong
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'tranvanba' AND r.`title` = 'Sườn heo nướng tảng sốt BBQ mật ong';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'haidang_fit' AND r.`title` = 'Sườn heo nướng tảng sốt BBQ mật ong';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'trang_bakes' AND r.`title` = 'Sườn heo nướng tảng sốt BBQ mật ong';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Sườn heo nướng tảng sốt BBQ mật ong';

-- Lượt thích cho món: Cánh gà chiên nước mắm tỏi ớt
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'trang_bakes' AND r.`title` = 'Cánh gà chiên nước mắm tỏi ớt';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'haidang_fit' AND r.`title` = 'Cánh gà chiên nước mắm tỏi ớt';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Cánh gà chiên nước mắm tỏi ớt';

-- Lượt thích cho món: Tôm sốt bơ tỏi ăn kèm bánh mì
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'lananh_healthy' AND r.`title` = 'Tôm sốt bơ tỏi ăn kèm bánh mì';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'trang_bakes' AND r.`title` = 'Tôm sốt bơ tỏi ăn kèm bánh mì';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Tôm sốt bơ tỏi ăn kèm bánh mì';

-- Lượt thích cho món: Đậu hũ sốt cà chua nấm đông cô
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'haidang_fit' AND r.`title` = 'Đậu hũ sốt cà chua nấm đông cô';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'trang_bakes' AND r.`title` = 'Đậu hũ sốt cà chua nấm đông cô';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Đậu hũ sốt cà chua nấm đông cô';

-- Lượt thích cho món: Canh nấm hạt sen táo đỏ thanh lọc
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'haidang_fit' AND r.`title` = 'Canh nấm hạt sen táo đỏ thanh lọc';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'trang_bakes' AND r.`title` = 'Canh nấm hạt sen táo đỏ thanh lọc';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'tranvanba' AND r.`title` = 'Canh nấm hạt sen táo đỏ thanh lọc';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Canh nấm hạt sen táo đỏ thanh lọc';

-- Lượt thích cho món: Bò thăn áp chảo sốt tiêu đen măng tây
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'giabach_chef' AND r.`title` = 'Bò thăn áp chảo sốt tiêu đen măng tây';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'haidang_fit' AND r.`title` = 'Bò thăn áp chảo sốt tiêu đen măng tây';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Bò thăn áp chảo sốt tiêu đen măng tây';

-- Lượt thích cho món: Salad bơ dưa leo sốt chanh tươi dầu mè
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'haidang_fit' AND r.`title` = 'Salad bơ dưa leo sốt chanh tươi dầu mè';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'trang_bakes' AND r.`title` = 'Salad bơ dưa leo sốt chanh tươi dầu mè';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Salad bơ dưa leo sốt chanh tươi dầu mè';

-- Lượt thích cho món: Bún gạo xào nấm và rau củ thanh đạm
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'tranvanba' AND r.`title` = 'Bún gạo xào nấm và rau củ thanh đạm';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'haidang_fit' AND r.`title` = 'Bún gạo xào nấm và rau củ thanh đạm';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Bún gạo xào nấm và rau củ thanh đạm';

-- Lượt thích cho món: Thịt kho tàu nước dừa trứng cút
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'trang_bakes' AND r.`title` = 'Thịt kho tàu nước dừa trứng cút';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'haidang_fit' AND r.`title` = 'Thịt kho tàu nước dừa trứng cút';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'giabach_chef' AND r.`title` = 'Thịt kho tàu nước dừa trứng cút';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'lananh_healthy' AND r.`title` = 'Thịt kho tàu nước dừa trứng cút';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Thịt kho tàu nước dừa trứng cút';

-- Lượt thích cho món: Cá kho tộ đậm đà hương vị miền Tây
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'giabach_chef' AND r.`title` = 'Cá kho tộ đậm đà hương vị miền Tây';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'haidang_fit' AND r.`title` = 'Cá kho tộ đậm đà hương vị miền Tây';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'lananh_healthy' AND r.`title` = 'Cá kho tộ đậm đà hương vị miền Tây';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Cá kho tộ đậm đà hương vị miền Tây';

-- Lượt thích cho món: Canh chua cá bông lau thơm cà
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'lananh_healthy' AND r.`title` = 'Canh chua cá bông lau thơm cà';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'giabach_chef' AND r.`title` = 'Canh chua cá bông lau thơm cà';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Canh chua cá bông lau thơm cà';

-- Lượt thích cho món: Canh sườn non nấu bí đao ngọt thanh
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'haidang_fit' AND r.`title` = 'Canh sườn non nấu bí đao ngọt thanh';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'trang_bakes' AND r.`title` = 'Canh sườn non nấu bí đao ngọt thanh';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Canh sườn non nấu bí đao ngọt thanh';

-- Lượt thích cho món: Bánh chuối nướng cốt dừa thơm lừng
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'lananh_healthy' AND r.`title` = 'Bánh chuối nướng cốt dừa thơm lừng';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'tranvanba' AND r.`title` = 'Bánh chuối nướng cốt dừa thơm lừng';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'giabach_chef' AND r.`title` = 'Bánh chuối nướng cốt dừa thơm lừng';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Bánh chuối nướng cốt dừa thơm lừng';

-- Lượt thích cho món: Bánh quy bơ hạnh nhân giòn tan
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'giabach_chef' AND r.`title` = 'Bánh quy bơ hạnh nhân giòn tan';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'haidang_fit' AND r.`title` = 'Bánh quy bơ hạnh nhân giòn tan';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Bánh quy bơ hạnh nhân giòn tan';

-- Lượt thích cho món: Bánh Mousse chanh dây thanh mát
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'haidang_fit' AND r.`title` = 'Bánh Mousse chanh dây thanh mát';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'lananh_healthy' AND r.`title` = 'Bánh Mousse chanh dây thanh mát';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Bánh Mousse chanh dây thanh mát';

-- Lượt thích cho món: Trà đào cam sả thanh nhiệt sảng khoái
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'giabach_chef' AND r.`title` = 'Trà đào cam sả thanh nhiệt sảng khoái';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'haidang_fit' AND r.`title` = 'Trà đào cam sả thanh nhiệt sảng khoái';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'lananh_healthy' AND r.`title` = 'Trà đào cam sả thanh nhiệt sảng khoái';
INSERT IGNORE INTO `recipe_likes` (`user_id`, `recipe_id`, `created_at`)
SELECT u.`id`, r.`id`, NOW() - INTERVAL FLOOR(RAND() * 48) HOUR
FROM `users` u, `recipes` r
WHERE u.`username` = 'Hoàng Tùng' AND r.`title` = 'Trà đào cam sả thanh nhiệt sảng khoái';

-- ==========================================
-- 3. ĐỒNG BỘ CỘT like_count TRÊN BẢNG recipes
-- ==========================================
UPDATE `recipes` r
SET `like_count` = (SELECT COUNT(*) FROM `recipe_likes` WHERE `recipe_id` = r.`id`);

-- Báo cáo kết quả sau khi thêm
SELECT 'Tổng lượt theo dõi (follows)' AS 'Thông tin', COUNT(*) AS 'Số lượng' FROM `follows`
UNION ALL SELECT 'Tổng lượt thích (recipe_likes)', COUNT(*) FROM `recipe_likes`
UNION ALL SELECT 'Món nhiều like nhất', CONCAT(title, ' (', like_count, ' likes)') FROM `recipes` ORDER BY `like_count` DESC LIMIT 1;