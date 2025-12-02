-- Tạo bảng USER
CREATE TABLE
	IF NOT EXISTS `user` (
		`user_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
		`full_name` VARCHAR(255),
		`email` VARCHAR(255),
		`password` VARCHAR(255)
	);
-- Tạo bảng food_type 
CREATE TABLE 
	IF NOT EXISTS `food_type` (
		`type_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
		`type_name` VARCHAR(255)
	);
-- Tạo bảng FOOD
CREATE TABLE 
	IF NOT EXISTS `food` (
		`food_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
		`food_name` VARCHAR(255),
		`image` VARCHAR(255),
		`price` FLOAT,
		`desc` VARCHAR(255),
		`type_id` INT,
		FOREIGN KEY (`type_id`) REFERENCES `food_type`(`type_id`)
	);
	

-- Tạo bảng sub_food
CREATE TABLE 
	IF NOT EXISTS `sub_food`(
		`sub_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
		`sub_name` VARCHAR(255),
		`sub_price` FLOAT,
		`food_id` INT,
		FOREIGN KEY (`food_id`) REFERENCES `food`(`food_id`)
	);
-- Tạo bảng ORDER
CREATE TABLE 
	IF NOT EXISTS `order`(
		`user_id` INT,
		`food_id` INT,
		FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`),
		FOREIGN KEY (`food_id`) REFERENCES `food`(`food_id`),
		`amount` INT, 
		`code` VARCHAR(255),
		`arr_sub_id` VARCHAR(255)
	);
--Tạo bảng restaurant 
CREATE TABLE 
	IF NOT EXISTS `restaurant`(
		`res_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
		`res_name` VARCHAR(255),
		`Image` VARCHAR(255),
		`desc` VARCHAR(255)
	);
-- Tạo bảng rate_res 
CREATE TABLE
	IF NOT EXISTS `rate_res`(
		`user_id` INT,
		`res_id` INT,
		FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`),
		FOREIGN KEY (`res_id`) REFERENCES `restaurant`(`res_id`),
		`amount` INT, 
		`date_rate` DATETIME
	);
-- Tạo bảng like_res
CREATE TABLE
	IF NOT EXISTS `like_res`(
		`user_id` INT,
		`res_id` INT,
		FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`),
		FOREIGN KEY (`res_id`) REFERENCES `restaurant`(`res_id`),
		`date_rate` DATETIME
	);

--Tìm 5 người đã like nhà hàng nhiều nhất.
SELECT `like_res`.`user_id`,`full_name`,COUNT(`like_res`.`user_id`) AS 'Số lượng like'
FROM `like_res`
INNER JOIN `user` ON `like_res`.`user_id` = `user`.`user_id`
GROUP BY `user`.`user_id`
ORDER BY `Số lượng like` DESC 
LIMIT 5;

--Tìm 2 nhà hàng có lượt like nhiều nhất.
SELECT `like_res`.`res_id`,`res_name`,COUNT(`like_res`.`res_id`) AS 'Số lượng like'
FROM `like_res`
INNER JOIN `restaurant` ON  `like_res`.`res_id` = `restaurant`.`res_id`
GROUP BY `restaurant`.`res_id`
ORDER BY 'Số lượng like' DESC
LIMIT 2; 
-- Tìm người đã đặt hàng nhiều nhất
SELECT `order`.`user_id`,`full_name`,COUNT(`order`.`user_id`) AS 'Số lượng mua'
FROM `order`
INNER JOIN `user` ON `order`.`user_id`=`user`.`user_id`
GROUP BY `order`.`user_id`
ORDER BY `Số lượng mua` DESC
LIMIT 1;

-- - Tìm người dùng không hoạt động trong hệ thống (không đặt hàng, không like, không đánh giá nhà hàng)
SELECT *
FROM `user`
LEFT JOIN `order` ON `user`.`user_id`=`order`.`user_id`
LEFT JOIN `like_res` ON `user`.`user_id`=`like_res`.`user_id`
LEFT JOIN `rate_res` ON `user`.`user_id`=`rate_res`.`user_id`
WHERE `order`.`user_id` IS NULL AND `like_res`.`user_id` IS NULL AND `rate_res`.`user_id` IS NULL 


/*
------------------------------------------------------------
------------------------ Dữ liệu mẫu -----------------------

--Users
INSERT INTO `user` (`user_id`, `full_name`, `email`, `password`) VALUES
(1, 'Nguyen Van A', 'a@example.com', '123456'),
(2, 'Tran Thi B', 'b@example.com', '123456'),
(3, 'Le Van C', 'c@example.com', '123456'),
(4, 'Pham Thi D', 'd@example.com', '123456'),
(5, 'Hoang Van E', 'e@example.com', '123456'),
(6, 'Do Thi F', 'f@example.com', '123456'),
(7, 'Nguyen Van G', 'g@example.com', '123456');


--food_type
INSERT INTO `food_type` (`type_id`, `type_name`) VALUES
						(1, 'Đồ uống'),
						(2, 'Món chính'),
						(3, 'Tráng miệng');
						
						
--food
INSERT INTO `food` (`food_id`, `food_name`, `image`, `price`, `desc`, `type_id`) VALUES
(1, 'Trà sữa truyền thống', 'milk_tea.jpg', 35000, 'Trà sữa trân châu', 1),
(2, 'Cà phê sữa đá', 'coffee_sua.jpg', 25000, 'Cà phê sữa Việt Nam', 1),
(3, 'Bánh mì thịt', 'banh_mi.jpg', 30000, 'Bánh mì thịt nguội', 2),
(4, 'Cơm gà xối mỡ', 'com_ga.jpg', 45000, 'Cơm gà giòn rụm', 2),
(5, 'Phở bò tái', 'pho_bo.jpg', 50000, 'Phở bò truyền thống', 2),
(6, 'Kem vani', 'kem_vani.jpg', 20000, 'Kem vani 1 viên', 3),
(7, 'Bánh flan', 'banh_flan.jpg', 15000, 'Bánh flan caramel', 3);


--sub_food
INSERT INTO `sub_food` (`sub_id`, `sub_name`, `sub_price`, `food_id`) VALUES
(1, 'Size L', 5000, 1),
(2, 'Thêm trân châu', 7000, 1),
(3, 'Ít đá', 0, 2),
(4, 'Thêm phô mai', 8000, 3),
(5, 'Thêm trứng ốp la', 10000, 4),
(6, 'Thêm gân bò', 15000, 5),
(7, 'Thêm 1 viên kem', 7000, 6);


--restaurant
INSERT INTO `restaurant` (`res_id`, `res_name`, `Image`, `desc`) VALUES
(1, 'Trà sữa QTea', 'qtea.jpg', 'Quán trà sữa cho giới trẻ'),
(2, 'Cafe Góc Phố', 'cafe_gocpho.jpg', 'Quán cafe view đường phố'),
(3, 'Bánh mì 24h', 'banhmi_24h.jpg', 'Bánh mì nhanh, tiện lợi'),
(4, 'Cơm gà Nhà Lá', 'comga_nhala.jpg', 'Cơm gà giòn, giá sinh viên'),
(5, 'Phở Thìn 123', 'pho_thin.jpg', 'Phở bò truyền thống'),
(6, 'Kem Mát Lạnh', 'kem_matlanh.jpg', 'Kem cho ngày nóng'),
(7, 'Dessert Corner', 'dessert_corner.jpg', 'Góc tráng miệng nhỏ xinh');


--order
INSERT INTO `order` (`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`) VALUES
(1, 1, 2, 'OD001', '1,2'),       -- User 1: 2 ly trà sữa, size L + thêm trân châu
(2, 2, 1, 'OD002', '3'),         -- User 2: 1 ly cafe sữa ít đá
(3, 3, 1, 'OD003', '4'),         -- User 3: 1 bánh mì thêm phô mai
(4, 4, 2, 'OD004', '5'),         -- User 4: 2 phần cơm gà thêm trứng
(5, 5, 1, 'OD005', '6'),         -- User 5: 1 tô phở thêm gân bò
(6, 6, 3, 'OD006', '7'),         -- User 6: 3 viên kem, thêm 1 viên
(7, 7, 2, 'OD007', NULL);        -- User 7: 2 bánh flan, không sub


--rate_res
INSERT INTO `rate_res` (`user_id`, `res_id`, `amount`, `date_rate`) VALUES
(1, 1, 5, '2025-11-01 10:00:00'),
(2, 1, 4, '2025-11-02 11:30:00'),
(3, 2, 5, '2025-11-03 09:15:00'),
(4, 3, 3, '2025-11-04 20:00:00'),
(5, 4, 4, '2025-11-05 18:45:00'),
(6, 5, 5, '2025-11-06 12:10:00'),
(7, 6, 4, '2025-11-07 14:20:00');


--like_res
INSERT INTO `like_res` (`user_id`, `res_id`, `date_rate`) VALUES
(1, 1, '2025-11-01 10:05:00'),
(1, 2, '2025-11-01 11:00:00'),
(2, 1, '2025-11-02 11:35:00'),
(2, 3, '2025-11-02 12:00:00'),
(3, 1, '2025-11-03 09:20:00'),
(3, 2, '2025-11-03 09:25:00'),
(3, 4, '2025-11-03 09:30:00');
*/