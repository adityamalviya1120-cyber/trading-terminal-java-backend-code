<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
        <link rel="stylesheet" href="./style.css">
        <script src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/3.46.0/apexcharts.min.js"></script>

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.11.5/css/jquery.dataTables.min.css">
<script src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>

	<script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <title>Upload Bank Detail</title>
</head>

<body>
     
<div class="wrapper">
		<jsp:include page="sidenav.jsp"></jsp:include>
		<div class="main">
		 <jsp:include page="header.jsp"></jsp:include>
		 
    <div class="mt-3 px-3">
        <form id="formid">
            <div>
                <h3 style="font-weight: 600; text-decoration: underline;" class="text-primary">Upload Bank Detail</h3>
                <div class="row">
                
                	<div class="col-lg-3 p-3">
                      <div style=" display: flex; justify-content: center; align-items: center;">
                         <label for="qrimage" id="drop-area">
                             <input type="file" accept="image/*" id="qrimage" hidden
                                    style="background-size: cover; background-repeat: no-repeat;" name="qrProfile" onchange="qrPreview();">
                              <div id="img-view">
                                    <img src="./imgicon.jpg" alt="upload_icon" id="qrImagePreview">
                                    <p id="profileText" style="font-size: 14px; margin-top: 5px; color: rgb(81, 81, 81);">Upload QR <br>Photo</p>
                              </div>
                              <span><div style="font-size: 13px;" id="chkprofileimage"></div></span>
                          </label>
                       </div>
                    </div>
                
                    <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="accountno" name="accountno" placeholder="name@example.com">
                            <label for="floatingInput">Account No.</label>
                        </div>
                    </div>

                    <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="ifsc" name="ifsc" placeholder="name@example.com">
                            <label for="floatingInput">IFSC</label>
                        </div>
                    </div>
                    
                    <div class="col-lg-3 p-3">
                        <div class="form-floating mb-3">
                            <input type="text" class="form-control border-0 border-bottom shadow-none rounded-0"
                                id="bankname" name="bankname" placeholder="name@example.com">
                            <label for="floatingInput">Bank Name</label>
                        </div>
                    </div>
                    
                </div>
            </div>
            <div class="mb-3 mt-3 text-center">
                <button class="btn btn-primary" id="submitbtn">Submit</button>
            </div>
        </form>
    </div>
        </div>
    </div>
    
    
   <script src="js/edsAdmin.js"></script>
   <script src="js/uploadbankdetail.js"></script>
   <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>
</body>

</html>