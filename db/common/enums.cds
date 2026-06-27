namespace employee.db.common;

type Gender : String enum {
    Male;
    Female;
    Others;
};

type EmployeeStatus : String enum {
    Active;
    Inactive;
    Resigned;
};

type DocumentType : String enum {
    Aaddhar;
    PAN;
    Passport;
}
