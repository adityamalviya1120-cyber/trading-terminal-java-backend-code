<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<script src="https://kit.fontawesome.com/ae73087723.js" crossorigin="anonymous"></script>
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/3.46.0/apexcharts.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    
<title>Expanse Report</title>
<link rel="stylesheet" href="css/admin.css">
</head>

<body>
	<jsp:include page="sidenav.jsp"></jsp:include>
	<!-- Navbar Start -->
	<section id="content">
		<jsp:include page="header.jsp"></jsp:include>


 <main class="mainCont">
 	
   
 <div>
                <div><span class="pageTitle">Expanse Report</span></div>
                <div>
                    <form id="formid">
                        <div class="info-box">
                            <div class="input-group">
                                <label for="">Tenant Name</label>
                                <input type="text" name="tname" id="tname" oninput="filterTable();" required>
                            </div>

                            <div class="input-group">
                                <label for="">From Date</label>
                                <input type="date" name="fDate" id="fDate" required>
                            </div>

                            <div class="input-group">
                                <label for="">To Date</label>
                                <input type="date" name="tDate" id="tDate" required>
                            </div> 
                            <div class="input-group">
                                <!-- <label for=""></label> -->
                                
                                <button class="saveBtn"  onclick="searchByDate()"
                                    style="margin-top: 35px; background-color: #1775F1;">Find</button>
                            </div>
                        </div>
                    </form>
                </div>

                <div class="TableContainer">
                    <div class="tablestyle">
                        <table class="MainTable" id="stable" style="width: 100%;">
                            <thead class="tableheading">
                                <tr style="text-align: center;">
                                   <th style="width: 150px">SR.NO.</th>
											<th style="width: 170px">Tenant Name</th>
											<th style="width: 150px">Expense Type.</th>
											<th style="width: 150px">Apartment Number</th>
											<th style="width: 170px">Category</th>
											<th style="width: 150px">Amount</th>
											<th style="width: 150px">Date:</th>
											<th style="width: 150px">Payment Status</th>
											<th style="width: 150px">Description</th>
											<th style="width: 150px">Floor No</th>
											<th style="width: 150px">Actions</th>
                                </tr>
                            </thead>
                            <tbody class="tablebody" id="inspectionCallDataTableBody">
                            
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
		
         


        </main>
    </section>
    <!-- Navbar End -->

    <script src="./adminscript.js"></script>
   
</body>
<!-- <script>
function fetchAllExpanseData() {
    $.ajax({
        type: "GET",
        url: 'getAllExpansesData',
        dataType: "json",
        success: function(data) {
            var tableBody = $('#inspectionCallDataTableBody');
            tableBody.empty(); 
            var j = 1;
            const tableData = data.map(function(value) {
                return (
                    `<tr>
                        <td>`+ j++ + `</td>
                        <td>`+ value.tname + `</td>
                        <td>`+ value.expenset + `</td>
                        <td>`+ value.fnumber + `</td>
                        <td>`+ value.category + `</td>
                        <td>`+ value.amount + `</td>
                        <td>`+ value.edate + `</td>
                        <td>`+ value.paymentstatus + `</td>
                        <td>`+ value.description + `</td>
                        <td>`+ value.floorno + `</td>
                        <td>`+ value.recurrence + `</td>
                        <td><a href="" class="fa-solid fa-eye" style="font-size:24px;color:blue;"></a></td>
                    </tr>`
                );
            }).join('');
            tableBody.html(tableData); 
        },
        error: function() {
            alert("Device control failed");
        }
    });
}
</script> -->

</html>