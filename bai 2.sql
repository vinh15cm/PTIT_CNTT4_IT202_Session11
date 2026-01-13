USE social_network;
-- 2) Tính tổng like của bài viết
DELIMITER $$
CREATE PROCEDURE CalculatePostLikes(
    IN p_post_id INT,
    OUT total_likes INT
)
BEGIN
    SELECT COUNT(*)
    INTO total_likes
    FROM likes
    WHERE post_id = p_post_id;
END$$

DELIMITER ;
-- Thực hiện gọi stored procedure CalculatePostLikes 
SET @total_likes = 0;
CALL CalculatePostLikes(1, @total_likes);
SELECT @total_likes AS total_likes;
--  Xóa thủ tục vừa mới tạo trên
DROP PROCEDURE IF EXISTS CalculatePostLikes;
