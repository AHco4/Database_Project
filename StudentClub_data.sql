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
    
/*
FUNDING 
ClubId  
Primary_Source 
Secondary_Source 
Total 
*/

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
    