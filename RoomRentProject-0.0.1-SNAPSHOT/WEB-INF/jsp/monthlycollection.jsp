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

    <title>Monthly Collection</title>
    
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
        @import url('https://fonts.googleapis.com/css2?family=Noto+Sans:ital,wght@0,100..900;1,100..900&display=swap');

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            display: flex;
            justify-content: center;
            align-items: center;
            width: 100%;
            font-family: "Noto Sans", sans-serif;
        }

        .MainContent {
            width: 100%;
            height: 100%;
            border: 1px solid #dddddd;
            /* margin: 20px auto; */
            margin-bottom: 20px;
            margin-top: 20px;

        }

        .headings {
            display: grid;
            grid-template-columns: 1fr 1fr;
        }

        .MainTable {
            border-collapse: collapse;
            text-align: left;
            overflow: hidden;
            cursor: pointer;
            width: 100%;
            border-radius: 8px;
        }

        .billingTableHead tr th {
            /* border: 1px solid rgb(255, 255, 255); */
            font-size: 16px;
            padding: 10px 0px;
            font-family: "Noto Sans", sans-serif;
            background-color: red;
            color: white;
        }

        .billingTableHead tr th {
            text-align: center;
        }

        .billingTableHead tr td {
            text-align: center;
        }

        .billingTableBody td {
            padding: .8rem 0rem;
            font-size: 13.5px;
            border-bottom: 1px solid #e2e2e2;
            text-align: center;
            color: #545454;
            font-weight: 500;
        }

        .barcode{
            width: 200px;
            height: 200px;
            border: 1px solid #dddddd;
        }

        .billingtitle{
            color: white;
        }

        @media print {
            @page {
                border: 1px solid black;
            }

            .MainContent {
                width: 100%;
            }

            .billingtitle {
                font-size: 25px;
            }
        }
    </style>

</head>

<body>
     
<div class="wrapper">
		<jsp:include page="sidenav.jsp"></jsp:include>
		<div class="main">
		 <jsp:include page="header.jsp"></jsp:include>
		 
    <div class="mt-3 px-3">
        <form id="formid">
            <div>
                <h3 style="font-weight: 600; text-decoration: underline;" class="text-primary">Current Month Rent Collection</h3>
                <div class="row">
                
                <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="date" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="startdate" name="startdate" readonly>
                            <label for="floatingInput">Rent Start Month Date</label>
                        </div>
                </div>
                
                <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="date" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="enddate" name="enddate" readonly>
                            <label for="floatingInput">Rent End Month Date</label>
                        </div>
                </div>
                
                <div class="col-lg-3 p-3"></div>
                <div class="col-lg-3 p-3"></div>
                
                <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="date" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="date" name="date" value="${currentdate}">
                            <label for="floatingInput">Live Date</label>
                        </div>
                </div>
                
                 <div class="col-lg-3 p-3">
                      <input type="hidden" id="id" name="id">
                        <div class="form-floating mb-3">
                        <select class="form-control border-0 border-bottom shadow-none rounded-0" 
                                id="roomno" name="roomno">
                        <option selected disabled>Select Room No</option>
                        </select>
                        <label for="floatingInput">Room No</label>
                        </div>
                 </div>
                
                    <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="roomrent" name="roomrent" placeholder="name@example.com">
                            <label for="floatingInput">Room Rent</label>
                        </div>
                    </div>

                    <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="mobileno" name="mobileno" placeholder="name@example.com">
                            <label for="floatingInput">Contact No</label>
                        </div>
                    </div>
                    
                     <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text"
                                class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="pastpending" name="pastpending" readonly placeholder="name@example.com">
                            <label for="floatingInput">Past Pending</label>
                        </div>
                    </div>
                    
                    <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="unitrate" name="unitrate" readonly placeholder="name@example.com">
                            <label for="floatingInput">Unit Rate</label>
                        </div>
                    </div>
                    
                    <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="previousmeterreading" name="previousmeterreading" readonly placeholder="name@example.com">
                            <label for="floatingInput">Previous Meter Reading</label>
                        </div>
                    </div>
                    
                     <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="currentmeterreading" name="currentmeterreading" placeholder="name@example.com">
                            <label for="floatingInput">Current Meter Reading</label>
                        </div>
                    </div>
                    
                    <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="totalmeterreading" name="totalmeterreading" readonly placeholder="name@example.com">
                            <label for="floatingInput">Total Meter Reading</label>
                        </div>
                    </div>
                    
                    <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="totalmeterbill" name="totalmeterbill" readonly placeholder="name@example.com">
                            <label for="floatingInput">Total Meter Bill</label>
                        </div>
                    </div>
                   
                   <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="adjustment" name="adjustment" placeholder="name@example.com">
                            <label for="floatingInput">Adjustment(Discount Amount)</label>
                        </div>
                    </div>
                    
                    <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="totalrentamount" name="totalrentamount" readonly placeholder="name@example.com">
                            <label for="floatingInput">Total Rent Amount</label>
                        </div>
                    </div>
                    
                    <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text"
                                class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="advance" name="advance" readonly placeholder="name@example.com">
                            <label for="floatingInput">Advance Pay</label>
                        </div>
                    </div>
                    
                    <div class="mb-3 mt-3 text-center">
                		<button class="btn btn-info" id="generatebill" style="color: white;">Generate Bill</button>
            		</div>
            	
                    <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                        </div>
                    </div>
                    
                    <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text"
                                class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="paidamount" name="paidamount" placeholder="name@example.com">
                            <label for="floatingInput">Paid Amount</label>
                        </div>
                    </div>

                    <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="remainingpayamount" name="remainingpayamount" readonly placeholder="name@example.com">
                            <label for="floatingInput">Remaining Pay Amount</label>
                        </div>
                    </div>
                </div>
            </div>
            <div class="mb-3 mt-3 text-center">
                <button class="btn btn-primary" id="submitbtn">Submit</button>
            </div>
        </form>
        </div>
        
         <!-- Modal code -->
        
        <div class="modal fade fontfamily2" id="exampleModal2" tabindex="-1"
        			aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-scrollable modal-xl modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title text-black" id="staticBackdropLabel" style="text-transform: uppercase; font-weight: 600;">Month Rent Collection Details</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">            
      <div class="MainContent">
        <div class="headings" style="background-color: #000000; height: 100px;">
            <div>
                <div style="display: flex; align-items: center; padding: 20px 10px; margin-top: 8px;"></div>
            </div>
            <div>
                <div
                    style="height: 130px; background: linear-gradient(to right, rgb(252, 74, 26), rgb(247, 183, 51)); border-top-left-radius: 65px; border-bottom-left-radius: 65px;">
                    <div
                        style="height: 100%; display: flex; justify-content: center; align-items: center; flex-direction: column;">
                        <h4 style="color: white; text-transform: uppercase; font-weight: 700; font-size: 28px;">Bill of
                            Supply</h4>
                        <div style="font-weight: 400; font-size: 15px;  margin-top: 5px;">
                            <label for="" style="margin-right: 45px; color: white;">Invoice Date</label>
                            <label id="date1" style="color: white;"></label>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="headings" style="margin-top: 40px;">
            <div>
                <div style="margin-left: 30px; margin-top: 30px;">
                    <h5 style="color: rgb(252, 74, 26); font-size: 17px; text-transform: uppercase;">Rent Month Date</h5>
                    <div style="margin-top: 15px;">
                        <label id="startdate1" style="margin: 0; color: #909090; font-size: 13px; padding: 2px 0px;"></label>
                        <label style="margin: 0; color: #909090; font-size: 13px; padding: 2px 0px;">&nbsp;-&nbsp;</label>
                        <label id="enddate1" style="margin: 0; color: #909090; font-size: 13px; padding: 2px 0px;"></label>
                        <p style="margin: 0; color: #909090; font-size: 15px; padding: 2px 0px;"></p>
                    </div>
                </div>
                <div style="margin-left: 30px; margin-top: 30px;">
                    <h5 style="color: rgb(252, 74, 26); font-size: 19px; text-transform: uppercase;">Bill To</h5>
                    <p id="name" style="font-size: 23px; font-weight: 500; text-transform: uppercase; color: rgb(96, 96, 96);"></p>

                    <div style="margin-top: 15px;">
                    	<label style="margin: 0; color: #909090; font-size: 15px;">Room No</label>
                        <label style="margin: 0; color: #909090; font-size: 13px; padding: 2px 0px;">&nbsp;-&nbsp;</label>
                        <label id="roomno1" style="margin: 0; color: #909090; font-size: 15px; padding: 2px 0px;"></label>
                        <p id="mobileno1" style="margin: 0; color: #909090; font-size: 15px; padding: 2px 0px;"></p>
                        <p style="margin: 0; color: #909090; font-size: 15px; padding: 2px 0px;"></p>
                    </div>
                </div>
            </div>

            <div style="display: flex; justify-content: center;">
                <div style="margin-left: 30px; margin-top: 30px;">
                    <h5 style="color: rgb(252, 74, 26); font-size: 19px; text-transform: uppercase;">Bill From</h5>
                    <p style="font-size: 23px; font-weight: 500; text-transform: uppercase; color: rgb(96, 96, 96);">
                        Animas Rocky</p>

                    <div style="margin-top: 15px;">
                        <p style="margin: 0; color: #909090; font-size: 15px; padding: 2px 0px;">Apexo Inc</p>
                        <p style="margin: 0; color: #909090; font-size: 15px; padding: 2px 0px;">billing@apexo.com</p>
                        <p style="margin: 0; color: #909090; font-size: 15px; padding: 2px 0px;">169 Teroghoria,
                            Bangladesh</p>
                    </div>
                </div>
            </div>
        </div>

        <div style="margin-top: 45px; padding: 0 30px;">
            <table class="MainTable">
                <thead class="billingTableHead">
                    <tr>
                        <th>Expanse</th>
                        <th>Unit</th>
                        <th>Amount</th>
                    </tr>
                </thead>
                <tbody class="billingTableBody">
                    <tr>
                        <td><label>Room Rent</label></td>
                        <td></td>
                        <td><label id="roomrent1"></label></td>
                    </tr>
                    <tr>
                        <td><label>Current Meter Reading</label></td>
                        <td><label id="currentmeterreading1"></label></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td><label>Previous Meter Reading</label></td>
                        <td><label id="previousmeterreading1"></label></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td><label>Total Meter Reading</label></td>
                        <td><label id="totalmeterreading1"></label></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td><label>Unit Rate</label></td>
                        <td><label id="unitrate1"></label></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td><label>Total Meter Bill</label></td>
                        <td></td>
                        <td><label id="totalmeterbill1"></label></td>
                    </tr>
                    <tr>
                        <td><label>Past Pending</label></td>
                        <td></td>
                        <td><label id="pastpending1"></label></td>
                    </tr>
                    <tr>
                        <td><label>Adjustment(Discount Amount)</label></td>
                        <td></td>
                        <td><label id="adjustment1"></label></td>
                    </tr>
                    <tr>
                        <td><label>Advance Pay</label></td>
                        <td></td>
                        <td><span>-</span><label id="advance1"></label></td>
                    </tr>
                </tbody>

                <tbody class="billingTableBody" style="background-color: red;">
                    <tr>
                        <td><label></label></td>
                        <td><label style="font-size: 17px; font-weight: 500; color: white;"> Total </label></td>
                        <td><label id="totalrentamount1" style="font-size: 17px; font-weight: 500; color: white;"></label></td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="headings" style="padding: 0px 30px; margin-top: 35px;">
            <div >
                <div class="barcode">
					<img alt="" height="195px" width="195px" id="viewqrimage"
					src="./profile1.jpg">
                </div>
            </div>
            <div>
                <table class="MainTable">
                    <thead class="">
                        <tr>
                            <th></th>
                            <th></th>
                        </tr>
                    </thead>

                    <tbody class="billingTableBody">
                        <tr>
                            <td style="border-bottom: none;"><label>Remaining Pay Amount</label></td>
                            <td style="border-bottom: none;"><label id="remainingpayamount1"></label></td>
                        </tr>

                        <tr>
                            <td style="border-bottom: none;"><label>Paid Amount</label></td>
                            <td style="border-bottom: none;"><label id="paidamount1"></label></td>
                        </tr>
                        
                        <tr>
                        	<td></td>
                        </tr>
                    </tbody>
                    
                    <tbody class="billingTableBody" style="background-color: red;">
                        <tr >
                            <td style="border-bottom: none; color: white;"><label>Banking Details</label></td>
                            <td></td>
                        </tr>
                    </tbody>

                    <tbody class="billingTableBody">
                        <tr>
                            <td style="border-bottom: none;"><label>Account No.</label></td>
                            <td style="border-bottom: none;"><label id="accountno"></label></td>
                        </tr>
                        <tr>
                            <td style="border-bottom: none;"><label>IFSC</label></td>
                            <td style="border-bottom: none;"><label id="ifsc"></label></td>
                        </tr>
                        <tr>
                            <td style="border-bottom: none;"><label>Bank Name</label></td>
                            <td style="border-bottom: none;"><label id="bankname"></label></td>
                        </tr>
                    </tbody>
                    
                </table>
            </div>
        </div>

    </div>
 				</div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-success" data-bs-dismiss="modal">Sent</button>
                </div>
            </div>
        </div>
    </div>
    
        </div>
    </div>
    
    
   <script src="js/edsAdmin.js"></script>
   <script src="js/monthlycollection.js"></script>
   <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>
</body>

</html>