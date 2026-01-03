
function roomprint(roomId, roomno) {
	
    $.ajax({
        type: "GET",
        contentType: "application/json",
        url: 'fetchRoomNo',
        success: function(roomData) {
            console.log('Room Data:', roomData);
            const entries = {};
            roomData.forEach(entry => {
                entries[entry.roomno] = entry;
            });
			
            $.ajax({
                type: "GET",
                contentType: "application/json",
                url: 'findAllMonthlyCollectionData',
                success: function(monthlyData) {
                    console.log('Monthly Collection Data:', monthlyData);
					
                    const monthlyEntry = monthlyData.find(data => data.id === roomId);
                    
                    if (monthlyEntry) {
                        const roomEntry = entries[roomno] || {};

                        const combinedData = {
							roomno: monthlyEntry.roomno,
                            name: roomEntry.name || '',
                            date: monthlyEntry.date || '',
                            mobileno: roomEntry.mobileno || '',
                            aadharno: roomEntry.aadharno || '',
							rent: roomEntry.rent || '',
                            currentmeterreading: monthlyEntry.currentmeterreading,
                            previousmeterreading: monthlyEntry.previousmeterreading,
                            totalmeterreading: monthlyEntry.totalmeterreading,
                            unitrate: monthlyEntry.unitrate,
                            totalmeterbill: monthlyEntry.totalmeterbill,
                            totalrentamount: monthlyEntry.totalrentamount,
                            paidamount: monthlyEntry.paidamount,
                            remainingpayamount: monthlyEntry.remainingpayamount,
                            adjustment: monthlyEntry.adjustment
                        };

                        $("#exampleModal2").find("tbody").html(`
							<tr class="text-center"><th>Room No</th><td>${combinedData.roomno}</td></tr>
                            <tr class="text-center"><th>Name</th><td>${combinedData.name}</td></tr>
                            <tr class="text-center"><th>Date</th><td>${combinedData.date}</td></tr>
                            <tr class="text-center"><th>Contact No</th><td>${combinedData.mobileno}</td></tr>
                            <tr class="text-center"><th>Aadhar No</th><td>${combinedData.aadharno}</td></tr>
							<tr class="text-center"><th>Room Rent</th><td>${combinedData.rent}</td></tr>
                            <tr class="text-center"><th>Current Meter Reading</th><td>${combinedData.currentmeterreading}</td></tr>
                            <tr class="text-center"><th>Previous Meter Reading</th><td>${combinedData.previousmeterreading}</td></tr>
                            <tr class="text-center"><th>Total Meter Reading</th><td>${combinedData.totalmeterreading}</td></tr>
                            <tr class="text-center"><th>Unit Rate</th><td>${combinedData.unitrate}</td></tr>
                            <tr class="text-center"><th>Total Meter Bill</th><td>${combinedData.totalmeterbill}</td></tr>
                            <tr class="text-center"><th>Total Rent Amount</th><td>${combinedData.totalrentamount}</td></tr>
                            <tr class="text-center"><th>Paid Amount</th><td>${combinedData.paidamount}</td></tr>
                            <tr class="text-center"><th>Past Pending</th><td>${combinedData.remainingpayamount}</td></tr>
                            <tr class="text-center"><th>Adjustment</th><td>${combinedData.adjustment}</td></tr>
                        `);
                    } else {
                        console.warn('No monthly collection data found for room ID:', roomId);
                    }
                },
                error: function(error) {
                    console.error('Error fetching monthly collection data', error);
                    alert("Error fetching monthly collection data: " + error);
                }
            });
        },
        error: function(error) {
            console.error('Error fetching room data', error);
            alert("Error fetching room data: " + error);
        }
    });
}

$(document).ready(function() {
    $.ajax({
        type: "GET",
        contentType: "application/json",
        url: 'fetchRoomNo',
        success: function(roomData) {
            const entries = {};
            roomData.forEach(entry => {
                if (entry.statusupdate === 1) {
                    entries[entry.roomno] = entry;
                }
            });

            $.ajax({
                type: "GET",
                contentType: "application/json",
                url: 'findAllMonthlyCollectionData',
                success: function(collectionData) {
                    const filteredData = collectionData.filter(value => value.statusupdate === 1);

                    filteredData.sort((a, b) => new Date(b.date) - new Date(a.date) || b.id - a.id);
                    
                    const tableRows = filteredData.map((value, index) => {
                        const combinedData = entries[value.roomno] || {};
                        return `
                            <tr>
                                <td>${index + 1}</td>
                                <td>${value.roomno}</td>
                                <td>${combinedData.name || ''}</td>
                                <td>${value.date}</td>
                                <td>${combinedData.mobileno || ''}</td>
                                <td>${combinedData.aadharno || ''}</td>
                                <td>${combinedData.rent || ''}</td>
                                <td>${value.currentmeterreading}</td>
                                <td>${value.previousmeterreading}</td>
                                <td>${value.totalmeterreading}</td>
                                <td>${value.unitrate}</td>
                                <td>${value.totalmeterbill}</td>
                                <td>${value.totalrentamount}</td>
                                <td>${value.paidamount}</td>
                                <td>${value.remainingpayamount}</td>
                                <td>${value.adjustment}</td>
                                <td>
                                    <button onclick="roomprint(${value.id}, '${value.roomno}')" data-bs-toggle="modal" data-bs-target="#exampleModal2"
                                            class="fa-solid fa-eye" style="font-size:24px;color:blue;"></button>
                                </td>
                            </tr>`;
                    }).join('');

                    $("#reporttable").append(tableRows);
                },
                error: function(error) {
                    console.error('Error fetching Feature data', error);
                    alert("Error fetching Feature data: " + error);
                }
            });
        },
        error: function(error) {
            console.error('Error fetching Room data', error);
            alert("Error fetching Room data: " + error);
        }
    });
});


//Function to export table data to Excel

	function exportTableToExcel() {
	    const table = document.getElementById('table');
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
	    XLSX.writeFile(workbook, 'Monthly-&-Yearly-Data.xlsx');
	}


	$('#exportButton').on('click', exportTableToExcel);
	
// filterSearchTable()


	function filterSearchTable() {
	    var input = document.getElementById("search");
	    var filter = input.value.toUpperCase();
	    var table = document.getElementById("reporttable");
	    var rows = table.getElementsByTagName("tr");

	    for (var i = 0; i < rows.length; i++) {
	        var cells = rows[i].getElementsByTagName("td");
	        if (cells.length >= 10) {
	            var roomno = (cells[1].textContent || cells[1].innerText).toUpperCase();
	            var rent = (cells[2].textContent || cells[2].innerText).toUpperCase();
				var name  = (cells[3].textContent || cells[3].innerText).toUpperCase();
	            var previousmeterreading = (cells[4].textContent || cells[4].innerText).toUpperCase();
	            var currentmeterreading = (cells[5].textContent || cells[5].innerText).toUpperCase();
	            var totalmeterreading = (cells[6].textContent || cells[6].innerText).toUpperCase();
	            var unitrate = (cells[7].textContent || cells[7].innerText).toUpperCase();
	            var totalmeterbill = (cells[8].textContent || cells[8].innerText).toUpperCase();
	            var totalrentamount = (cells[9].textContent || cells[9].innerText).toUpperCase();
	            var paidamount = (cells[10].textContent || cells[10].innerText).toUpperCase();
	            var remainingpayamount = (cells[11].textContent || cells[11].innerText).toUpperCase();

	            if (roomno.includes(filter) || name.includes(filter) || rent.includes(filter) 
					|| previousmeterreading.includes(filter) || currentmeterreading.includes(filter) 
					|| totalmeterreading.includes(filter) || unitrate.includes(filter) 
					|| totalmeterbill.includes(filter) || totalrentamount.includes(filter) 
					|| paidamount.includes(filter) || remainingpayamount.includes(filter)
	                ) {
	                rows[i].style.display = "";
	            } else {
	                rows[i].style.display = "none";
	            }
	        }
	    }
	}
	