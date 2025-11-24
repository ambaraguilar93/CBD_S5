-- CASO 1 Listado de Clientes

SELECT
    LPAD(TO_CHAR(c.numrun, 'FM999G999G999', 'NLS_NUMERIC_CHARACTERS = '',.''') || '-' || c.dvrun, 13, ' ') AS "RUT Cliente",
    INITCAP(c.pnombre || ' ' || c.appaterno) AS "Nombre Cliente",
    UPPER(po.NOMBRE_PROF_OFIC) AS "Profesion Cliente",
    TO_CHAR(c.FECHA_INSCRIPCION, 'DD-MM-YYYY') AS "Fecha de Inscripción",
    c.DIRECCION AS "Direccion Cliente"
FROM CLIENTE c
JOIN PROFESION_OFICIO po ON c.cod_prof_ofic = po.cod_prof_ofic
WHERE c.cod_prof_ofic IN (13, 18)
AND c.cod_tipo_cliente = 10
AND EXTRACT(YEAR FROM c.fecha_inscripcion) >
      (SELECT ROUND(AVG(EXTRACT(YEAR FROM fecha_inscripcion)))
       FROM CLIENTE)
ORDER BY c.numrun ASC;

-- CASO 2 Aumento de credito
DROP TABLE clientes_cupos_compra;

CREATE TABLE clientes_cupos_compra AS
    SELECT 
        UPPER(c.numrun || '-' || c.dvrun) AS "RUT_CLIENTE",
        (EXTRACT(YEAR FROM SYSDATE) - EXTRACT(YEAR FROM c.fecha_nacimiento)) AS "EDAD",
        LPAD( RPAD(TO_CHAR(t.cupo_disp_compra, '$999G999G999', 'NLS_NUMERIC_CHARACTERS = '',.'''), 20 ), 20) AS "CUPO_DISPONIBLE_COMPRA",
        UPPER(tc.nombre_tipo_cliente) AS "TIPO_CLIENTE"
    FROM CLIENTE c
    JOIN TARJETA_CLIENTE t ON c.numrun = t.numrun
    JOIN TIPO_CLIENTE tc ON c.cod_tipo_cliente = tc.cod_tipo_cliente
    WHERE t.cupo_disp_compra >= (
        SELECT MAX(cupo_disp_compra)
        FROM TARJETA_CLIENTE
        WHERE EXTRACT(YEAR FROM fecha_solic_tarjeta) = EXTRACT(YEAR FROM SYSDATE) - 1)
    ORDER BY "EDAD" ASC;
    
SELECT * FROM clientes_cupos_compra;
    




