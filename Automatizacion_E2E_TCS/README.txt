=======================================================
     INSTRUCCIONES PARA EJECUTAR LAS PRUEBAS AUTOMATIZADAS
========================================================

 REQUISITOS PREVIOS:

- Python 3.8 o superior instalado
- pip instalado y funcionando (verifica con `pip --version`)
- Google Chrome instalado (para pruebas con Selenium)
- Visual Studio Code (opcional)
- Extensión "Robot Framework Language Server" (opcional en VSCode)

--------------------------------------------------------
PASO 1: INSTALAR DEPENDENCIAS NECESARIAS

Ejecuta estos comandos para instalar las librerías necesarias:

```bash
pip install robotframework
pip install robotframework-seleniumlibrary
pip install selenium
```

--------------------------------------------------------
PASO 2: EJECUTAR LOS TESTS

Desde la carpeta donde se encuentra el archivo `Test_uno.robot`, ejecuta:

```bash
robot -d ..\Report_Test .\Test_uno.robot
```

Esto generará un reporte HTML en la carpeta `Report_Test` ubicada un nivel arriba del archivo de prueba.

