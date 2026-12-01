--Building Data Start
INSERT INTO location VALUES
    (1,'St. Mary Hall','West Campus');
INSERT INTO location VALUES
    (2,'Garey Hall','West Campus');
INSERT INTO location VALUES
    (3,'Drosdick','Main Campus');
INSERT INTO location VALUES
    (4,'Bartley Hall','Main Campus');
INSERT INTO location VALUES
    (5,'White Hall','Main Campus');
INSERT INTO location VALUES
    (6,'Driscoll','Main Campus');
INSERT INTO location VALUES
    (7,'Mendel Hall','Main Campus');
--Building Data End
<<<<<<< Updated upstream
/* CLUB 
ClubId (Primary Key) 
ClubName  
ClubType 
ClubTime – Composite Key w/ Day and Time 
ClubBuildingID 
*/
--Club Data Start
INSERT INTO club VALUES
    ('102345832', 'Business Analytics Society', 'Academic', '17:00', 'Wednesday', 4);
INSERT INTO club VALUES
    ('357023828', 'Black Student Union', 'Cultural', '17:00', 'Thursday', 6);
INSERT INTO club VALUES
    ('482058135', 'VU Pride', 'Cultural', '18:00', 'Monday', 1);
INSERT INTO club VALUES
    ('682872063',  'Beta Theta Phi', 'Fraternity', '17:00', 'Monday', 3);
INSERT INTO club VALUES
    ('692875752', 'Anime Club', 'Student Interest', '19:00', 'Friday', 4);
INSERT INTO club VALUES
    ('581205129', 'Basketball', 'Sports', '17:00', 'Friday', 2);
INSERT INTO club VALUES
    ('295837311', 'Ellipsis', 'Media', '17:00', 'Tuesday', 7);
--Club Data End
/*
FUNDING 
ClubId  
Primary_Source 
Secondary_Source 
Total 
*/
--Funding Data Start
INSERT INTO funding VALUES
    ('102345832', 'Cat Cabs', 'Scholarship', 10000);
INSERT INTO funding VALUES
    ('357023828', 'Donations', 'Cat Cabs', 15472);
INSERT INTO funding VALUES
    ('482058135', 'Cat Cabs', 'Donations', 9835);
INSERT INTO funding VALUES
    ('682872063', 'Sponsorships', 'Donations', 21643);
INSERT INTO funding VALUES
    ('692875752', 'Cat Cabs', 'Donations', 3000);
INSERT INTO funding VALUES
    ('581205129', 'Donations', 'Sponsorships', 6813);
INSERT INTO funding VALUES
    ('295837311', 'Scholarship', 'Cat Cabs', 7243);
--Funding Data End    

--Building Data Start
INSERT INTO location VALUES
    (1,'St. Mary Hall','West Campus');
INSERT INTO location VALUES
    (2,'Garey Hall','West Campus');
INSERT INTO location VALUES
    (3,'Drosdick','Main Campus');
INSERT INTO location VALUES
    (4,'Bartley Hall','Main Campus');
INSERT INTO location VALUES
    (5,'White Hall','Main Campus');
INSERT INTO location VALUES
    (6,'Driscoll','Main Campus');
INSERT INTO location VALUES
    (7,'Mendel Hall','Main Campus');
--Building Data End

--Member Data Start
INSERT INTO member VALUES
    (1,'Dau','Andrew','W','10-NOV-2004');
INSERT INTO member VALUES
    (2,'Richards','John','D','08-DEC-2004');
INSERT INTO member VALUES
    (3,'Sake','Tim','T','20-JUN-2004');
INSERT INTO member VALUES
    (4,'Wong','Jake','W','10-OCT-2004');
INSERT INTO member VALUES
    (5,'Fire','Arson','V','21-NOV-2004');
INSERT INTO member VALUES
    (6,'Water','Whis','W','18-DEC-2004');
INSERT INTO member VALUES
    (7,'Smith','Timothy','R','16-JAN-2004');
INSERT INTO member VALUES
    (8,'Kazmucha','Joan','Y','14-FEB-2004');
INSERT INTO member VALUES
    (9,'Lam','Neil','NULL','12-MAR-2004');
INSERT INTO member VALUES
    (10,'Welsch','Vladimir','J','15-JUL-2004');
INSERT INTO member VALUES
    (11,'Giffon','Mitchell','T','16-JUN-2005');
INSERT INTO member VALUES
    (12,'Dau','Mary','L','17-AUG-2005');
INSERT INTO member VALUES
    (13,'Dau','William','A','18-SEP-2005');
INSERT INTO member VALUES
    (14,'Klein','Karen','L','19-JUL-2005');
INSERT INTO member VALUES
    (15,'Deninger','Jamey','H','20-JUN-2006');
INSERT INTO member VALUES
    (16,'Hernandez','Angel','U','25-NOV-2006');
INSERT INTO member VALUES
    (17,'Smithson','Sam','P','28-NOV-2006');
INSERT INTO member VALUES
    (18,'Mason','Perry','L','30-NOV-2007');
INSERT INTO member VALUES
    (19,'DeBoer','Abigail','A','03-JAN-2007');
INSERT INTO member VALUES
    (20,'Morgens','Emmeline','A','02-APR-2007');
--Member Data End

INSERT INTO membership VALUES
    (17, '581205129');
INSERT INTO membership VALUES
    (8, '482058135');
INSERT INTO membership VALUES
    (4, '692875752');
INSERT INTO membership VALUES
    (1, '682872063'); 
INSERT INTO membership VALUES
    (4, '102345832');
INSERT INTO membership VALUES
    (9, '682872063'); 
INSERT INTO membership VALUES
    (20, '357023828');
INSERT INTO membership VALUES
    (10, '482058135');
INSERT INTO membership VALUES
    (16, '581205129');
INSERT INTO membership VALUES
    (19, '692875752');
INSERT INTO membership VALUES
    (6, '357023828');
INSERT INTO membership VALUES
    (3, '682872063'); 
INSERT INTO membership VALUES
    (2, '295837311');
INSERT INTO membership VALUES
    (11, '102345832');
INSERT INTO membership VALUES
    (15, '581205129');
INSERT INTO membership VALUES
    (13, '682872063'); 
INSERT INTO membership VALUES
    (5, '357023828');

--Events Data Start Andrew

--Events Data Start 
INSERT INTO events VALUES
    (1, 'Chess Night',3,'Saturday','19:00','357023828',35);
INSERT INTO events VALUES
    (2, 'Pride BBQ',4,'Friday','21:00','482058135',14);
INSERT INTO events VALUES
    (3, 'NYC Trip',5,'Monday','11:00','682872063',03);
INSERT INTO events VALUES
    (4, 'Stock Analysis Night',6,'Tuesday','10:30','102345832',09);
INSERT INTO events VALUES
    (5, 'BasketBall PIG Tournament',7,'Saturday','10:00','581205129',12);
INSERT INTO events VALUES
    (6, 'Business Meeting',4,'Thursday','18:00','102345832',09);
INSERT INTO events VALUES
    (7, 'Ellipsis GBM',3,'Wednesday','23:00','295837311',21);
INSERT INTO events VALUES
    (8, 'Basketball GBM',5,'Sunday','06:00','581205129',15);
INSERT INTO events VALUES
    (9, 'Pride GBM',6,'Monday','13:00','482058135',09);
INSERT INTO events VALUES
    (10, 'Anime Club GBM',7,'Saturday','23:30','692875752',99);
--Events Data End

--Events Hosts Data Start
INSERT INTO event_hosts VALUES
    (1,'357023828');
INSERT INTO event_hosts VALUES
    (2,'482058135');
INSERT INTO event_hosts VALUES
    (3,'682872063');
INSERT INTO event_hosts VALUES
    (4,'102345832');
INSERT INTO event_hosts VALUES
    (5,'581205129');
INSERT INTO event_hosts VALUES
    (6,'102345832');
INSERT INTO event_hosts VALUES
    (7,'295837311');
INSERT INTO event_hosts VALUES
    (8,'581205129');
INSERT INTO event_hosts VALUES
    (9,'482058135');
INSERT INTO event_hosts VALUES
    (10,'692875752');
--Events Hosts Data End