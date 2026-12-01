DROP TABLE Club CASCADE CONSTRAINTS;
CREATE TABLE club (
  ClubId    varchar2(9) not null, 
  ClubName   varchar2(26) not null,
  ClubType   varchar2(15),
  ClubTime   varchar2(4),
  ClubDay    varchar2(4) not null,
  ClubBuidingId     varchar2(15), 
  Constraint ClubMeetUp Unique (ClubTime, ClubDay),
  primary key (ClubId),
  foreign key (ClubBuildingId) references (BuildingId)
  );