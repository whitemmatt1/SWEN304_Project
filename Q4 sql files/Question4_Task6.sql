SELECT s.Description, r.RobberId, r.Nickname 
FROM Skills s 
JOIN Hasskills hs ON s.SkillId = hs.SkillId 
JOIN Robbers r ON hs.RobberId = r.RobberId 
ORDER BY s.Description;