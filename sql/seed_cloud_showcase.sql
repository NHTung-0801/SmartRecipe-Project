    -- ==========================================================
    -- SEED DATA SHOWCASE: 5 USERS & 22 RECIPES (CLOUDINARY IMAGES)
    -- Password for all 5 users: Pass12345
    -- Safe execution: Purely additive, ON DUPLICATE KEY UPDATE for users,
    -- and dynamic SELECT for author IDs to prevent foreign key errors.
    -- ==========================================================
    SET NAMES utf8mb4;
    SET FOREIGN_KEY_CHECKS = 0;
    USE `smart_recipe_db`;

    -- ==========================================
    -- 1. THÊM 5 TÀI KHOẢN NGƯỜI DÙNG
    -- Mật khẩu đăng nhập: Pass12345
    -- ==========================================
    INSERT INTO `users` (`username`, `password_hash`, `email`, `role`, `display_name`, `avatar_url`, `bio`, `created_at`, `updated_at`)
    VALUES ('haidang_fit', '$2a$10$LtmKbbRZQ4jcICxN4Fc4Oun3DJlPF0V4Ol1L1ckIuri7CpUD/5Nvi', 'tungnh2222@ut.edu.vn', 'USER', 'Vũ Hải Đăng', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893761/smartrecipe/avatars/s2jgxdgrqhtq0i94j2jw.jpg', 'Đam mê thể hình & Eat Clean. Chia sẻ các món ăn giàu protein, healthy dễ nấu.', NOW(), NOW())
    ON DUPLICATE KEY UPDATE `password_hash` = VALUES(`password_hash`), `display_name` = VALUES(`display_name`), `avatar_url` = VALUES(`avatar_url`), `bio` = VALUES(`bio`);

    INSERT INTO `users` (`username`, `password_hash`, `email`, `role`, `display_name`, `avatar_url`, `bio`, `created_at`, `updated_at`)
    VALUES ('giabach_chef', '$2a$10$LtmKbbRZQ4jcICxN4Fc4Oun3DJlPF0V4Ol1L1ckIuri7CpUD/5Nvi', 'nhtung080105@gmail.com', 'USER', 'Lâm Gia Bách', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893763/smartrecipe/avatars/h9e5c1il8oc7sgrac3wu.jpg', 'Đầu bếp gia đình thích khám phá ẩm thực Á - Âu và các món nhậu lai rai cuối tuần.', NOW(), NOW())
    ON DUPLICATE KEY UPDATE `password_hash` = VALUES(`password_hash`), `display_name` = VALUES(`display_name`), `avatar_url` = VALUES(`avatar_url`), `bio` = VALUES(`bio`);

    INSERT INTO `users` (`username`, `password_hash`, `email`, `role`, `display_name`, `avatar_url`, `bio`, `created_at`, `updated_at`)
    VALUES ('lananh_healthy', '$2a$10$LtmKbbRZQ4jcICxN4Fc4Oun3DJlPF0V4Ol1L1ckIuri7CpUD/5Nvi', 'lananh.eatclean@gmail.com', 'USER', 'Lê Lan Anh', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893764/smartrecipe/avatars/oy5wxlpgalqo3fpcemmw.jpg', 'Ăn lành sống khoẻ mỗi ngày. Yêu thích các món salad, ức gà, yến mạch và detox.', NOW(), NOW())
    ON DUPLICATE KEY UPDATE `password_hash` = VALUES(`password_hash`), `display_name` = VALUES(`display_name`), `avatar_url` = VALUES(`avatar_url`), `bio` = VALUES(`bio`);

    INSERT INTO `users` (`username`, `password_hash`, `email`, `role`, `display_name`, `avatar_url`, `bio`, `created_at`, `updated_at`)
    VALUES ('tranvanba', '$2a$10$LtmKbbRZQ4jcICxN4Fc4Oun3DJlPF0V4Ol1L1ckIuri7CpUD/5Nvi', 'bacba.bepviet@gmail.com', 'USER', 'Trần Văn Ba', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893765/smartrecipe/avatars/ppmtb9d2csdejq8nzxaa.jpg', 'Hơn 30 năm nấu các món ăn truyền thống gia đình Việt Nam. Đậm đà vị quê hương.', NOW(), NOW())
    ON DUPLICATE KEY UPDATE `password_hash` = VALUES(`password_hash`), `display_name` = VALUES(`display_name`), `avatar_url` = VALUES(`avatar_url`), `bio` = VALUES(`bio`);

    INSERT INTO `users` (`username`, `password_hash`, `email`, `role`, `display_name`, `avatar_url`, `bio`, `created_at`, `updated_at`)
    VALUES ('trang_bakes', '$2a$10$LtmKbbRZQ4jcICxN4Fc4Oun3DJlPF0V4Ol1L1ckIuri7CpUD/5Nvi', 'minhtrang.bakes@gmail.com', 'USER', 'Phạm Minh Trang', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893767/smartrecipe/avatars/r3ghyqfqllritgtrpt2y.jpg', 'Thợ làm bánh & người pha chế tại gia. Yêu màu hồng và những món bánh ngọt ngào.', NOW(), NOW())
    ON DUPLICATE KEY UPDATE `password_hash` = VALUES(`password_hash`), `display_name` = VALUES(`display_name`), `avatar_url` = VALUES(`avatar_url`), `bio` = VALUES(`bio`);

    -- ==========================================
    -- 2. THÊM 22 CÔNG THỨC MÓN ĂN & NGUYÊN LIỆU, BƯỚC NẤU, TAGS
    -- ==========================================
    -- ------------------------------------------
    -- Tác giả: haidang_fit
    -- ------------------------------------------

    -- Món #1: Ức gà áp chảo sốt bơ tỏi chanh
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1), 'Ức gà áp chảo sốt bơ tỏi chanh', 2, 'PUBLIC', 'Món ăn kinh điển của dân gym, ức gà mềm mọng nước, thơm lừng vị bơ tỏi và chua nhẹ của chanh.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893768/smartrecipe/recipes/ioyhjaiyzckk1szrtudv.jpg', 15, 15, 'EASY', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Ức gà áp chảo sốt bơ tỏi chanh' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #1
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 131, 400.00, 'g'),
    (@recipe_id, 229, 20.00, 'g'),
    (@recipe_id, 72, 15.00, 'g'),
    (@recipe_id, 268, 15.00, 'ml'),
    (@recipe_id, 189, 3.00, 'g'),
    (@recipe_id, 179, 3.00, 'g');

    -- Các bước nấu món #1
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Sơ chế & Ướp thịt', 'Ức gà rửa sạch, thấm khô, khứa nhẹ vài đường xéo trên bề mặt. Ướp với muối và tiêu đen xay trong 10 phút.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893812/smartrecipe/recipes/steps/a9rh78a5r5bammygejuk.jpg'),
    (@recipe_id, 2, 'Áp chảo ức gà', 'Làm nóng chảo với chút dầu ăn, cho ức gà vào áp chảo ở lửa vừa mỗi mặt 4-5 phút đến khi vàng đều.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893814/smartrecipe/recipes/steps/zeczukgrvzcds8b0llln.jpg'),
    (@recipe_id, 3, 'Làm sốt bơ tỏi chanh', 'Hạ nhỏ lửa, cho bơ và tỏi băm vào chảo đảo thơm. Rưới nước cốt chanh lên và dùng thìa múc bơ rưới liên tục lên bề mặt gà.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893815/smartrecipe/recipes/steps/p2gb1hmqsbfrmzhfi6hr.jpg'),
    (@recipe_id, 4, 'Trình bày & Thưởng thức', 'Lấy gà ra thớt để nghỉ 3 phút rồi cắt lát vừa ăn, xếp ra đĩa rưới phần sốt bơ tỏi còn lại lên trên.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893816/smartrecipe/recipes/steps/ahpkaha17x3edi4lbynw.jpg');

    -- Tags món #1
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 2),
    (@recipe_id, 3);

    -- Món #2: Salad ức gà xé sốt sữa chua mè rang
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1), 'Salad ức gà xé sốt sữa chua mè rang', 2, 'PUBLIC', 'Bữa tối thanh nhẹ với ức gà xé sợi trộn rau củ giòn ngọt và sốt sữa chua béo thơm tốt cho tiêu hóa.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893769/smartrecipe/recipes/juylbrwhgm1m1ahzjsha.jpg', 15, 10, 'EASY', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Salad ức gà xé sốt sữa chua mè rang' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #2
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 131, 300.00, 'g'),
    (@recipe_id, 241, 100.00, 'g'),
    (@recipe_id, 297, 15.00, 'g'),
    (@recipe_id, 38, 150.00, 'g'),
    (@recipe_id, 20, 100.00, 'g'),
    (@recipe_id, 19, 100.00, 'g');

    -- Các bước nấu món #2
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Luộc và xé thịt gà', 'Luộc chín ức gà với nhánh gừng nhỏ, vớt ra ngâm nước đá lạnh rồi dùng tay xé sợi vừa ăn.', NULL),
    (@recipe_id, 2, 'Sơ chế rau củ & Pha sốt', 'Dưa leo, cà chua và bắp cải tím rửa sạch, thái mỏng. Pha sữa chua không đường với mè rang giã dập, chút muối và tiêu.', NULL),
    (@recipe_id, 3, 'Trộn salad hoàn thiện', 'Cho rau củ và thịt gà vào âu lớn, rưới sốt sữa chua mè rang vào trộn nhẹ tay rồi thưởng thức.', NULL);

    -- Tags món #2
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 2),
    (@recipe_id, 3);

    -- Món #3: Thịt bò áp chảo măng tây sốt tiêu
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1), 'Thịt bò áp chảo măng tây sốt tiêu', 2, 'PUBLIC', 'Bò thăn mềm ngọt kết hợp măng tây giòn ngọt, giàu sắt và protein cho ngày tập nặng.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893771/smartrecipe/recipes/ad2sskdwqqpt2k9ik09w.jpg', 10, 10, 'MEDIUM', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Thịt bò áp chảo măng tây sốt tiêu' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #3
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 107, 350.00, 'g'),
    (@recipe_id, 54, 200.00, 'g'),
    (@recipe_id, 72, 10.00, 'g'),
    (@recipe_id, 289, 15.00, 'g'),
    (@recipe_id, 189, 5.00, 'g'),
    (@recipe_id, 179, 3.00, 'g');

    -- Các bước nấu món #3
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Sơ chế thịt bò và măng tây', 'Thịt bò thấm khô, ướp tiêu đen và muối trong 10 phút. Măng tây rửa sạch bẻ bỏ phần gốc già.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893818/smartrecipe/recipes/steps/xb0vksylv2vogmqndn91.jpg'),
    (@recipe_id, 2, 'Áp chảo thịt bò thăn', 'Làm nóng chảo với dầu ăn, áp chảo thịt bò ở lửa lớn 2-3 phút mỗi mặt tuỳ độ chín vừa ý rồi lấy ra để nghỉ.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893819/smartrecipe/recipes/steps/bk6uhglckebknlhzw9ow.jpg'),
    (@recipe_id, 3, 'Xào măng tây và hoàn thiện', 'Dùng tiếp chảo đó, phi tỏi thơm rồi cho măng tây vào xào nhanh tay trong 3 phút, xếp ra đĩa cùng thịt bò.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893820/smartrecipe/recipes/steps/uw8pxz2hrgqsfruan9vi.jpg');

    -- Tags món #3
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 2),
    (@recipe_id, 3);

    -- Món #4: Yến mạch ngâm qua đêm trái cây tươi (Overnight Oats)
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1), 'Yến mạch ngâm qua đêm trái cây tươi (Overnight Oats)', 1, 'PUBLIC', 'Bữa sáng chuẩn bị từ tối hôm trước, đầy đủ chất xơ, vitamin và năng lượng khởi đầu ngày mới.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893772/smartrecipe/recipes/has9zqtnfyockfknbbuo.jpg', 10, 0, 'EASY', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Yến mạch ngâm qua đêm trái cây tươi (Overnight Oats)' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #4
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 243, 200.00, 'ml'),
    (@recipe_id, 240, 100.00, 'g'),
    (@recipe_id, 253, 100.00, 'g'),
    (@recipe_id, 291, 20.00, 'g'),
    (@recipe_id, 181, 15.00, 'ml');

    -- Các bước nấu món #4
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Trộn nền yến mạch', 'Cho yến mạch, sữa tươi nguyên kem, sữa chua Hy Lạp và mật ong vào hũ thuỷ tinh khuấy đều.', NULL),
    (@recipe_id, 2, 'Ngâm lạnh qua đêm', 'Đậy kín nắp hũ, đặt vào ngăn mát tủ lạnh ít nhất 6 tiếng hoặc qua đêm để yến mạch nở mềm béo.', NULL),
    (@recipe_id, 3, 'Trang trí và thưởng thức', 'Sáng hôm sau lấy ra, cắt chuối thành lát xếp lên trên cùng hạnh nhân giã dập rồi dùng ngay.', NULL);

    -- Tags món #4
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 6),
    (@recipe_id, 2),
    (@recipe_id, 3);

    -- Món #5: Sinh tố bơ chuối giàu năng lượng (Pre-workout)
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'haidang_fit' LIMIT 1), 'Sinh tố bơ chuối giàu năng lượng (Pre-workout)', 1, 'PUBLIC', 'Thức uống nạp năng lượng lý tưởng trước buổi tập gym với chất béo tốt từ bơ và carbs hấp thu nhanh từ chuối.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893773/smartrecipe/recipes/uvil9wmmdextqawibp0l.jpg', 5, 0, 'EASY', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Sinh tố bơ chuối giàu năng lượng (Pre-workout)' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #5
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 272, 150.00, 'g'),
    (@recipe_id, 253, 100.00, 'g'),
    (@recipe_id, 243, 200.00, 'ml'),
    (@recipe_id, 181, 15.00, 'ml'),
    (@recipe_id, 291, 15.00, 'g');

    -- Các bước nấu món #5
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Chuẩn bị nguyên liệu', 'Bơ bổ đôi bỏ hạt, dùng thìa nạo lấy phần thịt sáp. Chuối lột vỏ, bẻ khúc nhỏ.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893821/smartrecipe/recipes/steps/h8ikvhuihpmibqkoliyd.jpg'),
    (@recipe_id, 2, 'Cho vào cối xay', 'Cho bơ, chuối, sữa tươi và mật ong cùng vài viên đá lạnh vào cối máy xay sinh tố.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893823/smartrecipe/recipes/steps/xrt805yyeggk4sf9xwre.jpg'),
    (@recipe_id, 3, 'Xay nhuyễn mịn', 'Bật máy xay ở tốc độ cao trong 60-90 giây cho đến khi hỗn hợp sánh mịn và đồng nhất.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893824/smartrecipe/recipes/steps/bxn6q2jjc1psxksrrlbj.jpg'),
    (@recipe_id, 4, 'Rót ra ly thưởng thức', 'Rót sinh tố ra ly, rắc vài lát hạnh nhân lên bề mặt để tăng độ bùi béo rồi dùng ngay.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893825/smartrecipe/recipes/steps/ium9wrr4fwflq5auliqf.jpg');

    -- Tags món #5
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 12),
    (@recipe_id, 6),
    (@recipe_id, 3);

    -- ------------------------------------------
    -- Tác giả: giabach_chef
    -- ------------------------------------------

    -- Món #6: Bạch tuộc nướng sa tế cay giòn
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'giabach_chef' LIMIT 1), 'Bạch tuộc nướng sa tế cay giòn', 3, 'PUBLIC', 'Bạch tuộc sần sật thấm đẫm sốt sa tế thơm lừng nồng nàn, món nhậu bén mồi số 1 cuối tuần.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893774/smartrecipe/recipes/eswax66p38ahrs6ine33.jpg', 20, 15, 'MEDIUM', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Bạch tuộc nướng sa tế cay giòn' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #6
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 133, 500.00, 'g'),
    (@recipe_id, 71, 30.00, 'g'),
    (@recipe_id, 72, 15.00, 'g'),
    (@recipe_id, 85, 10.00, 'g'),
    (@recipe_id, 171, 20.00, 'g'),
    (@recipe_id, 185, 15.00, 'ml'),
    (@recipe_id, 193, 10.00, 'g');

    -- Các bước nấu món #6
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Sơ chế bạch tuộc', 'Bạch tuộc làm sạch nội tạng, bóp với muối và gừng khử tanh, rửa sạch để thật ráo nước.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893827/smartrecipe/recipes/steps/zcxe5t94kvds0jq7olsq.jpg'),
    (@recipe_id, 2, 'Ướp sốt sa tế', 'Băm nhỏ sả, tỏi, ớt. Trộn đều với dầu hào, nước mắm, đường rồi xoa đều lên bạch tuộc ướp 20 phút.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893828/smartrecipe/recipes/steps/ljcmxjngre2rsqallek7.jpg'),
    (@recipe_id, 3, 'Nướng chín vàng giòn', 'Nướng trên bếp than hoa hoặc nồi chiên không dầu ở 190°C trong 12-15 phút đến khi thơm lừng và săn giòn.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893829/smartrecipe/recipes/steps/u5zaktwquklp1zrkp4qu.jpg');

    -- Tags món #6
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 7),
    (@recipe_id, 11);

    -- Món #7: Sườn heo nướng tảng sốt BBQ mật ong
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'giabach_chef' LIMIT 1), 'Sườn heo nướng tảng sốt BBQ mật ong', 4, 'PUBLIC', 'Từng dẻ sườn mềm tan róc xương ngập trong nước sốt BBQ bóng bẩy, thơm nức mùi mật ong và gia vị nướng.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893776/smartrecipe/recipes/mlnwfhx2qvwnqog0wfyb.jpg', 30, 45, 'HARD', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Sườn heo nướng tảng sốt BBQ mật ong' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #7
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 104, 800.00, 'g'),
    (@recipe_id, 181, 40.00, 'ml'),
    (@recipe_id, 72, 20.00, 'g'),
    (@recipe_id, 186, 30.00, 'ml'),
    (@recipe_id, 171, 30.00, 'g'),
    (@recipe_id, 196, 10.00, 'g'),
    (@recipe_id, 189, 5.00, 'g');

    -- Các bước nấu món #7
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Sơ chế & Ướp sườn tảng', 'Sườn rửa sạch thấm khô. Pha mật ong, tỏi băm, nước tương, dầu hào và ớt bột paprika xoa đều khắp mặt sườn, ướp 1-2 tiếng.', NULL),
    (@recipe_id, 2, 'Nướng chậm bọc giấy bạc', 'Bọc kín sườn trong 2 lớp giấy bạc, nướng ở 160°C trong 45 phút cho thịt chín mềm từ bên trong.', NULL),
    (@recipe_id, 3, 'Quét sốt tạo caramen', 'Mở giấy bạc, quét thêm một lớp mật ong bóng lên mặt sườn, nướng tiếp ở 200°C trong 10 phút đến khi xém cạnh thơm lừng.', NULL);

    -- Tags món #7
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 11),
    (@recipe_id, 7);

    -- Món #8: Cánh gà chiên nước mắm tỏi ớt
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'giabach_chef' LIMIT 1), 'Cánh gà chiên nước mắm tỏi ớt', 3, 'PUBLIC', 'Lớp da gà giòn rụm áo đều lớp sốt nước mắm keo ngọt mặn cay tê đầu lưỡi, thơm nức mũi.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893777/smartrecipe/recipes/qkct4mzcphjj1j3pjnw3.jpg', 15, 20, 'EASY', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Cánh gà chiên nước mắm tỏi ớt' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #8
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 90, 600.00, 'g'),
    (@recipe_id, 185, 40.00, 'ml'),
    (@recipe_id, 193, 35.00, 'g'),
    (@recipe_id, 72, 25.00, 'g'),
    (@recipe_id, 85, 10.00, 'g'),
    (@recipe_id, 289, 200.00, 'g');

    -- Các bước nấu món #8
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Sơ chế cánh gà', 'Cánh gà rửa nước muối loãng, thấm thật khô. Có thể rắc một lớp mỏng bột bắp lên da gà để khi chiên thêm giòn.', NULL),
    (@recipe_id, 2, 'Chiên cánh gà vàng ruộm', 'Đun nóng dầu ăn, cho cánh gà vào chiên ở lửa vừa đến khi chín vàng giòn 2 mặt thì vớt ra để ráo dầu.', NULL),
    (@recipe_id, 3, 'Đảo sốt nước mắm tỏi ớt', 'Phi thơm tỏi ớt băm, cho nước mắm và đường vào đun sệt lại, trút cánh gà vào đảo nhanh tay cho ngấm sốt rồi tắt bếp.', NULL);

    -- Tags món #8
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 7),
    (@recipe_id, 10),
    (@recipe_id, 3);

    -- Món #9: Tôm sốt bơ tỏi ăn kèm bánh mì
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'giabach_chef' LIMIT 1), 'Tôm sốt bơ tỏi ăn kèm bánh mì', 2, 'PUBLIC', 'Món ngon mang phong cách bistro kiểu Âu, sốt bơ tỏi sánh ngậy chấm bánh mì giòn rụm khiến ai cũng mê.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893778/smartrecipe/recipes/ma8fqv6uqdigbkevzfxs.jpg', 10, 10, 'EASY', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Tôm sốt bơ tỏi ăn kèm bánh mì' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #9
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 157, 400.00, 'g'),
    (@recipe_id, 229, 40.00, 'g'),
    (@recipe_id, 72, 25.00, 'g'),
    (@recipe_id, 57, 10.00, 'g'),
    (@recipe_id, 189, 3.00, 'g'),
    (@recipe_id, 268, 10.00, 'ml');

    -- Các bước nấu món #9
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Sơ chế tôm tươi', 'Tôm bóc vỏ chừa đuôi, rạch lưng rút chỉ đen, thấm khô để khi áp chảo không bị bắn dầu.', NULL),
    (@recipe_id, 2, 'Xào bơ tỏi thơm nức', 'Đun chảy bơ mặn trong chảo, cho tỏi băm vào phi ở lửa nhỏ cho tỏi chuyển sang màu vàng nhạt thơm lừng.', NULL),
    (@recipe_id, 3, 'Áp chảo tôm và hoàn thiện', 'Cho tôm vào xào nhanh 3-4 phút đến khi tôm uốn cong đỏ hồng, vắt nhẹ chút chanh, rắc ngò rí và tiêu xay rồi tắt bếp.', NULL);

    -- Tags món #9
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 3),
    (@recipe_id, 7);

    -- ------------------------------------------
    -- Tác giả: lananh_healthy
    -- ------------------------------------------

    -- Món #10: Đậu hũ sốt cà chua nấm đông cô
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'lananh_healthy' LIMIT 1), 'Đậu hũ sốt cà chua nấm đông cô', 3, 'PUBLIC', 'Đậu hũ mềm béo kết hợp nấm đông cô thơm ngọt trong nước sốt cà chua đỏ mọng đậm đà thuần chay.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893780/smartrecipe/recipes/r5nrzup2hdpyz46qhn7q.jpg', 15, 15, 'EASY', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Đậu hũ sốt cà chua nấm đông cô' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #10
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 217, 400.00, 'g'),
    (@recipe_id, 20, 250.00, 'g'),
    (@recipe_id, 66, 100.00, 'g'),
    (@recipe_id, 42, 20.00, 'g'),
    (@recipe_id, 186, 20.00, 'ml'),
    (@recipe_id, 179, 3.00, 'g'),
    (@recipe_id, 193, 10.00, 'g');

    -- Các bước nấu món #10
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Sơ chế nguyên liệu', 'Đậu hũ cắt miếng vuông vừa ăn. Nấm đông cô ngâm mềm tỉa hoa. Cà chua băm nhỏ.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893830/smartrecipe/recipes/steps/waqoist2caeyd1xvueaw.jpg'),
    (@recipe_id, 2, 'Làm sốt cà chua nấm', 'Phi thơm đầu hành, cho cà chua vào xào nhuyễn thành sốt, thêm nước tương và nấm đông cô vào đun sôi.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893832/smartrecipe/recipes/steps/fge09r25r1f4say1zt0o.jpg'),
    (@recipe_id, 3, 'Rim đậu hũ ngấm vị', 'Xếp đậu hũ vào chảo sốt, hạ nhỏ lửa rim 10 phút cho đậu ngấm sốt đỏ au rồi rắc hành lá lên trên.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893833/smartrecipe/recipes/steps/x1sjgbokqdwb6dtja9yo.jpg');

    -- Tags món #10
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 1),
    (@recipe_id, 3);

    -- Món #11: Canh nấm hạt sen táo đỏ thanh lọc
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'lananh_healthy' LIMIT 1), 'Canh nấm hạt sen táo đỏ thanh lọc', 4, 'PUBLIC', 'Món canh chay ngọt thanh từ hạt sen bùi bùi và các loại nấm tươi, giúp an thần và bồi bổ sức khỏe.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893782/smartrecipe/recipes/ecbe4vtnlefjjapzufbe.jpg', 15, 30, 'EASY', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Canh nấm hạt sen táo đỏ thanh lọc' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #11
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 299, 150.00, 'g'),
    (@recipe_id, 64, 100.00, 'g'),
    (@recipe_id, 66, 100.00, 'g'),
    (@recipe_id, 22, 100.00, 'g'),
    (@recipe_id, 179, 5.00, 'g'),
    (@recipe_id, 189, 2.00, 'g');

    -- Các bước nấu món #11
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Sơ chế hạt sen và nấm', 'Hạt sen bỏ tâm đắng ngâm nước ấm. Nấm mỡ và nấm đông cô cắt chân rửa sạch, cà rốt tỉa hoa thái lát.', NULL),
    (@recipe_id, 2, 'Hầm hạt sen chín mềm', 'Đun sôi 1 lít nước, cho hạt sen vào hầm nhỏ lửa trong 20 phút cho hạt sen chín bở bùi ngọt.', NULL),
    (@recipe_id, 3, 'Thêm nấm và nêm nếm', 'Cho nấm và cà rốt vào nấu thêm 10 phút, nêm chút muối hạt và tiêu cho thanh đạm rồi múc ra tô.', NULL);

    -- Tags món #11
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 1),
    (@recipe_id, 5);

    -- Món #12: Bò thăn áp chảo sốt tiêu đen măng tây
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'lananh_healthy' LIMIT 1), 'Bò thăn áp chảo sốt tiêu đen măng tây', 2, 'PUBLIC', 'Thịt bò thăn thượng hạng sốt tiêu đen cay nồng, cung cấp protein chất lượng cao cho chế độ ăn lành mạnh.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893898/smartrecipe/recipes/vpam9uew5as0vha9k69t.jpg', 15, 15, 'MEDIUM', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Bò thăn áp chảo sốt tiêu đen măng tây' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #12
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 107, 400.00, 'g'),
    (@recipe_id, 189, 10.00, 'g'),
    (@recipe_id, 171, 20.00, 'g'),
    (@recipe_id, 186, 15.00, 'ml'),
    (@recipe_id, 72, 10.00, 'g'),
    (@recipe_id, 289, 15.00, 'g');

    -- Các bước nấu món #12
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Ướp thịt bò thăn', 'Thịt bò cắt tảng dày 2.5cm, ướp với chút muối, dầu hào và tỏi băm trong 15 phút.', NULL),
    (@recipe_id, 2, 'Pha sốt tiêu đen đậm đà', 'Tiêu đen giã dập vừa phải, hòa cùng nước tương, dầu hào và chút nước lọc thành chén sốt sánh thơm.', NULL),
    (@recipe_id, 3, 'Áp chảo và rưới sốt', 'Áp chảo bò chín tái mỗi mặt 2.5 phút trên lửa lớn, rưới chén sốt tiêu đen vào đảo đều 1 phút rồi tắt bếp.', NULL);

    -- Tags món #12
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 2),
    (@recipe_id, 3);

    -- Món #13: Salad bơ dưa leo sốt chanh tươi dầu mè
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'lananh_healthy' LIMIT 1), 'Salad bơ dưa leo sốt chanh tươi dầu mè', 2, 'PUBLIC', 'Món salad giòn mát, chua dịu và thơm bùi mùi bơ, giàu chất xơ và chất béo không bão hòa tốt cho tim mạch.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893792/smartrecipe/recipes/jtimyfbzaopsp7o731fo.jpg', 10, 0, 'EASY', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Salad bơ dưa leo sốt chanh tươi dầu mè' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #13
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 272, 200.00, 'g'),
    (@recipe_id, 38, 200.00, 'g'),
    (@recipe_id, 20, 100.00, 'g'),
    (@recipe_id, 268, 20.00, 'ml'),
    (@recipe_id, 297, 10.00, 'g'),
    (@recipe_id, 179, 2.00, 'g');

    -- Các bước nấu món #13
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Sơ chế rau củ quả', 'Bơ bỏ vỏ hạt thái hạt lựu lớn. Dưa leo và cà chua rửa sạch cắt miếng vừa ăn.', NULL),
    (@recipe_id, 2, 'Pha sốt chanh tươi', 'Hòa nước cốt chanh với một chút muối, mật ong hoặc đường cho cân bằng vị chua ngọt dịu.', NULL),
    (@recipe_id, 3, 'Trộn đều salad', 'Cho nguyên liệu vào tô, rưới nước sốt và rắc mè rang lên trên, đảo nhẹ tay và thưởng thức ngay.', NULL);

    -- Tags món #13
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 1),
    (@recipe_id, 2),
    (@recipe_id, 3);

    -- Món #14: Bún gạo xào nấm và rau củ thanh đạm
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'lananh_healthy' LIMIT 1), 'Bún gạo xào nấm và rau củ thanh đạm', 3, 'PUBLIC', 'Sợi bún gạo dai mềm kết hợp nấm tươi và các loại rau xanh giòn rụm, nhẹ bụng mà vẫn tràn đầy năng lượng.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893793/smartrecipe/recipes/blz2rs2i9vfujawtfkju.jpg', 15, 10, 'EASY', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Bún gạo xào nấm và rau củ thanh đạm' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #14
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 197, 300.00, 'g'),
    (@recipe_id, 22, 100.00, 'g'),
    (@recipe_id, 27, 150.00, 'g'),
    (@recipe_id, 66, 100.00, 'g'),
    (@recipe_id, 186, 30.00, 'ml'),
    (@recipe_id, 289, 20.00, 'g');

    -- Các bước nấu món #14
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Chần bún gạo', 'Ngâm bún gạo trong nước ấm rồi chần qua nước sôi 2 phút cho sợi bún dai mềm, xả nước lạnh để ráo.', NULL),
    (@recipe_id, 2, 'Xào nấm và rau củ', 'Phi thơm tỏi, cho nấm đông cô, cà rốt và cải thìa vào xào nhanh tay ở lửa lớn với nước tương.', NULL),
    (@recipe_id, 3, 'Hoàn thiện món bún xào', 'Cho bún gạo vào chảo rau, nêm nếm lại nước tương cho vừa miệng, đảo đều 2 phút rồi trút ra đĩa.', NULL);

    -- Tags món #14
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 1),
    (@recipe_id, 3);

    -- ------------------------------------------
    -- Tác giả: tranvanba
    -- ------------------------------------------

    -- Món #15: Thịt kho tàu nước dừa trứng cút
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'tranvanba' LIMIT 1), 'Thịt kho tàu nước dừa trứng cút', 5, 'PUBLIC', 'Món ăn linh hồn của mâm cơm Việt với miếng thịt ba rọi mềm rục béo ngậy ngấm nước dừa xiêm ngọt lịm.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893794/smartrecipe/recipes/fsxzhahyf1ggus90v4hw.jpg', 20, 60, 'MEDIUM', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Thịt kho tàu nước dừa trứng cút' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #15
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 114, 600.00, 'g'),
    (@recipe_id, 245, 200.00, 'g'),
    (@recipe_id, 270, 400.00, 'ml'),
    (@recipe_id, 185, 40.00, 'ml'),
    (@recipe_id, 193, 30.00, 'g'),
    (@recipe_id, 46, 20.00, 'g'),
    (@recipe_id, 72, 15.00, 'g');

    -- Các bước nấu món #15
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Sơ chế thịt & Trứng', 'Thịt ba rọi cắt miếng vuông 3-4cm, ướp hành tỏi băm, nước mắm ngon và đường 30 phút. Trứng cút luộc bóc vỏ.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893834/smartrecipe/recipes/steps/go04xk6thi1ixclt5ami.jpg'),
    (@recipe_id, 2, 'Thắng nước màu & Đổ nước dừa', 'Thắng đường thành màu cánh gián, cho thịt vào đảo săn đều rồi đổ ngập nước dừa tươi vào nồi đun sôi bùng.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893835/smartrecipe/recipes/steps/anusaaoqg3ps8zc4oxgc.jpg'),
    (@recipe_id, 3, 'Kho liu riu ngấm vị', 'Hạ lửa nhỏ kho trong 45 phút, thả trứng cút vào kho thêm 15 phút đến khi nước kho sánh vàng óng và thịt mềm rục.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893837/smartrecipe/recipes/steps/v2mzkbwdysacw6rtqpfi.jpg');

    -- Tags món #15
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 4);

    -- Món #16: Cá kho tộ đậm đà hương vị miền Tây
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'tranvanba' LIMIT 1), 'Cá kho tộ đậm đà hương vị miền Tây', 4, 'PUBLIC', 'Từng khứa cá thấm đẫm vị nước mắm ngon, ngọt thơm của đường thốt nốt và cay nồng tiêu sọ trong nồi đất.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893796/smartrecipe/recipes/omr5zuf85ig55uutohfr.jpg', 15, 35, 'MEDIUM', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Cá kho tộ đậm đà hương vị miền Tây' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #16
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 146, 600.00, 'g'),
    (@recipe_id, 185, 50.00, 'ml'),
    (@recipe_id, 193, 30.00, 'g'),
    (@recipe_id, 46, 25.00, 'g'),
    (@recipe_id, 189, 8.00, 'g'),
    (@recipe_id, 85, 10.00, 'g'),
    (@recipe_id, 114, 100.00, 'g');

    -- Các bước nấu món #16
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Sơ chế & Ướp cá', 'Cá rửa sạch cắt khứa dày, ướp nước mắm cốt, đường, hành tím băm và nhiều tiêu đen trong 20 phút.', NULL),
    (@recipe_id, 2, 'Xếp tộ và kho lửa lớn', 'Thịt ba rọi thái nhỏ xào ra mỡ, xếp cá vào tộ đất, rưới nước ướp cá lên và đun lửa lớn cho sôi lăn tăn 5 phút.', NULL),
    (@recipe_id, 3, 'Kho cạn sệt', 'Hạ lửa riu riu kho trong 25 phút cho nước kho keo lại bám đều quanh khứa cá, thêm ớt lát và rắc tiêu thơm.', NULL);

    -- Tags món #16
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 4);

    -- Món #17: Canh chua cá bông lau thơm cà
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'tranvanba' LIMIT 1), 'Canh chua cá bông lau thơm cà', 4, 'PUBLIC', 'Nước canh chua thanh dịu ngọt từ me chín, thơm và bạc hà giòn ngọt kết hợp miếng cá béo ngậy.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893797/smartrecipe/recipes/kgtri3gxgidbvwxczwn9.jpg', 20, 20, 'EASY', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Canh chua cá bông lau thơm cà' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #17
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 136, 500.00, 'g'),
    (@recipe_id, 20, 150.00, 'g'),
    (@recipe_id, 258, 150.00, 'g'),
    (@recipe_id, 75, 100.00, 'g'),
    (@recipe_id, 39, 100.00, 'g'),
    (@recipe_id, 185, 30.00, 'ml'),
    (@recipe_id, 262, 30.00, 'g');

    -- Các bước nấu món #17
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Sơ chế cá và rau quả', 'Cá làm sạch cắt khúc. Cà chua bổ múi cau, dứa cắt lát, dọc mùng tước vỏ bóp muối, đậu bắp cắt xéo.', NULL),
    (@recipe_id, 2, 'Nấu nước dùng chua ngọt', 'Dầm me lấy nước chua, đun sôi 1.2 lít nước, thả cá cùng dứa và cà chua vào nấu chín tới trong 10 phút.', NULL),
    (@recipe_id, 3, 'Hoàn thiện nồi canh', 'Cho đậu bắp và dọc mùng vào đun thêm 3 phút, nêm nước mắm và đường cho vị chua ngọt hài hòa rồi rắc rau ngổ ngò gai.', NULL);

    -- Tags món #17
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 5);

    -- Món #18: Canh sườn non nấu bí đao ngọt thanh
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'tranvanba' LIMIT 1), 'Canh sườn non nấu bí đao ngọt thanh', 4, 'PUBLIC', 'Món canh thanh mát giải nhiệt mùa hè, nước dùng ngọt từ xương hầm hòa cùng bí đao mềm mọng.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893798/smartrecipe/recipes/okakrvg3vqlzyt8ihtob.jpg', 15, 30, 'EASY', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Canh sườn non nấu bí đao ngọt thanh' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #18
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 104, 400.00, 'g'),
    (@recipe_id, 14, 500.00, 'g'),
    (@recipe_id, 42, 20.00, 'g'),
    (@recipe_id, 179, 5.00, 'g'),
    (@recipe_id, 185, 15.00, 'ml'),
    (@recipe_id, 189, 2.00, 'g');

    -- Các bước nấu món #18
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Sơ chế sườn và bí', 'Sườn chặt miếng vừa ăn, chần nước sôi rửa sạch bọt. Bí đao gọt vỏ bỏ ruột cắt miếng dày 2cm.', NULL),
    (@recipe_id, 2, 'Hầm sườn lấy nước ngọt', 'Cho sườn vào nồi với 1.2 lít nước đun sôi, hớt bọt rồi hạ lửa vừa hầm trong 20 phút cho sườn mềm.', NULL),
    (@recipe_id, 3, 'Nấu bí đao', 'Thả bí đao vào nồi sườn nấu tiếp 7-8 phút đến khi bí trong mềm, nêm gia vị vừa ăn rồi múc ra tô rắc hành ngò.', NULL);

    -- Tags món #18
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 5);

    -- ------------------------------------------
    -- Tác giả: trang_bakes
    -- ------------------------------------------

    -- Món #19: Bánh chuối nướng cốt dừa thơm lừng
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'trang_bakes' LIMIT 1), 'Bánh chuối nướng cốt dừa thơm lừng', 6, 'PUBLIC', 'Chiếc bánh chuối nướng mềm dẻo, ngọt dịu tự nhiên của chuối sứ quyện vị béo ngậy của nước cốt dừa.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893800/smartrecipe/recipes/pw1msj4k5acrlyaruirg.jpg', 25, 50, 'MEDIUM', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Bánh chuối nướng cốt dừa thơm lừng' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #19
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 253, 500.00, 'g'),
    (@recipe_id, 183, 200.00, 'ml'),
    (@recipe_id, 202, 100.00, 'g'),
    (@recipe_id, 243, 100.00, 'ml'),
    (@recipe_id, 229, 30.00, 'g'),
    (@recipe_id, 193, 50.00, 'g');

    -- Các bước nấu món #19
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Ướp chuối', 'Chuối chín lột vỏ, cắt lát xéo dày 1cm, ướp với đường và chút rượu thơm trong 30 phút.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893838/smartrecipe/recipes/steps/iijwvveyhkz4ino1fn3w.jpg'),
    (@recipe_id, 2, 'Pha bột cốt dừa', 'Trộn đều bột mì, nước cốt dừa, sữa tươi và bơ đun chảy thành hỗn hợp bột mịn sền sệt.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893839/smartrecipe/recipes/steps/cmu8igyjwlww2e3h83ij.jpg'),
    (@recipe_id, 3, 'Đổ khuôn và nướng bánh', 'Xếp các lát chuối vào khuôn bánh, đổ hỗn hợp bột ngập chuối và nướng 175°C trong 50 phút đến khi vàng thơm.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893840/smartrecipe/recipes/steps/brsbx2i7qmw43cm6oac0.jpg');

    -- Tags món #19
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 9),
    (@recipe_id, 8);

    -- Món #20: Bánh quy bơ hạnh nhân giòn tan
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'trang_bakes' LIMIT 1), 'Bánh quy bơ hạnh nhân giòn tan', 6, 'PUBLIC', 'Món bánh quy bơ thơm ngát mùi bơ Pháp, giòn rụm và bùi béo với những lát hạnh nhân mỏng trên mặt.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893801/smartrecipe/recipes/fa9jp068mcbjmskx3wjd.jpg', 20, 15, 'EASY', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Bánh quy bơ hạnh nhân giòn tan' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #20
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 202, 200.00, 'g'),
    (@recipe_id, 229, 120.00, 'g'),
    (@recipe_id, 193, 80.00, 'g'),
    (@recipe_id, 246, 50.00, 'g'),
    (@recipe_id, 291, 50.00, 'g'),
    (@recipe_id, 188, 5.00, 'g');

    -- Các bước nấu món #20
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Đánh bơ đường', 'Bơ nhạt để mềm ở nhiệt độ phòng, dùng phới đánh bông cùng đường rồi cho trứng gà và vani vào đánh quyện.', NULL),
    (@recipe_id, 2, 'Trộn bột & Cán bánh', 'Rây bột mì vào âu bơ trộn thành khối dẻo mịn. Cán mỏng 0.5cm rồi dùng khuôn dập hình tròn.', NULL),
    (@recipe_id, 3, 'Đính hạnh nhân & Nướng bánh', 'Xếp bánh lên khay, đính các lát hạnh nhân lên bề mặt rồi nướng ở 170°C trong 15 phút đến khi viền bánh vàng giòn.', NULL);

    -- Tags món #20
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 9),
    (@recipe_id, 10);

    -- Món #21: Bánh Mousse chanh dây thanh mát
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'trang_bakes' LIMIT 1), 'Bánh Mousse chanh dây thanh mát', 4, 'PUBLIC', 'Lớp mousse mềm mượt tan ngay trong miệng với vị chua thanh sảng khoái của chanh dây tươi.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893899/smartrecipe/recipes/mrlls8unyguyf1wyypx0.jpg', 30, 0, 'MEDIUM', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Bánh Mousse chanh dây thanh mát' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #21
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 252, 150.00, 'g'),
    (@recipe_id, 243, 100.00, 'ml'),
    (@recipe_id, 235, 150.00, 'g'),
    (@recipe_id, 193, 70.00, 'g'),
    (@recipe_id, 229, 30.00, 'g');

    -- Các bước nấu món #21
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Lấy cốt chanh dây', 'Chanh dây bổ đôi nạo ruột, lọc qua rây lấy phần nước cốt vàng óng, đun nhẹ với đường cho tan.', NULL),
    (@recipe_id, 2, 'Trộn kem phô mai mousse', 'Đánh mềm cream cheese với đường, trộn đều nước cốt chanh dây và nhẹ nhàng fold cùng kem tươi đánh bông.', NULL),
    (@recipe_id, 3, 'Đổ khuôn và làm lạnh', 'Đổ hỗn hợp vào ly hoặc khuôn bánh, để ngăn mát tủ lạnh ít nhất 4 tiếng cho mousse đông mịn rồi thưởng thức.', NULL);

    -- Tags món #21
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 8),
    (@recipe_id, 9);

    -- Món #22: Trà đào cam sả thanh nhiệt sảng khoái
    INSERT INTO `recipes` (`author_id`, `title`, `base_servings`, `status`, `description`, `image_url`, `prep_time`, `cook_time`, `difficulty`, `like_count`, `created_at`, `updated_at`)
    VALUES ((SELECT `id` FROM `users` WHERE `username` = 'trang_bakes' LIMIT 1), 'Trà đào cam sả thanh nhiệt sảng khoái', 2, 'PUBLIC', 'Thức uống quốc dân với vị thơm nồng của sả tươi, vị chua ngọt mát lành của cam và đào giòn mọng nước.', 'https://res.cloudinary.com/nipfq9hg/image/upload/v1789893811/smartrecipe/recipes/ftmtnvmitmm9izbtv5wl.jpg', 10, 5, 'EASY', 0, NOW(), NOW());
    SET @recipe_id = (SELECT `id` FROM `recipes` WHERE `title` = 'Trà đào cam sả thanh nhiệt sảng khoái' ORDER BY `id` DESC LIMIT 1);

    -- Nguyên liệu món #22
    INSERT INTO `recipe_ingredients` (`recipe_id`, `ingredient_id`, `amount`, `unit`) VALUES
    (@recipe_id, 280, 150.00, 'g'),
    (@recipe_id, 250, 150.00, 'g'),
    (@recipe_id, 71, 30.00, 'g'),
    (@recipe_id, 193, 40.00, 'g'),
    (@recipe_id, 268, 10.00, 'ml');

    -- Các bước nấu món #22
    INSERT INTO `recipe_steps` (`recipe_id`, `step_number`, `title`, `instruction`, `image_url`) VALUES
    (@recipe_id, 1, 'Nấu nước cốt sả', 'Sả cây rửa sạch đập dập, đun sôi cùng 400ml nước trong 5 phút để chiết xuất tinh dầu thơm ngát.', NULL),
    (@recipe_id, 2, 'Vắt nước cam & Cắt đào', 'Cam mọng nước vắt lấy nước cốt, đào ngâm cắt múi cau vừa ăn.', NULL),
    (@recipe_id, 3, 'Pha chế ly trà đào cam sả', 'Cho nước sả, nước cam, nước đường và chút nước cốt chanh vào ly khuấy đều, thêm đá lạnh và xếp đào lát lên trên.', NULL);

    -- Tags món #22
    INSERT INTO `recipe_tags` (`recipe_id`, `tag_id`) VALUES
    (@recipe_id, 12),
    (@recipe_id, 8),
    (@recipe_id, 3);

    SET FOREIGN_KEY_CHECKS = 1;

    -- Báo cáo kết quả sau khi thêm
    SELECT 'users' AS 'Bảng', COUNT(*) AS 'Tổng số lượng' FROM `users`
    UNION ALL SELECT 'recipes', COUNT(*) FROM `recipes`
    UNION ALL SELECT 'recipe_ingredients', COUNT(*) FROM `recipe_ingredients`
    UNION ALL SELECT 'recipe_steps', COUNT(*) FROM `recipe_steps`
    UNION ALL SELECT 'recipe_tags', COUNT(*) FROM `recipe_tags`;