# UCDigital

Aplicación web desarrollada en **Ruby on Rails** cuyo objetivo es facilitar la búsqueda y compra de **componentes de hardware** para armar computadores según las necesidades del usuario (gaming, trabajo, estudio, etc.).

---

## Usuario, admin

### Usuario

email: "vendedor2@ucdigital.cl",
correo_electronico: "vendedor2@ucdigital.cl",
username: "pc_master",
nombres: "Valentina",
apellidos: "Mora",
numero_telefonico: "+56933334444",
direccion: "Concepcion Centro 456",
rut: "34567890-7",
estado_vendedor: "habilitado",
password: "Vendedor123!"

### Admin

email: "admin@ucdigital.cl",
correo_electronico: "admin@ucdigital.cl",
username: "admin_uc",
nombres: "Camila",
apellidos: "Rojas",
numero_telefonico: "+56911112222",
direccion: "Av. Alameda 100, Santiago",
rut: "12345678-5",
estado_vendedor: "no_vendedor",
password: "Admin12345!"

## Aplicación desplegada

Puedes acceder a la aplicación en el siguiente enlace:

**Render:**  
https://mysite-qzma.onrender.com/

### Para acceder en local:

Correr ./bin/dev
Abrir http://127.0.0.1:3000

---

## Tecnologías utilizadas

- **Ruby**: 4.0.1  
- **Ruby on Rails**  
- **PostgreSQL** (base de datos)  
- **HTML / CSS** para la interfaz web  
- **Git + GitHub** para control de versiones

## Configuracion de Steam

Para habilitar el login con Steam y la sincronizacion de la biblioteca necesitas definir estas variables de entorno:

- `STEAM_WEB_API_KEY`: clave de Steam Web API usada por OmniAuth y por la sincronizacion de juegos.
- `STEAM_API_KEY`: alternativa aceptada por compatibilidad si ya la usabas con ese nombre.

Despues de cambiar el `.env`, reinicia el servidor con `./bin/dev`.

---

## Equipo de desarrollo

| Nombre | GitHub |
|------|------|
| Jose Garcia | josegdotcom |
| Anibal Tebes | pekonami |
| Cristofer Arenas | hchiko |

---


## Descripción del proyecto

**UCDigital** es una plataforma web pensada para ayudar a los usuarios a **seleccionar, comparar y comprar componentes de hardware** para computadores.

La aplicación busca simplificar el proceso de armado de un PC, permitiendo explorar diferentes componentes según el objetivo del usuario, como por ejemplo:

- Computadores para **gaming**
- Equipos para **trabajo o programación**
- Computadores para **uso académico**
- Configuraciones personalizadas

El sistema permite gestionar productos, marcas y compradores, proporcionando una base para futuras funcionalidades como recomendaciones de hardware o configuraciones optimizadas.