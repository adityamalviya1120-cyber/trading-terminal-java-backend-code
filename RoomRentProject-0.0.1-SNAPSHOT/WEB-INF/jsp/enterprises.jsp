<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>SSAK ENTERPRISES PVT.LTD.(TRADING TERMINAL)
	GURGAON.HARYANA.</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css"
	integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg=="
	crossorigin="anonymous" referrerpolicy="no-referrer" />

<link rel="preconnect" href="https://fonts.googleapis.com" />
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
<link
	href="https://fonts.googleapis.com/css2?family=Kanit:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&family=Roboto+Condensed:ital,wght@0,100..900;1,100..900&display=swap"
	rel="stylesheet" />
</head>

<style>
body {
	font-family: Arial, sans-serif;
}

.modal-main {
	display: none;
	position: fixed;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background-color: rgba(0, 0, 0, 0.5);
	justify-content: center;
	align-items: center;
}

.modal-main.show {
	display: flex;
}

.modal-content {
	background-color: #fff;
	padding: 20px;
	border-radius: 5px;
	max-width: 90%;
	max-height: 90%;
	overflow: auto;
}

.cancel-div {
	position: absolute;
	top: 10px;
	right: 10px;
	cursor: pointer;
}

.table-container {
	margin-top: 20px;
}

.responsive-table {
	width: 100%;
	border-collapse: collapse;
}

.responsive-table th, .responsive-table td {
	border: 1px solid #ddd;
	padding: 8px;
}

.responsive-table th {
	background-color: #f2f2f2;
}
/* Add your styles here */
.modal-main {
	display: none;
	position: fixed;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background-color: rgba(0, 0, 0, 0.5);
	justify-content: center;
	align-items: center;
}

.modal-main.show {
	display: flex;
}

.modal-content {
	background-color: white;
	padding: 20px;
	border-radius: 10px;
}

* {
	margin: 0;
	padding: 0;
	font-family: "Kanit", sans-serif;
	box-sizing: border-box;
}

html, body {
	width: 100%;
	background-color: #f7f6fe;
	background: linear-gradient(to right, #f0f0f0, #d1e1fc);
	background: radial-gradient(circle, #f0f0f0, #d1e1fc, rgba(175, 232, 209, 0.255),
		rgba(151, 236, 242, 0.209));
}

body::-webkit-scrollbar {
	width: 7px;
	height: 7px;
}

body::-webkit-scrollbar-track {
	background: #f1f5f9;
	border-radius: 8px;
}

body::-webkit-scrollbar-thumb {
	background: #9ca3af;
	border-radius: 8px;
}

body::-webkit-scrollbar-thumb:hover {
	background: #6b7280;
}

main {
	width: 100%;
	position: relative;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
	align-items: center;
	padding-bottom: 10px;
}

i {
	cursor: pointer;
}

table {
	cursor: all-scroll;
}

thead th {
	background-color: white;
	position: sticky;
	top: 0;
	z-index: 2;
}

table tr th:first-child i {
	float: right;
}

/*modal style start..............................................................*/
.modal-main {
	opacity: 0;
	visibility: hidden;
	width: 100%;
	height: 100%;
	position: fixed;
	top: 0;
	left: 0;
	z-index: 1000;
	overflow: auto;
	transition: opacity 0.7s ease-in-out;
	background-color: rgba(135, 134, 134, 0.5);
	display: flex;
	flex-direction: column;
	justify-content: center;
	align-items: center;
}

.modal-main.show {
	opacity: 1;
	visibility: visible;
}

.cancel-div {
	width: 98%;
	height: 5%;
	display: flex;
	justify-content: flex-end;
	position: absolute;
	top: 10px;
}

.cancel-div i {
	font-size: 22px;
	color: rgb(100, 101, 101);
}

.cancel-div i:hover {
	color: black;
}

.modal-content {
	height: 80%;
	width: 80%;
	overflow-x: auto;
	background-color: white;
}

.modal-content::-webkit-scrollbar {
	width: 8px;
	height: 8px;
}

.modal-content::-webkit-scrollbar-track {
	background: #f1f5f9;
	border-radius: 8px;
}

.modal-content::-webkit-scrollbar-thumb {
	background: #9ca3af;
	border-radius: 0px;
}

.modal-content::-webkit-scrollbar-thumb:hover {
	background: #6b7280;
}

/*modal style end.............................................................*/

/*heading style start..........................................................*/
.heading-div {
	width: 100%;
	height: 100px;
	max-height: 140px;
	display: flex;
	justify-content: center;
	align-items: center;
}

.head-inner .head-main h2 {
	color: #323232;
	font-weight: normal;
	font-family: "Ultra", sans-serif;
	font-size: 22px;
	line-height: 30px;
	text-transform: uppercase;
	text-shadow: 0 3px rgb(213, 213, 213), 0 3px #777;
}

@media ( max-width : 500px) {
	.head-inner .head-main h2 {
		font-size: 18px;
	}
}

@media ( max-width : 400px) {
	.head-inner .head-main h2 {
		font-size: 14px;
	}
}

/*heading style end...................................................................*/

/*top-div style start.................................................................*/
.top-div {
	width: 100%;
	height: 150px;
	max-height: 200px;
	display: flex;
	justify-content: space-around;
	margin-bottom: 15px;
}

.top-img-btn-heading-div {
	width: 70%;
	height: 100%;
	display: flex;
	flex-direction: column;
	justify-content: space-around;
	align-items: center;
}

.top-img-btn-div {
	width: 100%;
	height: 75%;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.profile-div-main {
	width: 20%;
	padding: 6px 10px;
	display: flex;
	justify-content: center;
	align-items: center;
}

.profile-div {
	width: 100px;
	height: 100px;
	display: flex;
	justify-content: center;
	align-items: center;
	border-radius: 50%;
	overflow: hidden;
	border: 5px solid white;
	transition: border 0.3s ease-in, box-shadow 0.3s ease-in;
}

.profile-div:hover {
	border: 5px solid rgb(192, 191, 191);
	box-shadow: 1px 1px 8px 6px rgba(0, 0, 0, 0.2);
}

.profile-div img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	border-radius: 50%;
}

.btns-div {
	width: 80%;
	height: 100%;
	display: flex;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 0.5rem;
}

.btns-div button {
	width: 12%;
	outline: 0;
	grid-gap: 8px;
	align-items: center;
	background: 0 0;
	border: 1px solid #000;
	border-radius: 4px;
	cursor: pointer;
	display: inline-flex;
	flex-shrink: 0;
	font-size: 1vw;
	gap: 6px;
	justify-content: center;
	line-height: 1.5;
	overflow: hidden;
	padding: 6px 14px;
	text-decoration: none;
	text-overflow: ellipsis;
	transition: all 0.14s ease-out;
	white-space: nowrap;
	text-transform: uppercase;
}

.btns-div button:hover {
	box-shadow: 4px 4px 0 #000;
	transform: translate(-4px, -4px);
}

.btns-div button:focus-visible {
	outline-offset: 1px;
}

.top-img-btn-div-heading {
	width: 100%;
	height: 25%;
	font-size: 15px;
	font-weight: 100;
	color: #111827;
	padding: 10px 0;
	display: flex;
	justify-content: center;
	align-items: center;
	text-transform: uppercase;
}

.all-position-div {
	width: 28%;
	height: 100%;
	text-align: center;
	padding-top: 7px;
	overflow-x: auto;
	border-radius: 5px;
	border: 1px solid #d1d5db;
	background-color: #ffffff;
	background: rgba(255, 255, 255, 0.3);
	backdrop-filter: blur(15px);
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
}

.all-position-div h4 {
	text-transform: uppercase;
}

@media screen and (max-width: 900px) {
	main {
		height: auto;
		display: flex;
		flex-direction: column;
		gap: 0.8rem;
	}
	.heading-div {
		width: 100%;
		height: 50px;
		max-height: 70px;
		text-align: center;
	}
	.top-div {
		width: 100%;
		height: auto;
		max-height: 600px;
		display: flex;
		align-items: center;
		flex-direction: column;
		margin-bottom: 10px;
	}
	.top-img-btn-heading-div {
		width: 100%;
		height: auto;
		display: flex;
		flex-direction: column;
		justify-content: space-around;
		align-items: center;
	}
	.top-img-btn-div {
		width: 100%;
		height: auto;
		display: flex;
		flex-direction: column;
		justify-content: space-between;
		align-items: center;
	}
	.profile-div-main {
		width: 200px;
		height: 150px;
	}
	.profile-div {
		width: 100px;
		height: 100px;
		border-radius: 50px;
		overflow: hidden;
		margin: 10px 0;
		display: flex;
		justify-content: center;
		align-items: center;
	}
	.profile-div img {
		width: 100%;
		height: 100%;
		object-fit: cover;
		border-radius: 50px;
	}
	.btns-div {
		width: 100%;
		height: auto;
	}
	.btns-div button {
		width: 100px;
		padding: 7px 5;
		font-size: 10px;
		cursor: pointer;
		margin: 5px;
	}
	.all-position-div {
		width: 100%;
		height: 10%;
		min-height: 200px;
	}
	.top-img-btn-div-heading {
		width: 100%;
		height: 20%;
		display: flex;
		font-size: 12px;
		justify-content: center;
		align-items: center;
	}
}

@media ( max-width : 750px) {
	.btns-div button {
		width: 100px;
		padding: 7px 5;
		font-size: 8px;
		cursor: pointer;
		margin: 5px;
	}
}

/*top-div style ends.................................................................*/

/*mid-div style start.................................................................*/
.mid-div {
	width: 100%;
	height: 300px;
	max-height: 350px;
	display: flex;
	justify-content: space-around;
	align-items: center;
	margin-bottom: 15px;
}

.table-container {
	width: 70%;
	height: 100%;
	overflow-x: auto;
	border-radius: 5px;
	border: 1px solid #d1d5db;
	background-color: #ffffff;
	background: rgba(255, 255, 255, 0.3);
	backdrop-filter: blur(15px);
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
	position: relative;
}

.responsive-table {
	width: 100%;
	border-collapse: collapse;
}

.responsive-table thead {
	background-color: #f3f4f6;
	color: #111827;
	text-transform: uppercase;
	font-weight: 600;
}

.responsive-table th, .responsive-table td {
	padding: 8px;
	text-align: left;
	border: 1px solid #e5e7eb;
	color: #374151;
}

.responsive-table tr:nth-child(even) {
	background-color: #f9fafb;
}

.responsive-table tr:hover {
	background-color: #f1f5f9;
	transition: background-color 0.3s ease;
}

.table-container::-webkit-scrollbar {
	width: 5px;
	height: 5px;
}

.table-container::-webkit-scrollbar-track {
	background: #f1f5f9;
	border-radius: 8px;
}

.table-container::-webkit-scrollbar-thumb {
	background: #9ca3af;
	border-radius: 8px;
}

.table-container::-webkit-scrollbar-thumb:hover {
	background: #6b7280;
}

.mid-labels-div {
	width: 28%;
	height: 100%;
	display: flex;
	flex-direction: column;
	gap: 2.7rem;
	border: 1px solid #d1d5db;
	border-radius: 5px;
	overflow-x: auto;
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
	padding: 1rem 0;
	transition: transform 0.3s ease, box-shadow 0.3s ease;
	background: rgba(255, 255, 255, 0.3);
	backdrop-filter: blur(15px);
}

.mid-labels-div::-webkit-scrollbar {
	width: 5px;
	height: 5px;
}

.mid-labels-div::-webkit-scrollbar-track {
	background: #f1f5f9;
	border-radius: 8px;
}

.mid-labels-div::-webkit-scrollbar-thumb {
	background: #9ca3af;
	border-radius: 8px;
}

.mid-labels-div::-webkit-scrollbar-thumb:hover {
	background: #6b7280;
}

.mid-labels-div label {
	padding: 12px 0;
	text-align: left;
	background-color: #f9f9f9a0;
	border-left: none;
	border-right: none;
	padding-left: 7px;
	text-transform: uppercase;
}

@media screen and (max-width: 900px) {
	.mid-div {
		width: 100%;
		height: 600px;
		max-height: 650px;
		display: flex;
		gap: 1rem;
		flex-direction: column;
	}
	.table-container {
		width: 100%;
		height: 49%;
		overflow-x: auto;
	}
	.mid-labels-div {
		width: 100%;
		height: 49%;
		margin-top: 10px;
		display: flex;
		flex-direction: column;
		gap: 2.7rem;
		overflow-x: auto;
	}
}

@media screen and (max-width: 600px) {
	.responsive-table, .responsive-table thead, .responsive-table tbody,
		.responsive-table th, .responsive-table td, .responsive-table tr {
		display: block;
	}
	.responsive-table thead tr {
		display: none;
	}
	.responsive-table tr {
		margin-bottom: 10px;
	}
	.responsive-table td {
		text-align: right;
		padding-left: 50%;
		position: relative;
	}
	.responsive-table td:before {
		content: attr(data-label);
		position: absolute;
		left: 0;
		width: 50%;
		padding-left: 10px;
		font-weight: bold;
		text-align: left;
	}
}

/*mid-div style end.................................................................*/

/*bottom-div style start.................................................................*/
.bottom-div {
	width: 100%;
	height: 600px;
	max-height: 650px;
	display: flex;
	justify-content: space-around;
}

.bottom-left {
	width: 70%;
	height: 100%;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
}

.bottom-left-tables-div {
	width: 100%;
	height: 49%;
	display: flex;
	justify-content: space-between;
}

.bottom-left-table-1-div {
	width: 19.5%;
	height: 100%;
	overflow-x: auto;
	border-radius: 5px;
	border: 1px solid #d1d5db;
	background: rgba(255, 255, 255, 0.3);
	backdrop-filter: blur(15px);
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
}

.bottom-left-table-1 {
	width: 100%;
	height: 100%;
	border-collapse: collapse;
}

.bottom-left-table-1 th {
	background-color: #f3f4f6;
	color: #111827;
	text-transform: uppercase;
	font-weight: 600;
}

.bottom-left-table-1 th, .bottom-left-table-1 td {
	padding: 2px;
	text-align: left;
	border: 1px solid #e5e7eb;
	color: #374151;
}

.bottom-left-table-1 tr:nth-child(even) {
	background-color: #f9fafb;
}

.bottom-left-table-1 tr:hover {
	background-color: #f1f5f9;
	transition: background-color 0.3s ease;
}

.bottom-left-table-1-div::-webkit-scrollbar {
	/* display: none; */
	width: 5px;
	height: 5px;
}

.bottom-left-table-1-div::-webkit-scrollbar-track {
	background: #f1f5f9;
	border-radius: 8px;
}

.bottom-left-table-1-div::-webkit-scrollbar-thumb {
	background: #9ca3af;
	border-radius: 8px;
}

.bottom-left-table-1-div::-webkit-scrollbar-thumb:hover {
	background: #6b7280;
}

.bottom-left-table-2-div {
	width: 79%;
	height: 100%;
	overflow-x: auto;
	border-radius: 5px;
	border: 1px solid #d1d5db;
	background-color: #ffffff;
	background: rgba(255, 255, 255, 0.3);
	backdrop-filter: blur(15px);
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
}

.bottom-left-table-2 {
	width: 100%;
	/* height: 100%; */
	border-collapse: collapse;
}

.bottom-left-table-2 thead {
	background-color: #f3f4f6;
	color: #111827;
	text-transform: uppercase;
	font-weight: 600;
}

.bottom-left-table-2 th, .bottom-left-table-2 td {
	padding: 10px;
	text-align: center;
	color: #374151;
}

.bottom-left-table-2 button {
	width: 100%;
	cursor: pointer;
	background-color: #9ca3af;
	border: none;
}

.bottom-left-table-2 tr:nth-child(even) {
	background-color: #f9fafb;
}

.bottom-left-table-2 tr:hover {
	background-color: #f1f5f9;
	transition: background-color 0.3s ease;
}

.bottom-left-table-2-div::-webkit-scrollbar {
	width: 5px;
	height: 5px;
}

.bottom-left-table-2-div::-webkit-scrollbar-track {
	background: #f1f5f9;
	border-radius: 8px;
}

.bottom-left-table-2-div::-webkit-scrollbar-thumb {
	background: #9ca3af;
	border-radius: 8px;
}

.bottom-left-table-2-div::-webkit-scrollbar-thumb:hover {
	background: #6b7280;
}

.bottom-left-table-3-div {
	width: 100%;
	height: 49%;
	overflow-x: auto;
	border-radius: 5px;
	border: 1px solid #d1d5db;
	background-color: #ffffff;
	background: rgba(255, 255, 255, 0.3);
	backdrop-filter: blur(15px);
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
}

.bottom-left-table-3 {
	width: 100%;
	border-collapse: collapse;
}

.bottom-left-table-3 thead {
	background-color: #f3f4f6;
	color: #111827;
	text-transform: uppercase;
	font-weight: 600;
}

.bottom-left-table-3 th, .bottom-left-table-3 td {
	padding: 5px;
	text-align: center;
	color: #374151;
}

.bottom-left-table-3 tr:nth-child(even) {
	background-color: #f9fafb;
}

.bottom-left-table-3 tr:hover {
	background-color: #f1f5f9;
	transition: background-color 0.3s ease;
}

.bottom-left-table-3-div::-webkit-scrollbar {
	width: 5px;
	height: 5px;
}

.bottom-left-table-3-div::-webkit-scrollbar-track {
	background: #f1f5f9;
	border-radius: 8px;
}

.bottom-left-table-3-div::-webkit-scrollbar-thumb {
	background: #9ca3af;
	border-radius: 8px;
}

.bottom-left-table-3-div::-webkit-scrollbar-thumb:hover {
	background: #6b7280;
}

.bottom-right {
	width: 28%;
	height: 100%;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
	align-items: center;
}

.table-container-bottom-right {
	width: 100%;
	height: 49%;
	overflow-x: auto;
	border: 1px solid #d1d5db;
	border-radius: 5px;
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
	transition: transform 0.3s ease, box-shadow 0.3s ease;
	background: rgba(255, 255, 255, 0.3);
	backdrop-filter: blur(15px);
	position: relative;
}

.table-container-bottom-right::-webkit-scrollbar {
	/* display: none; */
	width: 5px;
	height: 5px;
}

.table-container-bottom-right::-webkit-scrollbar-track {
	background: #f1f1f1;
	border-radius: 8px;
}

.table-container-bottom-right::-webkit-scrollbar-thumb {
	background: #9ca3af;
	border-radius: 8px;
}

.table-container-bottom-right::-webkit-scrollbar-thumb:hover {
	background: #6b7280;
}

.responsive-table-bottom-right {
	width: 100%;
	border-collapse: collapse;
}

.responsive-table-bottom-right thead {
	background-color: #f3f4f6;
	color: #111827;
	text-transform: uppercase;
	font-weight: 600;
}

.responsive-table-bottom-right th, .responsive-table-bottom-right td {
	padding: 5px;
	text-align: left;
	border: 1px solid #e5e7eb;
	color: #374151;
}

.responsive-table-bottom-right tr:nth-child(even) {
	background-color: #f9fafb;
}

.responsive-table-bottom-right tr:hover {
	background-color: #f1f5f9;
	transition: background-color 0.3s ease;
}

.bottom-right-table-2-div {
	width: 100%;
	height: 49%;
	overflow-x: auto;
	background-color: #ffffff;
	border: 1px solid #d1d5db;
	border-radius: 5px;
	transition: transform 0.3s ease, box-shadow 0.3s ease;
	background: rgba(255, 255, 255, 0.3);
	backdrop-filter: blur(8px);
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
}

.bottom-right-table-2-head-div {
	width: 100%;
	height: 40px;
	/* background-color: white; */
	display: flex;
	justify-content: center;
	align-items: center;
}

.bottom-right-table-2-head-div h4 {
	font-size: 14px;
	letter-spacing: 1px;
	color: #323232;
	/* font-family: sans-serif; */
	text-transform: uppercase;
	margin-left: 10px;
	margin-top: 20px;
}

.bottom-right-table-2-div::-webkit-scrollbar {
	width: 5px;
	height: 5px;
}

.bottom-right-table-2-div::-webkit-scrollbar-track {
	background: #f1f5f9;
	border-radius: 8px;
}

.bottom-right-table-2-div::-webkit-scrollbar-thumb {
	background: #9ca3af;
	border-radius: 8px;
}

.bottom-right-table-2-div::-webkit-scrollbar-thumb:hover {
	background: #6b7280;
}

@media ( max-width : 900px) {
	.bottom-div {
		width: 100%;
		height: auto;
		display: flex;
		flex-direction: column;
	}
	.bottom-left {
		width: 100%;
		height: 800px;
		max-height: 850px;
		display: flex;
		flex-direction: column;
		margin-bottom: 15px;
	}
	.bottom-left-tables-div {
		width: 100%;
		height: 400px;
		max-height: 450px;
		display: flex;
		flex-direction: column;
		margin-bottom: 10px;
	}
	.bottom-left-table-1-div {
		width: 100%;
		height: 150px;
		max-height: 170px;
		margin-bottom: 10px;
	}
	.bottom-left-table-2-div {
		width: 100%;
		height: 250px;
		max-height: 270px;
	}
	.bottom-left-table-3-div {
		width: 100%;
		height: 380px;
		max-height: 410px;
		margin-bottom: 10px;
	}
	.bottom-right {
		width: 100% !important;
		height: 800px !important;
		display: flex;
		flex-direction: column;
	}
	.table-container-bottom-right {
		width: 100%;
		height: 390px !important;
		max-height: 410px !important;
		margin-bottom: 15px;
		overflow-x: auto;
	}
	.responsive-table-bottom-right {
		width: 100%;
		border-collapse: collapse;
	}
	.bottom-right-table-2-div {
		width: 100%;
		height: 390px !important;
	}
}

@media screen and (max-width: 600px) {
	.bottom-left-table-3, .bottom-left-table-3 thead, .bottom-left-table-3 tbody,
		.bottom-left-table-3 th, .bottom-left-table-3 td, .bottom-left-table-3 tr
		{
		display: block;
	}
	.bottom-left-table-3 thead {
		display: none;
	}
	.bottom-left-table-3 tr {
		margin-bottom: 10px;
	}
	.bottom-left-table-3 td {
		text-align: right;
		padding-left: 50%;
		position: relative;
	}
	.bottom-left-table-3 td:before {
		content: attr(data-label);
		position: absolute;
		left: 0;
		width: 50%;
		padding-left: 10px;
		font-weight: bold;
		text-align: left;
	}
}

@media screen and (max-width: 600px) {
	.responsive-table-bottom-right, .responsive-table-bottom-right thead,
		.responsive-table-bottom-right tbody, .responsive-table-bottom-right th,
		.responsive-table-bottom-right td, .responsive-table-bottom-right tr {
		display: block;
	}
	.responsive-table-bottom-right thead tr {
		display: none;
	}
	.responsive-table-bottom-right tr {
		margin-bottom: 10px;
	}
	.responsive-table-bottom-right td {
		text-align: right;
		padding-left: 50%;
		position: relative;
	}
	.responsive-table-bottom-right td:before {
		content: attr(data-label);
		position: absolute;
		left: 0;
		width: 50%;
		padding-left: 10px;
		font-weight: bold;
		text-align: left;
	}
}
.hidden {
    display: none !important;
}

.visible {
    display: block !important;
    animation: fadeIn 0.3s ease-in;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(8px); }
    to { opacity: 1; transform: translateY(0); }
}
/* ===== All Broker Section ===== */
.all-broker-container {
    width: 100%;
    max-width: 1200px;
    margin: 20px auto;
    padding: 20px;
}

.all-broker-wrapper {
    display: flex;
    flex-direction: column;
    gap: 24px;
}

/* Titles */
.section-title {
    font-size: 22px;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 1px;
    color: #1f2937;
}

/* Card layout */
.card {
    background: rgba(255, 255, 255, 0.75);
    backdrop-filter: blur(14px);
    border-radius: 12px;
    padding: 20px;
    box-shadow: 0 6px 18px rgba(0, 0, 0, 0.12);
}

.card-title {
    font-size: 16px;
    font-weight: 600;
    margin-bottom: 12px;
    color: #111827;
    text-transform: uppercase;
}

/* Tables */
.table-responsive {
    width: 100%;
    overflow-x: auto;
}

.broker-table {
    width: 100%;
    border-collapse: collapse;
    min-width: 700px;
}

.broker-table thead {
    background-color: #f3f4f6;
}

.broker-table th,
.broker-table td {
    padding: 12px;
    border-bottom: 1px solid #e5e7eb;
    text-align: center;
    font-size: 14px;
    color: #374151;
}

.broker-table th {
    font-weight: 600;
    text-transform: uppercase;
}

.broker-table tbody tr:hover {
    background-color: #f9fafb;
}

/* Empty text */
.empty-text {
    text-align: center;
    padding: 20px;
    color: #6b7280;
    font-style: italic;
}

/* Responsive */
@media (max-width: 768px) {
    .section-title {
        font-size: 18px;
    }

    .card {
        padding: 15px;
    }

    .broker-table th,
    .broker-table td {
        font-size: 12px;
        padding: 8px;
    }
}
/* ===== Broker Section ===== */
.broker-section {
    max-width: 1200px;
    margin: 20px auto;
    padding: 20px;
}

/* Titles */
.broker-title {
    font-size: 26px;
    font-weight: 600;
    margin-bottom: 16px;
    text-transform: uppercase;
    color: #0f172a;
}

.broker-subtitle {
    font-size: 16px;
    font-weight: 600;
    margin-bottom: 12px;
    color: #111827;
    text-transform: uppercase;
}

/* Card */
.broker-card {
    background: rgba(255,255,255,0.7);
    backdrop-filter: blur(12px);
    border-radius: 14px;
    padding: 20px;
    margin-bottom: 24px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.12);
}

/* Tables */
.table-scroll {
    overflow-x: auto;
}

.broker-table {
    width: 100%;
    border-collapse: collapse;
    min-width: 700px;
}

.broker-table thead {
    background: #0f172a;
    color: #fff;
}

.broker-table th {
    padding: 12px;
    font-size: 13px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.broker-table td {
    padding: 12px;
    font-size: 14px;
    color: #1f2937;
    text-align: center;
}

/* Compact table (Funds) */
.broker-table.compact th,
.broker-table.compact td {
    padding: 10px;
    font-size: 14px;
}

/* Zebra rows */
.broker-table tbody tr:nth-child(even) {
    background-color: #f8fafc;
}

.broker-table tbody tr:hover {
    background-color: #e0f2fe;
    transition: 0.2s ease;
}

/* Alignments */
.text-left {
    text-align: left;
}

/* Profit / Loss */
.profit {
    color: #16a34a;
    font-weight: 600;
}

.loss {
    color: #dc2626;
    font-weight: 600;
}

/* Empty */
.broker-empty {
    padding: 20px;
    text-align: center;
    color: #6b7280;
    font-style: italic;
}

/* Mobile */
@media (max-width: 768px) {
    .broker-title {
        font-size: 20px;
    }

    .broker-card {
        padding: 14px;
    }

    .broker-table th,
    .broker-table td {
        font-size: 12px;
        padding: 8px;
    }
}

/*bottom-div style end.................................................................*/
</style>
<body>
	<main>
		<div class="heading-div">
			<div class="head-inner">
				<div class="head-main">
					<h2>SSAK ENTERPRISES PVT.LTD.(TRADING TERMINAL)
						GURGAON.HARYANA.</h2>
				</div>
			</div>
		</div>

		<div class="top-div">
			<div class="top-img-btn-heading-div">
				<div class="top-img-btn-div">
					<div class="profile-div-main">
						<div class="profile-div">
							<img
								src="https://img.freepik.com/free-photo/portrait-outdoors-business-man-smiles_23-2148763856.jpg?w=1060&t=st=1722237888~exp=1722238488~hmac=4930dfe76020bf8a9637e3df8b30cb796e2cfbf1691183dbb7ff7d22c7aaeb66" />
						</div>
					</div>

					<div class="btns-div">
                        <a href="/">
                            <button style="width: 100px" role="button">Home</button>
                        </a>
						<a target="_blank" href="https://mail.google.com/">
							<button style="width: 100px" role="button">Gmail</button>
						</a> <a target="_blank" href="https://drive.google.com/">
							<button style="width: 100px" role="button">Google Drive</button>
						</a> <a target="_blank" href="https://photos.google.com/">
							<button style="width: 100px" role="button">Google Photos</button>
						</a> <a target="_blank"
							href="https://accounts.google.com/v3/signin/identifier?continue=https%3A%2F%2Fdocs.google.com%2Fspreadsheets%2F&followup=https%3A%2F%2Fdocs.google.com%2Fspreadsheets%2F&ifkv=AdF4I753Ig4Jzu5iC0PMd4_J2SDIyBCHp0P7Qjfg-361Ww89Ow2WmvMCR7MOVVujIOShpukrxI16ng&ltmpl=sheets&osid=1&passive=1209600&service=wise&flowName=GlifWebSignIn&flowEntry=ServiceLogin&dsh=S-486379824%3A1722586335493350&ddm=0">
							<button style="width: 100px" role="button">G Sheet</button>
						</a> <a target="_blank"
							href="http://103.38.50.113:8080/SSAKEntreprises/roomlogin">
							<button style="width: 100px" role="button">Roomrent</button>
						</a> <a target="_blank"
							href="https://docs.google.com/spreadsheets/d/1AlgosheetID/edit">
							<button style="width: 100px" role="button">AlgoSheet</button>
						</a> <a target="_blank" href="https://www.ssaent.com">
							<button style="width: 100px" role="button">SSAent</button>
						</a> <a target="_blank" href="https://transition.example.com">
							<button style="width: 100px" role="button">transtition</button>
						</a> <a target="_blank" href="https://web.whatsapp.com">
							<button style="width: 100px" role="button">Whatsapp</button>
						</a> <a target="_blank" href="https://onedrive.live.com">
							<button style="width: 100px" role="button">one drive</button>
						</a> <a target="_blank"
							href="https://www.microsoft.com/en-us/microsoft-365/excel">
							<button style="width: 100px" role="button">excel</button>
						</a> <a target="_blank" href="https://expence.example.com">
							<button style="width: 100px" role="button">expence</button>
						</a><a href="#" id="allBrokerBtn">
                        <button style="width: 100px" role="button">All/Broker</button>
                    </a><a target="_blank" href="https://wallet.example.com">
							<button style="width: 100px" role="button">Wallet/Rs</button>
						</a> <a target="_blank" href="https://list.example.com">
							<button style="width: 100px" role="button">List</button>
						</a>
					</div>

				</div>

				<div class="top-img-btn-div-heading">
					<h4>Most Powerful Exchange Equity further stock trading for
						case (only 0.001%) 1000Rs per crore</h4>
				</div>
			</div>

			<div class="all-position-div">
				<h4>All Position</h4>
			</div>
		</div>

		<div class="mid-div">
			<div class="table-container">
				<table class="responsive-table" id="stock-table">
					<thead>
						<tr>
							<th>1-INDIA <i class="fa-solid fa-expand"
								style="color: #43aaf9; margin-top: 5px;"></i></th>
							<th>2-PAK</th>
							<th>3-CHINA</th>
							<th>4-JAPAN</th>
							<th>5-RUSSIA</th>
							<th>6-FISE</th>
							<th>7-OAK</th>
							<th>8-DOW</th>
						</tr>
					</thead>
					<tbody>
						<!-- Stock data will be inserted here -->
					</tbody>
				</table>
			</div>

			<div class="mid-labels-div">
				<label>Wallet Balance</label> <label for="">Gold Wallet</label> <label
					for="">Silver wallet</label> <label for="">SSAKquty wallet</label>
				<label for="">insurance</label> <label for="">property sale</label>
				<label for="">property rent</label> <label for="">ssak
					investment</label>
			</div>
		</div>

        <div id="allBrokerContainer" class="broker-section hidden">
            <h2 class="broker-title">All Broker</h2>

            <!-- Content loaded dynamically -->
            <div id="brokerContent">
                <p class="broker-empty">Click "All/Broker" to load data</p>
            </div>
        </div>
        <div class="bottom-div">
			<div class="bottom-left">
				<div class="bottom-left-tables-div">
					<div class="bottom-left-table-1-div">
						<table class="bottom-left-table-1">
							<thead>
								<tr>
									<th>SECTOR</th>
									<td></td>
								</tr>
								<tr>
									<th>VILLAGE</th>
									<td></td>
								</tr>
								<tr>
									<th>COLONY</th>
									<td></td>
								</tr>
								<tr>
									<th>PROPERTY ID</th>
									<td></td>
								</tr>
								<tr>
									<th>ADD LIST</th>
									<td>ADD</td>
								</tr>
							</thead>
						</table>
					</div>

					<div class="bottom-left-table-2-div">
						<table class="bottom-left-table-2">
							<thead>
								<tr>
									<th colspan="2">PROPERTY FOR SALE</th>
									<th>RENT</th>
									<th>MORTAGE</th>
								</tr>
							</thead>

							<tbody>
								<tr>
									<td colspan="2">YES/NO</td>
									<td>ENTER PIN</td>
									<td>PRESS BUTTON</td>
								</tr>
								<tr>
									<td colspan="2">YES/NO</td>
									<td>ENTER PIN</td>
									<td>PRESS BUTTON</td>
								</tr>
								<tr>
									<td colspan="2">YES/NO</td>
									<td>ENTER PIN</td>
									<td>PRESS BUTTON</td>
								</tr>
								<tr>
									<td colspan="2">YES/NO</td>
									<td>ENTER PIN</td>
									<td>PRESS BUTTON</td>
								</tr>
								<tr>
									<td colspan="2">YES/NO</td>
									<td>ENTER PIN</td>
									<td>PRESS BUTTON</td>
								</tr>
							</tbody>
						</table>
					</div>
				</div>

				<div class="bottom-left-table-3-div">
					<table class="bottom-left-table-3">
						<thead>
							<tr>
								<th>Heading 1 <i class="fa-solid fa-expand"
									style="color: #43aaf9"></i></th>
								<th>Heading 2</th>
								<th>Heading 3</th>
								<th>Heading 4</th>
							</tr>
						</thead>

						<tbody>
							<tr>
								<td data-label="Heading 1">Data 1</td>
								<td data-label="Heading 2">Data 2</td>
								<td data-label="Heading 3">Data 3</td>
								<td data-label="Heading 4">Data 4</td>
							</tr>
							<tr>
								<td data-label="Heading 1">Data 1</td>
								<td data-label="Heading 2">Data 2</td>
								<td data-label="Heading 3">Data 3</td>
								<td data-label="Heading 4">Data 4</td>
							</tr>
							<tr>
								<td data-label="Heading 1">Data 1</td>
								<td data-label="Heading 2">Data 2</td>
								<td data-label="Heading 3">Data 3</td>
								<td data-label="Heading 4">Data 4</td>
							</tr>
						</tbody>
					</table>
				</div>
			</div>

			<div class="bottom-right">
				<div class="table-container-bottom-right">
					<table class="responsive-table-bottom-right">
						<thead>
							<tr>
								<th>PRODUCTS <i class="fa-solid fa-expand tabel-country"
									style="color: #43aaf9; margin-top: 5px;"></i></th>
								<th>QTY</th>
								<th>BUY</th>
								<th>SELL</th>
							</tr>
						</thead>

						<tbody>
							<tr>
								<td data-label="Heading 1">GOLD (1 GRAM)</td>
								<td data-label="Heading 2">QTY</td>
								<td data-label="Heading 3">BUY</td>
								<td data-label="Heading 4">SELL</td>
							</tr>
							<tr>
								<td data-label="Heading 1">GOLD (1 GRAM)</td>
								<td data-label="Heading 2">QTY</td>
								<td data-label="Heading 3">BUY</td>
								<td data-label="Heading 4">SELL</td>
							</tr>
							<tr>
								<td data-label="Heading 1">GOLD (1 GRAM)</td>
								<td data-label="Heading 2">QTY</td>
								<td data-label="Heading 3">BUY</td>
								<td data-label="Heading 4">SELL</td>
							</tr>
						</tbody>
					</table>
				</div>

				<div class="bottom-right-table-2-div">
					<div class="bottom-right-table-2-head-div">
						<h4>Seller terms and condition and any dispute if any</h4>
					</div>
				</div>
			</div>
		</div>

		<div class="modal-main">
			<div class="cancel-div">
				<i class="fa fa-xmark"></i>
			</div>

			<div class="modal-content"></div>
		</div>
	</main>

	<script>
        document.addEventListener('DOMContentLoaded', () => {
            const expandIcons = document.querySelectorAll(".fa-expand");
            const modal = document.querySelector(".modal-main");
            const closeIcon = document.querySelector(".fa-xmark");

            expandIcons.forEach((expandIcon) => {
                expandIcon.addEventListener("click", (event) => {
                    const clickedIcon = event.target;
                    const table = clickedIcon.closest("table");

                    if (table) {
                        const clonedTable = table.cloneNode(true);
                        const clonedExpandIcons = clonedTable.querySelectorAll(".fa-expand");
                        clonedExpandIcons.forEach((icon) => (icon.style.display = "none"));

                        const modalContent = document.querySelector(".modal-content");
                        modalContent.innerHTML = "";
                        modalContent.appendChild(clonedTable);

                        modal.classList.add("show");
                        expandIcons.forEach((icon) => (icon.style.display = "none"));
                    }
                });
            });

            closeIcon.addEventListener("click", () => {
                modal.classList.remove("show");

                const modalContent = document.querySelector(".modal-content");
                modalContent.innerHTML = "";

                expandIcons.forEach((icon) => (icon.style.display = "inline-block"));
            });

            async function fetchStockData() {
                const apiKey = 'FK8QRGCD92FAID7D';
                const apiUrl = `https://www.alphavantage.co/query?function=TIME_SERIES_DAILY&symbol=RELIANCE.BSE&outputsize=full&apikey=${apiKey}`;
                try {
                    const response = await fetch(apiUrl);
                    const data = await response.json();
                    const timeSeries = data['Time Series (Daily)'];
                    const tbody = document.querySelector('#stock-table tbody');
                    tbody.innerHTML = ''; // Clear existing rows

                    if (timeSeries) {
                        for (let date in timeSeries) {
                            const row = document.createElement('tr');
                            row.innerHTML = `
                                <td data-label="1-INDIA">${date}</td>
                                <td data-label="2-PAK">${timeSeries[date]['1. open']}</td>
                                <td data-label="3-CHINA">${timeSeries[date]['2. high']}</td>
                                <td data-label="4-JAPAN">${timeSeries[date]['3. low']}</td>
                                <td data-label="5-RUSSIA">${timeSeries[date]['4. close']}</td>
                                <td data-label="6-FISE">${timeSeries[date]['5. volume']}</td>
                            `;
                            tbody.appendChild(row);
                        }
                    } else {
                        console.error('Time Series data not found in API response.');
                    }
                } catch (error) {
                    console.error('Error fetching stock data:', error);
                }
            }

            // Fetch stock data on page load
            fetchStockData();
        });
    </script>

    <script>
        document.getElementById("allBrokerBtn").addEventListener("click", function (e) {
            e.preventDefault();

            document.querySelector(".mid-div")?.classList.add("hidden");
            document.querySelector(".mid-labels-div")?.classList.add("hidden");
            document.querySelector(".all-position-div")?.classList.add("hidden");
            document.querySelector(".bottom-div")?.classList.add("hidden");

            const container = document.getElementById("allBrokerContainer");
            const content = document.getElementById("brokerContent");

            container.classList.remove("hidden");
            container.classList.add("visible");

            if (!content.dataset.loaded) {
                content.innerHTML = "<p class='broker-empty'>Loading...</p>";

                fetch("${pageContext.request.contextPath}/api/broker/all")
                    .then(res => res.text())
                    .then(html => {
                        content.innerHTML = html;
                        content.dataset.loaded = "true";
                    })
                    .catch(() => {
                        content.innerHTML =
                            "<p class='broker-empty'>Failed to load broker data</p>";
                    });
            }
        });

    </script>
</body>

</html>