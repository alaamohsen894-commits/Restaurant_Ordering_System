CREATA DATABASE restaurant_db;
USE restaurant_db;
CREATE TABLE  if not EXISTS category(
    Category_id int PRIMARY key,
    CategoryName VARCHAR(50) not null
);
CREATE table if not EXISTS Orders(
    Order_id int PRIMARY KEY,
    OrderDate DATE not NULL,
    Type VARCHAR(50) not null,
    TableNumber int null ,
    Status VARCHAR(50) not null DEFAULT'pending',
    CHECK ((Type = 'Dine_in' AND TableNumber IS NOT NULL) OR(Type = 'Takeaway' AND TableNumber IS NULL)
    ));
    CREATE TABLE  if not EXISTS MenuItem(
        Item_id int PRIMARY KEY,
        ItemName VARCHAR(50) not null,
        Price DECIMAL (10,2)not null ,
        Availability tinyint(1) not null DEFAULT 1,
        Category_id int not null,
        CHECK(Price >=0),
        CHECK(Availability in (0,1)),
        FOREIGN KEY (Category_id) REFERENCES category(Category_id)
    );
CREATE TABLE  if not EXISTS OrderItem(
    Order_id int not null,
    Item_id int not null,
    Quantity int not null ,
    PriceOrder DECIMAL (10,2) not null,
    CHECK(Quantity>0),
    CHECK(PriceOrder>=0),
    PRIMARY KEY(Order_id,Item_id),
    FOREIGN KEY(Order_id) REFERENCES Orders(Order_id),
    FOREIGN KEY(Item_id) REFERENCES MenuItem(Item_id)
);

