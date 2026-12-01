DROP TABLE LOCATION CASCADE CONSTRAINTS;
CREATE TABLE LOCATION (
    BuildingId     varchar2(9)  not null,
    BuildingName   varchar2(15) not null,
    BuildingCampus varchar2(15) not null,
    primary key (BuildingId)
);

DROP TABLE Club CASCADE CONSTRAINTS;
CREATE TABLE Club (
    ClubId          varchar2(9)  not null,
    ClubName        varchar2(26) not null,
    ClubType        varchar2(15),
    ClubTime        varchar2(6) not null,
    ClubDay         varchar2(10)  not null,
    ClubBuildingId  varchar2(9)  not null,
    constraint ClubMeetUp unique (ClubTime, ClubDay),
    primary key (ClubId),
    foreign key (ClubBuildingId) references LOCATION(BuildingId)
);

DROP TABLE EBOARD CASCADE CONSTRAINTS;
CREATE TABLE EBOARD (
    Position        varchar2(15) not null,
    EBOARDStudentId varchar2(9),          -- FK added below, after member exists
    EBoardClubId    varchar2(9)  not null,
    primary key (Position, EBoardClubId),
    foreign key (EBoardClubId) references Club(ClubId)
);

DROP TABLE member CASCADE CONSTRAINTS;
CREATE TABLE member (
    StudentId       varchar2(9)  not null,
    fname           varchar2(15) not null,
    Lname           varchar2(15) not null,
    minit           varchar2(1),
    bdate           date,
    SpecificClubId  varchar2(9)  not null,
    PositionName    varchar2(15),
    primary key (StudentId),
    foreign key (SpecificClubId) references Club(ClubId),
);

ALTER TABLE EBOARD
    ADD CONSTRAINT fk_eboard_student
    FOREIGN KEY (EBOARDStudentId) REFERENCES member(StudentId);

DROP TABLE EVENTS CASCADE CONSTRAINTS;
CREATE TABLE EVENTS (
    EventId       varchar2(9)  not null,
    EventName      varchar2(25) not null,
    EventLocation  varchar2(9)  not null,   -- now a building ID
    EventDate      date,
    EventTime      varchar2(6),
    Registration   number(2),
    EventClubId    varchar2(9)  not null,
    primary key (EventId),
    foreign key (EventLocation) references LOCATION(BuildingId),
    foreign key (EventClubId) references Club(ClubId)
);

DROP TABLE FUNDING CASCADE CONSTRAINTS;
CREATE TABLE FUNDING (
    ClubId           varchar2(9)  not null,
    Primary_Source   varchar2(15) not null,
    Secondary_Source varchar2(15) not null,
    Total            number(12,2) not null,
    primary key (ClubId),
    foreign key (ClubId) references Club(ClubId)
);

DROP TABLE MEMBERSHIP CASCADE CONSTRAINTS;
CREATE TABLE MEMBERSHIP (
    StudentId  varchar2(9) not null,
    ClubId     varchar2(9) not null,
    primary key (StudentId, ClubId),
    foreign key (StudentId) references MEMBER(StudentId),
    foreign key (ClubId)    references CLUB(ClubId)
);

DROP TABLE EVENT_HOST CASCADE CONSTRAINTS;
CREATE TABLE EVENT_HOST (
    EventId  varchar2(9) not null,
    ClubId   varchar2(9) not null,
    primary key (EventId, ClubId),
    foreign key (EventId) references EVENTS(EventId),
    foreign key (ClubId)  references CLUB(ClubId)
);

