-- Consulta SQL para actualizar el salario de un empleado
UPDATE employees
SET salary = ?
WHERE employee_id = ?;