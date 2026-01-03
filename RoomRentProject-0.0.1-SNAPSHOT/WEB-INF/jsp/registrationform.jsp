<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<script src="https://kit.fontawesome.com/ae73087723.js" crossorigin="anonymous"></script>
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/3.46.0/apexcharts.min.js"></script>
<title>Registration Form</title>
<link rel="stylesheet" href="css/admin.css">
</head>

<body>
	<jsp:include page="sidenav.jsp"></jsp:include>
	<!-- Navbar Start -->
	<section id="content">
		<jsp:include page="header.jsp"></jsp:include>


 <main class="mainCont">
          <div>
                <div><span class="pageTitle">Room Rent Registration Form</span></div>
                
                    <form id="formid">
                        <div class="info-box">
                        <input type="hidden" name="id" id="id" >
                        	<div class="input-group">
                                <label for="">FullName</label>
                                <input type="text" name="fullname" id="fullname" required="required">
                            </div>
                            
                            <div class="input-group">
                                <label for="">Contact No.</label>
                                <input type="text" name="mobileno" id="mobileno" required="required">
                            </div>
                            
                            <div class="input-group">
                                <label for="">Email Address</label>
                                <input type="text" name="email" id="email" required="required">
                            </div>
                            
                            <div class="input-group">
                                <label for="">Address</label>
                                <input type="text" name="address" id="address" required="required">
                            </div>
                            
                            <div class="input-group">
                                <label for="">Gender</label>
                                <select name="gender" id="gender"><option selected disabled>Select Gender</option>
                                		<option>Male</option>
                                		<option>Female</option>
                                </select>
                            </div>
                          	
                            
                          	<div class="input-group">
                                <label for="">Aadhar-Card No.</label>
                                <input type="text" name="aadharno" id="aadharno" required="required">
                            </div>
                            
                          	<div class="input-group">
                                <label for="">Occupation</label>
                                <input type="text" name="occupation" id="occupation" required="required">
                            </div>
                            
                          	<div class="input-group">
                                <label for="">Marital Status</label>
                                <input type="text" name="" id="" required="required">
                            </div>

                            
                            <div class="input-group">
                                <label for="">Area Name</label>
                                <input type="text" name="areaname" id="areaname" required="required">
                            </div>
                            
                            <div class="input-group">
                                <label for="">State Name</label>
                                <input type="text" name="statename" id="statename" required="required">
                            </div>
                            
                            <div class="input-group">
                                <label for="">Country</label>
                                <input type="text" name="country" id="country" required="required">
                            </div>
                            
                            <div class="input-group">
                                <label for="">Pin Code</label>
                                <input type="text" name="pincode" id="pincode" required="required">
                            </div>
                            
                           
                           <div class="input-group">
                                <label for="">Rental Address</label>
                                <input type="text" name="" id="" required="required">
                            </div>
                            
                           <div class="input-group">
                                <label for="">Floor No.</label>
                                <input type="text" name="" id="" required="required">
                            </div>
                           
                            <div class="input-group">
                                <label for="">Rental Duration(eg. 6 months)</label>
                                <input type="text" name="" id="" required="required">
                            </div>
                            
                            <div class="input-group">
                                <label for="">Room Type</label>
                                <select name="" id=""><option selected disabled>Select Room Type</option>
                                		<option>One room</option>
                                		<option>Two room</option>
                                		<option>Three room</option>
                                </select>
                            </div>
                            
                            <div class="input-group">
                                <label for="">Rent</label>
                                <input type="text" name="budget" id="budget" required="required">
                            </div>
                             <div class="input-group">
                                <label for="">Advance Rent</label>
                                <input type="text" name="budget" id="budget" required="required">
                            </div>
                          </div>
                          <br>
                        	
                        	<div class="btnstylesComp">
							<button type="submit" class="saveBtn" id="saveBtn1">Save</button>
                        	</div>
					</form>
					<br>
					<div><span class="pageTitle">Registration Form Details</span></div>
					<div class="mainHead">
								<table class="MainTable" id="mytable" style="margin-top: 15px;">
									<thead class="tableheading">
										<tr class="text-center w-100">
											<th style="width: 150px">SR.NO.</th>
											<th style="width: 170px">FullName</th>
											<th style="width: 150px">Contact No.</th>
											<th style="width: 150px">Email Address</th>
											<th style="width: 150px">Address</th>
											<th style="width: 150px">Gender</th>
											<th style="width: 150px">PAN No.</th>
											<th style="width: 150px">Aadhar-Card No.</th>
											<th style="width: 150px">Occupation</th>
											<th style="width: 150px">Marital Status</th>
											<th style="width: 170px">Area NAME</th>
											<th style="width: 170px">STATE NAME</th>
											<th style="width: 150px">Country</th>
											<th style="width: 150px">Pin Code</th>
											<th style="width: 150px">Rental Address</th>
											<th style="width: 150px">Floor No.</th>
											<th style="width: 150px">Rental Duration</th>
											<th style="width: 150px">Room Type</th>
											<th style="width: 150px">Budget</th>
											<th style="width: 150px">ACTIONS</th>
										</tr>
									</thead>
									<tbody class="tablebody" id="tablebody">
										<tr class="text-center w-100">
											<td style="width: 150px">1</td>
											<td style="width: 150px">Alex</td>
											<td style="width: 150px">1234567890</td>
											<td style="width: 150px">alex@gmail.com</td>
											<td style="width: 150px">Street No 12</td>
											<td style="width: 150px">Male</td>
											<td style="width: 150px">ASDF1234567</td>
											<td style="width: 150px">1234 1234 1234</td>
											<td style="width: 150px">Service</td>
											<td style="width: 150px">Single</td>
											<td style="width: 150px">Reshimbagh</td>
											<td style="width: 150px">Maharashtra</td>
											<td style="width: 150px">India</td>
											<td style="width: 150px">444444</td>
											<td style="width: 150px">Reshimbagh</td>
											<td style="width: 150px">5th Floor</td>
											<td style="width: 150px">1 year</td>
											<td style="width: 150px">Single</td>
											<td style="width: 150px">1,50,000</td>
											<td style="width: 150px"><a><span><i class="fa fa-trash"></i></span></a></td>
										</tr>
									</tbody>
								</table>
							</div>
							
            </div>
          

          


        </main>
    </section>
    <!-- Navbar End -->

    <script src="./adminscript.js"></script>
</body>

</html>