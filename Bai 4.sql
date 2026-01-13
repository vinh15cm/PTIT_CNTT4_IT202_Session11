USE social_network;

DELIMITER $$

CREATE PROCEDURE CreatePostWithValidation(
    IN p_user_id INT,
    IN p_content TEXT,
    OUT result_message VARCHAR(255)
)
BEGIN
    IF CHAR_LENGTH(p_content) < 5 THEN
        SET result_message = 'Nội dung quá ngắn';
    ELSE
        INSERT INTO posts (user_id, content)
        VALUES (p_user_id, p_content);

        SET result_message = 'Thêm bài viết thành công';
    END IF;
END$$

DELIMITER ;

-- Gọi thủ tục – thử các trường hợp
-- Trường hợp 1: Nội dung quá ngắn
SET @msg = '';

CALL CreatePostWithValidation(1, 'Hi', @msg);

SELECT @msg AS result_message;
-- Trường hợp 2: Nội dung hợp lệ
SET @msg = '';

CALL CreatePostWithValidation(1, 'Đây là bài viết hợp lệ', @msg);

SELECT @msg AS result_message;

-- Kiểm tra kết quả INSERT trong bảng posts
SELECT post_id, user_id, content, created_at
FROM posts
ORDER BY post_id DESC;

-- xóa thủ tục vừa tạo
DROP PROCEDURE IF EXISTS CreatePostWithValidation;

