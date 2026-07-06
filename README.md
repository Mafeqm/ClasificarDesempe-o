# Reto: Evaluación de Desempeño Académico con UDF en MySQL

¡Hola! En este repositorio comparto mi solución al reto de automatización de clasificaciones académicas en MySQL utilizando funciones definidas por el usuario (UDF). El objetivo es calcular el promedio de notas de los estudiantes de forma dinámica y categorizar su rendimiento.

---

## 🚀 Estructura del Proyecto

El script realiza los siguientes pasos de manera ordenada:
1. **Creación de la base de datos** `institucion_educativa` y la tabla `notas`.
2. **Inserción de datos de prueba** para verificar todos los casos límite del reto.
3. **Definición de la función almacenada** `ClasificarDesempeño`.
4. **Consulta final (DQL)** para proyectar los resultados integrando la función.

---

## 📊 Evidencia de Funcionamiento

Ejecuté todo el script en MySQL Workbench y la lógica condicional funciona a la perfección, manejando correctamente las agrupaciones y las respuestas esperadas para cada rango de notas.

Aquí se puede ver la salida del `SELECT` junto con el historial de comandos ejecutados en verde:

![Resultados del script y tabla de desempeño](img/image.png)

---

🧠 Justificación Técnica: ¿Por qué NOT DETERMINISTIC?
Para este reto configuré la función especificando la opción READS SQL DATA (que por defecto la marca como NOT DETERMINISTIC en MySQL). Mis argumentos técnicos para esta decisión son:

Dependencia de datos externos: Una función es determinista solo si al pasarle un parámetro, el resultado es siempre idéntico (como una operación matemática simple). En este caso, la función depende completamente de las filas de la tabla notas.

Variabilidad en el tiempo: Si consulto el estudiante 1 hoy, su promedio da 2.5 ('Bajo'). Pero si mañana un profesor le añade un 5.0 en otra materia, el parámetro de entrada sigue siendo el ID 1, pero su clasificación cambiará.

Evitar datos obsoletos: Al no ser determinista, le indicamos al optimizador de MySQL que no guarde los resultados en caché de forma permanente, obligándolo a consultar la tabla real cada vez. Esto evita lecturas erróneas si las notas llegan a actualizarse.