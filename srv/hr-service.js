
const cds = require("@sap/cds");

module.exports = cds.service.impl(async function () {
    require("./handlers/attendance")(this);
    require("./handlers/leave")(this);
});