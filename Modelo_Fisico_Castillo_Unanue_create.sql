-- Created by Vertabelo (http://vertabelo.com)
-- Last modification date: 2025-09-02 18:32:49.595

-- tables
-- Table: Languages
CREATE TABLE Languages (
    language_id int  NOT NULL IDENTITY,
    language_name varchar(50)  NOT NULL,
    is_active bit  NULL DEFAULT 1,
    created_at datetime  NULL DEFAULT getdate(),
    updated_at datetime  NULL,
    CONSTRAINT Languages_pk PRIMARY KEY  (language_id)
);

-- Table: Payment_Methods
CREATE TABLE Payment_Methods (
    payment_method_id int  NOT NULL IDENTITY,
    name varchar(50)  NOT NULL,
    is_active bit  NULL DEFAULT 1,
    created_at datetime  NULL DEFAULT getdate(),
    updated_at datetime  NULL,
    CONSTRAINT Payment_Methods_pk PRIMARY KEY  (payment_method_id)
);

-- Table: Payments
CREATE TABLE Payments (
    payment_id int  NOT NULL IDENTITY,
    reservation_id int  NOT NULL,
    payment_method_id int  NOT NULL,
    amount decimal(10,2)  NOT NULL,
    payment_date datetime  NULL DEFAULT getdate(),
    payment_status varchar(20)  NOT NULL,
    is_active bit  NULL DEFAULT 1,
    created_at datetime  NULL DEFAULT getdate(),
    updated_at datetime  NULL,
    CONSTRAINT Payments_pk PRIMARY KEY  (payment_id)
);

-- Table: Reservations
CREATE TABLE Reservations (
    reservation_id int  NOT NULL IDENTITY,
    visitor_id int  NOT NULL,
    visit_type_id int  NOT NULL,
    language_id int  NOT NULL,
    payment_method_id int  NOT NULL,
    visit_date date  NOT NULL,
    visit_time time  NOT NULL,
    num_people int  NOT NULL,
    payment_status varchar(20)  NOT NULL,
    is_active bit  NULL DEFAULT 1,
    created_at datetime  NULL DEFAULT getdate(),
    updated_at datetime  NULL,
    CONSTRAINT Reservations_pk PRIMARY KEY  (reservation_id)
);

-- Table: Visit_Types
CREATE TABLE Visit_Types (
    visit_type_id int  NOT NULL IDENTITY,
    name varchar(50)  NOT NULL,
    description text  NULL,
    price decimal(10,2)  NOT NULL,
    is_active bit  NULL DEFAULT 1,
    created_at datetime  NULL DEFAULT getdate(),
    updated_at datetime  NULL,
    CONSTRAINT Visit_Types_pk PRIMARY KEY  (visit_type_id)
);

-- Table: Visitors
CREATE TABLE Visitors (
    visitor_id int  NOT NULL IDENTITY,
    document_type varchar(20)  NOT NULL,
    document_number varchar(20)  NOT NULL,
    first_name varchar(50)  NOT NULL,
    last_name varchar(50)  NOT NULL,
    email varchar(100)  NOT NULL,
    phone_number varchar(15)  NULL,
    requires_accessibility bit  NULL DEFAULT 0,
    accessibility_type varchar(100)  NULL,
    is_active bit  NULL DEFAULT 1,
    created_at datetime  NULL DEFAULT getdate(),
    updated_at datetime  NULL,
    CONSTRAINT AK_0 UNIQUE (document_number),
    CONSTRAINT Visitors_pk PRIMARY KEY  (visitor_id)
);

-- foreign keys
-- Reference: FK_0 (table: Reservations)
ALTER TABLE Reservations ADD CONSTRAINT FK_0
    FOREIGN KEY (visitor_id)
    REFERENCES Visitors (visitor_id);

-- Reference: FK_1 (table: Reservations)
ALTER TABLE Reservations ADD CONSTRAINT FK_1
    FOREIGN KEY (visit_type_id)
    REFERENCES Visit_Types (visit_type_id);

-- Reference: FK_2 (table: Reservations)
ALTER TABLE Reservations ADD CONSTRAINT FK_2
    FOREIGN KEY (language_id)
    REFERENCES Languages (language_id);

-- Reference: FK_3 (table: Reservations)
ALTER TABLE Reservations ADD CONSTRAINT FK_3
    FOREIGN KEY (payment_method_id)
    REFERENCES Payment_Methods (payment_method_id);

-- Reference: FK_4 (table: Payments)
ALTER TABLE Payments ADD CONSTRAINT FK_4
    FOREIGN KEY (reservation_id)
    REFERENCES Reservations (reservation_id);

-- Reference: FK_5 (table: Payments)
ALTER TABLE Payments ADD CONSTRAINT FK_5
    FOREIGN KEY (payment_method_id)
    REFERENCES Payment_Methods (payment_method_id);

-- End of file.

