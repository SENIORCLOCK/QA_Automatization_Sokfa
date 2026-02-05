Feature: Flujo de compra en SauceDemo

  Como usuario de la plataforma SauceDemo
  Quiero realizar una compra de productos
  Para validar que el proceso de compra funciona correctamente

  Scenario: Compra exitosa de dos productos
    Given que el usuario se autentica en SauceDemo con credenciales válidas
    When agrega dos productos al carrito de compras
    And visualiza el carrito
    And completa el formulario de compra
    Then debería visualizar el mensaje de confirmación "Thank you for your order"
