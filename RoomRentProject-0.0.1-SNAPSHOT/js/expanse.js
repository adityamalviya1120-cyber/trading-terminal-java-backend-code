$(document).ready(function() {

	$('#withdrawalreport').click(function(event) {
	        event.preventDefault();

	        $('#exampleModal2').modal('show');
	});
	    
	$('#expensereport').click(function(event) {
	        event.preventDefault();

	        $('#exampleModal3').modal('show');
	 });
		
		
            $.ajax({
                type: "GET",
                contentType: "application/json",
                url: 'findAllExpanseData',
                success: function(data) {
					
                    data.sort((a, b) => new Date(b.date) - new Date(a.date) || b.id - a.id);
                    
                    const tableRows = data.map((value, index) => {
                        return `
                            <tr>
                                <td>${index + 1}</td>
                                <td>${value.date}</td>
                                <td>${value.time}</td>
                                <td>${value.total}</td>
                            </tr>`;
                    }).join('');

                    $("#expansetable").append(tableRows);
					
                },
                error: function(error) {
                    console.error('Error fetching Feature data', error);
                    alert("Error fetching Feature data: " + error);
                }
            });
			
			
			$("#submitbtn").click(function(event) {
			    event.preventDefault();
			    
				   	var electricbill = document.getElementById("electricbill").value;
				   	var waterbill = document.getElementById("waterbill").value;
				   	var repayer = document.getElementById("repayer").value;
				   	var petrol = document.getElementById("petrol").value;
				   	var otherexpense = document.getElementById("otherexpense").value;
				   	var expenseinput = document.getElementById("expenseinput").value;
				   	var otherinput = document.getElementById("otherinput").value;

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
				   	console.log('Current Time:', time);

				   	
				   	var formdata = {
				   		
				   		"electricbill" : electricbill,
				   		"waterbill" : waterbill,
				   		"repayer" : repayer,
				   		"petrol" : petrol,
				   		"otherexpense" : otherexpense,
				   		"expenseinput" : expenseinput,
				   		"otherinput" : otherinput,
				   		"date" : date,
				   		"time" : time
				   		
				   	};

			    console.log("Data to be sent:", formdata);

			    $.ajax({
			        type: "POST",
			        url: "saveExpanseData",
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

