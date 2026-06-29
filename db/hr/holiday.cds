namespace employee.db.hr;

using {managed} from '@sap/cds/common';

    entity Holiday : managed {
        key ID : UUID;
        holidayName : String(50);
        holidayDate : Date;
        description : String(255);
        isOptional : Boolean default false;
    }
