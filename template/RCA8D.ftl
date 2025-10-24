<!-- RCA 8D Analysis UI with Modern Row/Column Styling -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<style>
  body {
    background: #eef2f7;
    font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
    font-size: 14px;
    transition: background 0.3s ease;
  }

  h3 {
    font-weight: 700;
    color: #173387;
    text-align: center;
    margin-bottom: 20px;
    font-size: 1.6rem;
    transition: transform 0.3s ease, color 0.3s ease;
  }
  h3:hover {
    color: #00509e;
    transform: scale(1.02);
  }

  h5 {
    font-weight: 600;
    color: #fff;
    margin: -20px -20px 15px -20px;
    background: linear-gradient(135deg, #173387, #00509e);
    padding: 8px 14px;
    border-radius: 12px 12px 0 0;
    font-size: 0.9rem;
    box-shadow: inset 0 -2px 4px rgba(0, 0, 0, 0.15);
    transition: background 0.3s ease, transform 0.3s ease;
  }
  h5:hover {
    background: linear-gradient(135deg, #00509e, #173387);
    transform: translateY(-2px);
  }

  .sheet {
    background: #fff;
    border-radius: 10px;
    box-shadow: 0 3px 8px rgba(0, 0, 0, 0.08);
    padding: 20px;
    margin-bottom: 25px;
    transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
    opacity: 0;
    transform: translateY(20px);
    animation: fadeInUp 0.6s forwards;
  }
  .sheet:hover {
    box-shadow: 0 6px 16px rgba(0, 51, 102, 0.15);
    transform: translateY(-2px);
  }

  .form-control, textarea, select {
    border-radius: 6px;
    transition: all 0.3s ease, box-shadow 0.3s ease, background 0.3s ease;
    box-shadow: none !important;
    font-size: 0.85rem;
  }
  .form-control:focus, textarea:focus, select:focus {
    border-color: #173387;
    box-shadow: 0 0 10px rgba(18, 43, 119, 0.4) !important;
    background: #f0f4fa;
    transform: scale(1.01);
  }

  textarea {
    overflow-y: hidden;
    resize: none;
  }

  .btn-primary {
    background: linear-gradient(135deg, #173387, #00509e);
    border: none;
    border-radius: 8px;
    padding: 10px 24px;
    font-size: 1rem;
    transition: all 0.3s ease-in-out, transform 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
    box-shadow: 0 3px 8px rgba(0, 51, 102, 0.3);
    animation: pulse 2s infinite alternate;
  }
  .btn-primary:hover {
    background: linear-gradient(135deg, #00509e, #173387);
    transform: scale(1.05) translateY(-2px);
    box-shadow: 0px 6px 18px rgba(0, 51, 102, 0.45);
  }

  /* Animations */
  @keyframes fadeInUp {
    0% {
      opacity: 0;
      transform: translateY(20px);
    }
    100% {
      opacity: 1;
      transform: translateY(0);
    }
  }

  @keyframes pulse {
    0% {
      transform: scale(1);
      box-shadow: 0 3px 8px rgba(0, 51, 102, 0.3);
    }
    100% {
      transform: scale(1.02);
      box-shadow: 0 4px 12px rgba(0, 51, 102, 0.4);
    }
  }
/* Increase font size for input fields */
input.form-control,
textarea.form-control,
select.form-control {
    font-size: 1rem;
}

/* Card container */
.rca-card {
    border-radius: 15px;
    background: linear-gradient(145deg, #f5f7fa, #e4ebf5);
    padding: 15px;
    margin: 15px 0;
    box-shadow: 0 6px 20px rgba(0,0,0,0.1);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}
.rca-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 30px rgba(0,0,0,0.15);
}

/* Toggle button */
.toggle-btn {
    background: #173387;
    color: #fff;
    font-weight: 700;
    border: none;
    border-radius: 8px;
    padding: 10px 18px;
    cursor: pointer;
    transition: all 0.3s ease;
}
.toggle-btn:hover {
    background: #99b9d8ff;
    transform: scale(1.05);
}

/* RCA header */
.rca-header {
    font-size: 1.5rem;
    font-weight: 700;
    color: #173387;
    margin-bottom: 15px;
    padding: 8px 12px;
    background: #d9e6f2;
    border-radius: 8px;
    text-align: center;
    box-shadow: inset 0 2px 5px rgba(0,0,0,0.05);
}

/* Table styling */
.rca-table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 10px;
    border-radius: 8px;
    overflow: hidden;
}
.rca-table th, .rca-table td {
    border: 1px solid #cfd8dc;
    padding: 10px 14px;
    text-align: left;
    transition: background-color 0.3s ease;
}
.rca-table th {
    background: #e1ecf7;
    font-weight: 700;
}
.rca-table tr:hover td {
    background: #d0e6fa;
}

/* Smooth toggle animation */
.rca-content {
    max-height: 0;
    overflow: hidden;
    transition: max-height 0.5s ease;
}

/* Smooth scroll for page */
html {
    scroll-behavior: smooth;
}
/* Custom tooltip style */
  .tooltip-inner {
    background-color: #173387 !important;  /* Blue background */
    color: #fff !important;                /* White text */
    font-size: 16px;
    max-width: 500px;                      /* Wider if text is long */
    text-align: left;
    padding: 8px 12px;
    border-radius: 6px;
  }
  .popover {
    max-width: 600px; /* increase width from default 276px */
    background-color: #f8f9fa; /* light gray background */
    color: #212529; /* dark text for readability */
    border: 1px solid #ced4da; /* optional border */
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /* subtle shadow */
}

/* Optional: increase padding and improve readability */
.popover-body {
    font-size: 14px;
    line-height: 1.5;
    padding: 15px; /* more padding for comfort */
}

/* Optional: style the popover header if you have one */
.popover-header {
    background-color: #343a40; /* dark header */
    color: #fff; /* white text */
    font-weight: 600;
}

/* hover effect*/
.sheet:hover {
    background-color: #f0f8ff;  /* very light blue background */
    box-shadow: 0 4px 12px rgba(0,0,0,0.1); /* subtle shadow */
    transition: all 0.3s ease;
    border-radius: 8px;
    padding: 15px;
}
</style>
<div class="container-fluid mt-3">
  <h3 class="text-center mb-4" id="rcaAnalysis8D">8D (RCA) Analysis</h3>


  <form method="post" action="<@ofbizUrl>saveRca</@ofbizUrl>">

    <!-- Header -->
    <div class="sheet">
      <div class="row mb-4">
        <div class="col-md-2">
          <label class="fw-bold">Status</label>
          <select class="form-control" name="status" required>
            <option value="">--Select--</option>
            <option value="Created">Created</option>
            <option value="In Progress">In Progress</option>
            <option value="Completed">Completed</option>
            <option value="Closed">Closed</option>
          </select>
        </div>
        <div class="col-md-2">
          <label class="fw-bold">Date From</label>
          <input type="date" class="form-control" name="dateFrom"/>
        </div>
        <div class="col-md-2">
          <label class="fw-bold">Date To</label>
          <input type="date" class="form-control" name="dateTo"/>
        </div>
        <div class="col-md-3">
          <label class="fw-bold">Supplier Name</label>
          <input type="text" class="form-control" name="supplierName" value="${parameters.supplierName!}" required/>
        </div>
        <div class="col-md-3">
          <label class="fw-bold">Supplier Code</label>
          <input type="text" class="form-control" name="supplierCode"/>
        </div>
      </div>

      <div class="row mb-4">
        <div class="col-md-3">
          <label class="fw-bold">Customer/OEM Name</label>
          <input type="text" class="form-control" name="customerName" value="${parameters.customerName!}" required/>
        </div>
        <div class="col-md-3">
          <label class="fw-bold">Customer/OEM Code</label>
          <input type="text" class="form-control" name="customerCode"/>
        </div>
        <div class="col-md-6">
          <label class="fw-bold">Shipment No.</label>
          <input type="text" class="form-control" name="shipmentNo"/>
        </div>
  <div class="col-md-6">
  <label class="fw-bold">Repeat Issue?</label>
  <select class="form-control" name="repeatIssue" id="repeatIssue">
    <option value="">--Select--</option>
    <option value="Y">Y</option>
    <option value="N">N</option>
  </select>
</div>

<div class="col-md-6" id="previousReportDiv" style="display:none;">
  <label class="fw-bold">If Yes, Previous Report No:</label>
  <!-- NOTE: added id here -->
  <input type="text" class="form-control" name="previousReportNo" id="previousReportNo" />
</div>

      </div>
    </div>

    <!-- D0 - Planning -->
    <div class="sheet">
      <h5>D0 - Planning</h5>
      <div class="row mb-4">
        <div class="col-md-3">
          <label class="fw-bold">8D (RCA) No.</label>
          <input type="text" class="form-control" name="rcaNo" value="${parameters.rcaNo!}" required/>
        </div>
        <div class="col-md-3">
          <label class="fw-bold">Revision</label>
          <input type="text" class="form-control" name="revision"/>
        </div>
        <div class="col-md-3">
          <label class="fw-bold">Part Description</label>
          <input type="text" class="form-control" name="partDescription"/>
        </div>
        <div class="col-md-3">
          <label class="fw-bold">Quantity</label>
          <input type="text" class="form-control" name="quantity"/>
        </div>
        <div class="col-md-3">
          <label class="fw-bold">PO/SO No.</label>
          <input type="text" class="form-control" name="poNo"/>
        </div>
        <div class="col-md-3">
          <label class="fw-bold">PO/SO Date</label>
          <input type="date" class="form-control" name="poDate"/>
        </div>
        <div class="col-md-3">
          <label class="fw-bold">Part Name</label>
          <input type="text" class="form-control" name="partName"/>
        </div>
        <div class="col-md-3">
          <label class="fw-bold">Part No</label>
          <input type="text" class="form-control" name="partNo"/>
        </div>
      </div>

      <div class="row mb-4">
        <div class="col-md-6">
          <label class="fw-bold">Is Product a Prototype?</label>
          <select class="form-control" name="prototype">
            <option value="">--Select--</option>
            <option value="Y">Y</option>
            <option value="N">N</option>
          </select>
        </div>
        <div class="col-md-6">
          <label class="fw-bold">Expected Resolution Date</label>
          <input type="date" class="form-control" name="resolutionDate"/>
        </div>
        <div class="col-md-4">
          <label class="fw-bold">Define the Symptoms</label>
          <textarea class="form-control" name="symptoms"></textarea>
        </div>
        <div class="col-md-4">
          <label class="fw-bold">Emergency Containment Actions</label>
          <textarea class="form-control" name="containmentActions"></textarea>
        </div>
        <div class="col-md-3">
          <label class="fw-bold">Containment Action Works?</label>
          <select class="form-control" name="actionWorks">
            <option value="">--Select--</option>
            <option value="Y">Y</option>
            <option value="N">N</option>
          </select>
        </div>
      </div>
    </div>

    <!-- D1 - Team -->
    <div class="sheet">
      <h5>D1 - Create a Team</h5>
      <div class="row mb-4">
        <div class="col-md-4">
          <label class="fw-bold">Responsible Person 1</label>
          <input type="text" class="form-control" name="responsiblePerson"/>
        </div>
        <div class="col-md-4">
          <label class="fw-bold">Email ID</label>
          <input type="email" class="form-control" name="emailId"/>
        </div>
        <div class="col-md-4">
          <label class="fw-bold">Contact No.</label>
          <input type="text" class="form-control" name="contactNo"/>
        </div>
      </div>
      <div class="row mb-2">
        <div class="col-md-12">
          <label class="fw-bold">Team Members</label>
          <textarea class="form-control" name="teamMembers"></textarea>
        </div>
      </div>
      <div class="row mb-2">
        <div class="col-md-12">
          <label class="fw-bold">Team Members Roles</label>
          <textarea class="form-control" name="teamMembersRoles"></textarea>
        </div>
      </div>
      <div class="row mb-4">
        <div class="col-md-12">
          <label class="fw-bold">Team Goals</label>
          <textarea class="form-control" name="teamGoals"></textarea>
        </div>
      </div>
    </div>

    <!-- D2 - Problem/Failure -->
    <div class="sheet">
      <h5>D2 - Description of Problem/Failure</h5>
      <div class="row mb-4">
        <div class="col-md-4">
          <label class="fw-bold">Complaint Number</label>
          <input type="text" class="form-control" name="complaintNo"/>
        </div>
        <div class="col-md-4">
          <label class="fw-bold">Complaint Date</label>
          <input type="date" class="form-control" name="complaintDate"/>
        </div>
        <div class="col-md-4">
          <label class="fw-bold">Product Category</label>
          <input type="text" class="form-control" name="productCategory"/>
        </div>
      </div>
      <div class="row mb-4">
        <div class="col-md-12">
          <label class="fw-bold">Product Description</label>
          <textarea class="form-control" name="productDescription"></textarea>
        </div>
      </div>
      <div class="row mb-4">
        <div class="col-md-6">
          <label class="fw-bold">Failure Type</label>
          <input type="text" class="form-control" name="failureType"/>
        </div>
        <div class="col-md-6">
          <label class="fw-bold">Failure Nature</label>
          <input type="text" class="form-control" name="failureNature"/>
        </div>
      </div>
      <div class="row mb-4">
        <div class="col-md-12">
          <label class="fw-bold">Failure Impact</label>
          <textarea class="form-control" name="failureImpact"></textarea>
        </div>
      </div>
      <div class="row mb-4">
        <div class="col-md-4">
          <label class="fw-bold">Problem Focus Possible</label>
          <select class="form-control" name="problemFocus">
            <option value="">--Select--</option>
            <option value="Y">Y</option>
            <option value="N">N</option>
          </select>
        </div>
        <div class="col-md-4">
          <label class="fw-bold">Problem Flow Recorded</label>
          <select class="form-control" name="problemFlow">
            <option value="">--Select--</option>
            <option value="Y">Y</option>
            <option value="N">N</option>
          </select>
        </div>
        <div class="col-md-4">
          <label class="fw-bold">Problem Description Reviewed With Affected Party</label>
          <select class="form-control" name="reviewParty">
            <option value="">--Select--</option>
            <option value="Y">Y</option>
            <option value="N">N</option>
          </select>
        </div>
      </div>
    </div>

    <!-- D3 - Interim Actions -->
    <div class="sheet">
      <h5>D3 - Interim Actions</h5>
     <div class="row mb-4">
  <div class="col-md-12">
    <label class="fw-bold">Temporary Actions Taken</label>
  <textarea class="form-control"
          name="temporaryActions"
          data-bs-toggle="tooltip"
          data-bs-placement="top"
          data-bs-html="true"
          title="<span class='tooltip-text'>Identify the temporary actions taken to help the Customer get back into production?</span>">
</textarea>
  </div>
</div>
        <div class="col-md-8">
          <label class="fw-bold">Planned Date</label>
          <input type="date" class="form-control" name="temporaryPlannedDate"/>
        </div>

        <div class="col-md-8">
          <label class="fw-bold">Actual Date</label>
          <input type="date" class="form-control" name="temporaryActualDate"/>
        </div>
      <div class="row mb-4">
  <div class="col-md-4">
    <label class="fw-bold">Is Temporary Action Effective?</label>
    <select class="form-control"
            name="temporaryActionEffective"
            data-bs-toggle="tooltip"
            data-bs-placement="top"
            title="Describe verification actions taken to assure interim actions do not result in other problems?">
      <option value="">--Select--</option>
      <option value="Y">Y</option>
      <option value="N">N</option>
    </select>
  </div>
        <div class="col-md-4">
          <label class="fw-bold">Temporary Containment Action Recorded Containment Workbook?</label>
          <select class="form-control" name="containmentWorkbook">
            <option value="">--Select--</option>
            <option value="Y">Y</option>
            <option value="N">N</option>
          </select>
        </div>
        <div class="col-md-4">
          <label class="fw-bold">Customer Notified for Resumption of Shipping?</label>
          <select class="form-control" name="customerNotified">
            <option value="">--Select--</option>
            <option value="Y">Y</option>
            <option value="N">N</option>
          </select>
        </div>
      </div>
      </div>
    </div>

    <!-- D4 - Problem Analysis -->
    <div class="sheet"  data-bs-toggle="tooltip"
     data-bs-placement="top"
     title="Use appropriate 8D problem analysis tools to address the problem detected during process of production and during final inspection">
      <h5>D4 - Problem Analysis</h5>
      <div class="row mb-4">
        <div class="col-md-12">
          <label class="fw-bold">Problem Reported</label>
          <textarea class="form-control" name="problemReported"></textarea>
        </div>
        <div class="col-md-12">
          <label class="fw-bold">Defect Observed</label>
          <textarea class="form-control" name="defectObserved"></textarea>
        </div>
        <div class="col-md-12">
          <label class="fw-bold">Root Cause</label>
          <textarea class="form-control" name="rootCause"></textarea>
        </div>
        <div class="col-md-12">
          <label class="fw-bold">Escape Point Verification</label>
          <textarea class="form-control" name="escapePoint"></textarea>
        </div>
      </div>
    </div>

    <!-- D5 - Corrective Actions Planned -->
    <div class="sheet">
      <h5>D5 - Corrective Actions Planned</h5>
      <div class="row mb-4">
        <div class="col-md-12">
          <label class="fw-bold">Corrective Actions for the Root Cause</label>
          <textarea class="form-control" name="correctivePlanned"  data-bs-toggle="tooltip"
              data-bs-placement="top"
              title="Verify that Corrective Actions will not cause further problems!"></textarea>
        </div>
        <div class="col-md-6">
          <label class="fw-bold">Action Escape Point</label>
          <textarea class="form-control" name="actionEscapePoint"></textarea>
        </div>
        <div class="col-md-6">
          <label class="fw-bold">Planned Date</label>
          <input type="date" class="form-control" name="correctivePlannedDate"/>
        </div>
      </div>
    </div>

    <!-- D6 - Corrective Action Done -->
    <div class="sheet">
      <h5>D6 - Corrective Action Done</h5>
      <div class="row mb-4">
        <div class="col-md-6">
          <label class="fw-bold">Corrective Action Done</label>
          <textarea class="form-control" name="correctiveDone"
           data-bs-toggle="tooltip"
              data-bs-placement="top"
              title="Have all Corrective Actions been implemented? Has the problem reoccurred?  If &quot;Yes&quot;, go back and re-address D3 and D4."></textarea>
        </div>
        <div class="col-md-6">
          <label class="fw-bold">Actual Date</label>
          <input type="date" class="form-control" name="correctiveActualDate"/>
        </div>
        <div class="col-md-6">
          <label class="fw-bold">Is Corrective Action Effective?</label>
          <select class="form-control" name="correctiveActionEffective">
            <option value="">--Select--</option>
            <option value="Y">Y</option>
            <option value="N">N</option>
          </select>
        </div>
        <div class="col-md-6">
          <label class="fw-bold">Is Corrective Documented?</label>
          <select class="form-control" name="correctiveDocumented">
            <option value="">--Select--</option>
            <option value="Y">Y</option>
            <option value="N">N</option>
          </select>
        </div>
      </div>
    </div>

    <!-- D7 - Preventive Actions -->
    <div class="sheet">
      <h5>D7 - Preventive Actions</h5>
      <div class="row mb-4">
        <div class="col-md-12">
 <label class="fw-bold">Preventive Action</label>
<textarea class="form-control"
          name="preventiveAction"
          id="preventiveAction"
          style="height:200px;"
          data-bs-toggle="popover"
          data-bs-html="true"
          data-bs-placement="top"
          data-bs-trigger="focus"
          data-bs-content="
<b>Definition:</b> Prevent Recurrence.<br><br>
<b>Requirements:</b><br>
The organization takes appropriate systematic action (modify policies, procedures, practices, standard work, design manuals, etc.) to prevent recurrence of this problem and other similar problems and capture the lessons learned.<br>
NOTE: The team may not have the authority to implement systemic actions; in this case, they make recommendations to the Champion for implementation.<br>
The Champion ensures that recommendations are appropriate to the scale of the problem and has responsibility for implementation.<br><br>
<b>Action:</b><br>
a. Identify further affected parties, products, processes, or systems for similar problems and read-across opportunities for improvement(s).<br>
b. Implement read-across actions to prevent further problems.<br>
c. Make recommendations with implementation plan on systemic fixes.<br>
d. Document the lessons learned in relation to the problem within the system so that the lessons are referred to in order to maximize the value of the 8D effort and prevent any similar problems.
"></textarea>
        </div>
      </div>
    </div>

    <!-- D8 - Closure -->
    <div class="sheet">
      <h5>D8 - Closure</h5>
      <div class="row mb-4">
        <div class="col-md-6">
          <label class="fw-bold">Congratulate Team/Person</label>
          <textarea class="form-control" name="congratulate"></textarea>
        </div>
        <div class="col-md-6">
          <label class="fw-bold">Closure Date</label>
          <input type="date" class="form-control" name="closureDate"/>
        </div>
        <div class="col-md-6">
          <label class="fw-bold">Approved By</label>
          <input type="text" class="form-control" name="approvedBy"/>
        </div>
      </div>
    </div>

    <!-- Submit -->
    <div class="text-center mt-3 mb-4">
      <button type="submit" class="btn btn-primary btn-lg">Save RCA</button>
    </div>

  </form>
</div>

  <a href="<@ofbizUrl>findrca</@ofbizUrl>" 
   style="
       display: inline-block;
       padding: 8px 20px;
       background-color: #173387; /* success green */
       color: white;
       font-weight: bold;
       text-decoration: none;
       border-radius: 5px;
       transition: background 0.3s;
   "
   onmouseover="this.style.backgroundColor='#2a6bedff';"
   onmouseout="this.style.backgroundColor='#173387';"
>
    Find RCA
</a>
<div class="rca-card">
    <button type="button" id="rcaToggleBtn" onclick="toggleCard()" class="toggle-btn">
        RCA Details
    </button>

    <div id="rcaCardContent" class="rca-content">
        <div class="rca-header">
            Root Cause Analysis Record For RCA ID: ${(requirement.rcaId)!"N/A"}
        </div>

        <#if requirement??>
        <table class="rca-table">
            <!-- D0 - Planning -->
            <tr><th>RCA ID</th><td>${requirement.rcaId!"N/A"}</td></tr>
            <tr><th>RCA No</th><td>${requirement.rcaNo!"N/A"}</td></tr>
            <tr><th>Status</th><td>${requirement.status!"N/A"}</td></tr>
            <tr><th>Date From</th><td>${requirement.dateFrom!"N/A"}</td></tr>
            <tr><th>Date To</th><td>${requirement.dateTo!"N/A"}</td></tr>
            <tr><th>Supplier Name</th><td>${requirement.supplierName!"N/A"}</td></tr>
            <tr><th>Supplier Code</th><td>${requirement.supplierCode!"N/A"}</td></tr>
            <tr><th>Shipment No</th><td>${requirement.shipmentNo!"N/A"}</td></tr>
            <tr><th>Repeat Issue</th><td>${requirement.repeatIssue!"N/A"}</td></tr>
            <tr><th>Previous Report No</th><td>${requirement.previousReportNo!"N/A"}</td></tr>
            <tr><th>Revision</th><td>${requirement.revision!"N/A"}</td></tr>
            <tr><th>Part Description</th><td>${requirement.partDescription!"N/A"}</td></tr>
            <tr><th>Quantity</th><td>${requirement.quantity!"N/A"}</td></tr>
            <tr><th>PO No</th><td>${requirement.poNo!"N/A"}</td></tr>
            <tr><th>PO Date</th><td>${requirement.poDate!"N/A"}</td></tr>
            <tr><th>Part Name</th><td>${requirement.partName!"N/A"}</td></tr>
            <tr><th>Part No</th><td>${requirement.partNo!"N/A"}</td></tr>
            <tr><th>Prototype</th><td>${requirement.prototype!"N/A"}</td></tr>
            <tr><th>Resolution Date</th><td>${requirement.resolutionDate!"N/A"}</td></tr>
            <tr><th>Symptoms</th><td>${requirement.symptoms!"N/A"}</td></tr>
            <tr><th>Containment Actions</th><td>${requirement.containmentActions!"N/A"}</td></tr>
            <tr><th>Action Works</th><td>${requirement.actionWorks!"N/A"}</td></tr>

            <!-- D1 - Team -->
            <tr><th>Responsible Person</th><td>${requirement.responsiblePerson!"N/A"}</td></tr>
            <tr><th>Email ID</th><td>${requirement.emailId!"N/A"}</td></tr>
            <tr><th>Contact No</th><td>${requirement.contactNo!"N/A"}</td></tr>
            <tr><th>Team Members</th><td>${requirement.teamMembers!"N/A"}</td></tr>
            <tr><th>Team Members Roles</th><td>${requirement.teamMembersRoles!"N/A"}</td></tr>
            <tr><th>Team Goals</th><td>${requirement.teamGoals!"N/A"}</td></tr>

            <!-- D2 - Problem/Failure -->
            <tr><th>Complaint No</th><td>${requirement.complaintNo!"N/A"}</td></tr>
            <tr><th>Complaint Date</th><td>${requirement.complaintDate!"N/A"}</td></tr>
            <tr><th>Product Category</th><td>${requirement.productCategory!"N/A"}</td></tr>
            <tr><th>Product Description</th><td>${requirement.productDescription!"N/A"}</td></tr>
            <tr><th>Failure Type</th><td>${requirement.failureType!"N/A"}</td></tr>
            <tr><th>Failure Nature</th><td>${requirement.failureNature!"N/A"}</td></tr>
            <tr><th>Failure Impact</th><td>${requirement.failureImpact!"N/A"}</td></tr>
            <tr><th>Problem Focus</th><td>${requirement.problemFocus!"N/A"}</td></tr>
            <tr><th>Problem Flow</th><td>${requirement.problemFlow!"N/A"}</td></tr>
            <tr><th>Review Party</th><td>${requirement.reviewParty!"N/A"}</td></tr>

            <!-- D3 - Interim Actions -->
            <tr><th>Temporary Actions</th><td>${requirement.temporaryActions!"N/A"}</td></tr>
            <tr><th>Temporary Planned Date</th><td>${requirement.temporaryPlannedDate!"N/A"}</td></tr>
            <tr><th>Temporary Actual Date</th><td>${requirement.temporaryActualDate!"N/A"}</td></tr>
            <tr><th>Temporary Action Effective</th><td>${requirement.temporaryActionEffective!"N/A"}</td></tr>
            <tr><th>Containment Workbook</th><td>${requirement.containmentWorkbook!"N/A"}</td></tr>
            <tr><th>Customer Notified</th><td>${requirement.customerNotified!"N/A"}</td></tr>

            <!-- D4 - Problem Analysis -->
            <tr><th>Problem Reported</th><td>${requirement.problemReported!"N/A"}</td></tr>
            <tr><th>Defect Observed</th><td>${requirement.defectObserved!"N/A"}</td></tr>
            <tr><th>Root Cause</th><td>${requirement.rootCause!"N/A"}</td></tr>
            <tr><th>Escape Point</th><td>${requirement.escapePoint!"N/A"}</td></tr>

            <!-- D5 - Corrective Actions Planned -->
            <tr><th>Corrective Planned</th><td>${requirement.correctivePlanned!"N/A"}</td></tr>
            <tr><th>Action Escape Point</th><td>${requirement.actionEscapePoint!"N/A"}</td></tr>
            <tr><th>Corrective Planned Date</th><td>${requirement.correctivePlannedDate!"N/A"}</td></tr>

            <!-- D6 - Corrective Action Done -->
            <tr><th>Corrective Done</th><td>${requirement.correctiveDone!"N/A"}</td></tr>
            <tr><th>Corrective Actual Date</th><td>${requirement.correctiveActualDate!"N/A"}</td></tr>
            <tr><th>Corrective Action Effective</th><td>${requirement.correctiveActionEffective!"N/A"}</td></tr>
            <tr><th>Corrective Documented</th><td>${requirement.correctiveDocumented!"N/A"}</td></tr>

            <!-- D7 - Preventive Actions -->
            <tr><th>Preventive Action</th><td>${requirement.preventiveAction!"N/A"}</td></tr>

            <!-- D8 - Closure -->
            <tr><th>Congratulate</th><td>${requirement.congratulate!"N/A"}</td></tr>
            <tr><th>Closure Date</th><td>${requirement.closureDate!"N/A"}</td></tr>
            <tr><th>Approved By</th><td>${requirement.approvedBy!"N/A"}</td></tr>
        </table>
        <#else>
        <p>No RCA record found.</p>
        </#if>

      <!-- Create RCA Button -->
        <button type="submit"
           onclick="document.getElementById('rcaAnalysis8D').scrollIntoView({behavior: 'smooth'});"

            style="
                display: inline-block;
                padding: 12px 28px;
                background: linear-gradient(135deg, #173387, #00509e);
                color: #fff;
                font-weight: 700;
                font-size: 1rem;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                text-decoration: none;
                box-shadow: 0 3px 8px rgba(0, 51, 102, 0.3);
                transition: all 0.3s ease-in-out, transform 0.3s ease-in-out, box-shadow 0.3s ease-in-out;"
            onmouseover="this.style.background='linear-gradient(135deg, #00509e, #173387)'; this.style.transform='scale(1.05) translateY(-2px)'; this.style.boxShadow='0 6px 18px rgba(0, 51, 102, 0.45)';"
            onmouseout="this.style.background='linear-gradient(135deg, #173387, #00509e)'; this.style.transform='scale(1)'; this.style.boxShadow='0 3px 8px rgba(0, 51, 102, 0.3)';">
            Create New RCA
        </button>
    </div>
</div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
document.querySelector('form').addEventListener('submit', function(e) {
    const form = e.target;
    const elements = Array.from(form.elements);
    elements.forEach(el => {
        if ((el.tagName === 'INPUT' || el.tagName === 'TEXTAREA' || el.tagName === 'SELECT') 
             && !el.value) {
            el.disabled = false; // <-- remove this
        }
    });
});

  // Animate sections when scrolling into view
  const sections = document.querySelectorAll('.animate-section');
  const observer = new IntersectionObserver(entries => {
    entries.forEach(entry => {
      if (entry.isIntersecting) entry.target.classList.add('visible');
    });
  }, { threshold: 0.1 });

  sections.forEach(section => observer.observe(section));

  // Auto-expand textareas
  function autoResize(textarea) {
    textarea.style.height = "auto";
    textarea.style.height = textarea.scrollHeight + "px";
  }

  document.querySelectorAll("textarea").forEach(textarea => {
    // Resize on input
    textarea.addEventListener("input", () => autoResize(textarea));
    // Resize on load if prefilled
    autoResize(textarea);
  });
function toggleCard() {
    var content = document.getElementById("rcaCardContent");
    if(content.style.maxHeight) {
        content.style.maxHeight = null;
    } else {
        content.style.maxHeight = content.scrollHeight + "px";
        content.scrollIntoView({ behavior: "smooth", block: "start" });
    }
}
document.addEventListener('DOMContentLoaded', function() {
  const repeatSelect = document.getElementById('repeatIssue');
  const previousDiv = document.getElementById('previousReportDiv');
  const previousInput = document.getElementById('previousReportNo');

  // Safety: if elements not found, bail with console message
  if (!repeatSelect || !previousDiv || !previousInput) {
    console.warn('toggleReportNo: required element(s) missing', { repeatSelect, previousDiv, previousInput });
    return;
  }

  function toggleReportNo() {
    const val = repeatSelect.value;
    if (val === 'Y') {
      previousDiv.style.display = 'block';
      previousInput.value = '';         // let user type
      previousInput.readOnly = false;   // allow editing
    } else {
      previousDiv.style.display = 'none';
      previousInput.value = 'N/A';      // set N/A when not Y
      previousInput.readOnly = true;    // prevent accidental edits (optional)
      // IMPORTANT: do NOT set previousInput.disabled = true;
      // disabled inputs are NOT submitted with the form.
    }
  }

  // Attach handler and initialize state
  repeatSelect.addEventListener('change', toggleReportNo);
  toggleReportNo(); // initialize UI based on any pre-selected value
});
  // Initialize tooltips
document.addEventListener("DOMContentLoaded", function () {
    // Initialize all tooltips
    var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
    tooltipTriggerList.forEach(function (el) {
        new bootstrap.Tooltip(el);
    });

    // Initialize all popovers
    var popoverTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="popover"]'));
    popoverTriggerList.forEach(function (el) {
        new bootstrap.Popover(el);
    });
});
</script>
