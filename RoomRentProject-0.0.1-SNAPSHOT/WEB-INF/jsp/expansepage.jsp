<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<script src="https://kit.fontawesome.com/ae73087723.js" crossorigin="anonymous"></script>
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/3.46.0/apexcharts.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<title>Payment Form</title>
<link rel="stylesheet" href="css/admin.css">
</head>

<body>
	<jsp:include page="sidenav.jsp"></jsp:include>
	<!-- Navbar Start -->
	<section id="content">
		<jsp:include page="header.jsp"></jsp:include>


 <main class="mainCont">
 	
   
 	 <form id="formid">
                        <div class="info-box">
                        <input type="hidden" name="id" id="eid" >
                        
                        
                        <div class="input-group">
                                <label for="">Tenant Name</label>
                                <input type="text" name="tname" id="tname" required="required">
                            </div>
                            
                        	<div class="input-group">
                                <label for="">Expense Type</label>
                                  <select name="expenset" id="expenset" required>
                                  <option>Select type</option>
                </select>
                            </div>
                            
                            <div class="input-group">
                                <label for="">Flat Number</label>
                                <input type="text" name="fnumber" id="fnumber" required="required">
                            </div>
                            
                             <div class="input-group">
                                <label for="">Floor No</label>
                                       <select name="floorno" id="floorno">
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select>
                            </div>
                            
                            
                           <div class="input-group">
                                <label for="">Description</label>
                                <input type="text" name="description" id="description" required="required">
                            </div>
                            
                          	<div class="input-group">
                                <label for="">Category</label>
                                 <select name="category" id="category" required>
                    <option value="Electricity">Electricity</option>
                    <option value="Water">Water</option>
                    <option value="Gas">Gas</option>
                    <option value="Internet">Internet</option>
                    <option value="Cleaning">Cleaning</option>
                    <option value="Repairs">Repairs</option>
                    <option value="Security">Security</option>
                   <option value="Security"> Garbage Collection</option>
                    <option value="Security">Parking Fees</option>
                     <option value="Security">Pest Control</option>
                      <option value="Security">Laundry Services</option>
                </select>
                            </div>
                            
                          	<div class="input-group">
                                <label for="">Amount</label>
                                <input type="text" name="amount" id="amount" required="required">
                            </div>
                            
                          	<div class="input-group">
                                <label for="">Expanse Date</label>
                                <input type="date" name="edate" id="edate" required="required">
                            </div>

                            
                            <div class="input-group">
                                <label for="">Payment Status</label>
                                <select name="paymentstatus" id="paymentstatus">
                    <option value="Paid">Paid</option>
                    <option value="Unpaid">Unpaid</option>
                    <option value="Pending">Pending</option>
                </select>
                            </div>
                            
                             <div class="input-group">
                                  <label for="recurrence">Recurrence</label>
                <select name="recurrence" id="recurrence" required>
                    <option value="None">None</option>
                    <option value="Daily">Daily</option>
                    <option value="Monthly">Monthly</option>
                    <option value="Yearly">Yearly</option>
                </select>
                             </div>
                            
            
                          </div>
                          <br>
                        	
                        	<div class="btnstylesComp">
							<button type="submit" class="saveBtn" id="saveBtn1">Add Expense</button>
                        	</div>
					</form>
					
          <div><span class="pageTitle">Expanse Form Details</span></div>
					<div class="mainHead">
								<table class="MainTable" id="mytable" style="margin-top: 15px;">
									<thead class="tableheading">
										<tr class="text-center w-100">
											<th style="width: 150px">SR.NO.</th>
											<th style="width: 170px">Tenant Name</th>
											<th style="width: 150px">Expense Type.</th>
											<th style="width: 150px">Flat Number</th>
											<th style="width: 170px">Category</th>
											<th style="width: 150px">Amount</th>
											<th style="width: 150px">Date:</th>
											<th style="width: 150px">Payment Status</th>
											<th style="width: 150px">Description</th>
											<th style="width: 150px">Floor No</th>
											<th style="width: 150px">Recurrence</th>
											<th style="width: 150px">Actions</th>
										</tr>
									</thead>
									<tbody class="tablebody" id="tableexpanse">
										
									</tbody>
								</table>
									
							</div>


        </main>
    </section>
    <!-- Navbar End -->

    <script src="./adminscript.js"></script>
    <script src="js/generateexpanse.js"></script>
</body>
<script>
$(document).ready(function(){
	 expanseType();
	
});
</script>

</html>