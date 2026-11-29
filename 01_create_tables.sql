-- Run in a new, empty MySQL database.
-- Create tables

CREATE TABLE Category (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    ParentID INT NULL,
    Name VARCHAR(255) NOT NULL,

    CONSTRAINT fk_category_parent
        FOREIGN KEY (ParentID)
        REFERENCES Category(CategoryID)
);

CREATE TABLE Manufacturer (
    ManufacturerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL
);

CREATE TABLE Product (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    CategoryID INT,
    ManufacturerID INT,
    ModelNum VARCHAR(255),

    CONSTRAINT fk_product_category
        FOREIGN KEY (CategoryID)
        REFERENCES Category(CategoryID),

    CONSTRAINT fk_product_manufacturer
        FOREIGN KEY (ManufacturerID)
        REFERENCES Manufacturer(ManufacturerID)
);

CREATE TABLE Asset (
    AssetID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    ProductID INT,
    SerialNumber VARCHAR(255),

    CONSTRAINT fk_asset_product
        FOREIGN KEY (ProductID)
        REFERENCES Product(ProductID)
);
