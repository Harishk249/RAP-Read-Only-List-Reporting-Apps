@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View - Connection'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

define view entity ZRAP_C_Connection_R
  as select from ZRAP_I_Connection_R
  association [1..*] to ZRAP_C_Flight_R as _Flight on  $projection.AirlineID    = _Flight.AirlineID
                                                   and $projection.ConnectionID = _Flight.ConnectionID
{
      @ObjectModel.text.association: '_Airline'
  key AirlineID,


  key ConnectionID,

      @ObjectModel.text.association: '_AirportFrom'
      @Consumption.valueHelpDefinition: [{ entity: {name: 'ZRAP_I_Airport', element: 'AirportID' }, useForValidation: true }]
      DepartureAirport,

      @ObjectModel.text.association: '_AirportTo'
      @Consumption.valueHelpDefinition: [{ entity: {name: 'ZRAP_I_Airport', element: 'AirportID' }, useForValidation: true }]
      DestinationAirport,

      DepartureTime,
      ArrivalTime,
      Distance,
      DistanceUnit,
      _Flight,
      _Airline,
      _AirportFrom,
      _AirportTo
}
