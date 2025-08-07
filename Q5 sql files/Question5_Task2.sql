SELECT r.RobberId, r.Nickname, s.Description
FROM Robbers r
JOIN (
    SELECT hs.RobberId, hs.SkillId
    FROM hasskills hs
    WHERE (hs.RobberId, hs.Preference) IN (
        SELECT RobberId, MIN(Preference)
        FROM hasskills
        GROUP BY RobberId
        HAVING COUNT(*) >= 2
    )
) AS fs
ON r.RobberId = fs.RobberId
JOIN Skills s ON fs.SkillId = s.SkillId;
