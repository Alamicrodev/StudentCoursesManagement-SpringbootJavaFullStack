# CourseDesk

CourseDesk is a simple full stack student course management project built for the **Building Database Applications** course. It demonstrates how a web interface, application logic, and a relational database work together.

## Features

- Add and edit student records
- Add and edit courses and descriptions
- Assign courses to students
- View student course enrollments
- Explore sample data loaded at startup

## Technology stack

| Technology | Role |
| --- | --- |
| Java 17 | Application language |
| Spring Boot 3.4 | Application configuration and embedded server |
| Spring MVC | Handles requests and renders pages |
| JSP and JSTL | Server rendered views |
| HTML and CSS | Responsive interface |
| Spring Data JPA and Hibernate | Maps Java entities to database tables |
| H2 | In memory relational database |
| Maven | Dependency management and builds |
| JUnit and Spring Boot Test | Automated tests |

Students and courses have a many to many relationship through the `student_course` table.

## Run locally

Install Java 17 or newer. The Maven wrapper downloads Maven and dependencies on first use, so an internet connection is needed.

From the directory containing `pom.xml`, run the following in PowerShell

```powershell
.\mvnw.cmd spring-boot:run
```

On macOS or Linux

```sh
./mvnw spring-boot:run
```

You can also use `mvn spring-boot:run` if Maven is installed. Open [http://localhost:8080](http://localhost:8080). Stop the server with Ctrl+C.

Run tests with `.\mvnw.cmd test` on Windows or `./mvnw test` on macOS or Linux.

## Database

H2 runs in memory. Changes are lost when the application stops, and sample data is loaded again on startup. For local inspection, open [the H2 console](http://localhost:8080/h2-console) and use JDBC URL `jdbc:h2:mem:studentcoursedb`, user `sa`, and an empty password.

## Host with Docker and Render

The included Dockerfile builds an executable WAR, which supports JSP rendering with embedded Tomcat.

To test with Docker locally

```sh
docker build -t coursedesk .
docker run --rm -p 8080:8080 coursedesk
```

Open [http://localhost:8080](http://localhost:8080).

To deploy on Render

1. Push this repository to GitHub.
2. In Render, create a **Web Service** and connect the GitHub repository.
3. Select the **Docker** runtime and the branch containing the Dockerfile. If the project is in a subdirectory, set the service root to the directory containing the Dockerfile.
4. Deploy and check the build logs. The app reads the service's `PORT` environment variable.
5. Open the public URL provided by Render.

See the [Render Docker guide](https://render.com/docs/docker) and [web service documentation](https://render.com/docs/web-services) for current settings and pricing information.

The container disables the H2 console. Data remains temporary and is lost on restart or redeploy. For persistent hosting, configure a managed database such as PostgreSQL, add its JDBC driver, and supply credentials through environment variables. Add authentication and authorization before using real student information.

## Project structure

- `src/main/java` contains controllers, services, entities, repositories, and sample data initialization.
- `src/main/webapp/WEB-INF/views` contains JSP pages and shared fragments.
- `src/main/resources/static` contains the stylesheet and favicon.
- `src/main/resources/application.properties` contains application settings.
- `src/test/java` contains tests.

Built by [alamicrodev](https://github.com/Alamicrodev/StudentCoursesManagementSpringboot).