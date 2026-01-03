
$(document).ready(function() {
    var roomData = []; 
	
	    $.ajax({
	        type: "GET",
	        url: "fetchRoomNo",
	        contentType: "application/json",
	        success: function(data) {
	            roomData = data;
	            var roomno1 = "";

	            for (var i = 0; i < data.length; i++) {
	                roomno1 += "<option value='" + data[i].roomno + "'>" + data[i].roomno + "</option>";
	            }

	            $("#roomno").append(roomno1);
	        },
	        error: function() {
	            alert("Data not fetched");
	        }
	    });

    $("#roomno").change(function() {
        var selectedroomno = $(this).val();
        var selectedname = "";

        for (var i = 0; i < roomData.length; i++) {
            if (roomData[i].roomno == selectedroomno) {
                selectedname = roomData[i].name;
                break;
            }
        }
        $("#name").text(selectedname);
    });
	
});



$("#submitbtn").click(function(event) {
       event.preventDefault();

	   	var roomno = document.getElementById("roomno").value;
	   	var roomrent = document.getElementById("roomrent").value;
	   	var adjustment = document.getElementById("adjustment").value;
	   	var mobileno = document.getElementById("mobileno").value;
	   	var date = document.getElementById("date").value;
	   	var startdate = document.getElementById("startdate").value;
	   	var enddate = document.getElementById("enddate").value;
	   	var previousmeterreading = document.getElementById("previousmeterreading").value;
	   	var currentmeterreading = document.getElementById("currentmeterreading").value;
	   	var totalmeterreading = document.getElementById("totalmeterreading").value;
		var unitrate = document.getElementById("unitrate").value;
	   	var pastpending = document.getElementById("pastpending").value;
	   	var totalmeterbill = document.getElementById("totalmeterbill").value;
	   	var totalrentamount = document.getElementById("totalrentamount").value;
	   	var paidamount = document.getElementById("paidamount").value;
	   	var remainingpayamount = document.getElementById("remainingpayamount").value;
		
	   	var formdata = {
	   		
	   		"roomno" : roomno,
	   		"roomrent" : roomrent,
	   		"adjustment" : adjustment,
	   		"mobileno" : mobileno,
	   		"date" : date,
	   		"startdate" : startdate,
	   		"enddate" : enddate,
	   		"previousmeterreading" : previousmeterreading,
	   		"currentmeterreading" : currentmeterreading,
	   		"totalmeterreading" : totalmeterreading,
			"unitrate" : unitrate,
	   		"pastpending" : pastpending,
	   		"totalmeterbill" : totalmeterbill,
	   		"totalrentamount" : totalrentamount,
	   		"paidamount" : paidamount,
	   		"remainingpayamount" : remainingpayamount
	   		
	   	};

       console.log("Data to be sent:", formdata);

       $.ajax({
           type: "POST",
           url: "saveMonthlyCollectionData",
           contentType: "application/json",
           data: JSON.stringify(formdata),
           success: function(response) {
               alert(response);
               $("#formid")[0].reset();
               location.reload();
           },
           error: function(xhr) {
               console.log("Error during AJAX request:", xhr.responseText);
           }
       });
   });
   

  $('#roomno').change(function() {
        var roomno = $(this).val();
        $.ajax({
            type: "GET",
            url: "getMonthlyCollectionData2",
            data: { roomno: roomno },
			contentType: "application/json",
            success : function(data) {
                if (data.length > 0) {
                    var monthData1 = data[0];
                   
					$('#roomrent').val(monthData1.roomrent);
                    $('#mobileno').val(monthData1.mobileno);
                    $('#previousmeterreading').val(monthData1.previousmeterreading);
                    $('#pastpending').val(monthData1.pastpending);
                    $('#totalrentamount').val(monthData1.totalrentamount);
                    $('#unitrate').val(monthData1.unitrate);
                    $('#advance').val(monthData1.advance);
					$('#currentmeterreading').val('');
					$('#totalmeterreading').val('');
					$('#totalmeterbill').val('');
					$('#paidamount').val('');
					$('#totalrentamount').val('');
					$('#remainingpayamount').val('');
					$('#adjustment').val('');
					$('#startdate').val(monthData1.enddate);
					//$('#enddate').val(monthData1.enddate);
					
					monthdate();
					
                } else {
                    // If no data is found, fetch data from getpreviousreadingfromreg
                    $.ajax({
                        type: "GET",
                        url: "getpreviousreadingfromtenant",
                        data: { roomno: roomno },
                        contentType: "application/json",
                        success : function(data) {
                            if (data.length > 0) {
                                var monthData = data[0];
                                
                                $('#roomrent').val(monthData.rent);
                                $('#mobileno').val(monthData.mobileno);
                                $('#previousmeterreading').val(monthData.meterreading);
                                $('#unitrate').val(monthData.unitrate);
                                $('#advance').val(monthData.advance);
                                $('#pastpending').val(monthData.pastpending);
                                $('#startdate').val(monthData.startdate);
                                //$('#enddate').val(monthData.enddate);
								
								monthdate();

                            } else {
                                alert("No data found for the provided Room Number.");
                            }
                        },
                        error: function(error) {
                            console.error(error.responseText);
                            alert("Error fetching data from the server.");
                        }
                    });
                }
            },
            error: function(error) {
                console.error(error.responseText);
                alert("Error fetching data from the server.");
            }
        });
    });
	
function monthdate(){
	
	var startdate = document.getElementById("startdate").value;
	
	let endDate = new Date(startdate);
	endDate.setMonth(endDate.getMonth() + 1);
	
	let endDateString = endDate.toISOString().split('T')[0];

	$('#enddate').val(endDateString);
	
	console.log(endDateString);
}

    
function paymentCalculation() {
        var unitrate = parseFloat($('#unitrate').val()) || 0;
        var roomrent = parseFloat($('#roomrent').val()) || 0;
        var currentmeterreading = parseFloat($('#currentmeterreading').val()) || 0;
        var previousmeterreading = parseFloat($('#previousmeterreading').val()) || 0;
        var pastpending = parseFloat($('#pastpending').val()) || 0;
        var advance = parseFloat($('#advance').val()) || 0;
		var adjustment = parseFloat($('#adjustment').val()) || 0;
		
        var totalmeterreading = Math.abs(currentmeterreading - previousmeterreading) || 0;
        var totalmeterbill = totalmeterreading * unitrate || 0;
		var totalrentamount = roomrent + totalmeterbill + pastpending + adjustment - advance || 0;

        $('#totalmeterreading').val(totalmeterreading.toFixed(2));
        $('#totalmeterbill').val(totalmeterbill.toFixed(2));
        $('#totalrentamount').val(totalrentamount.toFixed(2));
    }

function paidAndRemain() {
        var totalrentamount = parseFloat($('#totalrentamount').val()) || 0;
        var paidamount = parseFloat($('#paidamount').val()) || 0;
		
        var totalpaid = totalrentamount - paidamount|| 0;

        $('#remainingpayamount').val(totalpaid.toFixed(2));
    }

    $('#currentmeterreading').on('input', function() {
        paymentCalculation();
		paidAndRemain();
    });

    $('#paidamount').on('input', function() {
        paidAndRemain();
    });
	
    $('#adjustment').on('input', function() {
		paymentCalculation();
        paidAndRemain();
    });

	
function viewUploadBankDetail() {
	$.ajax({
			  		type: "GET",
			  		url: "viewUploadBankDetail",
			  		contentType: "application/json",
			  		success: function(data){
			  			for(var i=0; i<data.length; i++){
			  				$("#accountno").text(data[i].accountno);
			  				$("#ifsc").text(data[i].ifsc);
			  				$("#bankname").text(data[i].bankname);
			  				$("#viewqrimage").attr("src",'uploadimage/' + data[i].qrProfile);
			  			}
			  		}
		});
}

	$(document).ready(function() {
	      $('#generatebill').click(function(event) {
	          event.preventDefault();
			  viewUploadBankDetail();
			  
			  	var roomno = document.getElementById("roomno").value;
			  	var roomrent = document.getElementById("roomrent").value;
			  	var adjustment = document.getElementById("adjustment").value;
			  	var mobileno = document.getElementById("mobileno").value;
			  	var date = document.getElementById("date").value;
			  	var previousmeterreading = document.getElementById("previousmeterreading").value;
			  	var currentmeterreading = document.getElementById("currentmeterreading").value;
			  	var totalmeterreading = document.getElementById("totalmeterreading").value;
			  	var unitrate = document.getElementById("unitrate").value;
			  	var pastpending = document.getElementById("pastpending").value;
			  	var totalmeterbill = document.getElementById("totalmeterbill").value;
			  	var totalrentamount = document.getElementById("totalrentamount").value;
			  	var advance = document.getElementById("advance").value;
			  	var paidamount = document.getElementById("paidamount").value;
			  	var remainingpayamount = document.getElementById("remainingpayamount").value;
			  	var startdate = document.getElementById("startdate").value;
			  	var enddate = document.getElementById("enddate").value;
			  		
			  	var userProfileData = {
			  	   		
			  	   		"roomno" : roomno,
			  	   		"roomrent" : roomrent,
			  	   		"adjustment" : adjustment,
			  	   		"mobileno" : mobileno,
			  	   		"date" : date,
			  	   		"previousmeterreading" : previousmeterreading,
			  	   		"currentmeterreading" : currentmeterreading,
			  	   		"totalmeterreading" : totalmeterreading,
			  			"unitrate" : unitrate,
			  	   		"pastpending" : pastpending,
			  	   		"totalmeterbill" : totalmeterbill,
			  	   		"totalrentamount" : totalrentamount,
						"advance" : advance,
						"paidamount" : paidamount,
						"remainingpayamount" : remainingpayamount,
						"startdate" : startdate,
						"enddate" : enddate
			  	   		
			  	   };
	          

	          $('#date1').html(userProfileData.date);
	          $('#roomno1').html(userProfileData.roomno);
	          $('#roomrent1').html(userProfileData.roomrent);
	          $('#mobileno1').html(userProfileData.mobileno);
	          $('#pastpending1').html(userProfileData.pastpending);
	          $('#unitrate1').html(userProfileData.unitrate);
	          $('#previousmeterreading1').html(userProfileData.previousmeterreading);
	          $('#currentmeterreading1').html(userProfileData.currentmeterreading);
	          $('#totalmeterreading1').html(userProfileData.totalmeterreading);
	          $('#totalmeterbill1').html(userProfileData.totalmeterbill);
	          $('#adjustment1').html(userProfileData.adjustment);
	          $('#totalrentamount1').html(userProfileData.totalrentamount);
	          $('#advance1').html(userProfileData.advance);
	          $('#paidamount1').html(userProfileData.paidamount);
	          $('#remainingpayamount1').html(userProfileData.remainingpayamount);
	          $('#startdate1').html(userProfileData.startdate);
	          $('#enddate1').html(userProfileData.enddate);

			  
	          $('#exampleModal2').modal('show');
	      });
	  });

	  