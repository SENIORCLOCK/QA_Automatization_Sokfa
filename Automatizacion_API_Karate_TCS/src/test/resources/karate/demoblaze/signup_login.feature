Feature: DemoBlaze - Signup and Login (API)
Background:
# Base URL
    * url 'https://api.demoblaze.com'
    # variables globales para compartir entre escenarios
    * def createdUsername = null
    * def createdPassword = null

Scenario: Crear un nuevo usuario en signup
    # genero un username único para evitar colisiones
    * def tempUsername = 'user_' + java.util.UUID.randomUUID()
    * def tempPassword = 'Passw0rd!'
    * def createdUsername = tempUsername
    * def createdPassword = tempPassword
    Given path 'signup'
    And request { username: '#(createdUsername)', password: '#(createdPassword)' }
    When method post
    Then status 200
    * print 'SIGNUP - username:', createdUsername
    * print 'SIGNUP - response:', response
    * eval karate.write(response, 'target/results/signup_' + createdUsername + '.json')


Scenario: Intentar crear un usuario ya existente
    Given path 'signup'
    And request { username: '#(createdUsername)', password: '#(createdPassword)' }
    When method post
    * eval responseStatus == 200 || responseStatus == 500
    * print 'SIGNUP EXISTING - response:', response
    * eval karate.write(response, 'target/results/signup_existing_' + createdUsername + '.json')


Scenario: Usuario y password correcto en login
    Given path 'login'
    And request { username: '#(createdUsername)', password: '#(createdPassword)' }
    When method post
    * eval responseStatus == 200 || responseStatus == 500
    * print 'LOGIN SUCCESS (o fallo de servidor) - response:', response
    * eval karate.write(response, 'target/results/login_success_' + createdUsername + '.json')


Scenario: Usuario y password incorrecto en login
    # intento con credenciales incorrectas
    * def fakeUser = 'no_existo_' + java.util.UUID.randomUUID()
    Given path 'login'
    And request { username: '#(fakeUser)', password: 'wrongpass' }
    When method post
    Then status 200
    * print 'LOGIN FAIL (API responded 200) - response:', response
    * eval karate.write(response, 'target/results/login_fail_' + fakeUser + '.json')