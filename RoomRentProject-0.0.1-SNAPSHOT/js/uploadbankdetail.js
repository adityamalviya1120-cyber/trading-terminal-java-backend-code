
// view image from image upload

const dropArea = document.getElementById("drop-area");
const inputFile = document.getElementById("qrimage");
const imgView = document.getElementById("img-view");
const profileText = document.getElementById("profileText");

inputFile.addEventListener("change", uploadImage);

function uploadImage(){
  let imgLink = URL.createObjectURL(inputFile.files[0]);
  imgView.style.backgroundImage = `url(${imgLink})`
  imgView.textContent = "";
  imgView.style.border = 0
}

dropArea.addEventListener("dragover", function(e){
  e.preventDefault()
})

dropArea.addEventListener("drop", function(e){
  e.preventDefault()
  inputFile.files = e.dataTransfer.files;
  uploadImage()
  qrPreview()
})


//image ke liye function hai preview

function qrPreview() {
	qrImagePreview.src = URL.createObjectURL(event.target.files[0]);
	qrImagePreview.style.height = "200px";
    qrImagePreview.style.width = "300px";
	profileText.style.display = "none";
}


$(document).ready(function () {
           $("#formid").submit(function (event) {
               event.preventDefault();
               ajaxPost();
           });

           function ajaxPost() {
               
				var form = $('#formid')[0];
				var data = new FormData(form);

               $.ajax({
                   type: "POST",
                   url: "savebankdetail",
                   data: data,
				   enctype: 'multipart/form-data',
				   contentType: false,
				   processData: false,
                   success: function (response) {
					if(response){
						alert("Data Saved Successfully!!");
						$("#formid")[0].reset();
						location.reload();
						                 
					}else{
					    alert("error : "+ response.message);
					 }
                   } 
               });
           }
 });
