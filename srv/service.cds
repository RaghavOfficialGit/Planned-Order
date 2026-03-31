using { com.mycompany.plannedorder as db } from '../db/schema';

service PlannedOrderService @(path: '/odata/v4/plannedorder') {

  @odata.draft.enabled
  entity PlannedOrders as projection on db.A_PlannedOrder;

  // Annotations for authorization
  annotate PlannedOrders with @(
    restrict: [
      { grant: ['READ'], to: ['viewer', 'admin'] },
      { grant: ['CREATE', 'UPDATE'], to: ['admin'] }
    ]
  );
}
