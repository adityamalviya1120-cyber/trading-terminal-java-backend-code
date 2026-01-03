<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link href="https://cdn.lineicons.com/4.0/lineicons.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
        <script src="https://kit.fontawesome.com/ae73087723.js" crossorigin="anonymous"></script>
        <link href="https://cdn.lineicons.com/4.0/lineicons.css" rel="stylesheet" />
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.1/jquery.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
 <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
 <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
 <script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>
 <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<title>Tenant Registration</title>
<link rel="stylesheet" href="css/admin.css">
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
    
     
    
}

</style>
</head>

<body>
<script>
/*function showSpinner() {
  document.getElementById("loadingDiv").style.display = "block";
  document.getElementById("form-container").style.display = "none";
}

function showHelloWorld() {
  document.getElementById("loadingDiv").style.display = "none";
  document.getElementById("form-container").style.display = "block";
}

setTimeout(function() {
  showHelloWorld();
}, 2000); */

</script>
	<div class="wrapper">
		<jsp:include page="sidenav.jsp"></jsp:include>
		<div class="main">
		 <jsp:include page="header.jsp"></jsp:include>
		 
		   <div class="mt-3 px-3">
                <!-- <div id="loadingDiv" >
                <img id="loading-image"  src="./Spinner-3.gif" alt="Loading..." />
                </div> -->
                <div id="form-container">
                    <form action="" id="formid" onsubmit="return onValidate()" method="post">
       					<div class="row">
       					<div class="col-lg-3">
                        <h3 style="font-weight: 600; text-decoration: underline;" class="text-primary mt-3">Add Tenant</h3>
                        </div>
                        <div class="col-lg-3" style="text-align: center;">
                                <div class="form-floating mb-3">
                                    <input type="text"
                                        class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="companypropertyname" name="companypropertyname" placeholder="Enter Company Property Name">
                                        <span><div style="font-size: 13px;" id="chkcompanypropertyname"></div></span>
                                    <label for="companypropertyname" class="text-uppercase">Company Property Name</label>
                                </div>  
                            </div>
                            <div class="col-lg-3"></div>
                            <div class="col-lg-3"></div>
                            </div>
                        <div class="row">
							
							<div class="col-lg-3 p-3">
                                <div class="form-floating mb-3">
                                    <input type="text"
                                        class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="date" name="date" placeholder="" value="${currentdate }">
                                        <span><div style="font-size: 13px;" id="chkdate"></div></span>
                                    <label for="date" class="text-uppercase">Date</label>
                                </div>
                            </div>
							
                            <div class="col-lg-3 p-3">
                                <div class="form-floating mb-3">
                                	<input type="hidden" id="id" name="id">
                                    <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="roomno" name="roomno" placeholder="Enter Room No">
                                        <span><div style="font-size: 13px;" style="color: red;" id="roomnoid"></div></span>
                                    <label for="roomno" class="text-uppercase">Room No</label>
                                </div>
                            </div>

                            <div class="col-lg-3 p-3">
                                <div class="form-floating mb-3">
                                    <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="name" name="name" placeholder="Enter Name">
                                        <span><div style="font-size: 13px;" id="chkname"></div></span>
                                    <label for="name" class="text-uppercase">Name</label>
                                </div>
                            </div>



                            <div class="col-lg-3 p-3">
                                <div class="form-floating mb-3">
                                    <input type="text"
                                        class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="mobileno" name="mobileno" placeholder="Enter Mobile No">
                                        <span><div style="font-size: 13px;" id="chkmobileno"></div></span>
                                    <label for="mobileno" class="text-uppercase">Mobile No</label>
                                </div>
                            </div>

                            <div class="col-lg-3 p-3">
                                <div class="form-floating mb-3">
                                    <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="state" name="state" placeholder="Enter State">
                                        <span><div style="font-size: 13px;" id="chkstate"></div></span>
                                    <label for="state" class="text-uppercase">State</label>
                                </div>
                            </div>

                            <div class="col-lg-3 p-3">
                                <div class="form-floating mb-3">
                                    <input type="text"
                                        class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="aadharno" name="aadharno" placeholder="Enter Aadhar No">
                                        <span><div style="font-size: 13px;" id="chkaadharno"></div></span>
                                    <label for="aadharno" class="text-uppercase">Aadhar No</label>
                                </div>
                            </div>

                            <div class="col-lg-3 p-3">
                                <div class="form-floating mb-3">
                                    <input type="text"
                                        class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="rent" name="rent" placeholder="Enter Rate">
                                        <span><div style="font-size: 13px;" id="chkrent"></div></span>
                                    <label for="rent" class="text-uppercase">Rent</label>
                                </div>
                            </div>

                            <div class="col-lg-3 p-3">
                                <div class="form-floating mb-3">
                                    <input type="text"
                                        class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="advance" name="advance" placeholder=" Enter Advance Rate">
                                        <span><div style="font-size: 13px;" id="chkadvance"></div></span>
                                    <label for="advance" class="text-uppercase">Advance Rent</label>
                                </div>
                            </div>

                            <div class="col-lg-3 p-3">
                                <div class="form-floating mb-3">
                                    <input type="text"
                                        class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="meterreading" name="meterreading" placeholder="Starting Meter Reading">
                                        <span><div style="font-size: 13px;" id="chkmeterreading"></div></span>
                                    <label for="meterreading" class="text-uppercase">Start Meter Reading</label>
                                </div>
                            </div>

                            <div class="col-lg-3 p-3">
                                <div class="form-floating mb-3">
                                    <input type="text"
                                        class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="securityamount" name="securityamount" placeholder="Enter Security Amount">
                                        <span><div style="font-size: 13px;" id="chksecurityamount"></div></span>
                                    <label for="securityamount" class="text-uppercase">Security Amount</label>
                                </div>
                            </div>
                            <div class="col-lg-3 p-3">
                                <div class="form-floating mb-3">
                                    <input type="text"
                                        class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="unitrate" name="unitrate" placeholder="Enter Unit Rate Price">
                                        <span><div style="font-size: 13px;" id="chkunitrate"></div></span>
                                    <label for="unitrate" class="text-uppercase">Unit Rate Price</label>
                                </div>
                            </div>
                            <div class="col-lg-3 p-3">
                                <div class="form-floating mb-3">
                                    <input type="date"
                                        class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="startdate" name="startdate" placeholder="Enter Statrt Dtae" >
                                        <span><div style="font-size: 13px;" id="chkstartdate" ></div></span>
                                    <label for="startdate" class="text-uppercase">Start Date</label>
                                </div>
                            </div>
                            <div class="col-lg-3 p-3">
                                <div class="form-floating mb-3">
                                    <input type="date"
                                        class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="enddate" name="enddate" placeholder="Enter End Date" >
                                        <span><div style="font-size: 13px;" id="chkenddate"></div></span>
                                    <label for="enddate" class="text-uppercase">End Date</label>
                                </div>
                            </div>
                            <div class="col-lg-3 p-3">
                                <div class="form-floating mb-3">
                                    <input type="text"
                                        class="form-control border-0 border-bottom shadow-none rounded-0"
                                        id="tenantselfinformation" name="tenantselfinformation" placeholder="Enter Tenant Self Information" >
                                        <span><div style="font-size: 13px;" id="chktenantselfinformation"></div></span> 
                                    <label for="enddate" class="text-uppercase">TENANT SELF INFORMATION</label>
                                </div>  
                            </div>
                            <div class="row">
                            <div class="col-lg-3 p-3">
                                <div style=" display: flex; justify-content: center; align-items: center;">
                                    <label for="tenantimage" id="drop-area" class="text-uppercase">
                                        <input type="file" accept="image/*" id="tenantimage" hidden
                                            style="background-size: cover; background-repeat: no-repeat;" name="tenantProfile"  onchange="tenantPreview();">
                                        <div id="img-view">
                                            <img src="./imgicon.jpg" alt="upload_icon" id="tenantImagePreview">
                                            <p id="profileText" style="font-size: 14px; margin-top: 5px; color: rgb(81, 81, 81);">Upload Profile <br>Photo</p>
                                        </div>
                                        <span><div style="font-size: 13px;" id="chkprofileimage"></div></span>
                                    </label>
                                </div>
                            </div>

                            <div class="col-lg-3 p-3">
                                <div style=" display: flex; justify-content: center; align-items: center;">
                                    <label for="tenantaadhar" id="drop-areas" class="text-uppercase">
                                        <input type="file" accept="image/*" id="tenantaadhar" hidden  
                                            style="background-size: cover; background-repeat: no-repeat;" name="tenantAadharImage" onchange="tenantAadharPreview();">
                                        <div id="img-views">
                                            <img src="./imgicon.jpg" alt="upload_icon" id="tenantAadharImagePreview">
                                            <p id="aadharText" style="font-size: 14px; margin-top: 5px; color: rgb(81, 81, 81);">Upload Adhar <br>Photo</p>
                                        </div>
                                        <span><div style="font-size: 13px;" id="chkaadharimage"></div></span>
                                    </label>
                                </div>
                            </div>
                            </div>
            <div class="mb-3 mt-3 text-center">
                <button id="savebtn" class="btn btn-primary">Submit</button>
            </div>
           
        </form>
        </div>
               
	
	
			<!-- table  -->
				<div class="mt-3 border border-muted mx-3 rounded-3">
        <!-- Filter Code -->
        <div class="row px-2 py-3">
            <div class="col-lg-3 d-flex justify-content-center align-items-center">
                <div style="font-size: 14px; gap: 1rem;" class="d-flex text-muted">
                    <label for="" class="text-uppercase" style="font-weight: 100;">From Date:</label>
                    <input type="date" name="fDate" id="fDate" class="border-0 text-muted" style="outline: none;">
                </div>
            </div>
            <div class="col-lg-3 d-flex justify-content-center align-items-center">
                <div style="font-size: 14px; gap: 1rem;" class="d-flex text-muted">
                    <label for="" class="text-uppercase" style="font-weight: 100;">To Date:</label>
                    <input type="date" name="tDate" id="tDate" class="border-0 text-muted" style="outline: none;">
                </div>
                
                <div class="col-lg-3 d-flex justify-content-center align-items-center">
            <button class="btnstyle"  onclick="searchByDate()" style=" background-color: #29C89F">Find</button>
            </div>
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
            <table class="MainTable" id="mytable">
                <thead class="tableheading">
                    <tr>
                    	<th>Date</th>
                        <th >ROOM
                            NO</th>
                        <th >Profile Image</th>    
                        <th >FULL
                            NAME</th>
                        
                        <!-- <th >
                            STATE</th> -->
                        
                        <th >RENT
                        </th>
                        <th  >START METER READING</th>
                        <th >ADVANCE</th>
                            
                        <!-- <th >Start Date</th>
                        <th >End Date</th>   -->  
                        <th >SECURITY AMOUNT</th>
                              
                        <th >Actions</th>
                    </tr>
                </thead>
                <tbody class="tablebody" id="mytablebody">
               
                </tbody>
            </table>
        </div>
      
        
                 </div>
            </div> 
                
                
            </div> 
			
		 
		 
		</div>
    </div>
    <section id="print-section">
    <div class="content">
    <div class="modal fade fontfamily2" id="exampleModal" tabindex="-1"
                                            aria-labelledby="exampleModalLabel" aria-hidden="true">
                                            <div class="modal-dialog modal-dialog-scrollable modal-xl modal-dialog-centered">
                                                <div class="modal-content">
                                                    <div class="modal-header">
                                                        <h5 class="modal-title" id="staticBackdropLabel" class="text-black" style="text-transform: uppercase; font-weight: 600;">User Profile Details</h5>
                                                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                                      </div>
                                                      <div class="modal-body">
                                                        <div class="row">
                                                            <div class="col-md-6 ms-auto ">
                                                                <div class="d-flex justify-content-center align-items-center">
                                                                    <div style="width: 180px; height: 180px; border-radius: 50%;" class="text-center">
                                                                        
                                                                        <img src="./profile1.jpg" alt="" id="viewtenantimage" class="img-fluid rounded-circle" style="width: 100%; height: 100%; border-radius: 50%;" >
                                                                         <p class="py-1" id="tenantname"></p>
                                                                    </div>
                                                                </div>
                                                                 <div class="mt-5">
                                                                    <table class="table table-bordered rounded-3">
                                                                        <thead>
                                                                          <!-- <tr>
                                                                            <th scope="col">First</th>
                                                                            <th scope="col">Last</th>
                                                                            <th scope="col">Handle</th>
                                                                          </tr> -->
                                                                        </thead>
                                                                        <tbody>
                                                                          <tr>
                                                                            <td>Room No</td>
                                                                            <td id="viewroomno"></td>
                                                                          </tr>
                                                                          <tr>
                                                                            <td>State</td>
                                                                            <td id="viewstate"></td>
                                                                          </tr>
                                                                          <tr>
                                                                            <td>Adhar No</td>
                                                                            <td id="viewaadharno"></td>
                                                                          </tr>
                                                                          <tr>
                                                                            <td>Mobile No</td>
                                                                            <td id="viewmobileno"></td>
                                                                          </tr>
                                                                          <tr>
                                                                          	<td>Start Date</td>
                                                                          	<td id="viewstartdate"></td>   
                                                                          </tr>
                                                                          <tr>
                                                                          	<td>End Date</td>
                                                                          	<td id="viewenddate"></td>   
                                                                          </tr>
                                                                        </tbody>
                                                                      </table>
                                                                </div>                                                 </div>
                                                            <div class="col-md-6 ms-auto d-flex justify-content-center align-items-center">
                                                                <div style="width: 100%; height: 100%; text-align: center;">
                                                                    <h6 class="text-black">Adhar Card</h6>
                                                                    <img src="./Ankit_Adhar.jpg" alt="" id="aadharcardimage" class="img-fluid" style="min-height: 450px; height: 480px;">
                                                                </div>
                                                                
                                                            </div>
                                                        </div>
                                                      </div>
                                                      <div class="modal-footer">
                                                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal" id="closebutton">Close</button>
                                                        <button type="button" class="btn btn-success print" onclick="window.print()">Print</button>
                                                      </div>
                                                </div>
                                            </div>
                                        </div>
                                        </div>
                                        </section>
    <script src="js/tenant.js"></script>
    <script src="js/tenanttable.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>
    <script src="js/edsAdmin.js"></script>
   
</body>
<script>
         /*$(document).ready(function(){
            $("#printButton").click(function(){
                $("#printButton").hide();
                $("#closebutton").hide();
            });
        });
        $(document).on("click", ".print", function () {
        	  const section = $("#print-section");
        	  const modalBody = $(".modal-content").detach();

        	  const content = $(".content").detach();
        	  section.append(modalBody);
        	  window.print();
        	  section.empty();
        	  section.append(content);
        	  $(".modal-dialog").append(modalBody);
        	});*/
        	 
        	
    </script>
</html>