create schema Shop;

--Tao bang Users
create table shop.Users(
                           user_id serial primary key ,
                           username varchar(50) unique not null ,
                           email varchar(100) unique not null ,
                           password varchar(100) not null,
                           role varchar(20) check ( role IN ('Customer','Admin'))
);
-- Tao bang Categories
create table shop.Categories(
                                category_id serial primary key ,
                                category_name varchar(100) unique not null
);

--Tao bang Products
create table shop.products(
                              product_id serial primary key ,
                              product_name varchar(100) not null ,
                              price numeric(10,2) check ( price > 0 ),
                              stock int check ( stock > 0 ),
                              category_id int references shop.Categories(category_id)
);
create table shop.Oders(
    oder_id serial primary key ,
    oder_date date not null ,
    status varchar(20) check ( status IN ('Pending','Shipped','Deliveried','Cancelled')),
    user_id int references shop.Users(user_id)
);


create table shop.OderDetails(
    oder_detail_id serial primary key ,
    oder_id int references shop.Oders(oder_id),
    product_id int references shop.products(product_id),
    quantity int check ( quantity > 0 ),
    price_each numeric (10,2) check ( price_each > 0 )
);
create table shop.Payments(
    payment_id serial primary key ,
    order_id int references shop.Oders(oder_id),
    amount numeric(10,2) check ( amount >=0 ),
    payment_date date not null ,
    method varchar(30) check ( method IN ('Credit Card','Momo','Bank Transfer','Cash'))
)