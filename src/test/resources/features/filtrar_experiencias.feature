#language: es
@Experiencia
Característica: Como usuario de la pagina airbnb quiero realizar la reserva de experiencia al aire libre en MAdrid,España
  Escenario: filtrar las experiencias al aire libre en Madrid,España
    Dado que el usuario se encuentra en la pagina principal de airbnb
    Cuando el usuario da clic en Novedad Experiencias
    Y el usuario ingresa en el campo Dónde "Madrid,España" y da clic en buscar
    Y el usuario da clic en filtros al seleccionar 'Al aire' libre continuando con el clic en mostrar resultados
    Entonces el usuario debe visualizar las experiencias al aire libre disponibles para Madrid