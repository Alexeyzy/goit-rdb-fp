CREATE TABLE IF NOT EXISTS countries (id INT AUTO_INCREMENT PRIMARY KEY,entity VARCHAR(255),code VARCHAR(50));
    
INSERT INTO countries (entity, code) SELECT DISTINCT Entity, Code FROM infectious_cases;

CREATE TABLE IF NOT EXISTS infectious_cases_normalized (id INT AUTO_INCREMENT PRIMARY KEY, country_id INT,
    year INT, Number_rabies FLOAT,FOREIGN KEY (country_id) REFERENCES countries(id));

INSERT INTO infectious_cases_normalized (country_id, year, Number_rabies)
SELECT c.id,ic.Year, CAST(ic.Number_rabies AS FLOAT)
FROM infectious_cases ic
JOIN countries c 
ON ic.Entity = c.entity AND ic.Code = c.code
WHERE ic.Number_rabies IS NOT NULL 
AND ic.Number_rabies != '';

SELECT (SELECT COUNT(*) FROM infectious_cases) AS infectious_cases_count,
    (SELECT COUNT(*) FROM countries) AS countries_count,
    (SELECT COUNT(*) FROM infectious_cases_normalized) AS normalized_count;
