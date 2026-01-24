CREATE DATABASE IF NOT EXISTS flytau;
USE flytau;

CREATE TABLE registered_users (
    registered_user_email VARCHAR(45) NOT NULL,
    passport_number VARCHAR(45) NOT NULL,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    registration_date DATE NOT NULL,
    birth_date DATE NOT NULL,
    password VARCHAR(45) NOT NULL,
    PRIMARY KEY (registered_user_email),
    UNIQUE (passport_number)
);

CREATE TABLE guests (
    guest_email VARCHAR(45) NOT NULL,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    PRIMARY KEY (guest_email)
);

CREATE TABLE phone_numbers (
    phone_number VARCHAR(45) NOT NULL,
    registered_user_email VARCHAR(45),
    guest_email VARCHAR(45),
    PRIMARY KEY (phone_number),
    FOREIGN KEY (registered_user_email)
        REFERENCES registered_users(registered_user_email),
    FOREIGN KEY (guest_email)
        REFERENCES guests(guest_email),
    CHECK (
        (registered_user_email IS NOT NULL AND guest_email IS NULL)
        OR
        (registered_user_email IS NULL AND guest_email IS NOT NULL)
    )
);






CREATE TABLE airplanes (
    airplane_id VARCHAR(45) NOT NULL,
    purchase_date DATE NOT NULL,
    manufacturer VARCHAR(45) NOT NULL,
    airplane_size VARCHAR(45) NOT NULL,
    PRIMARY KEY (airplane_id)
);

CREATE TABLE airports (
    airport_id VARCHAR(45) NOT NULL,
    country VARCHAR(45) NOT NULL,
    city VARCHAR(45) NOT NULL,
    airport_name VARCHAR(45) NOT NULL,
    PRIMARY KEY (airport_id)
);

CREATE TABLE routes (
    origin_airport_id VARCHAR(45) NOT NULL,
    destination_airport_id VARCHAR(45) NOT NULL,
    flight_duration TIME NOT NULL,
    PRIMARY KEY (origin_airport_id, destination_airport_id),
    FOREIGN KEY (origin_airport_id)
        REFERENCES airports(airport_id),
    FOREIGN KEY (destination_airport_id)
        REFERENCES airports(airport_id)
);

CREATE TABLE managers (
    manager_id VARCHAR(45) NOT NULL,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    phone_number VARCHAR(45) NOT NULL,
    start_work_date DATE NOT NULL,
    city VARCHAR(45) NOT NULL,
    street VARCHAR(45) NOT NULL,
    house_number VARCHAR(45) NOT NULL,
    password VARCHAR(45) NOT NULL,
    PRIMARY KEY (manager_id)
);

CREATE TABLE flights (
    flight_id VARCHAR(45) NOT NULL,
    airplane_id VARCHAR(45) NOT NULL,
    manager_id VARCHAR(45) NOT NULL,
    origin_airport_id VARCHAR(45) NOT NULL,
    destination_airport_id VARCHAR(45) NOT NULL,
    departure_date DATE NOT NULL,
    departure_time TIME NOT NULL,
    arrival_date DATE NOT NULL,
    arrival_time TIME NOT NULL,
    flight_status VARCHAR(45) NOT NULL DEFAULT 'active',
    PRIMARY KEY (flight_id),
    FOREIGN KEY (airplane_id)
        REFERENCES airplanes(airplane_id),
    FOREIGN KEY (manager_id)
        REFERENCES managers(manager_id),
    FOREIGN KEY (origin_airport_id)
        REFERENCES airports(airport_id),
    FOREIGN KEY (destination_airport_id)
        REFERENCES airports(airport_id),
    FOREIGN KEY (origin_airport_id, destination_airport_id)
        REFERENCES routes(origin_airport_id, destination_airport_id)
);

CREATE TABLE reservations (
    reservation_code VARCHAR(45) NOT NULL,
    flight_id VARCHAR(45) NOT NULL,
    registered_user_email VARCHAR(45) NULL,
    guest_email VARCHAR(45) NULL,
    reservation_status VARCHAR(45) NOT NULL,
    reservation_date DATE NOT NULL,
    reservation_time TIME NOT NULL,
    business_class_cost DECIMAL(10,2) NOT NULL DEFAULT 0,
    economy_class_cost DECIMAL(10,2) NOT NULL DEFAULT 0,
    PRIMARY KEY (reservation_code),
    FOREIGN KEY (flight_id)
        REFERENCES flights(flight_id),
    FOREIGN KEY (registered_user_email)
        REFERENCES registered_users(registered_user_email),
    FOREIGN KEY (guest_email)
        REFERENCES guests(guest_email),
    CHECK (
        (registered_user_email IS NOT NULL AND guest_email IS NULL)
        OR
        (registered_user_email IS NULL AND guest_email IS NOT NULL)
    )
);

CREATE TABLE seats (
    seat_row INT NOT NULL,
    seat_col VARCHAR(10) NOT NULL,
    flight_id VARCHAR(45) NOT NULL,
    reservation_code VARCHAR(45),
    seat_class VARCHAR(45) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    availability VARCHAR(45) NOT NULL,
    PRIMARY KEY (flight_id, seat_row, seat_col),
    FOREIGN KEY (flight_id)
        REFERENCES flights(flight_id),
    FOREIGN KEY (reservation_code)
        REFERENCES reservations(reservation_code)
);


CREATE TABLE pilots (
    pilot_id VARCHAR(45) NOT NULL,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    phone_number VARCHAR(45) NOT NULL,
    start_work_date DATE NOT NULL,
    city VARCHAR(45) NOT NULL,
    street VARCHAR(45) NOT NULL,
    house_number VARCHAR(45) NOT NULL,
    certification VARCHAR(45) ,
    PRIMARY KEY (pilot_id)
);

CREATE TABLE flight_attendants (
    attendant_id VARCHAR(45) NOT NULL,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    phone_number VARCHAR(45) NOT NULL,
    start_work_date DATE NOT NULL,
    city VARCHAR(45) NOT NULL,
    street VARCHAR(45) NOT NULL,
    house_number VARCHAR(45) NOT NULL,
    certification VARCHAR(45) ,
    PRIMARY KEY (attendant_id)
);


CREATE TABLE pilots_in_flight (
    flight_id VARCHAR(45) NOT NULL,
    pilot_id VARCHAR(45) NOT NULL,
    PRIMARY KEY (flight_id, pilot_id),
    FOREIGN KEY (flight_id)
        REFERENCES flights(flight_id),
    FOREIGN KEY (pilot_id)
        REFERENCES pilots(pilot_id)
);

CREATE TABLE flight_attendants_in_flight (
    flight_id VARCHAR(45) NOT NULL,
    attendant_id VARCHAR(45) NOT NULL,
    PRIMARY KEY (flight_id, attendant_id),
    FOREIGN KEY (flight_id)
        REFERENCES flights(flight_id),
    FOREIGN KEY (attendant_id)
        REFERENCES flight_attendants(attendant_id)
);


USE flytau;

INSERT INTO registered_users
(registered_user_email, passport_number, first_name, last_name, registration_date, birth_date, password)
VALUES
('liam@gmail.com',   '10000001', 'Liam',   'Cohen',   '2024-10-10', '2001-04-12', 'liam123'),
('noa@gmail.com',    '10000002', 'Noa',    'Levi',    '2024-09-03', '2000-11-20', 'noa123'),
('maya@gmail.com',   '10000003', 'Maya',   'Mizrahi', '2024-08-18', '2002-02-05', 'maya123'),
('eden@gmail.com',   '10000004', 'Eden',   'Biton',   '2024-07-25', '1999-06-30', 'eden123'),
('amit@gmail.com',   '10000005', 'Amit',   'Peretz',  '2024-06-14', '2001-09-09', 'amit123'),
('tamar@gmail.com',  '10000006', 'Tamar',  'Dahan',   '2024-05-22', '2003-12-01', 'tamar123'),
('daniel@gmail.com', '10000007', 'Daniel', 'Azoulay', '2024-04-11', '2000-03-17', 'dan123'),
('shira@gmail.com',  '10000008', 'Shira',  'Mor',     '2024-03-02', '2002-07-08', 'shira123'),
('omer@gmail.com',   '10000009', 'Omer',   'Shaked',  '2024-02-19', '1998-10-26', 'omer123'),
('yael@gmail.com',   '10000010', 'Yael',   'Noy',     '2024-01-06', '2001-01-15', 'yael123');

INSERT INTO guests (guest_email, first_name, last_name)
VALUES
('alex@gmail.com',  'Alex',  'Stone'),
('emma@gmail.com',  'Emma',  'Green'),
('nina@gmail.com',  'Nina',  'Brooks'),
('luca@gmail.com',  'Luca',  'Rossi'),
('ava@gmail.com',   'Ava',   'King');



INSERT INTO phone_numbers (phone_number, registered_user_email, guest_email) VALUES
('0501111111','liam@gmail.com',NULL),
('0522222222','noa@gmail.com',NULL),
('0533333333','maya@gmail.com',NULL),
('0544444444','eden@gmail.com',NULL),
('0555555555','amit@gmail.com',NULL),
('0566666666','tamar@gmail.com',NULL),
('0577777777','daniel@gmail.com',NULL),
('0588888888','shira@gmail.com',NULL),
('0599999999','omer@gmail.com',NULL),
('0510000000','yael@gmail.com',NULL),
('0501234567',NULL,'alex@gmail.com'),
('0502345678',NULL,'emma@gmail.com'),
('0503456789',NULL,'nina@gmail.com'),
('0504567890',NULL,'luca@gmail.com'),
('0505678901',NULL,'ava@gmail.com'),
('0521000001','liam@gmail.com',NULL),
('0531000002','noa@gmail.com',NULL),
('0541000003',NULL,'emma@gmail.com');


INSERT INTO airplanes
(airplane_id, purchase_date, manufacturer, airplane_size)
VALUES
('A001', '2012-05-14', 'Airbus','big'),
('A002', '2014-11-02', 'Boeing','big'),
('A003', '2016-03-27', 'Airbus','small'),
('A004', '2011-08-19', 'Dassault','big'),
('A005', '2015-01-10', 'Boeing','big'),
('A006', '2013-06-05', 'Airbus','big'),
('A007', '2017-09-12', 'Dassault','small'),
('A008', '2010-02-21', 'Boeing','small'),
('A009', '2018-12-03', 'Airbus','big'),
('A010', '2016-07-18', 'Boeing','small'),
('A011', '2014-04-09', 'Dassault','small'),
('A012', '2019-01-25', 'Airbus','big'),
('A013', '2013-10-30', 'Boeing','big'),
('A014', '2011-12-14', 'Dassault','small'),
('A015', '2017-05-08', 'Airbus','big');


INSERT INTO managers (manager_id, first_name, last_name, phone_number, start_work_date, city, street, house_number, password) VALUES
('212938746','ליאור','אברהמי','0587810529','2023-11-07','Holon','Allenby','80','mgr1123'),
('849765477','גילי','שרון','0568103941','2016-03-15','Netanya','Ben Yehuda','26','mgr2123'),
('128374524','יובל','ברק','0596434691','2025-07-08','Petah Tikva','HaPalmach','53','mgr3123'),
('958476509','ניב','ביטון','0516822242','2025-11-21','Haifa','Hagana','100','mgr4123'),
('086839275','שחר','בן דוד','0537823322','2021-02-16','Netanya','Bialik','114','mgr5123');

INSERT INTO airports (airport_id, country, city, airport_name) VALUES
('TLV','Israel','Tel Aviv','Ben Gurion International'),
('LCA','Cyprus','Larnaca','Larnaca International'),
('ATH','Greece','Athens','Athens International'),
('FCO','Italy','Rome','Leonardo da Vinci–Fiumicino'),
('CDG','France','Paris','Charles de Gaulle'),
('LHR','United Kingdom','London','Heathrow'),
('MAD','Spain','Madrid','Adolfo Suárez Madrid–Barajas'),
('BER','Germany','Berlin','Berlin Brandenburg'),
('JFK','USA','New York','John F. Kennedy International'),
('DXB','UAE','Dubai','Dubai International'),
('BKK','Thailand','Bangkok','Suvarnabhumi');

INSERT INTO routes (origin_airport_id, destination_airport_id, flight_duration) VALUES
('TLV','LCA','00:55:00'),
('LCA','TLV','01:00:00'),
('TLV','ATH','02:05:00'),
('ATH','TLV','02:10:00'),
('TLV','FCO','03:20:00'),
('FCO','TLV','03:30:00'),
('TLV','CDG','04:50:00'),
('CDG','TLV','05:05:00'),
('TLV','LHR','05:15:00'),
('LHR','TLV','05:30:00'),
('TLV','MAD','04:45:00'),
('MAD','TLV','04:55:00'),
('TLV','BER','04:10:00'),
('BER','TLV','04:25:00'),
('TLV','JFK','11:45:00'),
('JFK','TLV','11:20:00'),
('TLV','DXB','03:35:00'),
('DXB','TLV','03:50:00'),
('TLV','BKK','10:30:00'),
('BKK','TLV','10:10:00');


INSERT INTO pilots (pilot_id, first_name, last_name, phone_number, start_work_date, city, street, house_number, certification) VALUES
('044369957','עמית','זהר','0538721489','2015-02-27','Kfar Saba','Ben Yehuda','80','True'),
('320037917','איתן','יוספוב','0593676320','2024-02-25','Holon','Ben Yehuda','46','False'),
('870831727','דנה','דהן','0589579868','2017-03-24','Hadera','Bialik','116','True'),
('348734714','נועה','פרידמן','0555812236','2021-03-23','Rishon LeZion','Begin','107','True'),
('876036690','רון','יוספוב','0596705466','2018-12-24','Ashdod','HaNassi','57','True'),
('467065627','איילת','בן דוד','0598069901','2020-07-05','Hadera','Bialik','47','True'),
('653755646','דניאל','אביטל','0517080531','2022-11-02','Kfar Saba','Herzl','64','True'),
('092327193','עמית','לביא','0545299124','2011-10-01','Eilat','Rothschild','148','False'),
('663193149','תום','ביטון','0590586518','2020-06-01','Hadera','HaPalmach','126','True'),
('572628498','עדי','חדד','0576945314','2024-08-08','Kfar Saba','Bialik','146','False'),
('650752735','תום','פרידמן','0554948083','2011-04-24','Holon','Bialik','143','False'),
('777014363','גל','קמחי','0595788568','2015-06-23','Beer Sheva','Rothschild','79','True'),
('135182337','דניאל','קציר','0598941343','2015-03-10','Tel Aviv','HaYarkon','137','True'),
('008427109','גל','חדד','0577520471','2023-02-13','Beer Sheva','Begin','148','False'),
('022941318','עדי','אזולאי','0599938677','2014-10-14','Petah Tikva','Hagana','16','False');

INSERT INTO flight_attendants (attendant_id, first_name, last_name, phone_number, start_work_date, city, street, house_number, certification) VALUES
('133412328','יובל','פרץ','0506797403','2019-12-10','Ramat Gan','HaAtzmaut','117','True'),
('349361832','איילת','פרידמן','0521024994','2024-02-15','Ramat Gan','Rothschild','104','False'),
('887719065','אור','פרידמן','0501399049','2011-03-16','Ashdod','Keren Hayesod','114','False'),
('296717565','בר','קמחי','0512567468','2011-08-03','Netanya','Rothschild','83','True'),
('680876038','איתיי','רז','0577034824','2024-12-16','Jerusalem','Herzl','62','False'),
('480861317','ניב','שטרן','0527484677','2017-08-18','Haifa','HaPalmach','49','False'),
('821465840','גל','קציר','0549972787','2021-06-18','Kfar Saba','Allenby','97','True'),
('533963605','נועם','חדד','0566270289','2020-02-28','Hadera','Bialik','26','True'),
('702621745','אור','לביא','0561586578','2011-10-03','Rishon LeZion','Keren Hayesod','74','False'),
('161172400','בר','חזן','0504556238','2023-10-22','Kfar Saba','Jabotinsky','44','True'),
('969379237','מיכל','פרידמן','0574074821','2024-06-19','Petah Tikva','Keren Hayesod','109','False'),
('743671369','איתיי','שמחוני','0544064090','2025-05-25','Kfar Saba','Ben Yehuda','91','True'),
('394210470','הדר','עמאר','0521456232','2021-09-17','Eilat','Rothschild','43','True'),
('745171236','רון','חזן','0585160481','2024-06-22','Ramat Gan','Keren Hayesod','68','True'),
('513709859','נועה','שטרן','0517461200','2019-08-04','Jerusalem','Ben Yehuda','138','True'),
('758692617','אור','אזולאי','0540537735','2013-11-12','Ashdod','Sderot Chen','92','True'),
('431713900','תום','שביט','0532931839','2016-04-11','Kfar Saba','Jabotinsky','1','True'),
('228421020','איתיי','חזן','0539502402','2023-09-04','Ramat Gan','Begin','122','True'),
('589178390','נועם','חזן','0584700766','2013-08-23','Eilat','Bialik','19','False'),
('592124998','שירי','שביט','0569847896','2013-12-04','Hadera','Keren Hayesod','142','False'),
('367365766','נועם','ביטון','0556545271','2012-02-03','Holon','Begin','96','False'),
('809885165','רון','קמחי','0560494519','2016-03-22','Beer Sheva','Ben Yehuda','28','True'),
('851493689','אור','קמחי','0580940244','2020-06-01','Haifa','HaAtzmaut','37','True'),
('612018366','עמית','שביט','0525459910','2014-03-25','Herzliya','Herzl','21','True'),
('679764381','איתיי','אזולאי','0514978403','2022-10-02','Tel Aviv','Ben Yehuda','78','False');


INSERT INTO flights
(flight_id, airplane_id, manager_id, origin_airport_id, destination_airport_id,
 departure_date, departure_time, arrival_date, arrival_time, flight_status)
VALUES
('FL1704067201','A001','212938746','TLV','LCA','2026-01-05','08:00','2026-01-05','08:55','completed'),
('FL1704067202','A001','849765477','LCA','TLV','2026-01-07','18:00','2026-01-07','19:00','completed'),
('FL1704067203','A003','086839275','TLV','ATH','2026-01-10','09:00','2026-01-10','11:05','completed'),
('FL1704067204','A003','212938746','ATH','TLV','2026-01-12','20:00','2026-01-12','22:10','completed'),
('FL1704067205','A005','849765477','TLV','FCO','2026-01-30','07:00','2026-01-30','10:20','active'),
('FL1706745601','A005','212938746','FCO','TLV','2026-02-03','16:00','2026-02-03','19:30','active'),
('FL1706745602','A007','086839275','TLV','CDG','2026-02-06','06:30','2026-02-06','11:20','full'),
('FL1706745603','A007','849765477','CDG','TLV','2026-02-09','14:00','2026-02-09','19:05','active'),
('FL1706745604','A009','212938746','TLV','LHR','2026-02-15','09:00','2026-02-15','14:15','system cancellation'),
('FL1706745605','A009','086839275','LHR','TLV','2026-02-18','17:00','2026-02-18','22:30','active'),
('FL1709251201','A011','212938746','TLV','MAD','2026-03-02','08:00','2026-03-02','12:45','active'),
('FL1709251202','A011','849765477','MAD','TLV','2026-03-05','15:00','2026-03-05','19:55','active'),
('FL1709251203','A013','086839275','TLV','BER','2026-03-10','07:30','2026-03-10','11:40','active'),
('FL1709251204','A013','212938746','BER','TLV','2026-03-13','18:00','2026-03-13','22:25','system cancellation'),
('FL1709251205','A015','849765477','TLV','JFK','2026-03-22','10:00','2026-03-22','21:45','active'),
('FL1711929601','A015','212938746','JFK','TLV','2026-04-02','22:00','2026-04-03','09:20','active'),
('FL1711929602','A002','086839275','TLV','DXB','2026-04-06','09:00','2026-04-06','12:35','active'),
('FL1711929603','A002','849765477','DXB','TLV','2026-04-09','18:00','2026-04-09','21:50','active'),
('FL1711929604','A004','212938746','TLV','BKK','2026-04-15','23:00','2026-04-16','09:30','active'),
('FL1711929605','A004','086839275','BKK','TLV','2026-04-20','11:00','2026-04-20','21:10','active');

INSERT INTO pilots_in_flight (flight_id, pilot_id) VALUES
-- LCA
('FL1704067201','044369957'),
('FL1704067201','870831727'),

('FL1704067202','044369957'),
('FL1704067202','870831727'),

-- ATH
('FL1704067203','467065627'),
('FL1704067203','653755646'),

('FL1704067204','467065627'),
('FL1704067204','653755646'),

-- FCO
('FL1704067205','663193149'),
('FL1704067205','467065627'),

('FL1706745601','663193149'),
('FL1706745601','467065627'),

-- CDG
('FL1706745602','777014363'),
('FL1706745602','876036690'),

('FL1706745603','777014363'),
('FL1706745603','876036690'),

-- MAD
('FL1709251201','044369957'),
('FL1709251201','348734714'),

('FL1709251202','044369957'),
('FL1709251202','348734714'),

-- BER
('FL1709251203','876036690'),
('FL1709251203','777014363'),

-- JFK (ארוך – 3 טייסים)
('FL1709251205','044369957'),
('FL1709251205','135182337'),
('FL1709251205','777014363'),

('FL1711929601','044369957'),
('FL1711929601','135182337'),
('FL1711929601','777014363'),

-- DXB
('FL1711929602','348734714'),
('FL1711929602','467065627'),

('FL1711929603','348734714'),
('FL1711929603','467065627'),

-- BKK (ארוך – 3 טייסים)
('FL1711929604','044369957'),
('FL1711929604','135182337'),
('FL1711929604','777014363'),

('FL1711929605','044369957'),
('FL1711929605','135182337'),
('FL1711929605','777014363');


INSERT INTO flight_attendants_in_flight (flight_id, attendant_id) VALUES
-- LCA
('FL1704067201','133412328'),
('FL1704067201','296717565'),
('FL1704067201','821465840'),
('FL1704067201','533963605'),

('FL1704067202','133412328'),
('FL1704067202','296717565'),
('FL1704067202','821465840'),
('FL1704067202','533963605'),

-- ATH
('FL1704067203','161172400'),
('FL1704067203','394210470'),
('FL1704067203','133412328'),

('FL1704067204','161172400'),
('FL1704067204','394210470'),
('FL1704067204','133412328'),

-- FCO
('FL1704067205','296717565'),
('FL1704067205','533963605'),
('FL1704067205','821465840'),
('FL1704067205','431713900'),

('FL1706745601','296717565'),
('FL1706745601','533963605'),
('FL1706745601','821465840'),
('FL1706745601','431713900'),

-- CDG
('FL1706745602','533963605'),
('FL1706745602','296717565'),
('FL1706745602','821465840'),
('FL1706745602','431713900'),

('FL1706745603','533963605'),
('FL1706745603','296717565'),
('FL1706745603','821465840'),
('FL1706745603','431713900'),

-- MAD
('FL1709251201','133412328'),
('FL1709251201','821465840'),
('FL1709251201','394210470'),

('FL1709251202','133412328'),
('FL1709251202','821465840'),
('FL1709251202','394210470'),

-- BER
('FL1709251203','133412328'),
('FL1709251203','296717565'),
('FL1709251203','533963605'),

-- JFK (ארוך – 6 דיילים)
('FL1709251205','133412328'),
('FL1709251205','296717565'),
('FL1709251205','821465840'),
('FL1709251205','533963605'),
('FL1709251205','394210470'),
('FL1709251205','758692617'),

('FL1711929601','133412328'),
('FL1711929601','296717565'),
('FL1711929601','821465840'),
('FL1711929601','533963605'),
('FL1711929601','394210470'),
('FL1711929601','758692617'),

-- DXB
('FL1711929602','296717565'),
('FL1711929602','533963605'),
('FL1711929602','821465840'),
('FL1711929602','431713900'),

('FL1711929603','296717565'),
('FL1711929603','533963605'),
('FL1711929603','821465840'),
('FL1711929603','431713900'),

-- BKK (ארוך – 6 דיילים)
('FL1711929604','133412328'),
('FL1711929604','821465840'),
('FL1711929604','394210470'),
('FL1711929604','533963605'),
('FL1711929604','296717565'),
('FL1711929604','758692617'),

('FL1711929605','133412328'),
('FL1711929605','821465840'),
('FL1711929605','394210470'),
('FL1711929605','533963605'),
('FL1711929605','296717565'),
('FL1711929605','758692617');


DELIMITER $$

CREATE PROCEDURE generate_seats_for_all_flights()
BEGIN
    DECLARE done INT DEFAULT 0;

    DECLARE v_flight_id VARCHAR(45);
    DECLARE v_airplane_size VARCHAR(45);
    DECLARE v_destination VARCHAR(45);
    DECLARE v_status VARCHAR(45);

    DECLARE v_rows INT;
    DECLARE v_cols INT;
    DECLARE v_business_rows INT;

    DECLARE r INT;
    DECLARE c INT;
    DECLARE seat_col CHAR(1);
    DECLARE seat_class VARCHAR(45);
    DECLARE seat_price DECIMAL(10,2);

    DECLARE flight_cursor CURSOR FOR
        SELECT f.flight_id, a.airplane_size, f.destination_airport_id, f.flight_status
        FROM flights f
        JOIN airplanes a ON f.airplane_id = a.airplane_id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN flight_cursor;

    flight_loop: LOOP
        FETCH flight_cursor
        INTO v_flight_id, v_airplane_size, v_destination, v_status;

        IF done = 1 THEN
            LEAVE flight_loop;
        END IF;

        -- לא מייצרים מושבים לטיסה מבוטלת
        IF v_status = 'system cancellation' THEN
            ITERATE flight_loop;
        END IF;

        -- קביעת מבנה המטוס
        IF v_airplane_size = 'big' THEN
            SET v_rows = 30;
            SET v_cols = 6;
            SET v_business_rows = 3;
        ELSE
            SET v_rows = 15;
            SET v_cols = 4;
            SET v_business_rows = 0;
        END IF;

        SET r = 1;
        WHILE r <= v_rows DO
            SET c = 0;
            WHILE c < v_cols DO
                SET seat_col = CHAR(65 + c); -- A,B,C...

                IF r <= v_business_rows THEN
                    SET seat_class = 'business';
                ELSE
                    SET seat_class = 'economy';
                END IF;

                -- מחיר לפי יעד
                IF v_destination = 'LCA' THEN
                    SET seat_price = IF(seat_class = 'business', 350, 120);
                ELSEIF v_destination = 'ATH' THEN
                    SET seat_price = IF(seat_class = 'business', 500, 180);
                ELSEIF v_destination IN ('FCO','MAD','BER') THEN
                    SET seat_price = IF(seat_class = 'business', 700, 250);
                ELSEIF v_destination IN ('CDG','LHR') THEN
                    SET seat_price = IF(seat_class = 'business', 850, 300);
                ELSEIF v_destination = 'DXB' THEN
                    SET seat_price = IF(seat_class = 'business', 1100, 400);
                ELSEIF v_destination = 'JFK' THEN
                    SET seat_price = IF(seat_class = 'business', 1800, 650);
                ELSEIF v_destination = 'BKK' THEN
                    SET seat_price = IF(seat_class = 'business', 2000, 700);
                ELSE
                    SET seat_price = IF(seat_class = 'business', 900, 300);
                END IF;

                INSERT INTO seats (
                    seat_row,
                    seat_col,
                    flight_id,
                    seat_class,
                    price,
                    availability
                )
                VALUES (
                    r,
                    seat_col,
                    v_flight_id,
                    seat_class,
                    seat_price,
                    'available'
                );

                SET c = c + 1;
            END WHILE;
            SET r = r + 1;
        END WHILE;

    END LOOP;

    CLOSE flight_cursor;
END$$

DELIMITER ;


CALL generate_seats_for_all_flights();


INSERT INTO reservations
(reservation_code, flight_id, registered_user_email, guest_email,
 reservation_status, reservation_date, reservation_time,
 business_class_cost, economy_class_cost)
VALUES
('R1709000001','FL1704067205','liam@gmail.com',NULL,
 'active','2026-01-01','10:15',0,250),
('R1709000002','FL1706745601',NULL,'alex@gmail.com',
 'active','2026-02-01','11:30',0,250),
('R1709000003','FL1706745603','noa@gmail.com',NULL,
 'cancelled by customer','2026-02-03','14:10',0,300),
('R1709000004','FL1709251204',NULL,'emma@gmail.com',
 'system cancellation','2026-03-01','09:00',0,0),
('R1709000005','FL1704067201','maya@gmail.com',NULL,
 'completed','2026-01-06','18:20',0,180),
('R1709000006','FL1704067202',NULL,'luca@gmail.com',
 'completed','2026-01-07','17:00',0,180),
('R1709000101','FL1706745602','eden@gmail.com',NULL,
 'completed','2026-02-05','08:00',0,120),
('R1709000102','FL1706745602',NULL,'nina@gmail.com',
 'completed','2026-02-05','08:02',0,120),
('R1709000103','FL1706745602','amit@gmail.com',NULL,
 'completed','2026-02-05','08:04',0,120),
('R1709000201','FL1709251205','shira@gmail.com',NULL,
 'active','2026-03-15','12:30',1800,0),
('R1709000202','FL1711929602',NULL,'ava@gmail.com',
 'active','2026-04-05','16:45',1100,0);
 
 

UPDATE seats
SET availability = 'booked',
    reservation_code = 'R1709000001'
WHERE flight_id = 'FL1704067205'
  AND seat_row = 12
  AND seat_col = 'A';

UPDATE seats
SET availability = 'booked',
    reservation_code = 'R1709000002'
WHERE flight_id = 'FL1706745601'
  AND seat_row = 14
  AND seat_col = 'C';

UPDATE seats
SET availability = 'booked',
    reservation_code = 'R1709000005'
WHERE flight_id = 'FL1704067201'
  AND seat_row = 10
  AND seat_col = 'B';

UPDATE seats
SET availability = 'booked',
    reservation_code = 'R1709000006'
WHERE flight_id = 'FL1704067202'
  AND seat_row = 11
  AND seat_col = 'D';

UPDATE seats
SET availability = 'booked',
    reservation_code = 'R1709000101'
WHERE flight_id = 'FL1706745602'
  AND seat_row = 15
  AND seat_col = 'A';

UPDATE seats
SET availability = 'booked',
    reservation_code = 'R1709000102'
WHERE flight_id = 'FL1706745602'
  AND seat_row = 15
  AND seat_col = 'B';

UPDATE seats
SET availability = 'booked',
    reservation_code = 'R1709000103'
WHERE flight_id = 'FL1706745602'
  AND seat_row = 15
  AND seat_col = 'C';

UPDATE seats
SET availability = 'booked',
    reservation_code = 'R1709000201'
WHERE flight_id = 'FL1709251205'
  AND seat_row = 2
  AND seat_col = 'A';

UPDATE seats
SET availability = 'booked',
    reservation_code = 'R1709000202'
WHERE flight_id = 'FL1711929602'
  AND seat_row = 1
  AND seat_col = 'C';



USE flytau;

SELECT * FROM reservations;
SELECT * FROM airplanes
WHERE airplane_size= 'big';
SELECT * FROM flights 
WHERE flight_status = 'full';
 SELECT * FROM registered_users;
SELECT * FROM flights;
SELECT * FROM managers;
SELECT * FROM pilots;
SELECT * FROM airplanes;
