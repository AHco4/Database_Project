
--QUERIES FROM ANDREW


-- 1. INSERT: Add Andrew Dau to Business Analytics Society
INSERT INTO MEMBERSHIP (StudentId, ClubId)
VALUES ('1', '102345832');

COMMIT;


-- 2. SEARCH/QUERY: Find clubs in a category and show their meeting location
SELECT c.ClubName,
       c.ClubType,
       c.ClubDay,
       c.ClubTime,
       l.BuildingName,
       l.BuildingCampus
FROM CLUB c
JOIN LOCATION l ON l.BuildingId = c.ClubBuildingId
WHERE LOWER(c.ClubType) = 'cultural'
ORDER BY c.ClubName;


-- 3. RETRIEVE: Get the members of Business Analytics Society
SELECT c.ClubName,
       m.StudentId,
       m.Fname,
       m.Lname
FROM CLUB c
JOIN MEMBERSHIP ms ON ms.ClubId = c.ClubId
JOIN MEMBER m ON m.StudentId = ms.StudentId
WHERE c.ClubId = '102345832'
ORDER BY m.Lname, m.Fname;


--QUERIES FROM ANDREW