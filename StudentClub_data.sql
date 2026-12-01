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
    (1,'Dau','Andrew','W','10-NOV-2004',1);
INSERT INTO member VALUES
    (2,'Richards','John','D','08-DEC-2004',2);
INSERT INTO member VALUES
    (3,'Sake','Tim','T','20-JUN-2004',3);
INSERT INTO member VALUES
    (4,'Wong','Jake','W','10-OCT-2004',4);
INSERT INTO member VALUES
    (5,'Fire','Arson','V','21-NOV-2004',5);
INSERT INTO member VALUES
    (6,'Water','Whis','W','18-DEC-2004',6);
INSERT INTO member VALUES
    (7,'Smith','Timothy','R','16-JAN-2004',7);
INSERT INTO member VALUES
    (8,'Kazmucha','Joan','Y','14-FEB-2004',1);
INSERT INTO member VALUES
    (9,'Lam','Neil','NULL','12-MAR-2004',2);
INSERT INTO member VALUES
    (10,'Welsch','Vladimir','J','15-JUL-2004',3);
INSERT INTO member VALUES
    (11,'Giffon','Mitchell','T','16-JUN-2005',4);
INSERT INTO member VALUES
    (12,'Dau','Mary','L','17-AUG-2005',5);
INSERT INTO member VALUES
    (13,'Dau','William','A','18-SEP-2005',6);
INSERT INTO member VALUES
    (14,'Klein','Karen','L','19-JUL-2005',7);
INSERT INTO member VALUES
    (15,'Deninger','Jamey','H','20-JUN-2006',1);
INSERT INTO member VALUES
    (16,'Hernandez','Angel','U','25-NOV-2006',2);
INSERT INTO member VALUES
    (17,'Smithson','Sam','P','28-NOV-2006',3);
INSERT INTO member VALUES
    (18,'Mason','Perry','L','30-NOV-2007',4);
INSERT INTO member VALUES
    (19,'DeBoer','Abigail','A','03-JAN-2007',5);
INSERT INTO member VALUES
    (20,'Morgens','Emmeline','A','02-APR-2007',6);
--Member Data End

<<<<<<< HEAD

--Events Data Start Andrew
=======
--Events Data Start 
>>>>>>> ffc8e95e230b82b8a59730ace48e860d3cc215a8
INSERT INTO events VALUES
    ('Chess Night',3,'Saturday','19:00','357023828',35);
INSERT INTO events VALUES
    ('Pride BBQ',4,'Friday','21:00','482058135',14);
INSERT INTO events VALUES
    ('NYC Trip',5,'Monday','11:00','682872063',03);
INSERT INTO events VALUES
    ('Stock Analysis Night',6,'Tuesday','10:30','102345832',09);
INSERT INTO events VALUES
    ('BasketBall PIG Tournament',7,'Saturday','10:00','581205129',12);
INSERT INTO events VALUES
    ('Business Meeting',4,'Thursday','18:00','102345832',09);
INSERT INTO events VALUES
    ('Ellipsis GBM',3,'Wednesday','23:00','295837311',21);
INSERT INTO events VALUES
    ('Basketball GBM',5,'Sunday','06:00','581205129',15);
INSERT INTO events VALUES
    ('Pride GBM',6,'Monday','13:00','482058135',09);
INSERT INTO events VALUES
    ('Anime Club GBM',7,'Saturday','23:30','692875752',99);
<<<<<<< HEAD
--Events Data End Andrew

DROP TABLE MEMBERSHIP CASCADE CONSTRAINTS;
CREATE TABLE MEMBERSHIP (
    StudentId  varchar2(9) not null,
    ClubId     varchar2(9) not null,
    primary key (StudentId, ClubId),
    foreign key (StudentId) references MEMBER(StudentId),
    foreign key (ClubId)    references CLUB(ClubId)
);

=======
--Events Data End
>>>>>>> ffc8e95e230b82b8a59730ace48e860d3cc215a8
