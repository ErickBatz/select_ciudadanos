/*consulta 1: Mostrar los tados de todas las regiones*/
SELECT 
	*
FROM 
	regiones;
	
/*consulta 2: Obtener los datos de todos los municipios*/
SELECT 
	*
FROM 	
	municipios;
	
/*consulta 3: Mostrar todos los municipios ordenados por codigo de departamento*/
SELECT 
	*
FROM 	
	municipios 
	ORDER BY municipios.cod_depto ASC;
	
/*consulta 4:listar los datos de todos los departamentos que pertenecen a la region con nombre SurOriental*/

SELECT  
	departamentos.*,
	regiones.nombre 
FROM 
	departamentos
	INNER JOIN regiones 
	ON	regiones.cod_region = departamentos.cod_region
WHERE regiones.nombre="SurOriental";
	
	
/*Consulta 5: Selecionar a los ciudadanos que pertenecen al municipio con nombre Quetzaltenango, los datos a mostrar
son DPI, nombre, apellido, dirreccion y telefono movil*/
SELECT 
	ciudadanos.dpi,
	CONCAT(ciudadanos.nombre, " ", ciudadanos.apellido) AS Nombre_completo,
	ciudadanos.direccion,
	ciudadanos.tel_movil,
	departamentos.nombre_depto
FROM
	ciudadanos
	INNER JOIN municipios 
	ON municipios.cod_muni = ciudadanos.cod_muni
	INNER JOIN departamentos 
	ON municipios.cod_depto = departamentos.cod_depto
WHERE 
	departamentos.nombre_depto="Quetzaltenango";
	
/*Consulta 6: Mostrar todos los tados de los ciudadanos que tienen el apellido perez*/
SELECT 
	*
FROM 	
	ciudadanos
WHERE apellido LIKE "%Perez%"; 

/*consulta 7: listar a todos los departamentos ordenados por codigo de region */

SELECT
	*
FROM 
	departamentos
ORDER BY departamentos.cod_region ASC;

/*consulta 8:Mostrar los datos de todos los ciudadanos que pertenecen al departamento de escuintla, ordenar los datos por codigo de municipio y apellido*/
SELECT 
	ciudadanos.*,
	departamentos.nombre_depto
FROM 
	ciudadanos
	INNER JOIN municipios
	ON ciudadanos.cod_muni = municipios.cod_muni
	INNER JOIN departamentos
	ON municipios.cod_depto = departamentos.cod_depto
WHERE 
	departamentos.nombre_depto="Escuintla"
ORDER BY municipios.cod_muni ASC, ciudadanos.apellido;

/*consulta 9: Obtener todos los municipios que finalizan por la letra Z*/
SELECT 
	*
FROM 
	municipios 
WHERE nombre_municipio LIKE "%z";

/*consulta 10: Mostrar dpi, nombre completo (concatenar nombre y apellido) y teléfono móvil de los
ciudadanos del municipio Mixco, ordenar los datos por apellido de forma descendente.*/

SELECT 
	ciudadanos.dpi,
	CONCAT(ciudadanos.nombre," ",ciudadanos.apellido),
	ciudadanos.tel_movil,
	municipios.nombre_municipio
FROM 
	ciudadanos
	INNER JOIN municipios
	ON ciudadanos.cod_muni = municipios.cod_muni
	WHERE municipios.nombre_municipio="Mixco"
	ORDER BY ciudadanos.apellido DESC;
	
/*consulta 11:Mostrar todos los ciudadanos que poseen nivel Maestría y pertenecen al departamento
Guatemala, ordenar los datos por código de municipio y apellido. */
SELECT 
	ciudadanos.*,
	departamentos.nombre_depto,
	nivelesacademicos.nombre AS Nivel_Academico
	
FROM 
	nivelesacademicos
	INNER JOIN ciudadanos 
	ON nivelesacademicos.cod_nivel_acad = ciudadanos.cod_nivel_acad
	INNER JOIN municipios 
	ON ciudadanos.cod_muni = municipios.cod_muni
	INNER JOIN departamentos 
	ON municipios.cod_depto = departamentos.cod_depto
	
WHERE nivelesacademicos.nombre="Magister"
	AND 
	departamentos.nombre_depto="Guatemala"
ORDER BY ciudadanos.cod_muni ASC, ciudadanos.apellido ASC;
	
	