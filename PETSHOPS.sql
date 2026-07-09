CREATE DATABASE petshop;
use petshop;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE,
    phone_number VARCHAR(20) UNIQUE,
    address VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    role VARCHAR(50),
    salary DECIMAL(10, 2),
    phone_number VARCHAR(20) UNIQUE,
    address VARCHAR(100),
    hire_date DATE NOT NULL
);

CREATE TABLE pets (
    pet_id INT AUTO_INCREMENT PRIMARY KEY,
    pet_name VARCHAR(50) NOT NULL,
    pet_type VARCHAR(50) NOT NULL, 
    breed VARCHAR(50),
    months_age INT,
    gender VARCHAR(10),
    price DECIMAL(10, 2),
	customer_id INT, -- PAG MAY NAKALAGAY NA CUSTOMER ID, IBIG SABIHIN MAY KUMUHA NA
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
ALTER TABLE pets
MODIFY COLUMN customer_id INT DEFAULT NULL;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    quantity_avail INT NOT NULL,
    supplier_id INT,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);
ALTER TABLE products
ADD COLUMN product_type VARCHAR(50);
ALTER TABLE products
ADD COLUMN product_size VARCHAR(50);

-- SUPPLIER INFO FOR PRODUCTS
CREATE TABLE suppliers (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    product_type VARCHAR(50),
    email VARCHAR(50) UNIQUE,
    phone_number VARCHAR(20) UNIQUE,
    address VARCHAR(100)
);
ALTER TABLE suppliers
    DROP INDEX email,
    DROP INDEX phone_number;

ALTER TABLE suppliers
ADD COLUMN total_products_supply INT DEFAULT 0;

UPDATE suppliers
SET total_products_supply = 300
WHERE supplier_id = 22;
    
-- SUPPLIER INFO FOR ANIMALS
CREATE TABLE suppliers_animals (
    animal_supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(50) NOT NULL,
    contact_number VARCHAR(15),
    animal_type VARCHAR(50),  
    address VARCHAR(100)
);
ALTER TABLE suppliers_animals
ADD COLUMN total_supply INT DEFAULT 0;

UPDATE suppliers_animals
SET total_supply = 45
WHERE animal_supplier_id = 95;

-- Details about MAGKANO BINILI NG CERTAIN CUSTOMER AND SINO NAG-TRANSACT NA CASHIER
CREATE TABLE transaction_products (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    employee_id INT,
    transaction_date DATE NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
ALTER TABLE transaction_products
ADD COLUMN transaction_type VARCHAR(50); -- Kung Card or Cash
ALTER TABLE transaction_products 
ADD COLUMN product_id INT,
ADD COLUMN quantity INT NOT NULL; -- KUNG ILAN
ALTER TABLE transaction_products 
ADD CONSTRAINT fk_products
FOREIGN KEY (product_id) REFERENCES products(product_id); -- ADD FOREIGN KEY PRODUCTS
ALTER TABLE transaction_products 
ADD CONSTRAINT chk_cashier_only
CHECK (employee_id IN (12, 21)); -- CASHIER LANG PWEDE MAG-TRANSACT
ALTER TABLE transaction_products
ADD COLUMN return_status VARCHAR(20) DEFAULT 'Not Returned';

CREATE TABLE animals_customers (
    ancu_id INT AUTO_INCREMENT PRIMARY KEY,  
    customer_id INT,  
    pet_id INT,  
    transaction_type VARCHAR(50),  -- 'Card' or 'Cash'
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),  
    FOREIGN KEY (pet_id) REFERENCES pets(pet_id)
);

ALTER TABLE animals_customers
ADD COLUMN purchase_date DATE;
ALTER TABLE animals_customers DROP FOREIGN KEY animals_customers_ibfk_2;
ALTER TABLE animals_customers ADD CONSTRAINT unique_pet_id UNIQUE (pet_id);


ALTER TABLE animals_customers
ADD COLUMN employee_id INT;
ALTER TABLE animals_customers 
ADD CONSTRAINT fk_employees
FOREIGN KEY (employee_id) REFERENCES employees(employee_id);
ALTER TABLE animals_customers 
ADD CONSTRAINT ancu_cashier_only
CHECK (employee_id IN (12, 21)); -- CASHIER LANG PWEDE MAG-TRANSACT



-- Details for the delivery of product supplies
CREATE TABLE supplier_delivery (
    delivery_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL (10,2), 
    delivery_date DATE NOT NULL, -- Kailan nagplace ng order/delivery
    delivery_status VARCHAR(50),  -- 'In Progress', 'Shipped', 'Delivered'
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id),  -- Since sa kanila galing products
    FOREIGN KEY (product_id) REFERENCES products(product_id) -- Since aalamin anong products inorder
);
ALTER TABLE supplier_delivery  
ADD COLUMN delivery_finish DATE;   -- Kailan na-receive yung orders
ALTER TABLE supplier_delivery  
DROP COLUMN price; -- Decided to remove this I want to focus solely on tracking supply delivery 

-- INFO ABOUT SUPPLY UPDATE NG ANIMALS
CREATE TABLE animal_supplier_delivery (
	animal_delivery_id INT AUTO_INCREMENT PRIMARY KEY,
    animal_supplier_id INT,
    quantity INT,
	price DECIMAL (10,2), -- magkano 
    delivery_date DATE NOT NULL, -- Kailan nagplace ng order/delivery
    delivery_status VARCHAR(50),  -- 'In Progress', 'Shipped', 'Delivered'
    FOREIGN KEY (animal_delivery_id) REFERENCES suppliers_animals(animal_supplier_id)
);
ALTER TABLE animal_supplier_delivery  
ADD COLUMN delivery_finish DATE;   -- Kailan na-receive yung orders
ALTER TABLE animal_supplier_delivery  
DROP COLUMN price; -- Decided to remove this I want to focus solely on tracking supply delivery
ALTER TABLE animal_supplier_delivery  
ADD COLUMN animal_name VARCHAR(50);   
ALTER TABLE animal_supplier_delivery  
ADD COLUMN animal_type VARCHAR(50);
ALTER TABLE animal_supplier_delivery  
DROP COLUMN quantity;
ALTER TABLE animal_supplier_delivery  
ADD COLUMN animal_breed VARCHAR(50);
ALTER TABLE animal_supplier_delivery  
DROP COLUMN animal_age;

SELECT * FROM suppliers_animals;
SELECT * FROM pets;

ALTER TABLE animal_supplier_delivery DROP FOREIGN KEY animal_supplier_delivery_ibfk_1;
SHOW CREATE TABLE animal_supplier_delivery;
ALTER TABLE animal_supplier_delivery MODIFY COLUMN animal_supplier_id INT NOT NULL;
ALTER TABLE animal_supplier_delivery 
ADD CONSTRAINT fk_supplier 
FOREIGN KEY (animal_supplier_id) REFERENCES suppliers_animals(animal_supplier_id);

-- PETS
-- CATS:
INSERT INTO pets (pet_name, pet_type, breed, months_age, gender, price, customer_id) VALUES 
('jisoo', 'Cat', 'Russian Blue', 24, 'Female', 10000, NULL),  -- 2 years = 24 months
('lalisa', 'Cat', 'Persian', 8, 'Male', 4000, NULL), 
('jennie', 'Cat', 'Puspin', 12, 'Female', 500, NULL),  
('rosie', 'Cat', 'Himalayan', 10, 'Male', 5500, NULL),
('Miyeon', 'Cat', 'Siamese', 12, 'Female', 3000, NULL);

-- DOGS:
INSERT INTO pets (pet_name, pet_type, breed, months_age, gender, price, customer_id) VALUES 
('sylus', 'Dog', 'Aspin', 48, 'Male', 3000, NULL),  -- 4 years = 48 months
('rafayel', 'Dog', 'Shi Tzu', 36, 'Male', 10000, NULL),  -- 3 years = 36 months
('zayne', 'Dog', 'Pomeranian', 10, 'Male', 30000, NULL),
('xavier', 'Dog', 'Chihuahua', 12, 'Male', 10000, NULL),  -- 1 year = 12 months
('caleb', 'Dog', 'Pomeranian', 4, 'Male', 25000, NULL);

-- BIRDS:
INSERT INTO pets (pet_name, pet_type, breed, months_age, gender, price, customer_id) VALUES 
('Cotton', 'Bird', 'Blue and yellow macaw parrot', 2, 'Male', 50000, NULL), 
('Candy', 'Bird', 'Blue and yellow macaw parrot', 2, 'Female', 50500, NULL),
('Chenle', 'Bird', 'Parakeet (Budgie)', 5, 'Male', 400, NULL),
('Jisang', 'Bird', 'Lovebird', 6, 'Female', 700, NULL);
UPDATE pets
SET pet_name = 'Jisang & Jane', 
    gender = 'Partners'
WHERE pet_name = 'Jisang' AND pet_type = 'Bird' AND breed = 'Lovebird';

-- RABBITS:
INSERT INTO pets (pet_name, pet_type, breed, months_age, gender, price, customer_id) VALUES
('Johnny', 'Rabbit', 'Holland Lop', 10, 'Male', 7000, NULL),
('Taeyong', 'Rabbit', 'Netherland Dwarf', 8, 'Male', 6000, NULL),
('Yuta', 'Rabbit', 'Mini Rex', 6, 'Female', 6000, NULL),
('Doyoung', 'Rabbit', 'Angora Rabbit', 12, 'Male', 8000, NULL),
('Jaehyun', 'Rabbit', 'English Angora', 9, 'Male', 7500, NULL),
('Jungwoo', 'Rabbit', 'Lop Rabbit', 7, 'Male', 6500, NULL);

-- FISH:
INSERT INTO pets (pet_name, pet_type, breed, months_age, gender, price, customer_id) VALUES
('Mark', 'Fish', 'Betta Fish', 6, 'Male', 300, NULL),
('Haechan', 'Fish', 'Guppy', 4, 'Male', 200, NULL),
('Winwin', 'Fish', 'Goldfish', 5, 'Female', 500, NULL),
('Lucas', 'Fish', 'Clownfish', 3, 'Male', 800, NULL),
('Xiaojun', 'Fish', 'Angelfish', 5, 'Male', 350, NULL),
('Hendery', 'Fish', 'Platies', 3, 'Male', 250, NULL);

-- HAMSTERS:
INSERT INTO pets (pet_name, pet_type, breed, months_age, gender, price, customer_id) VALUES
('Yangyang', 'Hamster', 'Syrian Hamster', 6, 'Female', 800, NULL),
('Shotaro', 'Hamster', 'Roborovski Hamster', 4, 'Male', 700, NULL),
('Sungchan', 'Hamster', 'Chinese Hamster', 5, 'Male', 750, NULL);

SELECT * FROM pets;
SELECT * FROM suppliers_animals;
-- -- -- --
UPDATE pets 
SET customer_id =  767
WHERE pet_id = 10;
-- -- -- --

-- CUSTOMER INFO
INSERT INTO customers (first_name, last_name, email, phone_number, address) VALUES
('Ji Yong', 'Cruz', 'JiCruzBIGBANG@gmail.com', '+63 909 123 4567', 'Quezon City, Metro Manila'),
('Seung Hyun', 'Reyes', 'SeungReyesBIGBANG@gmail.com', '+63 908 234 5678', 'Taguig City, Metro Manila'),
('Young Bae', 'Santos', 'YoungSantosBIGBANG@gmail.com', '+63 920 345 6789', 'Makati City, Metro Manila'),
('Dae Sung', 'Garcia', 'DaeGarciaBIGBANG@gmail.com', '+63 928 456 7890', 'Pasig City, Metro Manila'),
('Jun Hoe', 'Morales', 'JunMoralesIKON@gmail.com', '+63 917 666 8901', 'Cebu City, Cebu'),
('Hanbin', 'Bautista', 'HanbinBautistaIKON@gmail.com', '+63 929 678 9012', 'Davao City, Davao del Sur'),
('Hanbin', 'Villanueva', 'HanbinVillanuevaIKON@gmail.com', '+63 938 789 0123', 'Iloilo City, Iloilo'),
('Ji Won', 'Fernandez', 'JiWonFernandezIKON@gmail.com', '+63 929 123 4567', 'Quezon City, Metro Manila'),
('Jin Hwan', 'Rivera', 'JinRiveraIKON@gmail.com', '+63 920 234 5678', 'Manila, Metro Manila'),
('Chanwoo', 'Santos', 'ChanwooSantosIKON@gmail.com', '+63 917 890 1234', 'Taguig City, Metro Manila'),
('Mashiho', 'Tan', 'MashihoTanTREASURE@gmail.com', '+63 938 567 8901', 'Pasay City, Metro Manila'),
('Yoshi', 'Lim', 'YoshiLimTREASURE@gmail.com', '+63 922 678 9012', 'Quezon City, Metro Manila'),
('Hyunsuk', 'Reyes', 'HyunsukReyesTREASURE@gmail.com', '+63 917 789 0123', 'Taguig City, Metro Manila'),
('Jihoon', 'Cruz', 'JihoonCruzTREASURE@gmail.com', '+63 929 890 1234', 'Davao City, Davao del Sur'),
('Junkyu', 'Garcia', 'JunkyuGarciaTREASURE@gmail.com', '+63 920 123 4567', 'Cebu City, Cebu'),
('Asahi', 'Mendoza', 'AsahiMendozaTREASURE@gmail.com', '+63 938 234 5678', 'Makati City, Metro Manila'),
('Doyoung', 'Villanueva', 'DoyoungVillanuevaTREASURE@gmail.com', '+63 929 345 6789', 'Iloilo City, Iloilo'),
('Haruto', 'Tan', 'HarutoTanTREASURE@gmail.com', '+63 920 456 7890', 'Pasay City, Metro Manila'),
('Jeongwoo', 'De La Cruz', 'JeongwooDeLaCruzTREASURE@gmail.com', '+63 917 678 9012', 'Cavite City, Cavite'),
('Sunghoon', 'Lim', 'SunghoonLimTREASURE@gmail.com', '+63 922 789 0123', 'Makati City, Metro Manila'),
('Younghoon', 'Hernandez', 'YounghoonHernandezTREASURE@gmail.com', '+63 938 890 1234', 'Quezon City, Metro Manila'),
('Dojoon', 'Mendoza', 'DojoonMendozaTREASURE@gmail.com', '+63 917 234 5678', 'Taguig City, Metro Manila'),
('Yedam', 'Dizon', 'YedamDizonTREASURE@gmail.com', '+63 922 567 8901', 'Cebu City, Cebu'),
('Seung Yoon', 'Lee', 'SeungYoonLeeWINNER@gmail.com', '+63 928 567 8901', 'Quezon City, Metro Manila'),
('Seung Hoon', 'Tan', 'SeungHoonTanWINNER@gmail.com', '+63 920 678 9012', 'Pasig City, Metro Manila'),
('Minho', 'Santos', 'MinhoSantosWINNER@gmail.com', '+63 922 234 5678', 'Taguig City, Metro Manila'),
('Jinwoo', 'Cruz', 'JinwooCruzWINNER@gmail.com', '+63 917 345 6789', 'Makati City, Metro Manila'),
('Bom', 'dela Cruz', 'BomdelaCruz2NE1@gmail.com', '+63 938 678 9012', 'Cebu City, Cebu'),
('Chaerin', 'Garcia', 'ChaerinGarcia2NE1@gmail.com', '+63 929 234 5678', 'Taguig City, Metro Manila'),
('Minzy', 'Reyes', 'MinzyReyes2NE1@gmail.com', '+63 917 567 8901', 'Quezon City, Metro Manila'),
('Sandara', 'Park', 'SandaraPark2NE1@gmail.com', '+63 928 345 6789', 'Pasay City, Metro Manila'),
('Hara', 'Kim', 'HaraKimKARA@gmail.com', '+63 920 789 0123', 'Makati City, Metro Manila');

SELECT * FROM employees
WHERE role = 'Cashier';

INSERT INTO employees (first_name, last_name, role, salary, phone_number, address, hire_date) VALUES
('Maria', 'Santos', 'Sales Associate', 18000, '09152234567', 'Muntinlupa City', '2023-05-12'),
('Juan Carlos', 'Reyes', 'Cashier', 15000, '09757564852', 'Las Pinas City', '2022-08-24'),
('Norhayren', 'Baniaga', 'Store Manager', 40000, '09157130935', 'Muntinlupa City', '2021-11-10'),
('Joshua', 'Gesta', 'Pet Groomer', 17000, '09051237895', 'Las Pinas City', '2022-01-18'),
('Adrian', 'Caldoza', 'Pet Groomer', 16000, '19054567569', 'Paranaque City', '2023-02-01'),
('Jeydon', 'Lopez', 'Pet care specialist', 20000, '09151234567', 'Paranaque City', '2022-07-29'),
('Sofia', 'Panganiban', 'Pet care specialist', 21000, '09157894261', 'Las Pinas City', '2023-04-03'),
('Maria', 'Milagros', 'Inventory clerk', 16000, '09278805566', 'Muntinlupa City', '2021-06-22'),
('Andrei', 'Anes', 'Inventory clerk', 17000, '09156633929', 'Muntinlupa City', '2020-10-09'),
('Lyca', 'Nogales', 'Social Media Manager', 25000, '09274568899', 'Pasay City', '2023-03-15');
SET SQL_SAFE_UPDATES = 0;
UPDATE employees
SET phone_number = '09151237899'
WHERE first_name = 'Adrian' AND last_name = 'Caldoza';
INSERT INTO employees (first_name, last_name, role, salary, phone_number, address, hire_date) VALUES
('Yoshiesque', 'Patelo', 'Cashier', 15000, '09998887777', 'Muntinlupa City', '2023-07-25');
UPDATE employees  
SET hire_date = '2022-12-01'  
WHERE first_name = 'Yoshiesque' AND last_name = 'Patelo';
UPDATE employees  
SET hire_date = '2022-05-012'  
WHERE first_name = 'Maria' AND last_name = 'Santos';
UPDATE employees  
SET hire_date = '2020-05-09'  
WHERE first_name = 'Norhayren' AND last_name = 'Baniaga';

INSERT INTO products (name, price, quantity_avail, product_type, product_size, supplier_id) VALUES
('Cat wet Food', 74, 100, 'Food & Treats', '430g', NULL),
('Cat dry Food', 120, 100, 'Food & Treats', '1kg', NULL),
('Dog wet Food', 50.5, 150, 'Food & Treats', '100g', NULL),
('Dog dry Food', 160.75, 200, 'Food & Treats', '1kg', NULL),
('Bird Seeds', 75.25, 120, 'Food & Treats', '500g', NULL),
('Parrots Nutrient Grain snack', 120, 80, 'Food & Treats', '100g', NULL),
('Fish Pellets', 40.5, 200, 'Food & Treats', '150g', NULL),
('Fish Flakes', 280.75, 50, 'Food & Treats', '250g', NULL),
('Chew toys', 50, 150, 'Toys', 'N/A', NULL),
('Catnip', 99, 120, 'Toys', '125ml', NULL),
('Bird Swings', 50, 80, 'Toys', 'N/A', NULL),
('Aquarium Decorations', 45.75, 100, 'Toys', 'N/A', NULL),
('Cat Collar', 30, 100, 'Housing', 'Small', NULL),
('Cat Collar', 40, 100, 'Housing', 'Medium', NULL),
('Cat Collar', 50, 100, 'Housing', 'Large', NULL),
('Dog Collar', 50, 120, 'Housing', 'Small', NULL),
('Dog Collar', 60, 120, 'Housing', 'Medium', NULL),
('Dog Collar', 70, 120, 'Housing', 'Large', NULL),
('Litter Box', 165.5, 80, 'Housing', 'Small', NULL),
('Litter Box', 200, 80, 'Housing', 'Medium', NULL),
('Litter Box', 250, 80, 'Housing', 'Large', NULL),
('Bird Cage', 300, 60, 'Housing', 'Small', NULL),
('Bird Cage', 400, 60, 'Housing', 'Medium', NULL),
('Bird Cage', 500, 60, 'Housing', 'Large', NULL),
('Aquarium', 100, 50, 'Housing', '10 gallons', NULL),
('Aquarium', 180, 50, 'Housing', '20 gallons', NULL),
('Aquarium', 350, 50, 'Housing', '50 gallons', NULL),
('Cat Shampoos', 100, 200, 'Grooming Products', '250mL', NULL),
('Dog Shampoos', 115, 200, 'Grooming Products', '250mL', NULL),
('Grooming Brushes', 20.45, 150, 'Grooming Products', 'N/A', NULL),
('Bird Cage Cleaning brush', 98.5, 100, 'Grooming Products', 'N/A', NULL),
('Fish tank anti-chlorine', 95.75, 80, 'Grooming Products', '1L', NULL),
('White spot medicine for fish', 175.95, 50, 'Grooming Products', '1L', NULL);

-- For updating suppliers
UPDATE products
SET supplier_id = 22
WHERE product_id = 27;
SELECT * FROM products;

INSERT INTO suppliers (name, product_type, email, phone_number, address) VALUES
('Alabang Pet Food and Supplies', 'Foods', 'alabangpetfood@gmail.com', '0905 277 9104', 'Rizal Village, 118 Crispin St, Alabang, Muntinlupa'),
('WB Pet Supply', 'Foods', 'wbpetsupply@gmail.com', NULL, '420A Del Monte Avenue, Quezon City'),
('Silver Feeds Poultry & Pet Supplies', 'Foods', NULL, '0917 842 1962', 'Muntinlupa City'),
('WB Pet Supply', 'Toys', 'wbpetsupply@gmail.com', NULL, '420A Del Monte Avenue, Quezon City'),
('Pet Warehouse', 'Toys', 'petwarehouseph@gmail.com', '0977 823 8050', 'Pasig City'),
('South Cartimar Pet Supplies Trading', 'Toys', 'adajieron02@gmail.com', '0963 554 1704', 'Muntinlupa City'),
('Intellipet', 'Grooming Products', 'Intellipetph@gmail.com', '09451544949', 'Metro Manila'),
('Silver Feeds Poultry & Pet Supplies', 'Grooming Products', NULL, '0917 842 1962', 'Muntinlupa City'),
('South Cartimar Pet Supplies Trading', 'Other Supplies', 'adajieron02@gmail.com', '0963 554 1704', 'Muntinlupa City'),
('Silver Feeds Poultry & Pet Supplies', 'Other Supplies', NULL, '0917 842 1962', 'Muntinlupa City'),
('PetPaws Pet Supplies', 'Other Supplies', 'bestpaws_philpawsenterprises@yahoo.com', '0963 578 0567', 'FCB Bldg. #87 Putatan National H-way Muntinlupa City');

INSERT INTO suppliers_animals (supplier_name, contact_number, animal_type, address) VALUES 
('Cartimar Pet Center', '0966 207 9888', 'Cats, Dogs, Birds, Fish, Rabbits, Hamsters', 'Leveriza 2356 1304 Pasay City'),
('Pooch Park', '0943 137 9750', 'Dogs (Various Breeds)', 'The Circuit Lane A.P. Reyes St., Makati, Metro Manila'),
('Imendooz Pet Shop & Gen Mdse', NULL, 'Cats, Dogs, Fish, Small Mammals', 'Corner Tayuman St. Santa Cruz, Metro Manila'),
('Chan Mei Pet Shop', NULL, 'Birds, Rabbits, Reptiles', 'L. Rivera St., Aurora Blvd, Santa Cruz, Manila, Metro Manila'),
('ZDS Animal Supplies and Gen. Mdse', '0936 374 5766', 'Dogs, Cats, Birds, Fish', 'Santa Maria, Bulacan, Philippines');

INSERT INTO transaction_products (customer_id, employee_id, product_id, quantity, transaction_type, total_amount, transaction_date) VALUES
(737, 12, 1, 2, 'Cash', 148.00, '2023-01-10'),
(737, 12, 2, 4, 'Cash', 480.00, '2023-01-10'),
(738, 21, 12, 1, 'Cash', 45.75, '2023-03-05'),
(738, 12, 24, 3, 'Cash', 1500.00, '2023-04-08'),
(740, 21, 5, 3, 'Card', 225.75, '2023-04-22'),
(741, 12, 10, 2, 'Cash', 198.00, '2023-05-18'),
(741, 21, 7, 5, 'Card', 202.50, '2023-06-05'),
(743, 12, 18, 1, 'Cash', 70.00, '2023-06-20'),
(743, 21, 3, 6, 'Card', 303.00, '2023-06-20'),
(744, 12, 31, 1, 'Cash', 98.50, '2023-07-18'),
(744, 12, 2, 8, 'Cash', 960.00, '2023-08-07'),
(746, 21, 14, 2, 'Cash', 80.00, '2023-08-07'),
(747, 12, 8, 7, 'Cash', 1965.25, '2023-08-07'),
(747, 21, 26, 5, 'Cash', 900.00, '2023-10-03'),
(747, 12, 15, 3, 'Card', 150.00, '2023-10-04'),
(749, 21, 9, 5, 'Card', 250.00, '2023-11-20'),
(750, 12, 20, 1, 'Cash', 200.00, '2023-11-20'),
(750, 21, 4, 8, 'Card', 1286.00, '2023-11-10'),
(752, 12, 11, 3, 'Cash', 150.00, '2024-01-14'),
(752, 21, 6, 6, 'Cash', 720.00, '2024-01-14'),
(753, 12, 32, 2, 'Card', 191.50, '2024-03-03'),
(754, 21, 15, 5, 'Cash', 250.00, '2024-03-03'),
(754, 12, 13, 4, 'Card', 120.00, '2024-04-01'),
(755, 21, 22, 7, 'Cash', 2100.00, '2024-04-15'),
(757, 12, 25, 4, 'Card', 400.00, '2024-04-15'),
(758, 21, 19, 5, 'Cash', 827.50, '2024-06-13'),
(758, 12, 21, 3, 'Cash', 750.00, '2024-06-13'),
(760, 21, 27, 2, 'Card', 700.00, '2024-08-19'),
(761, 12, 16, 4, 'Cash', 200.00, '2024-08-20'),
(762, 21, 23, 6, 'Card', 2400.00, '2024-10-09'),
(762, 12, 31, 1, 'Cash', 98.50, '2024-11-11'),
(765, 12, 31, 5, 'Cash', 492.50, '2024-11-11'),
(766, 12, 1, 10, 'Card', 740.00, '2024-12-10'),
(768, 21, 5, 10, 'Card', 752.50, '2024-12-10'),
(768, 21, 7, 10, 'Card', 405.00, '2024-12-10');

-- Experiment for return product
INSERT INTO transaction_products (customer_id, employee_id, product_id, quantity, transaction_type, total_amount, transaction_date) VALUES
(768, 12, 1, 10, 'Card', 740.00, '2024-12-10');

INSERT INTO supplier_delivery (product_id, supplier_id, quantity, delivery_date, delivery_status, delivery_finish) VALUES
(1, 12, 100, '2021-07-01', 'Delivered', '2021-08-01'),
(2, 12, 100, '2021-07-03', 'Delivered', '2021-08-03'),
(3, 12, 150, '2021-07-05', 'Delivered', '2021-08-15'),
(4, 13, 200, '2021-07-10', 'Delivered', '2021-08-10'),
(5, 13, 120, '2021-07-12', 'Delivered', '2021-08-12'),
(6, 13, 80, '2021-07-14', 'Delivered', '2021-08-10'),
(7, 14, 200, '2021-07-15', 'Delivered', '2021-08-15'),
(8, 14, 50, '2021-07-17', 'Delivered', '2021-08-05'),
(9, 15, 150, '2021-08-01', 'Delivered', '2021-09-05'),
(10, 15, 120, '2021-08-03', 'Delivered', '2021-09-01'),
(11, 16, 80, '2021-08-05', 'Delivered', '2021-08-25'),
(12, 17, 100, '2021-08-10', 'Delivered', '2021-09-05'),
(13, 20, 100, '2021-08-15', 'Delivered', '2021-09-15'),
(14, 20, 100, '2021-08-15', 'Delivered', '2021-09-15'),
(15, 20, 100, '2021-08-15', 'Delivered', '2021-09-15'),
(16, 20, 120, '2021-08-15', 'Delivered', '2021-09-30'),
(17, 20, 120, '2021-08-15', 'Delivered', '2021-09-30'),
(18, 20, 120, '2021-08-15', 'Delivered', '2021-09-30'),
(19, 21, 80, '2021-09-05', 'Delivered', '2021-09-20'),
(20, 21, 80, '2021-09-05', 'Delivered', '2021-09-20'),
(21, 21, 80, '2021-09-05', 'Delivered', '2021-09-20'),
(22, 21, 60, '2021-09-08', 'Delivered', '2021-09-25'),
(23, 21, 60, '2021-09-08', 'Delivered', '2021-09-25'),
(24, 21, 60, '2021-09-08', 'Delivered', '2021-09-25'),
(25, 22, 50, '2022-01-15', 'Delivered', '2022-02-20'),
(26, 22, 50, '2022-01-15', 'Delivered', '2022-02-20'),
(27, 22, 50, '2022-01-15', 'Delivered', '2022-02-20'),
(28, 18, 200, '2022-03-01', 'Delivered', '2022-05-10'),
(29, 18, 200, '2022-03-01', 'Delivered', '2022-05-10'),
(30, 18, 150, '2022-03-01', 'Delivered', '2022-04-28'),
(31, 19, 100, '2022-04-01', 'Delivered', '2022-04-20'),
(32, 19, 80, '2022-04-01', 'Delivered', '2022-04-20'),
(33, 19, 50, '2022-04-01', 'Delivered', '2022-04-15');


INSERT INTO animal_supplier_delivery (animal_supplier_id, animal_name, animal_type, animal_breed, delivery_date, delivery_status, delivery_finish) VALUES
-- CATS
(91, 'Jisoo', 'Cat', 'Russian Blue', '2023-03-01', 'Delivered', '2023-04-20'),  -- Bought: 2025-01-20
(91, 'Lalisa', 'Cat', 'Persian', '2024-09-01', 'Delivered', '2024-10-15'),  -- Bought: 2024-12-15
(91, 'Jennie', 'Cat', 'Puspin', '2023-04-01', 'Delivered', '2023-05-20'),  
(91, 'Rosie', 'Cat', 'Himalayan', '2023-06-01', 'Delivered', '2023-07-20'),  
(91, 'Miyeon', 'Cat', 'Siamese', '2023-04-01', 'Delivered', '2023-05-20'),  
-- DOGS
(92, 'Sylus', 'Dog', 'Aspin', '2023-10-01', 'Delivered', '2023-11-15'),  -- Bought: 2025-01-01
(92, 'Rafayel', 'Dog', 'Shi Tzu', '2020-05-01', 'Delivered', '2020-06-20'), 
(92, 'Zayne', 'Dog', 'Pomeranian', '2023-08-01', 'Delivered', '2023-09-25'),  
(92, 'Xavier', 'Dog', 'Chihuahua', '2023-07-01', 'Delivered', '2023-08-20'), 
(92, 'Caleb', 'Dog', 'Pomeranian', '2023-03-01', 'Delivered', '2023-04-15'),  -- Bought: 2023-12-01
-- BIRDS
(94, 'Cotton', 'Bird', 'Blue and Yellow Macaw Parrot', '2023-06-01', 'Delivered', '2023-07-15'),  -- Bought: 2023-09-20
(94, 'Candy', 'Bird', 'Blue and Yellow Macaw Parrot', '2023-06-01', 'Delivered', '2023-07-15'),  
(94, 'Chenle', 'Bird', 'Parakeet (Budgie)', '2023-10-01', 'Delivered', '2023-11-10'),  -- Bought: 2024-01-12
(94, 'Jisang & Jane', 'Bird', 'Lovebird', '2023-07-01', 'Delivered', '2023-08-15'),  
-- RABBITS
(94, 'Johnny', 'Rabbit', 'Holland Lop', '2023-07-01', 'Delivered', '2023-09-01'),  -- Bought: 2024-09-25
(94, 'Taeyong', 'Rabbit', 'Netherland Dwarf', '2023-05-01', 'Delivered', '2023-06-15'),  
(94, 'Yuta', 'Rabbit', 'Mini Rex', '2023-09-01', 'Delivered', '2023-10-10'),  -- Bought: 2024-07-01
(94, 'Doyoung', 'Rabbit', 'Angora Rabbit', '2023-02-01', 'Delivered', '2023-03-25'),  
(94, 'Jaehyun', 'Rabbit', 'English Angora', '2023-08-01', 'Delivered', '2023-09-15'), 
(94, 'Jungwoo', 'Rabbit', 'Lop Rabbit', '2023-06-01', 'Delivered', '2023-07-20'),  -- Bought: 2024-08-17
-- FISH
(95, NULL, 'Fish', 'Betta Fish', '2023-11-01', 'Delivered', '2023-12-05'),  -- Bought: 2024-10-25
(95, NULL, 'Fish', 'Guppy', '2023-12-01', 'Delivered', '2024-01-10'),  -- Bought: 2023-11-20
(95, NULL, 'Fish', 'Goldfish', '2023-08-01', 'Delivered', '2023-09-10'),  
(95, NULL, 'Fish', 'Clownfish', '2023-09-01', 'Delivered', '2023-10-10'),  
(95, NULL, 'Fish', 'Angelfish', '2023-05-01', 'Delivered', '2023-06-15'),  
(95, NULL, 'Fish', 'Platies', '2023-07-01', 'Delivered', '2023-08-10'), 
-- HAMSTERS
(93, NULL, 'Hamster', 'Syrian Hamster', '2023-11-01', 'Delivered', '2023-12-05'),  
(93, NULL, 'Hamster', 'Roborovski Hamster', '2023-12-01', 'Delivered', '2024-01-10'),  
(93, NULL, 'Hamster', 'Chinese Hamster', '2023-06-01', 'Delivered', '2023-07-15');  -- Bought: 2023-12-01


INSERT INTO animals_customers (customer_id, pet_id, transaction_type, purchase_date) VALUES
(745, 11, 'Card', '2023-09-20'),
(763, 22, 'Card', '2023-11-20'),
(767, 10, 'Cash', '2023-12-01'),
(764, 29, 'Cash', '2023-12-01'),
(748, 13, 'Card', '2024-01-12'),
(756, 17, 'Cash', '2024-07-01'),
(759, 20, 'Cash', '2024-08-17'),
(751, 15, 'Cash', '2024-09-25'),
(763, 21, 'Card', '2024-10-25'),
(739, 2, 'Card', '2024-12-15'),
(742, 6, 'Card', '2025-01-01'),
(739, 1, 'Card', '2025-01-20');

UPDATE animals_customers SET employee_id = 12 WHERE ancu_id = 1;

SELECT * FROM customers; -- list of customers
SELECT * FROM employees; -- list of employees
SELECT * FROM pets; -- list of pets
SELECT * FROM products; -- list of products
SELECT * FROM suppliers; -- list of suppliers for the products
SELECT * FROM suppliers_animals; -- list of suppliers for the animals
SELECT * FROM transaction_products; -- Transaction details of the purchased products
SELECT * FROM animals_customers; -- Transactiond details of the purchased animals
SELECT * FROM supplier_delivery; -- Delivery details of the ordered products
SELECT * FROM animal_supplier_delivery; -- Delivery details of the ordered animals

-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
-- KNOW THE PETS THAT ARE STILL AVAILABLE:
SELECT p.pet_name, p.pet_type, p.breed
FROM pets p
LEFT JOIN customers c ON p.customer_id = c.customer_id
WHERE p.customer_id IS NULL;

-- TO UPDATE THE AVAILABLE PRODUCTS (products_avail - quantity on transaction_products)
UPDATE products p
JOIN transaction_products tp ON p.product_id = tp.product_id
SET p.quantity_avail = p.quantity_avail - tp.quantity
WHERE tp.transaction_id;

-- KNOW WHICH CUSTOMERS USED CARD TYPE OF TRANSACTION ON TRANSACTION_PRODUCTS
SELECT * FROM transaction_products
WHERE transaction_type = 'Card';

-- KNOW WHICH CUSTOMERS USED CARD TYPE OF TRANSACTION ON ANIMALS_CUSTOMERS
SELECT * FROM animals_customers
WHERE transaction_type = 'Card';

-- KNOW WHICH CUSTOMERS USED CASH TYPE OF TRANSACTION ON TRANSACTION_PRODUCTS
SELECT * FROM transaction_products
WHERE transaction_type = 'Cash';

-- UPDATE TOTAL_SUPPLY FROM SUPPLIERS_ANIMALS
UPDATE suppliers_animals
SET total_supply = total_supply - 6
WHERE animal_supplier_id = 95;

-- DELETE SUPPLIER OF ANIMALS WITH FEW TOTAL STOCKS LEFT 
DELETE FROM suppliers_animals
WHERE total_supply < 5;

-- UPDATE THE TOTAL SUPPLY OF PRODUCTS. ADD ALL QUANTITES ORDERED AND THEN SUBTRACT THEM FROM THE TOTAL SUPPLY.
UPDATE suppliers
SET total_products_supply = total_products_supply - (
    SELECT SUM(quantity) 
    FROM supplier_delivery
    WHERE supplier_id = 22 AND delivery_finish IS NOT NULL
)
WHERE supplier_id = 22;

-- DELETE SUPPLIER OF ANIMALS WITH FEW STOCKS LEFT
DELETE FROM suppliers
WHERE total_products_supply < 5;

-- KNOW PRODUCTS NOT YET SOLD
SELECT p.name
FROM products p
LEFT JOIN transaction_products tp ON p.product_id = tp.product_id
WHERE tp.transaction_id IS NULL;

-- KNOW PRODUCTS THAT ARE ALREADY FEW
SELECT p.name, p.quantity_avail, p.product_type, p.product_size
FROM products p
WHERE quantity_avail <= 40;

-- TO UPDATE PRODUCT QUANTITY IF SUPPLIERS DELIVER
UPDATE products p
JOIN supplier_delivery sd ON p.product_id = sd.product_id
SET p.quantity_avail = p.quantity_avail + sd.quantity
WHERE sd.delivery_id = (SELECT MAX(delivery_id) FROM supplier_delivery WHERE delivery_status = 'Delivered'); -- The MAX will indicate that the quantity to be added are ONLY FROM THE LATEST SUPPLY DELIVER

-- TO KNOW THE TOTAL SPENT OF EACH CUSTOMERS
SELECT c.first_name, c.last_name, c.phone_number, SUM(tp.total_amount) AS total_spent
FROM customers c
JOIN transaction_products tp ON c.customer_id = tp.customer_id
GROUP BY c.customer_id;

-- TO UPDATE JUST IN CASE A CUSTOMER RETURNS A PRODUCT
-- REFER TO LINE 415
UPDATE transaction_products
SET quantity = quantity - 10, 
    return_status = 'Returned'
WHERE customer_id = 768 
  AND product_id = 1
  AND return_status = 'Not Returned'
  AND quantity >= 10;  -- To avoid negative 

UPDATE products p -- TO UPDATE THE AVAILABLE PRODUCTS AFTER THE RETURN
JOIN transaction_products tp ON p.product_id = tp.product_id
SET p.quantity_avail = p.quantity_avail + 10
WHERE tp.customer_id = 768 AND tp.product_id = 1;

-- KNOW WHICH EMPLOYEE STAYED LONGER
SELECT * FROM employees
WHERE hire_date = (SELECT MIN(hire_date) FROM employees);

-- DELETE OLD PRODUCT SUPPLIER DELIVERY INFORMATION
-- Note: I didn't run this for now
DELETE FROM supplier_delivery
WHERE delivery_status = 'Delivered'
AND delivery_date < '2023-01-01';

-- DELETE PRODUCT SUPPLIERS WITH NULL CONTACT INFO
-- Note: I didn't run this for now
DELETE FROM suppliers
WHERE phone_number = NULL;

-- DELETE ANIMAL SUPPLIERS WITH NULL CONTACT INFO
-- Note: I didn't run this for now
DELETE FROM suppliers_animals
WHERE phone_number = NULL;


