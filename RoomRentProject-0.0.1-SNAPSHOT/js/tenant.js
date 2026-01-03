


const hamBurger = document.querySelector(".toggle-btn");

hamBurger.addEventListener("click", function () {
  document.querySelector("#sidebar").classList.toggle("expand");
});

// view image from image upload

const dropArea = document.getElementById("drop-area");
const inputFile = document.getElementById("tenantimage");
const imgView = document.getElementById("img-view");
const profileText = document.getElementById("profileText");

const dropAreas = document.getElementById("drop-areas");
const inputFiles = document.getElementById("tenantaadhar");
const imgViews = document.getElementById("img-views");
const aadharText = document.getElementById("aadharText");


inputFile.addEventListener("change", uploadImage);
inputFiles.addEventListener("change", uploadImages);

function uploadImage(){
  let imgLink = URL.createObjectURL(inputFile.files[0]);
  imgView.style.backgroundImage = `url(${imgLink})`
  imgView.textContent = "";
  imgView.style.border = 0
  
}
function uploadImages(){
  let imgLinks = URL.createObjectURL(inputFiles.files[0]);
  imgViews.style.backgroundImage = `url(${imgLinks})`
  imgViews.textContent = "";
  imgViews.style.border = 0
  
}

dropArea.addEventListener("dragover", function(e){
  e.preventDefault()
})

dropAreas.addEventListener("dragover", function(e){
  e.preventDefault()
})

dropArea.addEventListener("drop", function(e){
  e.preventDefault()
  inputFile.files = e.dataTransfer.files;
  uploadImage();
 // tenantPreview();
})

dropAreas.addEventListener("drop", function(e){
  e.preventDefault()
  inputFiles.files = e.dataTransfer.files;
  uploadImages();
  //tenantAadharPreview();
})



//image ke liye function hai preview

function tenantPreview() {
	tenantImagePreview.src = URL.createObjectURL(event.target.files[0]);
	tenantImagePreview.style.height = "200px";
    tenantImagePreview.style.width = "300px";
	profileText.style.display = "none";
	
}


function tenantAadharPreview() {
	tenantAadharImagePreview.src = URL.createObjectURL(event.target.files[0]);
	tenantAadharImagePreview.style.height = "200px";
    tenantAadharImagePreview.style.width = "300px";
	aadharText.style.display = "none";
	
}


$(document).ready(function () {
           $("#formid").submit(function (event) {
               event.preventDefault();
			   if(onValidate()){
               ajaxPost();
			   }
           });

           function ajaxPost() {
               
				var form = $('#formid')[0];
				var data = new FormData(form);

               $.ajax({
                   type: "POST",
                   url: "savetenant",
                   data: data,
				   enctype: 'multipart/form-data',
				   contentType: false,
				   processData: false,
                   success: function (response) {
					if(response.status ==='OK'){
						Swal.fire({
						                text: response.message,
						                confirmButtonText: 'OK',
										width: 420,
										height: 30
						            }).then((result) => {
						                if (result.isConfirmed) {
											if (response.message.includes('Mobile Number is Already Used')) {
											                        
											}else{
												$("#formid")[0].reset();
												location.reload();
											}
						                    
						                }
						            });
						                 
					}

                   } 
               });
           }
 });	

 
 function onValidate(){
     
      var roomno = document.getElementById('roomno').value;
      var name = document.getElementById('name').value;
      var mobileno = document.getElementById('mobileno').value;
 	 var phone = /^\d{10}$/;
      var state = document.getElementById('state').value;
 	 var aadharno = document.getElementById('aadharno').value;
 	 var aadhar = /^\d{12}$/;
      var rent = document.getElementById('rent').value;
 	 var advance = document.getElementById('advance').value;
 	 var meterreading = document.getElementById('meterreading').value;
 	 var securityamount =document.getElementById('securityamount').value;
 	 var unitrate = document.getElementById('unitrate').value;
 	 var date = document.getElementById('date').value;
 	// var tenantimage = document.getElementById('tenantimage').value;
 	// var tenantaadhar = document.getElementById('tenantaadhar').value;
 	 var companypropertyname = document.getElementById('companypropertyname').value;
	 var startdate = document.getElementById('startdate').value;
	 var enddate = document.getElementById('enddate').value;
	 var tenantselfinformation = document.getElementById('tenantselfinformation').value;
	 
      var isValid = true;

      
      function showMessage(fieldid, message, isValid) {
          var element = document.getElementById(fieldid);
          element.innerHTML = message;
          if (isValid) {
              element.style.color = 'green';
              element.innerHTML = '&#10004';
 			 
          } else {
              element.style.color = 'red';
          }
      }

      
      if (roomno === '' || roomno == null) {
          showMessage('roomnoid', '* Room No field is required', false);
 		 document.getElementById('roomno').focus();
          isValid = false;
      } else if (!roomno.match(roomno)) {
          showMessage('roomnoid', '* Enter valid room number', false);
          isValid = false;
      } else {
 		document.getElementById('roomno').focus();
          showMessage('roomnoid', '', true);
      }
 	
 	 if(name === '' || name == null){
 		showMessage('chkname','* Please Enter Name', false);
 		document.getElementById('name').focus();
 		isValid = false;
 	 }else{
 		document.getElementById('name').focus();
 	         showMessage('chkname', '', true);
 	 }
      
 	 if(mobileno === '' || mobileno == null){
 		showMessage('chkmobileno','* Please Enter Mobile Number', false);
 		document.getElementById('mobileno').focus();
 		isValid = false;
 	 }else if(!mobileno.match(phone)){
 		showMessage('chkmobileno','Enter Only 10 Digit Mobile Number', false);
 		isValid = false;
 	 }else{
 		document.getElementById('mobileno').focus();
 		showMessage('chkmobileno','',true);
 	 }

      if(state === '' || state == null){
 		showMessage('chkstate','* Please Enter State Name', false);
 		document.getElementById('state').focus();
 		isValid = false;
 	 }else{
 		document.getElementById('state').focus();
 		showMessage('chkstate','',true);
 	 }
 	 
 	 if(aadharno === '' || aadharno == null){
 		showMessage('chkaadharno','* Please Enter Aadhar Number', false);
 		document.getElementById('aadharno').focus();
 		isValid = false;
 	 }else if(!aadharno.match(aadhar)){
 		showMessage('chkaadharno','Enter Only 12 Digit Aadhar Number',false);
 		document.getElementById('aadharno').focus();
 		isValid = false;
 	 }else{
 		document.getElementById('aadharno').focus();
 		showMessage('chkaadharno','',true);
 	 }
 	 
 	 if(rent === '' || rent == null){
 		showMessage('chkrent','* Please Enter Room Rent Amount', false);
 		document.getElementById('rent').focus();
 		isValid = false;
 	 }else{
 		document.getElementById('rent').focus();
 		showMessage('chkrent','',true);
 	 }
 	 
 	 if(advance === '' || advance == null){
 		showMessage('chkadvance','* Please Enter Advance Amount', false);
 		document.getElementById('advance').focus();
 		isValid = false;
 	 }else{
 		document.getElementById('advance').focus();
 		showMessage('chkadvance','',true);
 	 }
 	 
 	 if(meterreading === '' || meterreading == null){
 		showMessage('chkmeterreading','* Please Enter Meter Reading', false);
 		document.getElementById('meterreading').focus();
 		isValid = false;
 	 }else{
 		document.getElementById('meterreading').focus();
 		showMessage('chkmeterreading','',true);
 	 }
 	 
 	 if(securityamount === '' || securityamount == null){
 		showMessage('chksecurityamount','* Please Enter Security Amount', false);
 		document.getElementById('securityamount').focus();
 		isValid = false;
 	 }else{
 		document.getElementById('securityamount').focus();
 		showMessage('chksecurityamount','',true);
 	 }
 	 
 	 if(unitrate === '' || unitrate == null){
 		showMessage('chkunitrate','* Please Enter Unit Rate Rs', false);
 		document.getElementById('unitrate').focus();
 		isValid = false;
 	 }else{
 		document.getElementById('unitrate').focus();
 		showMessage('chkunitrate','',true);
 	 }
 	 
 	 if(date === '' || date == null){
 		showMessage('chkdate','*Please Enter Date', false);
 		document.getElementById('date').focus();
 		isValid = false;
 	 }else{
 		showMessage('chkdate','',true);
 		document.getElementById('date').focus();
 	 }
 	 
	
	 
 	 
	 if(companypropertyname === '' || companypropertyname == null){
		showMessage('chkcompanypropertyname','* Please Enter Company Name Details');
		document.getElementById('companypropertyname').focus();
		isValid = false;
	 }else{
		showMessage('chkcompanypropertyname','',true);
		document.getElementById('companypropertyname').focus();
	 }
	 
	 if(startdate === '' || startdate == null){
		showMessage('chkstartdate','* Please Select Start Date',false);
		document.getElementById('startdate').focus();
		isValid = false;
	 }else{
		showMessage('chkstartdate','',true);
		document.getElementById('startdate').focus();
	 }
	 
	 if(enddate === '' || enddate == null){
		showMessage('chkenddate','* Please Select End Date',false);
		document.getElementById('enddate').focus();
		isValid = false;
	 }else{
		showMessage('chkenddate','',true);
		document.getElementById('enddate').focus();
	 }
	 
	 if(tenantselfinformation === '' || tenantselfinformation == null){
		showMessage('chktenantselfinformation','* Please Enter Tenant Self Information',false);
		document.getElementById('tenantselfinformation').focus();
		isValid = false;
	 }else{
		showMessage('chktenantselfinformation','',true);
		document.getElementById('tenantselfinformation').focus();
	 }
	 
	
	 
	 
	 
      return isValid;
  }


  
	   	