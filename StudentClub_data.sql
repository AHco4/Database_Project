DROP TABLE LOCATION CASCADE CONSTRAINTS;
CREATE TABLE LOCATION (
    BuildingId     varchar2(9)  not null,
    BuildingName   varchar2(100) not null,
    BuildingCampus varchar2(30) not null,
    primary key (BuildingId)
);

DROP TABLE CLUB CASCADE CONSTRAINTS;
CREATE TABLE CLUB (
    ClubId          varchar2(9)  not null,
    ClubName        varchar2(26) not null,
    ClubType        varchar2(20) not null,
    ClubTime        varchar2(6)  not null,
    ClubDay         varchar2(10) not null,
    ClubBuildingId  varchar2(9)  not null,
    constraint ClubMeetUp unique (ClubTime, ClubDay),
    primary key (ClubId),
    foreign key (ClubBuildingId) references LOCATION(BuildingId)
);

DROP TABLE MEMBER CASCADE CONSTRAINTS;
CREATE TABLE MEMBER (
    StudentId varchar2(9)  not null,
    Fname     varchar2(15) not null,
    Lname     varchar2(15) not null,
    Minit     varchar2(1),
    Bdate     date,
    primary key (StudentId)
);

DROP TABLE EBOARD CASCADE CONSTRAINTS;
CREATE TABLE EBOARD (
    Position        varchar2(15) not null,
    EBOARDStudentId varchar2(9),
    EBoardClubId    varchar2(9)  not null,
    primary key (Position, EBoardClubId),
    foreign key (EBOARDStudentId) references MEMBER(StudentId),
    foreign key (EBoardClubId) references CLUB(ClubId)
);

DROP TABLE MEMBERSHIP CASCADE CONSTRAINTS;
CREATE TABLE MEMBERSHIP (
    StudentId varchar2(9) not null,
    ClubId    varchar2(9) not null,
    primary key (StudentId, ClubId),
    foreign key (StudentId) references MEMBER(StudentId),
    foreign key (ClubId) references CLUB(ClubId)
);

DROP TABLE EVENTS CASCADE CONSTRAINTS;
CREATE TABLE EVENTS (
    EventId       varchar2(9)  not null,
    EventName     varchar2(25) not null,
    EventLocation varchar2(9)  not null,
    EventDay      varchar2(10) not null,
    EventTime     varchar2(6)  not null,
    Registration  number(2),
    primary key (EventId),
    foreign key (EventLocation) references LOCATION(BuildingId)
);

DROP TABLE EVENT_HOSTS CASCADE CONSTRAINTS;
CREATE TABLE EVENT_HOSTS (
    EventId varchar2(9) not null,
    ClubId  varchar2(9) not null,
    primary key (EventId, ClubId),
    foreign key (EventId) references EVENTS(EventId),
    foreign key (ClubId) references CLUB(ClubId)
);

DROP TABLE FUNDING CASCADE CONSTRAINTS;
CREATE TABLE FUNDING (
    ClubId           varchar2(9)  not null,
    Primary_Source   varchar2(15) not null,
    Secondary_Source varchar2(15) not null,
    Total            number(12,2) not null,
    primary key (ClubId),
    foreign key (ClubId) references CLUB(ClubId)
);


--Building Data Start
INSERT INTO LOCATION VALUES
    ('1', 'St. Mary Hall', 'West Campus');
INSERT INTO LOCATION VALUES
    ('2', 'Garey Hall', 'West Campus');
INSERT INTO LOCATION VALUES
    ('3', 'Drosdick', 'Main Campus');
INSERT INTO LOCATION VALUES
    ('4', 'Bartley Hall', 'Main Campus');
INSERT INTO LOCATION VALUES
    ('5', 'White Hall', 'Main Campus');
INSERT INTO LOCATION VALUES
    ('6', 'Driscoll', 'Main Campus');
INSERT INTO LOCATION VALUES
    ('7', 'Mendel Hall', 'Main Campus');
--Building Data End


--Club Data Start
INSERT INTO CLUB VALUES
    ('102345832', 'Business Analytics Society', 'Academic', '17:00', 'Wednesday', '4');
INSERT INTO CLUB VALUES
    ('357023828', 'Black Student Union', 'Cultural', '17:00', 'Thursday', '6');
INSERT INTO CLUB VALUES
    ('482058135', 'VU Pride', 'Cultural', '18:00', 'Monday', '1');
INSERT INTO CLUB VALUES
    ('682872063', 'Beta Theta Phi', 'Fraternity', '17:00', 'Monday', '3');
INSERT INTO CLUB VALUES
    ('692875752', 'Anime Club', 'Student Interest', '19:00', 'Friday', '4');
INSERT INTO CLUB VALUES
    ('581205129', 'Basketball', 'Sports', '17:00', 'Friday', '2');
INSERT INTO CLUB VALUES
    ('295837311', 'Ellipsis', 'Media', '17:00', 'Tuesday', '7');
--Club Data End


--Funding Data Start
INSERT INTO FUNDING VALUES
    ('102345832', 'Cat Cabs', 'Scholarship', 10000);
INSERT INTO FUNDING VALUES
    ('357023828', 'Donations', 'Cat Cabs', 15472);
INSERT INTO FUNDING VALUES
    ('482058135', 'Cat Cabs', 'Donations', 9835);
INSERT INTO FUNDING VALUES
    ('682872063', 'Sponsorships', 'Donations', 21643);
INSERT INTO FUNDING VALUES
    ('692875752', 'Cat Cabs', 'Donations', 3000);
INSERT INTO FUNDING VALUES
    ('581205129', 'Donations', 'Sponsorships', 6813);
INSERT INTO FUNDING VALUES
    ('295837311', 'Scholarship', 'Cat Cabs', 7243);
--Funding Data End


--Member Data Start
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('1', 'Dau', 'Andrew', 'W', DATE '2004-11-10');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('2', 'Richards', 'John', 'D', DATE '2004-12-08');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('3', 'Sake', 'Tim', 'T', DATE '2004-06-20');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('4', 'Wong', 'Jake', 'W', DATE '2004-10-10');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('5', 'Fire', 'Arson', 'V', DATE '2004-11-21');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('6', 'Water', 'Whis', 'W', DATE '2004-12-18');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('7', 'Smith', 'Timothy', 'R', DATE '2004-01-16');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('8', 'Kazmucha', 'Joan', 'Y', DATE '2004-02-14');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('9', 'Lam', 'Neil', NULL, DATE '2004-03-12');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('10', 'Welsch', 'Vladimir', 'J', DATE '2004-07-15');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('11', 'Giffon', 'Mitchell', 'T', DATE '2005-06-16');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('12', 'Dau', 'Mary', 'L', DATE '2005-08-17');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('13', 'Dau', 'William', 'A', DATE '2005-09-18');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('14', 'Klein', 'Karen', 'L', DATE '2005-07-19');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('15', 'Deninger', 'Jamey', 'H', DATE '2006-06-20');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('16', 'Hernandez', 'Angel', 'U', DATE '2006-11-25');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('17', 'Smithson', 'Sam', 'P', DATE '2006-11-28');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('18', 'Mason', 'Perry', 'L', DATE '2007-11-30');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('19', 'DeBoer', 'Abigail', 'A', DATE '2007-01-03');
INSERT INTO MEMBER (StudentId, Lname, Fname, Minit, Bdate) VALUES
    ('20', 'Morgens', 'Emmeline', 'A', DATE '2007-04-02');
--Member Data End


--Membership Data Start
INSERT INTO MEMBERSHIP VALUES ('17', '581205129');
INSERT INTO MEMBERSHIP VALUES ('8', '482058135');
INSERT INTO MEMBERSHIP VALUES ('4', '692875752');
INSERT INTO MEMBERSHIP VALUES ('1', '682872063');
INSERT INTO MEMBERSHIP VALUES ('4', '102345832');
INSERT INTO MEMBERSHIP VALUES ('9', '682872063');
INSERT INTO MEMBERSHIP VALUES ('20', '357023828');
INSERT INTO MEMBERSHIP VALUES ('10', '482058135');
INSERT INTO MEMBERSHIP VALUES ('16', '581205129');
INSERT INTO MEMBERSHIP VALUES ('19', '692875752');
INSERT INTO MEMBERSHIP VALUES ('6', '357023828');
INSERT INTO MEMBERSHIP VALUES ('3', '682872063');
INSERT INTO MEMBERSHIP VALUES ('2', '295837311');
INSERT INTO MEMBERSHIP VALUES ('11', '102345832');
INSERT INTO MEMBERSHIP VALUES ('15', '581205129');
INSERT INTO MEMBERSHIP VALUES ('13', '682872063');
INSERT INTO MEMBERSHIP VALUES ('5', '357023828');
--Membership Data End


--Events Data Start
INSERT INTO EVENTS VALUES ('1', 'Chess Night', '3', 'Saturday', '19:00', 35);
INSERT INTO EVENTS VALUES ('2', 'Pride BBQ', '4', 'Friday', '21:00', 14);
INSERT INTO EVENTS VALUES ('3', 'NYC Trip', '5', 'Monday', '11:00', 3);
INSERT INTO EVENTS VALUES ('4', 'Stock Analysis Night', '6', 'Tuesday', '10:30', 9);
INSERT INTO EVENTS VALUES ('5', 'BasketBall PIG Tournament', '7', 'Saturday', '10:00', 12);
INSERT INTO EVENTS VALUES ('6', 'Business Meeting', '4', 'Thursday', '18:00', 9);
INSERT INTO EVENTS VALUES ('7', 'Ellipsis GBM', '3', 'Wednesday', '23:00', 21);
INSERT INTO EVENTS VALUES ('8', 'Basketball GBM', '5', 'Sunday', '06:00', 15);
INSERT INTO EVENTS VALUES ('9', 'Pride GBM', '6', 'Monday', '13:00', 9);
INSERT INTO EVENTS VALUES ('10', 'Anime Club GBM', '7', 'Saturday', '23:30', 99);
--Events Data End

<<<<<<< HEAD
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
=======

--Events Hosts Data Start
INSERT INTO EVENT_HOSTS VALUES ('1', '357023828');
INSERT INTO EVENT_HOSTS VALUES ('2', '482058135');
INSERT INTO EVENT_HOSTS VALUES ('3', '682872063');
INSERT INTO EVENT_HOSTS VALUES ('4', '102345832');
INSERT INTO EVENT_HOSTS VALUES ('5', '581205129');
INSERT INTO EVENT_HOSTS VALUES ('6', '102345832');
INSERT INTO EVENT_HOSTS VALUES ('7', '295837311');
INSERT INTO EVENT_HOSTS VALUES ('8', '581205129');
INSERT INTO EVENT_HOSTS VALUES ('9', '482058135');
INSERT INTO EVENT_HOSTS VALUES ('10', '692875752');
>>>>>>> 207c0e2238770fc35d6bed2ec8e7a6e2cd48446e
--Events Hosts Data End