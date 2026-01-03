<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Terminate Tenant Report</title>
<link href="https://cdn.lineicons.com/4.0/lineicons.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
        <script src="https://kit.fontawesome.com/ae73087723.js" crossorigin="anonymous"></script>
        <link href="https://cdn.lineicons.com/4.0/lineicons.css" rel="stylesheet" />
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>
  <link rel="stylesheet" href="css/admin.css">      
</head>
<body>
	<div class="wrapper">
		<jsp:include page="sidenav.jsp"></jsp:include>
		<div class="main">
		 <jsp:include page="header.jsp"></jsp:include>
		 	<div><br>
                        <h3 style="font-weight: 600; text-decoration: underline; text-align: center;" class="text-primary">Terminate Tenant Report</h3>
                        <br>
		 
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
                    	<th>SR</th>
                        <th>Terminate Date</th>    
                    	<th >Date</th>
                        <th >ROOM
                            NO</th>
                        <th >Profile Image</th>     
                        <th >FULL
                            NAME</th>
                        
                        <th >
                            STATE</th>
                        
                        <th >RENT
                        </th>
                        <th >START METER READING</th>
                        <th >ADVANCE</th>
                            
                        <th>Start Date</th>
                        <th>End Date</th>    
                        <th>SECURITY AMOUNT</th>
                              
                        <!-- <th scope="col" class="text-muted text-center"
                            style="width: 150px; font-weight: 100; font-size: 13px;">Actions</th> -->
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
      <script src="js/terminatereports.js"></script>                                        
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>
    <script src="js/edsAdmin.js"></script>
</body>
</html>