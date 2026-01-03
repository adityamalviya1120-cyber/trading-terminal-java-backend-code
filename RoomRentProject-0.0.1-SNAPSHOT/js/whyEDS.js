// view image from image upload

const dropArea = document.getElementById("drop-area");
const inputFile = document.getElementById("input-file");
const imgView = document.getElementById("img-view");


inputFile.addEventListener("change", uploadImage);

function uploadImage() {
	let imgLink = URL.createObjectURL(inputFile.files[0]);
	imgView.style.backgroundImage = `url(${imgLink})`
	imgView.textContent = "";
	imgView.style.border = 0
}

dropArea.addEventListener("dragover", function(e) {
	e.preventDefault()
})

dropArea.addEventListener("drop", function(e) {
	e.preventDefault()
	inputFile.files = e.dataTransfer.files;
	uploadImage()
})

// Scroll navbar box shadow
var navbar = document.querySelector('.navcont');

// Function to toggle the 'scrolled' class based on scroll position
function toggleNavbarShadow() {
  if (window.scrollY > 0) {
    navbar.classList.add('scrolled');
  } else {
    navbar.classList.remove('scrolled');
  }
}

// Add scroll event listener to window
window.addEventListener('scroll', toggleNavbarShadow);

// Initial check in case the page is already scrolled when loaded
toggleNavbarShadow();