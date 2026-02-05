README - Automatización de pruebas API DemoBlaze con Karate


REQUISITOS:
- Java JDK 17 o superior instalado.
- Apache Maven 3.9 o superior instalado y configurado.
- Visual Studio Code (opcional).


PASOS RÁPIDOS:
1. Verifica Java y Maven:
java --version
mvn --version


2. Estructura del proyecto (coloca los archivos según el árbol mostrado en este documento).


3. Ejecutar pruebas:
Desde la raíz del proyecto (donde está el pom.xml) ejecutar:


mvn test


Al finalizar, revisa los resultados en consola y las respuestas guardadas en:


target/results/


4. Archivos importantes:
- src/test/java/karate/demoblaze/signup_login.feature (escenarios)
- src/test/java/karate/DemoBlazeTest.java (runner JUnit5)
- target/results/