-- Ví dụ: call AddInventory(10, -500);
-- Khi nhập -500 câu lệnh sẽ trở thành 'stock_quantity = stock_quantity - 500'
-- => hệ thống tự động trừ kho làm sai lệch dữ liệu tồn kho

delimiter //

create procedure addinventory(
    in p_item_id int,
    in p_quantity int
)
begin
    update inventory
    set stock_quantity = stock_quantity + p_quantity
    where item_id = p_item_id and p_quantity > 0;
end //

delimiter ;