-- 1.Phân tích
	-- các cột  - kiểu dữ liệu - ràng buộc  cần thiết
    -- orderID - int - primary key
    -- orderDate - date - default
    -- total - decimal(15,0) - not null
    -- customerID - int - foreign key
-- 2.
create table customers (
	customerID int primary key,
    fullName varchar(100) not null
);
create table orders(
	orderID int primary key,
    orderDate date default(current_date),
    total decimal(15,0) not null,
    customerID int,
    foreign key (customerID) references customers(customerID)
);