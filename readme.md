# Getting Started

Welcome to your new CAP project.

It contains these folders and files, following our recommended project layout:

File or Folder | Purpose
---------|----------
`app/` | content for UI frontends goes here
`db/` | your domain models and data go here
`srv/` | your service models and code go here
`readme.md` | this getting started guide

## Next Steps

- Open a new terminal and run `cds watch`
- (in VS Code simply choose _**Terminal** > Run Task > cds watch_)
- Start with your domain model, in a CDS file in `db/`

## Learn More

Learn more at <https://cap.cloud.sap>.

employee-management/
│
├── app/
│   └── employee-ui/                  # Fiori Elements/UI5 application
│
├── db/
│   ├── schema.cds                    # Imports all models
│   │
│   ├── common/
│   │   ├── types.cds                 # Reusable types
│   │   ├── enums.cds                 # Enums
│   │   └── aspects.cds               # Common aspects
│   │
│   ├── master/
│   │   ├── department.cds
│   │   ├── designation.cds
│   │   ├── bank.cds
│   │   └── employee.cds
│   │
│   ├── hr/
│   │   ├── attendance.cds
│   │   ├── leave.cds
│   │   ├── salary.cds
│   │   └── performance.cds
│   │
│   ├── profile/
│   │   ├── address.cds
│   │   ├── bankDetails.cds
│   │   ├── emergencyContact.cds
│   │   └── document.cds
│   │
│   └── data/
│       ├── employee.db-Department.csv
│       ├── employee.db-Designation.csv
│       ├── employee.db-Bank.csv
│       └── employee.db-Employee.csv
│
├── srv/
│   ├── catalog-service.cds
│   ├── hr-service.cds
│   ├── admin-service.cds
│   │
│   ├── handlers/
│   │   ├── employee.js
│   │   ├── attendance.js
│   │   ├── leave.js
│   │   └── salary.js
│   │
│   └── utils/
│       ├── validation.js
│       └── helper.js
│
├── test/
│
├── docs/
│   ├── ER-Diagram.png
│   ├── Architecture.png
│   └── API.md
│
├── package.json
├── cds.env
└── README.md