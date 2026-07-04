CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    shop_id INT NULL,

    first_name VARCHAR(100),
    last_name VARCHAR(100),

    email VARCHAR(150) UNIQUE,
    phone VARCHAR(30),

    password VARCHAR(255),

    role ENUM(
        'customer',
        'owner',
        'employee',
        'admin'
    ) DEFAULT 'customer',

    profile_picture VARCHAR(255),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shops (

    shop_id INT AUTO_INCREMENT PRIMARY KEY,

    shop_name VARCHAR(200),

    logo VARCHAR(255),

    email VARCHAR(150),

    phone VARCHAR(30),

    address TEXT,

    description TEXT,

    opening_time TIME,

    closing_time TIME,

    gcash_number VARCHAR(30),

    maya_number VARCHAR(30),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (

    category_id INT AUTO_INCREMENT PRIMARY KEY,

    category_name VARCHAR(100)
);

CREATE TABLE services (

    service_id INT AUTO_INCREMENT PRIMARY KEY,

    shop_id INT,

    category_id INT,

    service_name VARCHAR(150),

    description TEXT,

    image VARCHAR(255),

    is_active BOOLEAN DEFAULT TRUE,

    FOREIGN KEY(shop_id)
    REFERENCES shops(shop_id),

    FOREIGN KEY(category_id)
    REFERENCES categories(category_id)

);

CREATE TABLE service_options (

    option_id INT AUTO_INCREMENT PRIMARY KEY,

    service_id INT,

    option_name VARCHAR(150),

    option_value VARCHAR(150),

    price DECIMAL(10,2),

    FOREIGN KEY(service_id)
    REFERENCES services(service_id)

);

CREATE TABLE orders (

    order_id INT AUTO_INCREMENT PRIMARY KEY,

    order_number VARCHAR(30) UNIQUE,

    shop_id INT,

    customer_id INT,

    total_amount DECIMAL(10,2),

    payment_method ENUM(

        'cash',
        'gcash',
        'maya'

    ),

    payment_status ENUM(

        'pending',
        'paid',
        'refunded'

    ) DEFAULT 'pending',

    status ENUM(

        'submitted',
        'accepted',
        'printing',
        'ready',
        'completed',
        'cancelled'

    ) DEFAULT 'submitted',

    pickup_code VARCHAR(20),

    notes TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(shop_id)
    REFERENCES shops(shop_id),

    FOREIGN KEY(customer_id)
    REFERENCES users(user_id)

);

CREATE TABLE order_items (

    item_id INT AUTO_INCREMENT PRIMARY KEY,

    order_id INT,

    service_id INT,

    option_description TEXT,

    quantity INT,

    unit_price DECIMAL(10,2),

    subtotal DECIMAL(10,2),

    FOREIGN KEY(order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY(service_id)
    REFERENCES services(service_id)

);

CREATE TABLE uploaded_files (

    file_id INT AUTO_INCREMENT PRIMARY KEY,

    order_id INT,

    original_filename VARCHAR(255),

    stored_filename VARCHAR(255),

    file_type VARCHAR(50),

    file_size BIGINT,

    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(order_id)
    REFERENCES orders(order_id)

);

CREATE TABLE order_status_history (

    history_id INT AUTO_INCREMENT PRIMARY KEY,

    order_id INT,

    status VARCHAR(50),

    remarks TEXT,

    updated_by INT,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY(updated_by)
    REFERENCES users(user_id)

);

CREATE TABLE notifications (

    notification_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT,

    title VARCHAR(200),

    message TEXT,

    is_read BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(user_id)
    REFERENCES users(user_id)

);

