$(document).ready(function() {
		
            $.ajax({
                type: "GET",
                contentType: "application/json",
                url: 'findAllWithdrawalData',
                success: function(data) {
					
                    data.sort((a, b) => new Date(b.date) - new Date(a.date) || b.id - a.id);
                    
                    const tableRows = data.map((value, index) => {
                        return `
                            <tr>
                                <td>${index + 1}</td>
                                <td>${value.date}</td>
                                <td>${value.time}</td>
                                <td>${value.withdrawal}</td>
                            </tr>`;
                    }).join('');

                    $("#withdrawaltable").append(tableRows);
					
                },
                error: function(error) {
                    console.error('Error fetching Feature data', error);
                    alert("Error fetching Feature data: " + error);
                }
            });
			
			
            $.ajax({
                type: "GET",
                contentType: "application/json",
                url: 'findAllMonthlyReporData',
                success: function(data) {
					
                    data.sort((a, b) => new Date(b.month) - new Date(a.month) || b.id - a.id);
                    
                    const tableRows = data.map((value, index) => {
                        return `
                            <tr>
                                <td>${index + 1}</td>
                                <td>${value.month}</td>
                                <td>${value.totalpastmonth}</td>
                                <td>${value.totalsaving}</td>
                                <td>${value.withdrawal}</td>
                                <td>${value.totalexpense}</td>
                            </tr>`;
                    }).join('');

                    $("#monthlyreporttable").append(tableRows);
					
                },
                error: function(error) {
                    console.error('Error fetching Feature data', error);
                    alert("Error fetching Feature data: " + error);
                }
            });
			
			
			$("#withdrawalbtn").click(function(event) {
			    event.preventDefault();
			    
				   	var withdrawal = document.getElementById("withdrawal").value;
					var totalpastmonth = parseFloat($('#totalpastmonth').text()) || 0;
					var totalsaving = parseFloat($('#totalsaving1').text()) || 0;
					var totalexpense = parseFloat($('#totalexpense').text()) || 0;

				   	var date =  new Date().toISOString().slice(0, 10); 
				   	
				   	function getCurrentTime() {
				   	    var now = new Date();
				   	    var hours = ('0' + now.getHours()).slice(-2);
				   	    var minutes = ('0' + now.getMinutes()).slice(-2);
				   	    var seconds = ('0' + now.getSeconds()).slice(-2);
				   	    
				   	    var currentTime = hours + ':' + minutes + ':' + seconds;
				   	    return currentTime;
				   	}

				   	var time = getCurrentTime();
					
					function getCurrentYearAndMonth() {
					    const date = new Date();
					    const month = date.getMonth();
					    const year = date.getFullYear();
					    
					    const monthNames = [
					        "January", "February", "March", "April", "May", "June",
					        "July", "August", "September", "October", "November", "December"
					    ];
					    
					    return `${year}-${monthNames[month].toLowerCase()}`;
					}
					
					var month = getCurrentYearAndMonth();
				   	
				   	var formdata = {
				   		
				   		"withdrawal" : withdrawal,
				   		"totalpastmonth" : totalpastmonth,
				   		"totalsaving" : totalsaving,
				   		"totalexpense" : totalexpense,
				   		"date" : date,
				   		"time" : time,
						"month" : month
				   		
				   	};

			    console.log("Data to be sent:", formdata);

			    $.ajax({
			        type: "POST",
			        url: "saveWithdrawalData",
			        contentType: "application/json",
			        data: JSON.stringify(formdata),
			        success: function(response) {
			            alert(response);
			            location.reload();
			        },
			        error: function(xhr) {
			            console.log("Error during AJAX request:", xhr.responseText);
			        }
			    });

			});
			
});

//function withdrawalcalculation() {
//	
//	var totalpastmonth = parseFloat($('#totalpastmonth').text());
//	var totalexpense = parseFloat($('#totalexpense').text());
//	
//	var withdrawal = parseFloat($('#withdrawal').val()) || 0;
//
//	var total = totalpastmonth - (totalexpense + withdrawal) || 0;
//
//	$('#totalsaving1').html(total.toFixed(2));
//	
//}



function withdrawalcalculation() {
    var totalpastmonth = parseFloat($('#totalpastmonth').text()) || 0;
    var totalexpense = parseFloat($('#totalexpense').text()) || 0;
    var totalsaving = parseFloat($('#totalsaving').text());
    var withdrawal = parseFloat($('#withdrawal').val()) || 0;

    var total;

    if (isNaN(totalsaving)) {
        total = totalpastmonth - (totalexpense + withdrawal);
    } else {
        total = totalsaving - withdrawal;
    }

    $('#totalsaving1').text(total.toFixed(2));
}

