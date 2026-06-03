create table products(
                          id serial primary key,

                          name varchar(100) not null ,
    price numeric not null ,
                          discount_percent int not null

);
insert into products (name, price, discount_percent)
values
    ('Laptop Dell Inspiron', 15000000, 10),
    ('Chuột Logitech M331', 350000, 5),
    ('Bàn phím cơ Keychron K2', 2200000, 15),
    ('Màn hình LG 24MP400', 3200000, 20),
    ('Tai nghe Sony WH-CH520', 1200000, 10),
    ('Ổ cứng SSD Samsung 1TB', 1800000, 12),
    ('USB Kingston 64GB', 250000, 8),
    ('Webcam Logitech C920', 1700000, 18),
    ('Máy in HP LaserJet M111w', 2900000, 25),
    ('Router TP-Link Archer C6', 950000, 7),
    ('Loa Bluetooth JBL Go 3', 890000, 10),
    ('Ghế gaming E-Dra', 4500000, 30),
    ('CPU Intel Core i5-13400F', 5200000, 15),
    ('RAM Corsair 16GB DDR4', 1600000, 10),
    ('Card đồ họa RTX 4060', 9800000, 5);
insert into products (name, price, discount_percent)
values
    ('Laptop ASUS Vivobook', 18000000, 55),
    ('Chuột Razer DeathAdder', 850000, 60),
    ('Bàn phím Logitech G Pro', 3200000, 75),
    ('Màn hình Samsung Odyssey G5', 7200000, 65),
    ('Tai nghe HyperX Cloud II', 2100000, 80),
    ('SSD Kingston NV2 1TB', 1900000, 52),
    ('Webcam Razer Kiyo', 2500000, 70),
    ('Router Asus RT-AX55', 2800000, 90),
    ('RAM G.Skill 32GB DDR5', 4500000, 58),
    ('Card đồ họa RTX 4070', 18500000, 85);
-- Viết Procedure calculate_discount(p_id INT, OUT p_final_price NUMERIC) để:
-- Lấy price và discount_percent của sản phẩm
-- Tính giá sau giảm:
--  p_final_price = price - (price * discount_percent / 100)
-- Nếu phần trăm giảm giá > 50, thì giới hạn chỉ còn 50%
create or replace  Procedure calculate_discount(p_id INT, OUT p_final_price NUMERIC)
language plpgsql
as
    $$
    declare
        v_percent int;
    begin
        update products
        set discount_percent = 50
        where id=p_id and discount_percent > 50;
        select discount_percent into v_percent from products where id=p_id;

        select price-(price * v_percent / 100) into p_final_price from products
        where id=p_id;
        update products
        set price = p_final_price
        where id = p_id;
        raise notice 'Giá cuối cùng của sản phẩm sau khi giảm giá là: %',p_final_price;
    exception
    when others then
        raise notice 'Lỗi sảy ra: %',SQLERRM;
        rollback ;
    end;
    $$;
call calculate_discount(19,null);
select *from products where id =19;
