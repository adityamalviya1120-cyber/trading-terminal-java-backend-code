<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
        <link rel="stylesheet" href="./style.css">
        <script src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/3.46.0/apexcharts.min.js"></script>

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.11.5/css/jquery.dataTables.min.css">
<script src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>

	<script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    
    <link rel="stylesheet" href="css/style.css">
    <title>Monthly And Yearly Report</title>
    
<style>
.modal-table {
    table-layout: fixed;
    width: 100%;
}
.modal-table td {
    width: 50%;
}
</style>
<style>

@media print {
    
     .modal-body-wrapper {
            overflow-y: scroll;
            height: 60vh;
        }
    .modal-body { 
             width: auto;
             height: auto;
             overflow: visible !important;  
    }
    
        body.modal-open {
        visibility: hidden;
    }

    body.modal-open .modal .modal-header,
    body.modal-open .modal .modal-body {
        visibility: visible; 
    }
    .modal-footer{
        visibility:hidden;
    }
    .modal-header{
        visibility:visible;
    } 
    
</style>

</head>

<body>
<div class="wrapper">
<jsp:include page="sidenav.jsp"></jsp:include>
<div class="main">
<jsp:include page="header.jsp"></jsp:include>

<br>
<h3 style="font-weight: 600; text-decoration: underline; text-align: center;" class="text-primary">Monthly And Yearly Reports</h3>
<br>

<!-- table  -->
	<div class="mt-3 border border-muted mx-3 rounded-3">
        <!-- Filter Code -->
        <div class="row px-2 py-3">
            <div class="col-lg-3 d-flex justify-content-center align-items-center">
               <!--  <div style="font-size: 14px; gap: 1rem;" class="d-flex text-muted">
                    <label for="" class="text-uppercase" style="font-weight: 100;">From Date:</label>
                    <input type="date" name="fDate" id="fDate" class="border-0 text-muted" style="outline: none;">
                </div> -->
            </div>
            <div class="col-lg-3 d-flex justify-content-center align-items-center">
                <!-- <div style="font-size: 14px; gap: 1rem;" class="d-flex text-muted">
                    <label for="" class="text-uppercase" style="font-weight: 100;">To Date:</label>
                    <input type="date" name="tDate" id="tDate" class="border-0 text-muted" style="outline: none;">
                </div>
                
                <div class="col-lg-3 d-flex justify-content-center align-items-center">
            <button class="btnstyle"  onclick="searchByDate()" style=" background-color: #29C89F">Find</button>
            </div> -->
            </div>
            
            <div class="col-lg-3 d-flex justify-content-center align-items-center">
                <div class="dateBox">
                    <input type="text" id="search"  class="border-0 datestyle" style="outline: none;"  onkeyup="filterSearchTable()"
                        placeholder="Search">
                    <a href="">
                        <i class="lni lni-search"></i>
                    </a>
                </div>
            </div>

            <div class="col-lg-3 d-flex justify-content-center align-items-center">
                <button class="btnstyle" id="exportButton">Export</button>
            </div>
        </div>

        <!-- Table Code -->
        <div class="TableCont" >
            <table class="MainTable" id="table">
                <thead class="tableheading">
                    <tr>
                    	<th style="width: 150px;">Sr No.</th>
                        <th style="width: 150px;">Room No</th>
                        <th style="width: 200px;">Name</th>
                        <th style="width: 150px;">Date</th>
                        <th style="width: 150px;">Contact No</th>
                        <th style="width: 200px;">Aadhar No</th>
                        <th style="width: 150px;">Room Rent</th>
                        <th style="width: 150px;">Current Meter Reading</th>
                        <th style="width: 150px;">Previous Meter Reading</th>
                        <th style="width: 150px;">Total Meter Reading</th>
                        <th style="width: 150px;">Unit Rate</th>
                        <th style="width: 150px;">Total Meter Bill</th>
                        <th style="width: 150px;">Today Rent Amount</th>
                        <th style="width: 150px;">Paid Amount</th>
                        <th style="width: 150px;">Past Pending</th>
                        <th style="width: 150px;">Adjustment</th>
                        <th style="width: 150px;"></th>
                    </tr>
                </thead>
                <tbody class="tablebody" id="reporttable">
               
                </tbody>
            </table>
        </div>
      </div>
   
   
   <!-- Modal code -->
        
       <div class="modal fade fontfamily2" id="exampleModal2" tabindex="-1"
        			aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-scrollable modal-xl modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title text-black" id="staticBackdropLabel" style="text-transform: uppercase; font-weight: 600;">
                    Monthly And Yearly Report Details</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mt-5">
                        <table class="table table-bordered rounded-3 modal-table">
                            <tbody>
                                <tr class="text-center"><th>Room No</th><td></td></tr>
                                <tr class="text-center"><th>Name</th><td></td></tr>
                                <tr class="text-center"><th>Date</th><td></td></tr>
                                <tr class="text-center"><th>Contact No</th><td></td></tr>
                                <tr class="text-center"><th>Aadhar No</th><td></td></tr>
                                <tr class="text-center"><th>Room Rent</th><td></td></tr>
                                <tr class="text-center"><th>Current Meter Reading</th><td></td></tr>
                                <tr class="text-center"><th>Previous Meter Reading</th><td></td></tr>
                                <tr class="text-center"><th>Total Meter Reading</th><td></td></tr>
                                <tr class="text-center"><th>Unit Rate</th><td></td></tr>
                                <tr class="text-center"><th>Total Meter Bill</th><td></td></tr>
                                <tr class="text-center"><th>Today Rent Amount</th><td></td></tr>
                                <tr class="text-center"><th>Paid Amount</th><td></td></tr>
                                <tr class="text-center"><th>Past Pending</th><td></td></tr>
                                <tr class="text-center"><th>Adjustment</th><td></td></tr>
                            </tbody>
                        </table>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-success print" onclick="window.print()">Print</button>
                </div>
            </div>
        </div>
    </div>
        
    </div>
</div>
 <script src="js/edsAdmin.js"></script>
 <script src="js/monthlyandyearlyreport.js"></script>
 
 <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>
</body>

</html>