<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<script src="https://kit.fontawesome.com/ae73087723.js" crossorigin="anonymous"></script>
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/3.46.0/apexcharts.min.js"></script>
     <script src="https://code.jquery.com/jquery-3.1.1.min.js"></script>
<title>Add Expanse type</title>
<link rel="stylesheet" href="css/admin.css">
</head>

<body>
	<jsp:include page="sidenav.jsp"></jsp:include>
	<!-- Navbar Start -->
	<section id="content">
		<jsp:include page="header.jsp"></jsp:include>


 <main class="mainCont">
  <div>
 	  <form id="formid">
                        <div class="info-box">
                            <div class="input-group">
                                <label for="">expanse Type</label>
                                <input type="text" name="expansetype" id="expansetype">
                            </div>
                            <div class="btnstylesComp">
							<button type="submit" class="saveBtn" id="savetypebutton">ADD</button>
                        	</div>
                        </div>
		
					</form>
 	 	<div class="mainHead">
								<table class="MainTable" id="mytable" style="margin-top: 15px;">
									<thead class="tableheading">
										<tr class="text-center w-100">
											<th style="width: 150px">SR.NO.</th>
											<th style="width: 170px">Group Name</th>
											<th style="width: 250px">ACTIONS</th>
										</tr>
									</thead>
									<tbody class="tablebody" id="tablebody">
										<tr>
 											<td>1</td>
											
											<td></td>
											
												
												<td><button class="deleteBtn" onclick="deleteRow(this)">
													<i class="fa-regular fa-trash-can"
														style="background-color: white"></i>
												</button>
											</td>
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
<script>
$(document).ready(function(){
    
    $("#savetypebutton").click(function(event){
        event.preventDefault();
        if (!validateForm()) {
            return;
        }

        function validateForm() {
            var isValid = true;

            if ($('#expansetype').val() === ''){
                alert('Please Fill Details');
                isValid = false;
            }
            return isValid;
        }
        
        var expansetype = $('#expansetype').val(); 
        
        var data ={
            "expansetype": expansetype
        };
            
        $.ajax({
            url: 'saveexpansetype',
            type: 'POST',
            contentType: 'application/json',
            data: JSON.stringify(data),
            success: function (response) {
                alert("Save Type Success");
                $("#formid")[0].reset();
                location.reload();
            },
            error: function (xhr, status, error) {
                alert("Failed to save type: " + error);
            }
        });
        
    });
    
    
   $.ajax({
        url: 'getAllexpansetypes',
        type: 'GET',
        contentType: 'application/json',
        success: function (data) {
            var tbody = $("#tablebody");
            tbody.empty(); 
            var j = 1;
            var group ="";
            for(var i=0; i<data.length; i++){
                group += '<tr><td>'+ j++ +'</td><td>'+data[i].expansetype+'</td><td><button class="deleteBtn" data-id="'+ data[i].id +'"><i class="fa fa-trash-o" style="font-size:24px;color:red;"></i></button></td></tr>';
            }
            $("#tablebody").append(group);
        },
        error: function (xhr, status, error) {
            alert("Failed to retrieve data: " + error);
        }
    }); 
 
    
     $(document).on('click','.deleteBtn',function(){
        if(confirm("Are you sure to delete press ok ")){
            var id = $(this).data("id");
            $.ajax({
                type: "GET",
                url: "deletetype", 
                data:{
                    id: id
                },
                success: function (response){
                    alert("Data deleted successfully");
                    location.reload();  
                },
                error: function (xhr, status, error) {
                    alert("Failed to delete data: " + error);
                }
            });
        } else {
            alert("No Data Delete");
        }
    }); 
});


function deleteRow(button) {
    const tbody = document.getElementById("tablebody");
    const row = button.closest("tr");
    const rowIndex = Array.from(tbody.children).indexOf(row);

    if (row.parentNode) {
        row.parentNode.removeChild(row);

        
        const rows = tbody.children;
        for (let i = 0; i < rows.length; i++) {
            rows[i].children[0].textContent = i + 1;
        }
    }
   
}
    
</script>
</html>