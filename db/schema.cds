using { cuid, managed } from '@sap/cds/common';

namespace com.mycompany.plannedorder;

entity A_PlannedOrder : cuid, managed {
  key PlannedOrder            : String(40);
  PlannedOrderProfile         : String(255);
  MaterialName                : String(255);
  ProductionPlant             : String(255);
  ProductionVersion           : String(255);
  MaterialProcurementType     : String(255);
  BaseUnit                    : String(255);
  TotalQuantity               : Decimal(16,2);
  PlndOrderPlannedStartDate   : DateTime;
  PlndOrderPlannedStartTime   : Time;
}
