# QA Automation – Flujo de Compra SauceDemo

Proyecto de automatización de pruebas funcionales desarrollado como parte de un ejercicio técnico para un proceso de selección. El objetivo es validar el flujo de compra de productos en la aplicación web **SauceDemo**, utilizando **Serenity BDD** bajo el patrón **Screenplay** con **Cucumber**.

---

## Escenario Automatizado

El escenario automatizado cubre el siguiente flujo end-to-end:

1. Inicio de sesión en SauceDemo
2. Selección de dos productos
3. Visualización del carrito
4. Proceso de checkout
5. Finalización de la compra
6. Validación del mensaje de confirmación:

**"Thank you for your order!"**

---

## Tecnologías Utilizadas

- Java 17  
- Maven  
- Serenity BDD  
- Serenity Screenplay  
- Cucumber (Gherkin)  
- JUnit 4  
- Selenium WebDriver  
- Google Chrome / ChromeDriver  

---

## 📂 Estructura del Proyecto

```text
src
 └── test
     ├── java
     │   └── com.sofka.qa
     │       ├── models
     │       ├── questions
     │       ├── runners
     │       ├── stepdefinitions
     │       ├── tasks
     │       └── userinterfaces
     └── resources
         ├── features
         └── serenity.properties


Antes de ejecutar el proyecto, asegúrate de tener instalado:
Java JDK 17
java -version

Maven 3.8 o superior
mvn -version

Configuración del Navegador

El proyecto está configurado para ejecutar las pruebas en modo incógnito, con el fin de evitar:

Alertas de seguridad de contraseñas de Chrome

Popups del gestor de contraseñas

Interferencias por sincronización con cuentas personales

 -----------------------EJECUCION DEL PROYECTO---------------------------------------------------
Desde la raiz del proyecto, ejecutar el siguiente comando:
mvn clean verify