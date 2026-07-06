CREATE DATABASE IF NOT EXISTS institucion_educativa;
USE institucion_educativa;

DROP TABLE IF EXISTS notas;

CREATE TABLE notas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_estudiante INT NOT NULL,
    asignatura VARCHAR(50) NOT NULL,
    nota DECIMAL(3,1) NOT NULL
);

INSERT INTO notas (id_estudiante, asignatura, nota) VALUES
(1, 'Matemáticas', 2.0),
(1, 'Historia', 3.0),

(2, 'Matemáticas', 3.0),
(2, 'Historia', 4.0),

(3, 'Matemáticas', 4.5),
(3, 'Historia', 4.7);



DROP FUNCTION IF EXISTS ClasificarDesempeño;

DELIMITER $$

CREATE FUNCTION ClasificarDesempeño(estudiante_id INT)
RETURNS VARCHAR(20)
READS SQL DATA
BEGIN
    DECLARE v_promedio DECIMAL(4,2);
    DECLARE v_resultado VARCHAR(20);

    SELECT AVG(nota) INTO v_promedio
    FROM notas
    WHERE id_estudiante = estudiante_id;

    IF v_promedio IS NULL THEN
        SET v_resultado = 'Sin Notas';
    ELSEIF v_promedio < 3.0 THEN
        SET v_resultado = 'Bajo';
    ELSEIF v_promedio <= 4.0 THEN
        SET v_resultado = 'Aceptable';
    ELSE
        SET v_resultado = 'Sobresaliente';
    END IF;

    RETURN v_resultado;
END$$

DELIMITER ;


SELECT 
    id_estudiante, 
    ROUND(AVG(nota), 2) AS Promedio,
    ClasificarDesempeño(id_estudiante) AS Clasificacion
FROM 
    notas
GROUP BY 
    id_estudiante;