<!-- Professional RCA Records Table -->
<style>
  /* Container card */
  .rca-card {
    background: rgba(255, 255, 255, 0.95);
    border-radius: 18px;
    padding: 24px;
    margin-top: 30px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
    backdrop-filter: blur(8px);
    animation: fadeInUp 0.6s ease;
  }

  .rca-card h2 {
    font-size: 1.6rem;
    font-weight: 700;
    color: #1a1a1a;
    margin-bottom: 18px;
    text-align: center;
    letter-spacing: -0.5px;
  }

  /* Table styling */
  .rca-table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0 8px;
    font-family: "Segoe UI", Roboto, sans-serif;
    font-size: 14px;
  }

.rca-table thead th {
    background: #173387;       /* Dark blue background */
    color: #ffffff;            /* White text */
    font-weight: 600;
    padding: 12px 16px;
    text-align: left;
    border-bottom: 2px solid #e0e6ed;
}

  .rca-table tbody tr {
    background: #fff;
    box-shadow: 0 2px 6px rgba(0,0,0,0.05);
    border-radius: 12px;
    transition: transform 0.2s ease, box-shadow 0.2s ease;
    animation: fadeIn 0.5s ease both;
  }

  .rca-table tbody tr:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 16px rgba(0,0,0,0.12);
    background: #f9fcff;
  }

  .rca-table td {
    padding: 14px 16px;
    border-top: 1px solid #f1f1f1;
    color: #333;
  }

  .rca-table td:first-child {
    border-radius: 12px 0 0 12px;
  }
  .rca-table td:last-child {
    border-radius: 0 12px 12px 0;
  }

  /* Links */
  .rca-table a {
    color: #173387;
    font-weight: 600;
    text-decoration: none;
    transition: color 0.2s ease;
  }

  .rca-table a:hover {
    color: #173387;
    text-decoration: underline;
  }

  /* Status badges */
  .status-badge {
    padding: 5px 12px;
    border-radius: 999px;
    font-size: 12px;
    font-weight: 600;
    display: inline-block;
    text-transform: capitalize;
    animation: popIn 0.4s ease;
  }

  .status-created { background: #e0e0e0; color: #444; }
  .status-inprogress { background: #fff3cd; color: #856404; }
  .status-completed { background: #d4edda; color: #155724; }
  .status-closed { background: #f8d7da; color: #721c24; }

  /* Animations */
  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(10px); }
    to { opacity: 1; transform: translateY(0); }
  }

  @keyframes fadeInUp {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
  }

  @keyframes popIn {
    from { transform: scale(0.8); opacity: 0; }
    to { transform: scale(1); opacity: 1; }
  }

  /* Responsive - Cards on mobile */
  @media (max-width: 768px) {
    .rca-table thead {
      display: none;
    }

    .rca-table, .rca-table tbody, .rca-table tr, .rca-table td {
      display: block;
      width: 100%;
    }

    .rca-table tr {
      margin-bottom: 16px;
      border-radius: 14px;
      overflow: hidden;
    }

    .rca-table td {
      padding: 12px;
      text-align: right;
      border: none;
      position: relative;
    }

    .rca-table td::before {
      content: attr(data-label);
      position: absolute;
      left: 12px;
      font-weight: 600;
      color: #555;
    }
  }
</style><!-- RCA List Table with Checkboxes -->
<div class="rca-card">
  <h2>RCA Records</h2>
  <table class="rca-table">
    <thead>
      <tr>
        <th>Select</th>
        <th>RCA ID</th>
        <th>RCA No</th>
        <th>Status</th>
        <th>Date From</th>
        <th>Date To</th>
        <th>Supplier Name</th>
        <th>Customer Name</th>
        <th>Customer Code</th>
        <th>Shipment No</th>
        <th>Repeat Issue</th>
        <th>Previous Report No</th>
        <th>Revision</th>
        <th>Part Description</th>
        <th>Quantity</th>
        <th>PO No</th>
        <th>PO Date</th>
        <th>Part Name</th>
        <th>Part No</th>
        <th>Prototype</th>
        <th>Resolution Date</th>
        <th>Symptoms</th>
        <th>Containment Actions works?</th>
        <th>Action Works</th>
        <th>Responsible Person</th>
        <th>Email ID</th>
        <th>Contact No</th>
        <th>Team Members</th>
        <th>Team Members Roles</th>
        <th>Team Goals</th>
        <th>Complaint No</th>
        <th>Complaint Date</th>
        <th>Product Category</th>
        <th>Product Description</th>
        <th>Failure Type</th>
        <th>Failure Nature</th>
        <th>Failure Impact</th>
        <th>Problem Focus</th>
        <th>Problem Flow</th>
        <th>Problem Description Reviewed with Affected Party?</th>
        <th>Temporary Actions</th>
        <th>Temporary Planned Date</th>
        <th>Temporary Actual Date</th>
        <th>Temporary Action Effective</th>
        <th>Temporary Containment Action Recorded in Workbook?</th>
        <th>Customer Notified for Resumption of Shipping?</th>
        <th>Problem Reported</th>
        <th>Defect Observed</th>
        <th>Corrective Actions for the Root Cause</th>
        <th>Escape Point Verification</th>
        <th>Corrective Planned</th>
        <th>Action Escape Point</th>
        <th>Corrective Planned Date</th>
        <th>Corrective Done</th>
        <th>Corrective Actual Date</th>
        <th>Is Corrective Action Effective?</th>
        <th>Is Corrective Documented?</th>
        <th>Preventive Action</th>
        <th>Congratulate</th>
        <th>Closure Date</th>
        <th>Approved By</th>
      </tr>
    </thead>
    <tbody>
      <#list listRca as rca>
      <tr>
        <td><input type="checkbox" class="rcaCheckbox" value="${rca.rcaId!}"></td>
        <td>${rca.rcaId!}</td>
        <td>
    <a href="<@ofbizUrl>rca8dForm?rcaId=${rca.rcaId}#rcaToggleBtn</@ofbizUrl>">
        ${rca.rcaNo!}
    </a>
</td>
        <td>${rca.status!}</td>
        <td>${rca.dateFrom!}</td>
        <td>${rca.dateTo!}</td>
        <td>${rca.supplierName!}</td>
        <td>${rca.customerName!}</td>
        <td>${rca.customerCode!}</td>
        <td>${rca.shipmentNo!}</td>
        <td>${rca.repeatIssue!}</td>
        <td>${rca.previousReportNo!}</td>
        <td>${rca.revision!}</td>
        <td>${rca.partDescription!}</td>
        <td>${rca.quantity!}</td>
        <td>${rca.poNo!}</td>
        <td>${rca.poDate!}</td>
        <td>${rca.partName!}</td>
        <td>${rca.partNo!}</td>
        <td>${rca.prototype!}</td>
        <td>${rca.resolutionDate!}</td>
        <td>${rca.symptoms!}</td>
        <td>${rca.containmentActions!}</td>
        <td>${rca.actionWorks!}</td>
        <td>${rca.responsiblePerson!}</td>
        <td>${rca.emailId!}</td>
        <td>${rca.contactNo!}</td>
        <td>${rca.teamMembers!}</td>
        <td>${rca.teamMembersRoles!}</td>
        <td>${rca.teamGoals!}</td>
        <td>${rca.complaintNo!}</td>
        <td>${rca.complaintDate!}</td>
        <td>${rca.productCategory!}</td>
        <td>${rca.productDescription!}</td>
        <td>${rca.failureType!}</td>
        <td>${rca.failureNature!}</td>
        <td>${rca.failureImpact!}</td>
        <td>${rca.problemFocus!}</td>
        <td>${rca.problemFlow!}</td>
        <td>${rca.reviewParty!}</td>
        <td>${rca.temporaryActions!}</td>
        <td>${rca.temporaryPlannedDate!}</td>
        <td>${rca.temporaryActualDate!}</td>
        <td>${rca.temporaryActionEffective!}</td>
        <td>${rca.containmentWorkbook!}</td>
        <td>${rca.customerNotified!}</td>
        <td>${rca.problemReported!}</td>
        <td>${rca.defectObserved!}</td>
        <td>${rca.rootCause!}</td>
        <td>${rca.escapePoint!}</td>
        <td>${rca.correctivePlanned!}</td>
        <td>${rca.actionEscapePoint!}</td>
        <td>${rca.correctivePlannedDate!}</td>
        <td>${rca.correctiveDone!}</td>
        <td>${rca.correctiveActualDate!}</td>
        <td>${rca.correctiveActionEffective!}</td>
        <td>${rca.correctiveDocumented!}</td>
        <td>${rca.preventiveAction!}</td>
        <td>${rca.congratulate!}</td>
        <td>${rca.closureDate!}</td>
        <td>${rca.approvedBy!}</td>
      </tr>
      </#list>
    </tbody>
  </table>

  <div style="margin-top:20px; text-align:right;">
    <button type="button" onclick="printSelectedRcas()"
            style="padding:10px 24px; background:#173387; color:#fff; border:none; border-radius:6px; font-weight:600; cursor:pointer;"
            onmouseover="this.style.background='#00509e';"
            onmouseout="this.style.background='#173387';">
      Print Selected
    </button>
  </div>
</div>
<script>
function printSelectedRcas() {
    const selectedIds = Array.from(document.querySelectorAll('.rcaCheckbox:checked'))
                             .map(cb => cb.value);

    if(selectedIds.length === 0){
        alert("Please select at least one RCA to print.");
        return;
    }

    // Logo + header
    let html = `
      <div style="text-align:center; margin-bottom:8px;">
        <img src="/images/ofbiz_logo.png" alt="Company Logo" style="max-height:40px; margin-bottom:2px;">
        <h2 style="font-size:12px;">8D RCA Analysis Records</h2>
      </div>
    `;

    html += '<table style="width:100%; border-collapse: collapse; font-size:7px;">';
    html += '<thead><tr style="background:#173387; color:#fff; font-size:7px;">';

    // Table headers
    html += `<th>RCA ID</th><th>RCA No</th><th>Status</th><th>Date From</th><th>Date To</th>
      <th>Supplier Name</th><th>Customer Name</th><th>Customer Code</th><th>Shipment No</th>
      <th>Repeat Issue</th><th>Previous Report No</th><th>Revision</th><th>Part Description</th>
      <th>Quantity</th><th>PO No</th><th>PO Date</th><th>Part Name</th><th>Part No</th><th>Prototype</th>
      <th>Resolution Date</th><th>Symptoms</th><th>Containment Actions?</th><th>Action Works</th>
      <th>Responsible Person</th><th>Email ID</th><th>Contact No</th><th>Team Members</th>
      <th>Team Members Roles</th><th>Team Goals</th><th>Complaint No</th><th>Complaint Date</th>
      <th>Product Category</th><th>Product Description</th><th>Failure Type</th><th>Failure Nature</th>
      <th>Failure Impact</th><th>Problem Focus</th><th>Problem Flow</th><th>Problem Description Reviewed with Affected Party?</th>
      <th>Temporary Actions</th><th>Temporary Planned Date</th><th>Temporary Actual Date</th>
      <th>Is Temporary Action Effective?</th><th>Temporary Containment Action Recorded Containment Workbook?k</th><th>Customer Notified for Resumption of Shipping?</th>
      <th>Problem Reported</th><th>Defect Observed</th><th>Corrective Actions for the Root Cause</th><th>Escape Point Verification</th>
      <th>Corrective Planned</th><th>Action Escape Point</th><th>Corrective Planned Date</th>
      <th>Corrective Done</th><th>Corrective Actual Date</th><th>Is Corrective Action Effective?</th>
      <th>Is Corrective Documented?</th><th>Preventive Action</th><th>Congratulate Team/person</th>
      <th>Closure Date</th><th>Approved By</th>`;

    html += '</tr></thead><tbody>';

    document.querySelectorAll('.rca-table tbody tr').forEach(row => {
        const checkbox = row.querySelector('.rcaCheckbox');
        if(selectedIds.includes(checkbox.value)){
            html += '<tr>';
            row.querySelectorAll('td').forEach((td, index) => {
                if(index > 0){ // skip checkbox
                    html += '<td style="border:1px solid #000; padding:1px 2px; font-size:7px;">' + td.innerText + '</td>';
                }
            });
            html += '</tr>';
        }
    });

    html += '</tbody></table>';

    const printWindow = window.open('', '', 'width=1400,height=900');
    printWindow.document.write('<html><head><title>Printable RCA Records</title>');
    printWindow.document.write('<style>@media print {@page { size: A3 landscape; margin:10mm;} body{font-family:Segoe UI, Tahoma, Geneva, Verdana; font-size:7px;} table {width:100%; border-collapse: collapse;} th, td {border:1px solid #000; padding:1px 2px; text-align:left; vertical-align:top;} th {background-color:#173387; color:#fff; font-weight:600;}}</style>');
    printWindow.document.write('</head><body>');
    printWindow.document.write(html);
    printWindow.document.write('</body></html>');
    printWindow.document.close();

    printWindow.onload = function() {
        printWindow.focus();
        printWindow.print();
    };
}
</script>
