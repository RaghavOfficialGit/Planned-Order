# Planned Order Management - SAP CAP Project

A SAP Cloud Application Programming Model (CAP) project for managing Planned Orders.

## Project Structure

```
├── app/
│   ├── plannedorder/          # UI5 Fiori Elements Application
│   └── router/                # App Router configuration
├── db/
│   └── schema.cds             # Data model definitions
├── srv/
│   ├── service.cds            # Service definitions
│   └── annotations.cds        # UI annotations
├── .cdsrc.json                # CAP configuration
├── mta.yaml                   # Multi-Target Application descriptor
├── package.json               # Node.js dependencies
└── xs-security.json           # XSUAA security configuration
```

## Prerequisites

- Node.js >= 18
- SAP CAP CLI (`npm install -g @sap/cds-dk`)
- Cloud Foundry CLI (for deployment)

## Getting Started

### Install Dependencies

```bash
npm install
```

### Run Locally

```bash
npm run watch
```

This starts the CAP server in watch mode with an in-memory SQLite database.

Access the service at: http://localhost:4004

### Run UI Application

```bash
cd app/plannedorder
npm install
npm start
```

## Entity: A_PlannedOrder

| Field | Type | Description |
|-------|------|-------------|
| PlannedOrder | String(40) | Planned Order ID (Key) |
| PlannedOrderProfile | String(255) | Profile type |
| MaterialName | String(255) | Material description |
| ProductionPlant | String(255) | Production plant code |
| ProductionVersion | String(255) | Production version |
| MaterialProcurementType | String(255) | Procurement type |
| BaseUnit | String(255) | Unit of measure |
| TotalQuantity | Decimal(16,2) | Order quantity |
| PlndOrderPlannedStartDate | DateTime | Planned start date |
| PlndOrderPlannedStartTime | Time | Planned start time |

## Supported Actions

- **Create**: Create new planned orders
- **Read**: Retrieve planned orders
- **Update**: Modify existing planned orders

## Security

The application uses XSUAA for authentication with the following roles:

- **Admin**: Full access (Create, Read, Update)
- **Viewer**: Read-only access

## Deployment to Cloud Foundry

### Build

```bash
npm run build
mbt build
```

### Deploy

```bash
cf deploy mta_archives/com.mycompany.my-cap-project.PlannedOrder_0.0.1.mtar
```

## License

ISC
