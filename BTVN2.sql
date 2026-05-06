DROP PROCEDURE AddInventory;
DELIMITER //
CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity phải > 0';
    END IF;
    UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;
END //
DELIMITER ;

/*
Lệnh UPDATE gây mất hàng vì khong xử lý đồng thời, dẫn điến hiện tượng lostUpdate khi nhiều
giao dịch cùng cập nhật một bản ghi mà không có cơ chế khóa
*/