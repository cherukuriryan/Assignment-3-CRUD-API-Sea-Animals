# Assignment-3-CRUD-API-Sea-Animals
A simple RESTful API built with Spring Boot, JPA, and PostgreSQL.
This API lets users add, view, update, delete, and search for different types of sea animals.

NEW MVC DEMO: https://uncg-my.sharepoint.com/:v:/g/personal/rtcheruk_uncg_edu1/EUFnp0Gyh8ZLvG13g-IpSycBkO1lSWTd9PYf4SJSHWk6Wg?e=lvhd1l

Installation

Clone the repository:
git clone https://github.com/cherukuriryan/Assignment-3-CRUD-API-Sea-Animals.git

Open the project in VS Code 

Run the application:
mvnw.cmd spring-boot:run

The API will start at:
http://localhost:8080

Database Configuration

This project uses Neon PostgreSQL.
In src/main/resources/application.properties, add your connection details:

spring.datasource.url=jdbc:postgresql://your-neon-endpoint/your-db-name
spring.datasource.username=your-username
spring.datasource.password=your-password
spring.jpa.hibernate.ddl-auto=update

API Endpoints

GET /animals
Get a list of all animals.
Example Response:

{
"animalId": 1,
"name": "Sea Turtle",
"description": "Marine reptile that lives in the ocean.",
"category": "Reptile",
"age": 45,
"activeDate": "2025-10-09"
}


GET /animals/{id}
Get a specific animal by ID.
Example Response:

{
"animalId": 1,
"name": "Sea Turtle",
"description": "Marine reptile that lives in the ocean.",
"category": "Reptile",
"age": 45,
"activeDate": "2025-10-09"
}

POST /animals
Add a new animal.
Example Request:

{
"name": "Dolphin",
"description": "A social sea mammal.",
"category": "Mammal",
"age": 8,
"activeDate": "2025-10-09"
}

Example Response:

{
"animalId": 2,
"name": "Dolphin",
"description": "A social sea mammal.",
"category": "Mammal",
"age": 8,
"activeDate": "2025-10-09"
}

PUT /animals/{id}
Update an existing animal.
Example Request:

{
"name": "Green Sea Turtle",
"description": "A long living reptile found in the ocean.",
"category": "Reptile",
"age": 46,
"activeDate": "2025-10-09"
}

Example Response:

{
"animalId": 1,
"name": "Green Sea Turtle",
"description": "A long living reptile found in the ocean.",
"category": "Reptile",
"age": 46,
"activeDate": "2025-10-09"
}

DELETE /animals/{id}
Delete an existing animal.
Example Response:
[]

GET /animals/category/{category}
Filter animals by category (for example, “Reptile” or “Mammal”).
Example Request:
GET /animals/category/Reptile

Example Response:

{
"animalId": 1,
"name": "Green Sea Turtle",
"category": "Reptile"
}


GET /animals/search?name={substring}
Search for animals by name.
Example Request:

GET /animals/search?name=sea

Example Response:

{
"animalId": 1,
"name": "Green Sea Turtle"
}


Error Examples

GET /animals/99 → 404 Not Found
DELETE /animals/99 → 404 Not Found


Demo

Watch the API demo here:
https://uncg-my.sharepoint.com/:v:/g/personal/rtcheruk_uncg_edu1/EQRpFpOaP-xDnGtcMT2PbOcB-L3Zksjil91Zdh7NSq_f8w?e=VlcGKy