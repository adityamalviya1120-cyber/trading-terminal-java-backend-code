


$(document).ready(function() {
    $.ajax({
        type: "GET",
        contentType: "application/json",
        url: 'alltenantdata',
        success: function(data) {
			
            const tableData = data.map(function(value, index) {
				
                    return `
                        <tr class="text-center w-100">
						<td class="text-muted text-center" style="font-size: 13px;">${value.date}</td>
						<td class="text-muted text-center" style="font-weight: 500; font-size: 13px;">${value.roomno}</td>
						                        <td class="text-muted text-center" style="gap: .7rem;">
						                            <img src="uploadimage/${value.tenantProfile}" alt="" width="33px" height="33px" class="rounded-circle"></td>
						                        <td class="text-muted text-center" style="font-size: 13px;">${value.name}</td>
						                        
						                        <td class="text-muted text-center" style="font-size: 13px;">${value.rent}</td>					                       
						                        <td class="text-muted text-center" style="font-size: 13px;">${value.meterreading}</td>
						                          <td class="text-muted text-center" style="font-size: 13px;">${value.advance}</td>
						                         
						                       <td class="text-muted text-center" style="font-size: 13px;">${value.securityamount}</td>
						                        
						              
						                    <td class="text-muted" style="cursor: pointer;">
						                            <div class="d-flex justify-content-center align-items-center" style="gap: 1rem;">
													<button onclick="viewTenantDataId('${value.id}')" class="border-0 bg-white text-primary" data-bs-toggle="modal" data-bs-target="#exampleModal" style="font-size: 16px;"><i
													         class="fa-regular fa-eye"></i></button>
						                            <button onclick="editTenantDataId('${value.id}')" class="border-0 bg-white" style="font-size: 16px; color: green;"><i
						                                    class="fa-regular fa-pen-to-square"></i></button>
													<button onclick="terminateTenant('${value.id}','${value.roomno}')"  class="border-0 bg-white text-success" style="font-size: 16px; color: green;"><i class="fa-solid fa-person-circle-xmark"></i></button>		
						                            </div>
						</td>
                        </tr>`;
						}).join('');
						                $("#mytablebody").append(tableData);
										//tooltip script 
										var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'))
										var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
										  return new bootstrap.Tooltip(tooltipTriggerEl)
										});

						            },
						            error: function(xhr, status, error) {
						                console.error('Error fetching Feature data', error);
						                alert("Error fetching Feature data: " + error);
						            }
						        
    });
 
});

// edit tenant dat by id api hai below
function editTenantDataId(id){
	$.ajax({
			type: "POST",
			contentType: "application/json",
			url: 'edittenantbyid',
			data: JSON.stringify({ id : id }),
			success: function(data) {
				console.log(JSON.stringify(data));
				for (var i = 0; i < data.length; i++) {
					
					$("#id").val(data[i].id);
					$("#roomno").val(data[i].roomno);
					$("#name").val(data[i].name);
					$("#mobileno").val(data[i].mobileno);
					$("#state").val(data[i].state);
					$("#aadharno").val(data[i].aadharno);
					$("#rent").val(data[i].rent);
					$("#advance").val(data[i].advance);
					$("#meterreading").val(data[i].meterreading);
					$("#securityamount").val(data[i].securityamount);
					$("#unitrate").val(data[i].unitrate);
					$("#startdate").val(data[i].startdate);
					$("#enddate").val(data[i].enddate);
					$("#companypropertyname").val(data[i].companypropertyname);
					$("#tenantselfinformation").val(data[i].tenantselfinformation);
					$("#tenantImagePreview").attr("src",'uploadimage/' + data[i].tenantProfile);
					$("#tenantAadharImagePreview").attr("src",'uploadimage/' + data[i].tenantAadharImage);
					profileText.style.display = "none";
					aadharText.style.display = "none";
					tenantImagePreview.style.height = "200px";
					tenantImagePreview.style.width = "300px";
					tenantAadharImagePreview.style.height = "200px";
					tenantAadharImagePreview.style.width = "300px";
					
					// edit kartani validation function call hoil tyachi line aahe he
					onValidate();
					
					console.log(data[i].tenantProfile);
				}
				$("#roomno").focus();
			},
			error: function(error) {
				console.error('Error Fetching Data:', error);
				console.log('Error Fetching Data');
			}
		});
}
		
		
		function searchByDate() {
			
		    var fromDate = document.getElementById("fDate").value;
		    var toDate = document.getElementById("tDate").value;
		    
		    var requestData = {
		        fDate: fromDate,
		        tDate: toDate
		    };

		    console.log("From Date:", fromDate);
		    console.log("To Date:", toDate);
		    console.log("request data:", JSON.stringify(requestData));

		    $.ajax({
		        type: "POST",
		        contentType: "application/json",
		        url: 'searchDataByDate',
		        data: JSON.stringify(requestData),
		        success: function(data) {
					
		            console.log("Data received:", data);
		            $("#mytablebody").empty();
		            data.forEach(function(value, index) {
		                 var newRow = $("<tr>");
						 newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.date + '</td>'); 
		                newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.roomno + '</td>');
		                newRow.append('<td class="text-muted text-center" style="font-size: 13px;"><img src="uploadimage/' + value.tenantProfile + ' " width="33px" height="33px" class="rounded-circle"></td>');
		                newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.name + '</td>');
		               
		                
		 				
		                newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.rent + '</td>');
		                 newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.meterreading + '</td>');
		                newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.advance + '</td>');
		           
						 newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.securityamount + '</td>');
						   
						newRow.append('<td class="text-muted" style="cursor: pointer;">'+
						   '<div class="d-flex justify-content-center align-items-center" style="gap: 1rem;">'+
							'<button onclick="viewTenantDataId('+ value.id +')" class="border-0 bg-white text-primary" data-bs-toggle="modal" data-bs-target="#exampleModal" style="font-size: 16px;">'+
							'<i class="fa-regular fa-eye"></i>'+
							'</button>'+
				           '<button onclick="editTenantDataId('+value.id +')" class="border-0 bg-white" style="font-size: 16px; color: green;">'+
						   '<i class="fa-regular fa-pen-to-square"></i></button>'+
						   /*'<button onclick="deletedatabyId('+value.id+')"  id="deleteBtn" class="deleteBtn"  class="border-0 bg-white" style="font-size: 16px; color: red;">'+
						   '<i class="fa-solid fa-trash"></i>'+
						   '</button>'+*/
						   '<button onclick="terminateTenant('+ value.id +','+value.roomno+')"  class="border-0 bg-white text-success" style="font-size: 16px; color: green;"><i class="fa-solid fa-person-circle-xmark"></i></button>'+
						   '</div>'+
						   	'</td>');
						 
		                $("#mytablebody").append(newRow);
						//tooltip script 
							var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'))
							var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
							return new bootstrap.Tooltip(tooltipTriggerEl)
							});
		            });
		        },
		        error: function(xhr, status, error) {
		            console.error("Error occurred while fetching data: " + error);
		            console.log("from date:" + fromDate);
		            console.log("to date:" + toDate);
		        }
		    });
		}		





function filterSearchTable() {
        var input = document.getElementById("search");
        var filter = input.value.toUpperCase();
        var table = document.getElementById("mytablebody");
        var rows = table.getElementsByTagName("tr");

        for (var i = 0; i < rows.length; i++) {
            var cells = rows[i].getElementsByTagName("td");
            if (cells.length >= 10) {
                var roomNoText = (cells[0].textContent || cells[0].innerText).toUpperCase();
                var nameText = (cells[1].textContent || cells[1].innerText).toUpperCase();
                var mobileNoText = (cells[2].textContent || cells[2].innerText).toUpperCase();
                var stateText = (cells[3].textContent || cells[3].innerText).toUpperCase();
                var aadharNoText = (cells[4].textContent || cells[4].innerText).toUpperCase();
                var rentText = (cells[5].textContent || cells[5].innerText).toUpperCase();
                var advanceText = (cells[6].textContent || cells[6].innerText).toUpperCase();
                var todaypendingText = (cells[6].textContent || cells[6].innerText).toUpperCase();

                var meterReadingText = (cells[7].textContent || cells[7].innerText).toUpperCase();
                var securityAmountText = (cells[8].textContent || cells[8].innerText).toUpperCase();
                var dateText = (cells[9].textContent || cells[9].innerText).toUpperCase();

                if (roomNoText.includes(filter) ||
                    nameText.includes(filter) ||
                    mobileNoText.includes(filter) ||
                    stateText.includes(filter) ||
                    aadharNoText.includes(filter) ||
                    rentText.includes(filter) ||
                    advanceText.includes(filter) ||
                    todaypendingText.includes(filter) ||
                    meterReadingText.includes(filter) ||
                    securityAmountText.includes(filter) ||
                    dateText.includes(filter)) {
                    rows[i].style.display = "";
                } else {
                    rows[i].style.display = "none";
                }
            }
        }
    }

	
//view tenant data on model page pe ka api

function viewTenantDataId(id){
	$.ajax({
		type: "POST",
		url: "viewTenantData",
		data:JSON.stringify({id :id}),
		contentType: "application/json",
		success: function(data){
			for(var i=0; i<data.length; i++){
				$("#tenantname").text(data[i].name);
				$("#viewroomno").html(data[i].roomno);
				$("#viewstate").html(data[i].state);
				$("#viewaadharno").html(data[i].aadharno);
				$("#viewmobileno").html(data[i].mobileno);
				$("#viewtenantimage").attr("src",'uploadimage/' + data[i].tenantProfile);
				$("#aadharcardimage").attr("src",'uploadimage/' + data[i].tenantAadharImage);
				$("#viewstartdate").text(data[i].startdate);
				$("#viewenddate").text(data[i].enddate);
			}
		}
	});
}		

// Function to export table data to Excel
function exportTableToExcel() {
    const table = document.getElementById('mytable');
    const worksheet = XLSX.utils.table_to_sheet(table);

   
    const columnsToRemove = [2, 11]; 

    
    const range = XLSX.utils.decode_range(worksheet['!ref']);
    for (let R = range.s.r; R <= range.e.r; ++R) {
        for (let i = columnsToRemove.length - 1; i >= 0; --i) {
            const colIndex = columnsToRemove[i];
            for (let C = colIndex; C < range.e.c; ++C) {
                const nextCell = XLSX.utils.encode_cell({ r: R, c: C + 1 });
                worksheet[XLSX.utils.encode_cell({ r: R, c: C })] = worksheet[nextCell];
            }
            delete worksheet[XLSX.utils.encode_cell({ r: R, c: range.e.c })];
        }
    }
   
    range.e.c -= columnsToRemove.length;
    worksheet['!ref'] = XLSX.utils.encode_range(range);

    
    const colWidths = [];
    for (let C = range.s.c; C <= range.e.c; ++C) {
        let maxLength = 10; 
        for (let R = range.s.r; R <= range.e.r; ++R) {
            const cell = worksheet[XLSX.utils.encode_cell({ r: R, c: C })];
            if (cell && cell.v) {
                const cellValue = cell.v.toString();
                if (cellValue.length > maxLength) {
                    maxLength = cellValue.length;
                }
            }
        }
        colWidths.push({ wch: maxLength + 2 }); 
    }
    worksheet['!cols'] = colWidths;

    const workbook = XLSX.utils.book_new();
    XLSX.utils.book_append_sheet(workbook, worksheet, "Sheet1");
    XLSX.writeFile(workbook, 'tenantentryreportdata.xlsx');
}


$('#exportButton').on('click', exportTableToExcel);


		   
		   
//delete karne ka api

/*function deletedatabyId(id) {
    Swal.fire({
        text: "Are You Sure to Delete Press OK",
		color:'black',
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'OK'
    }).then((result) => {
        if (result.isConfirmed) {
            $.ajax({
                type: "POST",
                url: "deletetenantbyid",
                contentType: "application/json",
                data: JSON.stringify({ "id": id }),
                success: function(response) {
                    if (response === 'delete') {
                        Swal.fire(
                            'Delete Data Successfully',
                            
                        ).then(() => {
                            location.reload();
                        });
                    } else {
                        Swal.fire(
                            'No Data Delete',
                            'error'
                        );
                    }
                },
                error: function() {
                    Swal.fire(
                        'An error occurred while deleting data',
                        'error'
                    );
                }
            });
        } else {
            Swal.fire(
                
                'Cancelled : Your data is safe ',
                
            );
        }
    });
}*/



function terminateMonthlyCollection(roomno) {
    $.ajax({
        type: "POST",
        url: "monthlycollectionterminate",
        contentType: "application/json",
        data: JSON.stringify({ roomno: roomno }),
        success: function(response) {
            let message = '';
            if (response === monthlyCollectionModelList) {
                message = 'Tenant room terminated successfully';
            } else {
                message = 'Failed to terminate the tenant room';
            }
            Swal.fire('', message, '').then(() => {
                location.reload();
            });
        },
        error: function(error) {
            console.error("Error:", error);
        }
    });
}

function terminateTenant(id, roomno) {
    Swal.fire({
        text: "Are you sure you want to terminate the tenant's room? Press OK to confirm.",
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'OK'
    }).then((result) => {
        if (result.isConfirmed) {
            $.ajax({
                type: "POST",
                url: "tenantterminate",
                contentType: "application/json",
                data: JSON.stringify({ id: id, roomno: roomno }),
                success: function(response) {
                    console.log(response);
                    $.ajax({
                        type: "POST",
                        url: "monthlycollectionterminate1",
                        contentType: "application/json",
                        data: JSON.stringify({ id: id, roomno: roomno }),
                        success: function(response) {
							
							terminateMonthlyCollection(roomno);
							
                            let message = '';
                            if (response === 'terminate') {
                                message = 'Tenant room terminated successfully';
                            } else if (response === 'already terminate') {
                                message = 'Already terminated tenant room';
                            } else {
                                message = 'Failed to terminate the tenant room';
                            }
                            Swal.fire('', message, '').then(() => {
                                location.reload();
                            });
                        },
                        error: function() {
                            Swal.fire('', 'An error occurred while trying to terminate the tenant room', '').then(() => {
                                location.reload();
                            });
                        }
                    });
                },
                error: function() {
                    Swal.fire('', 'An error occurred while trying to terminate the tenant room', '').then(() => {
                        location.reload();
                    });
                }
            });
        } else {
            Swal.fire('', 'Tenant room not terminated', '').then(() => {
                location.reload();
            });
        }
    });
}
