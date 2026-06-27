namespace employee.db.profile;

using {managed} from '@sap/cds/common';
using {employee.db.master.Employee} from '../master/employee';

using {employee.db.common.DocumentType} from '../common/enums';

entity Document : managed {
    key ID : UUID;
    employee : Association to Employee;
    documentType : DocumentType default 'Aaddhar';    
    documentNumber : String(50);
}
