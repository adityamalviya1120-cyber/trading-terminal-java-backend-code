


$(document).ready(function(){
	$.ajax({
		type: "GET",
		url: "terminatalldata",
		contentType: "application/json",
		success: function(data){
			const tableData = data.map(function(value, index){
				return  `
				<tr>
						<td class="text-muted text-center" style="text-align: center;">${index + 1}</td>
						<td class="text-muted text-center" style="text-align: center;">${value.terminatedate}</td>
						<td class="text-muted text-center" style="text-align: center;">${value.date}</td>
						<td class="text-muted text-center" style="font-weight: 500; font-size: 13px;">${value.roomno}</td>
						<td class="text-muted text-center" style="gap: .7rem;">
						<img src="uploadimage/${value.tenantProfile}" alt="" width="33px" height="33px" class="rounded-circle"></td>
						<td class="text-muted text-center" style="font-size: 13px;">${value.name}</td>
						<td class="text-muted text-center" style="font-size: 13px;">${value.state}</td>
						<td class="text-muted text-center" style="font-size: 13px;">${value.rent}</td>					                       
						<td class="text-muted text-center" style="font-size: 13px;">${value.meterreading}</td>
						<td class="text-muted text-center" style="font-size: 13px;">${value.advance}</td>
						<td class="text-center text-muted" style="font-size: 13px;">${value.startdate}</td>
						<td class="text-center text-muted" style="font-size: 13px;">${value.enddate}</td>
						<td class="text-muted text-center" style="font-size: 13px;">${value.securityamount}</td>
												             
					</tr> `;
			}).join('');
			$("#mytablebody").append(tableData);
			initializePagination();
		}
	});
});


//table serch karni ka 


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
            var todaypendingText = (cells[7].textContent || cells[7].innerText).toUpperCase(); 
            var meterReadingText = (cells[8].textContent || cells[8].innerText).toUpperCase();
            var securityAmountText = (cells[9].textContent || cells[9].innerText).toUpperCase();
            var dateText = (cells[10].textContent || cells[10].innerText).toUpperCase(); 

            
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


//search by date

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
		        url: 'searchdetailsdate',
		        data: JSON.stringify(requestData),
		        success: function(data) {
					
		            console.log("Data received:", data);
		            $("#mytablebody").empty();
		            data.forEach(function(value, index) {
		                 var newRow = $("<tr>");
						 newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + index +1 + '</td>'); 
						 newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.terminatedate + '</td>'); 
						 newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.date + '</td>'); 
		                newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.roomno + '</td>');
		                newRow.append('<td class="text-muted text-center" style="font-size: 13px;"><img src="uploadimage/' + value.tenantProfile + ' " width="33px" height="33px" class="rounded-circle"></td>');
		                newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.name + '</td>');
		               
		                 newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.state + '</td>');
		 				
		                newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.rent + '</td>');
		                 newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.meterreading + '</td>');
		                newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.advance + '</td>');
		                newRow.append('<td class="text-muted text-center" style="font-size: 13px;">'+value.startdate+'</td>');
						newRow.append('<td class="text-muted text-center" style="font-size: 13px;">'+value.enddate+'</td>');
						 newRow.append('<td class="text-muted text-center" style="font-size: 13px;">' + value.securityamount + '</td>');
						   

						 
		                $("#mytablebody").append(newRow);
						
		            });
		        },
		        error: function(xhr, status, error) {
		            console.error("Error occurred while fetching data: " + error);
		            console.log("from date:" + fromDate);
		            console.log("to date:" + toDate);
		        }
		    });
		}		


// Export Table to Excel
		function exportTableToExcel() {
		    const table = document.getElementById('mytable');
		    const worksheet = XLSX.utils.table_to_sheet(table);

		    
		    const range = XLSX.utils.decode_range(worksheet['!ref']);
		    for (let R = range.s.r; R <= range.e.r; ++R) {
		        for (let C = range.s.c; C <= range.e.c; ++C) {
		            if (C === 4) { 
		                
		                for (let i = C; i < range.e.c; i++) {
		                    worksheet[XLSX.utils.encode_cell({ r: R, c: i })] = worksheet[XLSX.utils.encode_cell({ r: R, c: i + 1 })];
		                }
		                delete worksheet[XLSX.utils.encode_cell({ r: R, c: range.e.c })];
		            }
		        }
		    }
		    
		    range.e.c -= 1;
		    worksheet['!ref'] = XLSX.utils.encode_range(range);

		    
		    const colWidths = [];
		    for (let C = range.s.c; C <= range.e.c; ++C) {
		        let maxLength = 10; // Default to a minimum width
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
