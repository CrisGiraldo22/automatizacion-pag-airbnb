Feature: Búsqueda y selección de alojamiento

  Scenario: Buscar alojamiento en Bogotá con filtros
    Given que el usuario está en la página principal de Airbnb
    When ingresa “Bogotá, Colombia” como destino
    And selecciona fechas para su estadía (entrada y salida) '2025-10-17' y '2025-11-17'
    And selecciona en ¿Cuando es tu viaje? un tiempo de 7 meses
    And selecciona 2 adultos y realiza la búsqueda
    And aplica filtros: “Lavadora”, “Wifi” y ajusta el precio máximo a 1000000 antes de hacer clic en Mostrar
    Then debería ver una lista de alojamientos que cumplan esos filtros
    And selecciona el primer resultado
    Then debería visualizarse una nueva ventana con los detalles de la reserva

Feature: Buscar y realizar una reserva de alojamiento

  Como usuario de Airbnb
  Quiero buscar y seleccionar un alojamiento disponible
  Para iniciar el proceso de reserva según mis fechas y destino

  @FlujoBasico
  Scenario: Buscar alojamiento y realizar una reserva

    Given que el usuario accede a la página principal de Airbnb
    When el usuario realiza una búsqueda de alojamiento con los siguientes datos:
      | Destino  | Fecha_Entrada | Fecha_Salida | Adultos |
      | Medellín | 2025-11-10    | 2025-12-10   | 2       |
    And el usuario selecciona el primer alojamiento de la lista
    And el usuario presiona el botón "Reserva"
    Then el sistema muestra la pantalla de inicio de sesión o el formulario para ingresar los datos de la reserva


  @FlujoAlterno
  Scenario: Buscar alojamiento sin definir fechas ni huéspedes
    Given que el usuario accede a la página principal de Airbnb
    When el usuario realiza una búsqueda de alojamiento con los siguientes datos:
      | Destino  | Fecha_Entrada | Fecha_Salida | Adultos |
      | Medellín |               |               |         |
    And el usuario selecciona el primer alojamiento de la lista
    Then el sistema muestra los detalles del alojamiento (nombre, fotos, precio por noche, total y anfitrión)


  @FlujoExcepcional
  Scenario: Aplicar filtros que no devuelven alojamientos

    Given que el usuario accede a la página principal de Airbnb
    And realiza una búsqueda de alojamiento con los siguientes datos:
      | Destino  | Fecha_Entrada | Fecha_Salida | Adultos |
      | Medellín | 2025-11-10    | 2025-11-15   | 2       |
    When el usuario aplica los filtros con el rango de precios mínimo "$200000" y máximo "$0"
    Then el sistema muestra el mensaje "No hay alojamientos disponibles"

