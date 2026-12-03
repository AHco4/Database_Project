DROP TABLE LOCATION CASCADE CONSTRAINTS;
CREATE TABLE LOCATION (
    BuildingId     varchar2(15) not null,
    BuildingName   varchar2(100) not null,
    BuildingCampus varchar2(30) not null,
    primary key (BuildingId)
);

DROP TABLE CLUB CASCADE CONSTRAINTS;
CREATE TABLE CLUB (
    ClubId          varchar2(9) not null,
    ClubName        varchar2(26) not null,
    ClubType        varchar2(20) not null,
    ClubTime        varchar2(6) not null,
    ClubDay         varchar2(10) not null,
    ClubBuildingId  varchar2(15) not null,
    constraint ClubMeetUp unique (ClubTime, ClubDay),
    primary key (ClubId),
    foreign key (ClubBuildingId) references LOCATION(BuildingId)
);

DROP TABLE MEMBER CASCADE CONSTRAINTS;
CREATE TABLE MEMBER (
    StudentId varchar2(9) not null,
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
    EBoardClubId    varchar2(9) not null,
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
    EventId       varchar2(9) not null,
    EventName     varchar2(25) not null,
    EventLocation varchar2(15) not null,
    EventDay      varchar2(10) not null,
    EventTime     varchar2(6) not null,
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
    ClubId           varchar2(9) not null,
    Primary_Source   varchar2(15) not null,
    Secondary_Source varchar2(15) not null,
    Total            number(12,2) not null,
    primary key (ClubId),
    foreign key (ClubId) references CLUB(ClubId)
);