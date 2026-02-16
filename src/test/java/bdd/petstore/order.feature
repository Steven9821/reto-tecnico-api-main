Feature: Creacion del flujo ordenes

  Background:
    Given url urlBase

  @getOrder
  Scenario: Obtencion de ordenes
    * def orderId = 1
    Given path '/store/order/'+orderId
    When method get
    Then status 200
    And match response.id == orderId

 @createOrder
  Scenario: Creacion de ordenes
    Given path '/store/order/'
    And request read('classpath:resources/json/order/order.json')
    When method post
    Then status 200
    And match response == read('classpath:resources/schema/order.json')

  @deleteOrder
  Scenario: Eliminacion de orden
    * def orderId = 1
    Given path '/store/order/'+orderId
    When method delete
    Then status 200

    Given path '/store/order/'+orderId
    When method get
    Then status 404
    And match response.message == 'Order not found'
