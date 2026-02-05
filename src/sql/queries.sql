
SELECT * FROM regions;
SELECT * FROM species;
SELECT * FROM climate;
SELECT * FROM observations;


-- MISSION 1
-- Your query here;

SELECT * FROM observations
LIMIT 10;

-- MISSION 2
-- Your query here;

SELECT DISTINCT region_id FROM observations;

-- MISSION 3
-- Your query here;

SELECT COUNT(DISTINCT species_id) AS total_species FROM observations;

-- MISSION 4
-- Your query here;

SELECT * FROM observations
WHERE region_id = 2;

-- MISSION 5
-- Your query here;
SELECT * FROM observations
WHERE observation_date = '1998-08-08';

-- Level 2 – Aggregation and Sorting

-- 6. Region with the most observations
SELECT region_id, COUNT(*) AS total_observations
FROM observations
GROUP BY region_id
ORDER BY total_observations DESC;

-- 7. Most frequent species
SELECT species_id, COUNT(*) AS total_records
FROM observations
GROUP BY species_id
ORDER BY total_records DESC
LIMIT 5;

-- 8. Species with fewer than 5 records
SELECT species_id, COUNT(*) AS observation_count
FROM observations
GROUP BY species_id
HAVING observation_count < 5
ORDER BY observation_count ASC;

-- 9. Most active observers
SELECT observer, COUNT(*) AS total
FROM observations
GROUP BY observer
ORDER BY total DESC;

-- Level 3 – JOIN

-- 10. Region name per observation
SELECT observations.id, regions.name AS region_name, observations.observation_date
FROM observations
JOIN regions ON observations.region_id = regions.id;

-- 11. Scientific name of each species
SELECT observations.id, species.scientific_name
FROM observations
JOIN species ON observations.species_id = species.id;

-- 12. Most observed species per region
SELECT regions.name AS region, species.scientific_name, COUNT(*) AS total
FROM observations
JOIN species ON observations.species_id = species.id
JOIN regions ON observations.region_id = regions.id
GROUP BY region, species.scientific_name
ORDER BY region, total DESC;