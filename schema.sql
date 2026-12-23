# UrbanEats schema
# Table and column names follow the ones used in BI_queries.sql and shown in "ER Diagram.pdf".
# The Kaggle CSV files use slightly different column names, noted next to each table where they differ.

CREATE DATABASE IF NOT EXISTS urbaneats;
USE urbaneats;

# CSV columns: id, city
CREATE TABLE cities (
    id TINYINT PRIMARY KEY,
    city VARCHAR(20)
);

# CSV columns: id, serve_type
CREATE TABLE serve_types (
    id TINYINT PRIMARY KEY,
    serve_type VARCHAR(8)
);

# CSV columns: id, meal_type
CREATE TABLE meal_types (
    id TINYINT PRIMARY KEY,
    meal_type VARCHAR(10)
);

# CSV columns: id, restaurant_type
CREATE TABLE restaurant_types (
    id TINYINT PRIMARY KEY,
    restaurant_types VARCHAR(10)
);

# CSV columns: id, restaurant_name, restaurant_type_id, income_persentage, city_id
CREATE TABLE restaurants (
    id TINYINT PRIMARY KEY,
    restaurant_name VARCHAR(15),
    income_percentage DECIMAL(4,3),
    restaurant_types_id TINYINT,
    cities_id TINYINT,
    FOREIGN KEY (restaurant_types_id) REFERENCES restaurant_types(id),
    FOREIGN KEY (cities_id) REFERENCES cities(id)
);

# CSV columns: id, restaurant_id, serve_type_id, meal_type_id, hot_cold, meal_name, price
CREATE TABLE meals (
    id SMALLINT PRIMARY KEY,
    restaurant_id TINYINT,
    serve_type_id TINYINT,
    meal_types_id TINYINT,
    hot_cold ENUM('hot','cold'),
    meal_name VARCHAR(10),
    price DECIMAL(6,2),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(id),
    FOREIGN KEY (serve_type_id) REFERENCES serve_types(id),
    FOREIGN KEY (meal_types_id) REFERENCES meal_types(id)
);

# CSV columns: id, first_name, surname, sex, email, city_id, monthly_budget
CREATE TABLE members (
    id INT PRIMARY KEY,
    first_name VARCHAR(20),
    surname VARCHAR(20),
    sex CHAR(1),
    email VARCHAR(45),
    city_id TINYINT,
    monthly_budget DECIMAL(8,2),
    FOREIGN KEY (city_id) REFERENCES cities(id)
);

# CSV columns: id, date, hour, member_id, restaurant_id, total_order
CREATE TABLE orders (
    id INT PRIMARY KEY,
    date DATE,
    hour TIME,
    total_order DECIMAL(8,2),
    restaurants_id TINYINT,
    members_id INT,
    FOREIGN KEY (restaurants_id) REFERENCES restaurants(id),
    FOREIGN KEY (members_id) REFERENCES members(id)
);

# CSV columns: id, order_id, meal_id
# The ER diagram labels the order column "orders_id"; the queries use "order_id".
CREATE TABLE order_details (
    id INT PRIMARY KEY,
    order_id INT,
    meals_id SMALLINT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (meals_id) REFERENCES meals(id)
);

# CSV columns: member_id, first_name, surname, sex, email, city, year, month, order_count,
#              meals_count, monthly_budget, total_expense, balance, commission
# Note: in the Kaggle data, monthly_member_totals.monthly_budget equals the member's total order
# value for that month, and monthly_member_totals.total_expense matches members.monthly_budget.
CREATE TABLE monthly_member_totals (
    members_id INT,
    first_name VARCHAR(45),
    surname VARCHAR(45),
    sex VARCHAR(3),
    email VARCHAR(45),
    city VARCHAR(20),
    year INT,
    month INT,
    order_count INT,
    meals_count INT,
    monthly_budget DECIMAL(10,2),
    total_expense DECIMAL(10,2),
    balance DECIMAL(10,2),
    commission DECIMAL(10,4),
    FOREIGN KEY (members_id) REFERENCES members(id)
);
