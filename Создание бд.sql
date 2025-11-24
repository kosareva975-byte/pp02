-- роли
create table Roles (
    id int primary key identity,
    name nvarchar(50)  
);

-- статус
create table OrderStatuses (
    id int primary key identity,
    name nvarchar(30)  
);

-- клиенты
create table Clients (
    id int primary key,
    full_name nvarchar(150)  ,
    passport_data nvarchar(100)  ,
    birth_date date  ,
    address nvarchar(300)  ,
    email nvarchar(100)  ,
    password nvarchar(255)  
);

-- услуги
create table Services (
    id int primary key,
    name nvarchar(200)  ,
    service_code nvarchar(50)  ,
    rental_price_per_hour decimal(10,2)  
);

-- сотрудники
create table Employees (
    id int primary key,
    position_id int foreign key references Roles(id),
    full_name nvarchar(150)  ,
    login nvarchar(100)  ,
    password nvarchar(255)  ,
    last_login datetime,
    login_type nvarchar(20)
);

-- Table заказы
create table Orders (
    id int primary key identity,
    creation_date date  ,
    order_time time  ,
    client_id int foreign key references Clients(id),
    status_id int foreign key references OrderStatuses(id),
    closing_date date,
    rental_time_minutes int  
);
-- услуги в заказах
create table OrderServices (
    id int primary key,
    order_id int foreign key references Orders(id),
    service_id int foreign key references Services(id)
);