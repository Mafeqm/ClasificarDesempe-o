DELIMITER $$

CREATE FUNCTION ClasificarDesempeño(estudiante_id INT)
RETURNS VARCHAR(20)
READS SQL DATA
BEGIN
    DECLARE v_promedio DECIMAL(4,2);
    DECLARE v_resultado VARCHAR(20);

    -- 1. Calcular el promedio de las notas del estudiante
    SELECT AVG(nota) INTO v_promedio
    FROM notas
    WHERE id_estudiante = estudiante_id;

    -- 2. Evaluar el promedio según los criterios solicitados
    IF v_promedio IS NULL THEN
        SET v_resultado = 'Sin Notas';
    ELSEIF v_promedio < 3.0 THEN
        SET v_resultado = 'Bajo';
    ELSEIF v_promedio <= 4.0 THEN
        SET v_resultado = 'Aceptable';
    ELSE
        SET v_resultado = 'Sobresaliente';
    END IF;

    -- 3. Retornar la clasificación
    RETURN v_resultado;
END$$

DELIMITER ;