# ScolariteWSClient

This project is a Java-based SOAP Web Service Client designed to consume the `ScolariteWS` service. It demonstrates how to interact with a SOAP API using JAX-WS, providing both a standalone console application and a web-based interface (Servlets/JSP).

## Project Overview

The application acts as a client proxy for a remote SOAP service (defined by `ScolariteWS.wsdl`). It allows users to perform operations such as adding notes and retrieving student information.

**Key Technologies:**
*   **Language:** Java 25
*   **Build Tool:** Maven
*   **Frameworks:** Jakarta Servlet API 6.1, JAX-WS RI 4.0.3, Jersey 4.0.0-M2

## Project Structure

*   **`src/main/java/proxy/`**: Contains the generated JAX-WS client stubs (artifacts) derived from the `ScolariteWS.wsdl`. These classes handle the SOAP envelope construction and communication.
*   **`src/main/java/client/ClientWS.java`**: A simple main class acting as a Console/CLI client to test the service programmatically.
*   **`src/main/java/org/sid/scolaritewsclient/`**: Contains Jakarta Servlets (e.g., `AddNoteServlet`) that bridge the web UI with the SOAP proxy.
*   **`src/main/webapp/`**: The web application root containing JSPs (`addNote.jsp`, `listNote.jsp`) and the deployment descriptor (`web.xml`).

## Building the Project

To build the project and generate the Web Archive (WAR) file:

```bash
mvn clean package
```

This will create a `.war` file in the `target/` directory (e.g., `ScolariteWSClient-1.0-SNAPSHOT.war`).

## Running the Application

### 1. Console Client
You can run the standalone client directly from your IDE or via command line if compiled:

*   **Class:** `client.ClientWS`
*   **Function:** Connects to the service and executes a test sequence (e.g., adding a note).

### 2. Web Application
Deploy the generated WAR file to a Jakarta EE compatible servlet container (like Apache Tomcat, Jetty, or WildFly).

*   **Context Path:** `/ScolariteWSClient-1.0-SNAPSHOT` (default, depends on deployment)
*   **Access:**
    *   Home: `http://localhost:8080/ScolariteWSClient-1.0-SNAPSHOT/`
    *   Add Note Interface: `http://localhost:8080/ScolariteWSClient-1.0-SNAPSHOT/addNote.jsp` (or via the Servlet mapping).

## Development Notes

*   **WSDL**: The service contract is located at `src/main/java/proxy/ScolariteWS.wsdl`. If the remote service changes, you may need to regenerate the artifacts in the `proxy` package using `wsimport` or a Maven plugin.
*   **Java Version**: Ensure your environment is configured for Java 25 (`<maven.compiler.target>25</maven.compiler.target>`).
