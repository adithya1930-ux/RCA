import org.apache.ofbiz.entity.Delegator
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.service.ServiceUtil
import org.apache.ofbiz.base.util.Debug
import org.apache.ofbiz.base.util.UtilMisc

/**
 * Service: createRcaRecord
 */
def createRcaRecord() {
    def delegator = dctx.getDelegator()

    try {
        // Generate primary key
        def rcaId = delegator.getNextSeqId("RootCauseAnalysisTable")

        // Create new record
        GenericValue newRca = delegator.makeValue("RootCauseAnalysisTable", context)
        newRca.set("rcaId", rcaId)

        // Insert into DB
        newRca.create()

        Debug.logInfo(" RCA record created: ${rcaId}", "RcaServices")

        def result = ServiceUtil.returnSuccess()
        result.rcaId = rcaId
        result.message = "RCA record created successfully"
        return result

    } catch (Exception e) {
        Debug.logError(e, "Error creating RCA record", "RcaServices")
        return ServiceUtil.returnError("Error creating RCA record: ${e.message}")
    }
}

/**
 * Service: findRcaRecords
 */
def findRcaRecords() {
    def delegator = dctx.getDelegator()

    try {
        // Build optional filter
        def filter = [:]
        if (context.status) filter.status = context.status
        if (context.supplierName) filter.supplierName = context.supplierName
        if (context.customerName) filter.customerName = context.customerName
        if (context.rcaNo) filter.rcaNo = context.rcaNo
        if (context.complaintNo) filter.complaintNo = context.complaintNo

        // Debug: print all DB rows
        delegator.findAll("RootCauseAnalysisTable", true).each { r ->
            Debug.logInfo(" RCA DB Row: ${r}", "RcaServices")
        }

        // Query with filters (ignoring dates for now)
        def listRca = delegator.findByAnd(
            "RootCauseAnalysisTable",
            filter,
            UtilMisc.toList("dateFrom DESC"),
            true
        )?.toList()

        Debug.logInfo("➡ Returning RCA list, count = ${listRca?.size()}", "RcaServices")

        // Return list matching form's list-name
        def result = ServiceUtil.returnSuccess()
        result.listRca = listRca ?: []   //  list-name must match form's list-name
        return result

    } catch (Exception e) {
        Debug.logError(e, " Error fetching RCA records", "RcaServices")
        return ServiceUtil.returnError("Error fetching RCA records: ${e.message}")
    }
    
}
def getRcaRecord() {
    def delegator = dctx.getDelegator()
    def rcaId = parameters.rcaId
    def rca = delegator.findOne("RootCauseAnalysisTable", [rcaId: rcaId], false)
    if (rca) {
       context.rcaRecord = rca.getAllFields()  // Must match form map-name
return ServiceUtil.returnSuccess()
    } else {
        return ServiceUtil.returnError("RCA not found")
    }
}
