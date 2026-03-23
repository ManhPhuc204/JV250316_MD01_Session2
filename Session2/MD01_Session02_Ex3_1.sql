create schema sales

create table sales.Customers(
    customer_id serial primary key ,
    first_name varchar(50) not null ,
    last_name varchar(50) not null ,
    email varchar(255) unique not null ,
    phone varchar(15)
);
create table sales.Products(
    product_id serial primary key ,
    product_name varchar(100) not null ,
    price numeric(10,2) not null ,
    stock_quantity int not null
);
create table sales.Oders(
    order_id serial primary key ,
    customer_id int references sales.Customers(customer_id),
    order_date date not null
);
create table sales.OderItems(
    order_item_id serial primary key ,
    oder_id int references sales.Oders(order_id),
    product_id int references sales.Products(product_id),
    quantity int check ( quantity > 1 )
);