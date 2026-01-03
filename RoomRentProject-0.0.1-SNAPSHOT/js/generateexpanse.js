
function expanseType(){
	 $.ajax({
		 		type: "GET",
		 		url: "getAllexpansetypes",
		 		contentType: "application/json",
		 		
		 		asynch: false,
		 		success: function(data){
		 			
		 			var expenset ="";
		 			
		 			 for (var i = 0; i < data.length; i++) {
		 				expenset += "<option value = '" + data[i].expansetype + "'>" + data[i].expansetype + " </option>";
					} 

		 			$("#expenset").append(expenset); 
		 			 
		 			
		 		},
		 		error: function(){
		 			alert("data not fetch");
		 		}
	 });
}

// save and update data
$(document).ready(function(){
	
	$('#saveBtn1').click(function(event) {
		event.preventDefault();
	
		var formdata = $('#formid').serialize();
		console.log(formdata);
		$.ajax({
			url : 'addexpanses',
			type : 'POST',
			data : formdata,
			//contentType: 'application/json',
			success : function(response) {
				alert('Expanses Added successfully!');
				$("#formid")[0].reset();
				location.reload();
			},
			error : function(xhr, status, error) {
				console.error(xhr.responseText);
				alert('Failed to save. Please try again.');
			}
		});
	});
	
});


 $(document).ready(function(){
	function populateExpansesDetails() {
		$.ajax({
			type: "GET",
			contentType: "application/json",
			url: 'getAllExpansesData',
			success: function(data) {
				const tableData = data.map(function(value, index) {
					return `
	                    <tr>
	                        <td style="text-align: center;">${index + 1}</td> 
	                        <td style="text-align: center;">${value.tname}</td> 
	                        <td style="text-align: center;">${value.expenset}</td>
	                        <td style="text-align: center;">${value.fnumber}</td>
	                          <td style="text-align: center;">${value.category}</td>
	                            <td style="text-align: center;">${value.amount}</td>
	                              <td style="text-align: center;">${value.edate}</td>'
	                                <td style="text-align: center;">${value.paymentstatus}</td>
	                                  <td style="text-align: center;">${value.description}</td>
	                                    <td style="text-align: center;">${value.floorno}</td>
	                                        <td style="text-align: center;">${value.recurrence}</td>
	                        <td style="text-align: center;">
	                            <button onclick="findExpanseDataId('${value.id}')" class="fa fa-edit" style="font-size:24px;color:green;"></button>
	                            <button onclick="deleteExpanseData(${value.id})" class="fa fa-trash-o" style="font-size:24px;color:red;"></button>
	                        </td>
	                    </tr>`;
				}).join('');
				$("#tableexpanse").html(tableData);
			},
			error: function(xhr, status, error) {
				console.error('Error fetching Expanses data', error);
				alert("Error fetching Expanses data: " + error); 
			}
		}); 
	}
	populateExpansesDetails();
  });
  
  function deleteExpanseData(id) {

	const obj = {
		id: parseInt(id)
	};
	if(confirm("Are you sure to delete press ok ")){
	$.ajax({
		type: "POST",
		contentType: "application/json",
		url: 'deleteExpanseDataId',
		data: JSON.stringify(obj),
		success: function(response) {
			alert('Data Deleted Successfully..!!');
			location.reload();
		},
		error: function(error) {
			console.error('Error deleting Expanse Details:', error);
			console.log('Error Deleting Data');
		}
	});
	
	} else {
            alert("No Data Delete");
        }
}
  
function findExpanseDataId(id) {
        //alert(id);
	
	 
	$.ajax({
		type: "POST",
		contentType: "application/json",
		url: 'findexpanseid',
		data: JSON.stringify({ id : id }),
		success: function(data) {
			console.log(JSON.stringify(data));
			for (var i = 0; i < data.length; i++) {
				
				$("#id").val(data[i].id);
				$("#tname").val(data[i].tname);
				$("#expenset").val(data[i].expenset);
				$("#anumber").val(data[i].fnumber);
				$("#category").val(data[i].category);
               $("#amount").val(data[i].amount);
               $("#edate").val(data[i].edate);
               $("#paymentstatus").val(data[i].paymentstatus);
               $("#description").val(data[i].description);
               $("#floorno").val(data[i].floorno);
              $("#recurrence").val(data[i].recurrence);
			}
			 $("#tname").focus();
			 
		},
		error: function(error) {
			console.error('Error Fetching Data:', error);
			console.log('Error Fetching Data');
		}
	});
}