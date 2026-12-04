# Proyecto Final - Reservación de Espacios

Es una aplicación de reservación de espacios universitarios. Este permite hacer reservas de aulas, cubículos, laboratorios o instalaciones deportivas en ciertos días y en cierto horario

El usuario registra una solicitud indicando espacio, fecha, horario y número de asistentes. 
El operador revisa la solicitud, autoriza su utilización y registra el inicio y finalización del servicio. 
La ubicación identifica el espacio solicitado y las imágenes permiten registrar sus condiciones


# Requerimientos

NOTA: Para utilizar la página web es necesario activar el contenido no seguro en el navegador

Referencia: https://stackoverflow.com/questions/18321032/how-to-get-chrome-to-allow-mixed-content

Referencia 2: https://experienceleague.adobe.com/en/docs/target/using/experiences/vec/troubleshoot-composer/mixed-content

Se debe tener instalado lo siguiente para poder ejecutar el programa

- Flutter
- NodeJS

Antes de probar el codigo se debe entrar al frontend dentro de un CLI
> ./ProyectoFinal-ReservacionDeEspacios/Frontend/

Y ejecutar el siguiente comando para instalar las librerias necesarias
> flutter pub get

El backend, por default, ya esta desplegado en un servidor, por lo que no es necesario hacer nada.
En caso de querer ejecutar como localhost se debe hacer lo siguiente:

- En el backend, al igual que en el front, se navega hacia este dentro de un CLI
	 - >./ProyectoFinal-ReservacionDeEspacios/Backend/

- Y se ejecuta este comando para los modulos necesarios para que funcione el back dentro de un Localhost

	-  > npm install

Para la BD en localhost, se deben seguir los siguientes pasos

- Con un servidor de MySQL, abrir una conexion (Ya sea con PHPMyAdmin o MySQL Workbench).
- Dentro de esa conexion, importar los archivos SQL
    - Primero importar "DB_Creacion" para crear la BD y las tablas
    - Despues importar "DB_Configuracion_ejemplos.sql" para llenar las tablas de registrsos
- Ambos archivos estan guardados dentro de ./Backend/SQL

## Ejecucion

Para ejecutar el proyecto, se debe seguir lo siguiente

1. Entrar al frontend dentro de una consola

	    > ./ProyectoFinal-ReservacionDeEspacios/Frontend/
	 
2. Ejecutar lo siguiente.

	    > flutter run -d {Dispositivo que se va a usar (Windows, Chrome, Edge, Celular)}

3. Si se ejecuta como local host Entrar al back.

        > ./ProyectoFinal-ReservacionDeEspacios/Backend/

    3.1. Ejecutar lo siguiente
    
        > npm start dev

Nota: la conexion a la BD local debe de estar activa

## Acceso

Como usuario:
   - Se debe registrar una cuenta desde cero

Como administrador: 
- Usar el usuario "Irving Cardona Camacho" con la contraseña 12345

## Creditos

 - A. E. Dominguez Estrada: Frontend
 - Diego Emilio Venegas Flores: Frontend
 - Fernando Davalos Gutierrez: Backend y BD
 - Oziel: Backend y servicios
