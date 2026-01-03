<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link href="https://cdn.lineicons.com/4.0/lineicons.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
     
     <script src="https://kit.fontawesome.com/ae73087723.js" crossorigin="anonymous"></script>   
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.5.0/chart.min.js"
        integrity="sha512-asxKqQghC1oBShyhiBwA+YgotaSYKxGP1rcSYTDrB0U6DxwlJjU59B67U8+5/++uFjcuVM8Hh5cokLjZlhm3Vg=="
        crossorigin="anonymous" referrerpolicy="no-referrer"></script>
        
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.11.5/css/jquery.dataTables.min.css">
<script src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>

<title>Admin Panel</title>
<link rel="stylesheet" href="css/admin.css">
</head>

<body>
	<div class="wrapper">
		<jsp:include page="sidenav.jsp"></jsp:include>
		<div class="main">
		 <jsp:include page="header.jsp"></jsp:include>
		 
		   <!-- <div class="mt-3 px-3">
                <div>
                    <div class="row">
                        <div class="col p-3 d-flex justify-content-center align-items-center">
                            <div style="width: 280px; height: 140px; cursor: pointer; border-radius: 18px;"
                                class="border border shadow-sm backImage">
                                <div class="w-100 h-100 d-flex justify-content-center align-items-center"
                                    style="gap: 2.3rem;">
                                    <div class="pulse1">
                                        <i class="lni lni-wallet text-white fs-3"></i>
                                    </div>
                                    <div>
                                        <p class="m-0 fontfamily2" style="font-size: 25px; color: #3b7ddd;">$46650</p>
                                        <p style="font-size: 12px; color: #3b7ddd;" class="m-0">Total Amount</p>
                                    </div>
                                </div>
                            </div>

                        </div>
                        <div class="col p-3 d-flex justify-content-center align-items-center">
                            <div style="width: 280px; height: 140px; cursor: pointer; border-radius: 18px;"
                                class="border border shadow-sm backImage">
                                <div class="w-100 h-100 d-flex justify-content-center align-items-center"
                                    style="gap: 2.3rem;">
                                    <div class="pulse2">
                                        <i class="lni lni-coin text-white fs-3"></i>
                                    </div>
                                    <div>
                                        <p class="m-0 fontfamily2" style="font-size: 25px; color: #FCDC5A;">$1814</p>
                                        <p style="font-size: 12px; color: #FCDC5A;" class="m-0">Monthly Amount</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col p-3 d-flex justify-content-center align-items-center">
                            <div style="width: 280px; height: 140px; cursor: pointer; border-radius: 18px;"
                                class="border border shadow-sm backImage">
                                <div class="w-100 h-100 d-flex justify-content-center align-items-center"
                                    style="gap: 2.3rem;">
                                    <div class="pulse3">
                                        <i class="lni lni-credit-cards text-white fs-3"></i>
                                    </div>
                                    <div>
                                        <p class="m-0 fontfamily2" style="font-size: 25px; color: #FFC7D9;">$5410</p>
                                        <p style="font-size: 12px; color: #FFC7D9;" class="m-0">Due Amount</p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col p-3 d-flex justify-content-center align-items-center">
                            <div style="width: 280px; height: 140px; cursor: pointer; border-radius: 18px;"
                                class="border border shadow-sm backImage">
                                <div class="w-100 h-100 d-flex justify-content-center align-items-center"
                                    style="gap: 2.3rem;">
                                    <div class="pulse4">
                                        <i class="lni lni-database text-white fs-3"></i>
                                    </div>
                                    <div>
                                        <p class="m-0 fontfamily2" style="font-size: 25px; color: rgb(0, 227, 150);">
                                            $4259</p>
                                        <p style="font-size: 12px; color: rgb(0, 227, 150);" class="m-0">Withdraw</p>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div> -->
		        
		        <!-- pai and bar chart -->
		    <!-- <div class="mt-3 px-3">
                <div class="chartCard d-flex justify-content-evenly">
                    <div class="chartBox shadow">
                        <canvas id="myChart"></canvas>
                    </div>
                    <div class="chartBox2 shadow">
                        <canvas id="piechart"></canvas>
                    </div>
                </div>
            </div> -->
            
            
            <div>
                    <div class="row">
                        <div class="col p-3 d-flex justify-content-center align-items-center">
                            <div style="width: 280px; height: 140px; cursor: pointer; border-radius: 18px;"
                                class="border border shadow-sm bg-white">
                                <div class="w-100 h-100 d-flex justify-content-center align-items-center"
                                    style="gap: 2.3rem;">
                                    <div class="pulse1">
                                        <i class="lni lni-wallet text-white fs-3"></i>
                                    </div>
                                    <div>
                                        <label id="totalpastmonth" class="m-0 fontfamily2" style="font-size: 25px; color: #f31717; font-weight: 700;">${totalpastmonth}</label>
                                        <p style="font-size: 12px; color: #f31717;" class="m-0">Total Past-Month-Amt</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col p-3 d-flex justify-content-center align-items-center">
                            <div style="width: 280px; height: 140px; cursor: pointer; border-radius: 18px;"
                                class="border border shadow-sm  bg-white">
                                <div class="w-100 h-100 d-flex justify-content-center align-items-center"
                                    style="gap: 2.3rem;">
                                    <div class="pulse2">
                                        <i class="lni lni-coin text-white fs-3"></i>
                                    </div>
                                    <div>
                                    	<a id="totalsaving" style="font-size: 0px;">${totalsaving}</a>
                                        <label id="totalsaving1" class="m-0 fontfamily2" style="font-size: 25px; color: #455D7A; font-weight: 700;">${totalsaving}</label>
                                        <p style="font-size: 12px; color: #455D7A;" class="m-0">Total Saving</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col p-3 d-flex justify-content-center align-items-center">
                            <div style="width: 280px; height: 140px; cursor: pointer; border-radius: 18px;"
                                class="border border shadow-sm  bg-white">
                                 <!-- <div class="filter dropdown-center">
                                    <a href="#" class="icon" data-bs-toggle="dropdown">
                                        <i class="fa-solid fa-ellipsis"></i>
                                    </a>
                                    <ul class="dropdown-menu" style="width: 230px;">
                                        <li class="dropdown-header text-start">
                                            <h6 class="text-center">Filter</h6>
                                        </li>
                                        <li class="d-flex" style="font-size: 13px;">
                                            <a href="#" class="dropdown-item" style="font-size: 13px;">
                                                Date
                                            </a>
                                            <p id="date1">yash</p>
                                        </li>

                                        <li class="d-flex" style="font-size: 13px;">
                                            <a href="#" class="dropdown-item" style="font-size: 13px;">
                                                Time
                                            </a>
                                            <p id="time1"></p>
                                        </li>
                                        <li class="d-flex" style="font-size: 13px;">
                                            <a href="#" class="dropdown-item" style="font-size: 13px;">
                                                Amount
                                            </a>
                                            <p id="amount1"></p>
                                        </li>
                                    </ul>
                                </div> -->
                                <div class="w-100 h-100 d-flex justify-content-center align-items-center"
                                    style="gap: 2.3rem;">
                                    <div class="pulse3">
                                        <i class="lni lni-credit-cards text-white fs-3"></i>
                                    </div>
                                    <div>
                                        <p class="m-0 fontfamily2" style="font-size: 25px; color: #F95959; font-weight: 700;">
                                            <input type="text" name="withdrawal" id="withdrawal" class="px-1"
                                            style="width: 90px; height: 30px; outline: none;
                                            border-radius: 6px; border: 1px solid grey;" placeholder="5000" oninput="withdrawalcalculation();">
                                            
                                        <button type="submit" id="withdrawalbtn" class="btn btn-primary" style="width: 40px; height: 40px;"
                                        			data-toggle="tooltip" title="Save"><i class="fa fa-save"></i>
                                        </button>
                                        </p>
                                        <p style="font-size: 12px; color: #F95959;" class="m-0">Withdrawal</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <div class="col p-3 d-flex justify-content-center align-items-center">
                            <div style="width: 280px; height: 140px; cursor: pointer; border-radius: 18px;"
                                class="border border shadow-sm bg-white position-relative">
                                <div class="filter dropdown-center">
                                    <a href="#" class="icon" data-bs-toggle="dropdown">
                                        <i class="fa-solid fa-ellipsis"></i>
                                    </a>
                                    <ul class="dropdown-menu" style="width: 230px;">
                                        <li class="dropdown-header text-start">
                                            <h6 class="text-center">Filter</h6>
                                        </li>
                                        <li class="d-flex" style="font-size: 13px;">
                                            <a href="#" class="dropdown-item" style="font-size: 13px;">
                                                Electric Bill
                                            </a>
                                            <input type="text" name="electricbill" id="electricbill" required="required" style="width: 70px; height: 30px; outline: none;
                                            border-radius: 6px; border: 1px solid grey; margin-right: 10px;">
                                        </li>

                                        <li class="d-flex" style="font-size: 13px;">
                                            <a href="#" class="dropdown-item" style="font-size: 13px;">
                                                Water Bill
                                            </a>
                                            <input type="text" name="waterbill" id="waterbill" required="required" style="width: 70px; height: 30px; outline: none;
                                            border-radius: 6px; border: 1px solid grey; margin-right: 10px;">
                                        </li>
                                        <li class="d-flex" style="font-size: 13px;">
                                            <a href="#" class="dropdown-item" style="font-size: 13px;">
                                                Repayer
                                            </a>
                                            <input type="text" name="repayer" id="repayer" required="required" style="width: 70px; height: 30px; outline: none;
                                            border-radius: 6px; border: 1px solid grey; margin-right: 10px;">
                                        </li>
                                        <li class="d-flex" style="font-size: 13px;">
                                            <a href="#" class="dropdown-item" style="font-size: 13px;">
                                                Petrol
                                            </a>
                                            <input type="text" name="petrol" id="petrol" required="required" style="width: 70px; height: 30px; outline: none;
                                            border-radius: 6px; border: 1px solid grey; margin-right: 10px;">
                                        </li>
                                        <li class="d-flex" style="font-size: 13px;">
                                            <a href="#" id="" class="dropdown-item" style="font-size: 13px;">
                                                Other Expense
                                            </a>
                                            <input type="text" name="otherexpense" id="otherexpense" required="required" style="width: 70px; height: 30px; outline: none;
                                            border-radius: 6px; border: 1px solid grey; margin-right: 10px;">
                                        </li>
                                        <li class="d-flex justify-content-between" style="gap: .4rem; font-size: 13px;">
                                            <input type="text" name="otherinput" id="otherinput" required="required" style="width: 90px; height: 30px; outline: none;
                                            border-radius: 6px; border: 1px solid grey; margin-left: 15px;">
                                            <input type="text" name="expenseinput" id="expenseinput" required="required" style="width: 70px; height: 30px; outline: none;
                                            border-radius: 6px; border: 1px solid grey; margin-right: 10px;">
                                        </li>
                                        <li class="text-center mt-3">
                                            <button type="submit" id="submitbtn" class="bg-primary text-white" style="width: 70px; height: 30px; 
                                            			font-size: 14px; border: 1px solid grey; border-radius: 6px; margin-left: 50px;">Submit</button>
                                        </li>
                                    </ul>
                                </div>
                                <div class="w-100 h-100 d-flex justify-content-center align-items-center"
                                    style="gap: 2.3rem;">
                                    <div class="pulse4">
                                        <i class="lni lni-database text-white fs-3"></i>
                                    </div>
                                    <div>
                                        <label id="totalexpense" class="m-0 fontfamily2" style="font-size: 25px; color: #FACF5A; font-weight: 700;">${totalexpense}</label>
                                        <p style="font-size: 12px; color: #FACF5A;" class="m-0">Expense</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div><br>
                    <!-- <div style="align-items: center; justify-content: center; display: flex;">
                    	<button type="button" class="btn btn-primary">save</button>
					</div> -->
                </div>
                <br>
                <div style="margin-left: 20px;">
                    	<button type="button" class="btn btn-danger" id="withdrawalreport">Withdrawal Report</button>
                    	<button type="button" class="btn btn-success" id="expensereport">Expense Report</button>
				</div>
                <br>
                
<!-- table  -->
	<div class="mt-3 border border-muted mx-3 rounded-3">

        <!-- Table Code -->
        <div class="TableCont" >
            <table class="MainTable" id="table">
                <thead class="tableheading">
                    <tr>
                    	<th style="width: 100px;">Sr No.</th>
                    	<th style="width: 100px;">Month</th>
                        <th style="width: 150px;">Total Past-Month-Amount</th>
                        <th style="width: 150px;">Total Saving</th>
                        <th style="width: 150px;">Withdrawal</th>
                        <th style="width: 150px;">Expense</th>
                    </tr>
                </thead>
                <tbody class="tablebody" id="monthlyreporttable">
               
                </tbody>
            </table>
        </div>
      </div>
		 
		 
		 
  <!-- Modal code -->

<div class="modal fade fontfamily2" id="exampleModal2" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-scrollable modal-xl modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title text-black" id="staticBackdropLabel" style="text-transform: uppercase; font-weight: 600;">
                    Withdrawal Report Details
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="mt-5">
                    <div class="mt-3 border border-muted mx-3 rounded-3">
                        <!-- Table Code -->
                        <div class="TableCont">
                            <table class="MainTable" id="table">
                                <thead class="tableheading">
                                    <tr>
                                        <th style="width: 200px;">Sr No.</th>
                                        <th style="width: 200px;">Date</th>
                                        <th style="width: 200px;">Time</th>
                                        <th style="width: 200px;">Amount</th>
                                    </tr>
                                </thead>
                                <tbody class="tablebody" id="withdrawaltable">
                                   
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>



  <!-- Modal code -->

<div class="modal fade fontfamily2" id="exampleModal3" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-scrollable modal-xl modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title text-black" id="staticBackdropLabel" style="text-transform: uppercase; font-weight: 600;">
                    Expense Report Details
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="mt-5">
                    <div class="mt-3 border border-muted mx-3 rounded-3">
                        <!-- Table Code -->
                        <div class="TableCont">
                            <table class="MainTable" id="table">
                                <thead class="tableheading">
                                    <tr>
                                        <th style="width: 200px;">Sr No.</th>
                                        <th style="width: 200px;">Date</th>
                                        <th style="width: 200px;">Time</th>
                                        <th style="width: 200px;">Amount</th>
                                    </tr>
                                </thead>
                                <tbody class="tablebody" id="expansetable">
                                   
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>

		</div>
    </div>
    
    
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>
    <script src="js/edsAdmin.js"></script>
    <script src="js/piechart.js"></script>
    <script src="js/expanse.js"></script>
    <script src="js/withdrawal.js"></script>
</body>
</html>