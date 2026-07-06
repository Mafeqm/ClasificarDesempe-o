SELECT 
    id_estudiante, 
    ROUND(AVG(nota), 2) AS Promedio, -- Opcional, para verificar la lógica
    ClasificarDesempeño(id_estudiante) AS Clasificacion
FROM 
    notas
GROUP BY 
    id_estudiante;