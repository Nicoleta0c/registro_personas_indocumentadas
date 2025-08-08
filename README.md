1- Funciones destacadas

Agregar persona: Permite ingresar información rapida y sencilla de la persona indocumentada detectada

Listado dinamico: Muestra todas las personas registradas, con posibilidad de acceder a los detalles para revisar la informacion guardada

Editar datos del agente: Desde la sección “Acerca de” se puede actualizar la foto, nombre, matricula y una frase motivadora 

Eliminar todos los datos: Un boton para borrar todos los registros guardados, garantizando que no quede información sensible 

2- Tecnologías utilizadas

Flutter 

SQLite

Paquetes para manejo de fechas y rutas

3- Cómo usarla

Descarga el apk o clona el repo

Corre flutter pub get para instalar las dependencias

Ejecuta la app en un emulador o dispositivo con flutter run

Desde la pantalla principal, registra personas o revisa los datos guardados

En “Acerca de”, registra o actualiza la información del agente para personalizar la app

Al terminar lautiliza el boton “Borrar Todo” para eliminar los registros y proteger la informacion

apk: https://www.mediafire.com/file/e1jku2w0sdteprt/app-debug.apk/file

Organización del proyecto

4- main.dart: 
db/database_helper.dart: Manejo de la base de datos local

models/persona.dart y models/agente.dart: Definición de los modelos de datos

pages/: Pantallas para registrar, listar, mostrar detalles y sección acerca de
