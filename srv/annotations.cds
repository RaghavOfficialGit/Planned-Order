using PlannedOrderService as service from './service';

annotate service.PlannedOrders with @(
    UI: {
        HeaderInfo: {
            TypeName: 'Planned Order',
            TypeNamePlural: 'Planned Orders',
            Title: { Value: PlannedOrder },
            Description: { Value: MaterialName }
        },
        SelectionFields: [
            PlannedOrder,
            MaterialName,
            ProductionPlant,
            PlndOrderPlannedStartDate
        ],
        LineItem: [
            { Value: PlannedOrder, Label: 'Planned Order' },
            { Value: MaterialName, Label: 'Material Name' },
            { Value: ProductionPlant, Label: 'Production Plant' },
            { Value: TotalQuantity, Label: 'Total Quantity' },
            { Value: BaseUnit, Label: 'Base Unit' },
            { Value: PlndOrderPlannedStartDate, Label: 'Planned Start Date' }
        ],
        Facets: [
            {
                $Type: 'UI.ReferenceFacet',
                ID: 'GeneralInfo',
                Label: 'General Information',
                Target: '@UI.FieldGroup#GeneralInfo'
            },
            {
                $Type: 'UI.ReferenceFacet',
                ID: 'ProductionDetails',
                Label: 'Production Details',
                Target: '@UI.FieldGroup#ProductionDetails'
            },
            {
                $Type: 'UI.ReferenceFacet',
                ID: 'Scheduling',
                Label: 'Scheduling',
                Target: '@UI.FieldGroup#Scheduling'
            }
        ],
        FieldGroup#GeneralInfo: {
            Data: [
                { Value: PlannedOrder, Label: 'Planned Order' },
                { Value: PlannedOrderProfile, Label: 'Planned Order Profile' },
                { Value: MaterialName, Label: 'Material Name' }
            ]
        },
        FieldGroup#ProductionDetails: {
            Data: [
                { Value: ProductionPlant, Label: 'Production Plant' },
                { Value: ProductionVersion, Label: 'Production Version' },
                { Value: MaterialProcurementType, Label: 'Material Procurement Type' },
                { Value: BaseUnit, Label: 'Base Unit' },
                { Value: TotalQuantity, Label: 'Total Quantity' }
            ]
        },
        FieldGroup#Scheduling: {
            Data: [
                { Value: PlndOrderPlannedStartDate, Label: 'Planned Start Date' },
                { Value: PlndOrderPlannedStartTime, Label: 'Planned Start Time' }
            ]
        }
    }
);

// Field-level annotations
annotate service.PlannedOrders with {
    PlannedOrder @title: 'Planned Order' @Common.FieldControl: #Mandatory;
    PlannedOrderProfile @title: 'Planned Order Profile';
    MaterialName @title: 'Material Name';
    ProductionPlant @title: 'Production Plant';
    ProductionVersion @title: 'Production Version';
    MaterialProcurementType @title: 'Material Procurement Type';
    BaseUnit @title: 'Base Unit';
    TotalQuantity @title: 'Total Quantity' @Measures.Unit: BaseUnit;
    PlndOrderPlannedStartDate @title: 'Planned Start Date';
    PlndOrderPlannedStartTime @title: 'Planned Start Time';
}
