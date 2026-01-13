USE social_network;

DELIMITER $$

CREATE PROCEDURE CalculateBonusPoints(
    IN p_user_id INT,
    INOUT p_bonus_points INT
)
BEGIN
    DECLARE v_post_count INT DEFAULT 0;

    -- Đếm số bài viết của user
    SELECT COUNT(*)
    INTO v_post_count
    FROM posts
    WHERE user_id = p_user_id;

    -- Cộng điểm theo điều kiện
    IF v_post_count >= 20 THEN
        SET p_bonus_points = p_bonus_points + 100;
    ELSEIF v_post_count >= 10 THEN
        SET p_bonus_points = p_bonus_points + 50;
    ELSE
        SET p_bonus_points = p_bonus_points + 0;
    END IF;
END$$

DELIMITER ;

SET @bonus = 100;

CALL CalculateBonusPoints(1, @bonus);

SELECT @bonus AS p_bonus_points_after;

DROP PROCEDURE IF EXISTS CalculateBonusPoints;
