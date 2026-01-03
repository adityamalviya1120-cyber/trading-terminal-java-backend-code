
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link href="https://cdn.lineicons.com/4.0/lineicons.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
<link rel="stylesheet" href="css/admin.css">
</head>
<body>
	 <!-- Sidebar Start -->
   <aside id="sidebar">
            <div class="d-flex">
                <button class="toggle-btn" type="button">
                    <i class="lni lni-grid-alt"></i>
                </button>
                <div class="sidebar-logo">
                    <a href="adminDashboard">SSAK ENTERPRISES</a>
                </div>
            </div>
            <ul class="sidebar-nav">
                <!-- <li class="sidebar-item">
                    <a href="#" class="sidebar-link collapsed has-dropdown" data-bs-toggle="collapse"
                        data-bs-target="#auth" aria-expanded="false" aria-controls="auth">
                        <i class="lni lni-protection"></i>
                        <span>Auth</span>
                    </a>
                    <ul id="auth" class="sidebar-dropdown list-unstyled collapse" data-bs-parent="#sidebar">
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Login</a>
                        </li>
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Register</a>
                        </li>
                    </ul>
                </li> -->

                <!-- Tenant Management -->
                <li class="sidebar-item">
                    <a href="#" class="sidebar-link collapsed has-dropdown" data-bs-toggle="collapse"
                        data-bs-target="#tenant" aria-expanded="false" aria-controls="tenant">
                        <i class="lni lni-customer"></i>
                        <span>Tenant</span>
                    </a>
                    <ul id="tenant" class="sidebar-dropdown list-unstyled collapse" data-bs-parent="#sidebar">
                        <li class="sidebar-item">
                            <a href="tenant"  class="sidebar-link">Tenant Registration</a>
                        </li>
                        <li class="sidebar-item">
                            <a href="terminate" class="sidebar-link">Terminate Tenant Report</a>
                        </li>
                        <!-- <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Lease Management</a>
                        </li> -->
                    </ul>
                </li>

                <!-- Room Management -->
                <!-- <li class="sidebar-item">
                    <a href="#" class="sidebar-link collapsed has-dropdown" data-bs-toggle="collapse"
                        data-bs-target="#room" aria-expanded="false" aria-controls="room">
                        <i class="lni lni-apartment"></i>
                        <span>Room</span>
                    </a>
                    <ul id="room" class="sidebar-dropdown list-unstyled collapse" data-bs-parent="#sidebar">
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Manage Room</a>
                        </li>
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Room Assignment</a>
                        </li>
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Meter Reading</a>
                        </li>
                    </ul>
                </li> -->

                <!-- Payment Management -->
                <!-- <li class="sidebar-item">
                    <a href="#" class="sidebar-link collapsed has-dropdown" data-bs-toggle="collapse"
                        data-bs-target="#payment" aria-expanded="false" aria-controls="payment">
                        <i class="lni lni-coin"></i>
                        <span>Payment</span>
                    </a>
                    <ul id="payment" class="sidebar-dropdown list-unstyled collapse" data-bs-parent="#sidebar">
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Record Payments</a>
                        </li>
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Invoice Generation</a>
                        </li>
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Track Overdue Payments</a>
                        </li>
                    </ul>
                </li> -->


                <!-- Reporting and Analysis -->
                <li class="sidebar-item">
                    <a href="#" class="sidebar-link collapsed has-dropdown" data-bs-toggle="collapse"
                        data-bs-target="#report" aria-expanded="false" aria-controls="report">
                        <i class="lni lni-stats-up"></i>
                        <span>Reporting & Analysis</span>
                    </a>
                    <ul id="report" class="sidebar-dropdown list-unstyled collapse" data-bs-parent="#sidebar">
                        <li class="sidebar-item">
                            <a href="monthlycollection" class="sidebar-link">Monthly Collection</a>
                        </li>
                        <li class="sidebar-item">
                            <a href="monthlyandyearlyreport" class="sidebar-link">Monthly & Yearly Reports</a>
                        </li>
                        <li class="sidebar-item">
                            <a href="uploadbankdetail" class="sidebar-link">Upload Bank Detail</a>
                        </li>
                        <!-- <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Expense Tracking</a>
                        </li> -->
                    </ul>
                </li>


                <!-- Expense Management -->
                <!-- <li class="sidebar-item">
                    <a href="#" class="sidebar-link collapsed has-dropdown" data-bs-toggle="collapse"
                        data-bs-target="#expense" aria-expanded="false" aria-controls="expense">
                        <i class="lni lni-target-revenue"></i>
                        <span>Expense</span>
                    </a>
                    <ul id="expense" class="sidebar-dropdown list-unstyled collapse" data-bs-parent="#sidebar">
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Add Expenses</a>
                        </li>
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Expense Categorization</a>
                        </li>
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Monthly Expense Report</a>
                        </li>
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Total Rent & Expenses Overview</a>
                        </li>
                    </ul>
                </li> -->


                <!-- Utility Management -->
                <!-- <li class="sidebar-item">
                    <a href="#" class="sidebar-link collapsed has-dropdown" data-bs-toggle="collapse"
                        data-bs-target="#utility" aria-expanded="false" aria-controls="utility">
                        <i class="lni lni-consulting"></i>
                        <span>Utility</span>
                    </a>
                    <ul id="utility" class="sidebar-dropdown list-unstyled collapse" data-bs-parent="#sidebar">
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Electricity</a>
                        </li>
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Water</a>
                        </li>
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Cleaning Services</a>
                        </li>
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link">Miscellaneous Expenses</a>
                        </li>
                    </ul>
                </li> -->

                <!-- <li class="sidebar-item">
                    <a href="#" class="sidebar-link collapsed has-dropdown" data-bs-toggle="collapse"
                        data-bs-target="#multi" aria-expanded="false" aria-controls="multi">
                        <i class="lni lni-layout"></i>
                        <span>Multi Level</span>
                    </a>
                    <ul id="multi" class="sidebar-dropdown list-unstyled collapse" data-bs-parent="#sidebar">
                        <li class="sidebar-item">
                            <a href="#" class="sidebar-link collapsed" data-bs-toggle="collapse"
                                data-bs-target="#multi-two" aria-expanded="false" aria-controls="multi-two">
                                Two Links
                            </a>
                            <ul id="multi-two" class="sidebar-dropdown list-unstyled collapse">
                                <li class="sidebar-item">
                                    <a href="#" class="sidebar-link">Link 1</a>
                                </li>
                                <li class="sidebar-item">
                                    <a href="#" class="sidebar-link">Link 2</a>
                                </li>
                            </ul>
                        </li>
                    </ul>
                </li> -->
                <!-- <li class="sidebar-item">
                    <a href="#" class="sidebar-link">
                        <i class="lni lni-popup"></i>
                        <span>Notification</span>
                    </a>
                </li> -->
                <!-- <li class="sidebar-item">
                    <a href="#" class="sidebar-link">
                        <i class="lni lni-cog"></i>
                        <span>Setting</span>
                    </a>
                </li> -->
            </ul>
            <div class="sidebar-footer">
                <a href="#" class="sidebar-link">
                    <i class="lni lni-exit"></i>
                    <span>Logout</span>
                </a>

                <a href="#" class="sidebar-link">
                    <i class="lni lni-popup"></i>
                    <span>Notification</span>
                </a>
            </div>
        </aside>
    <!-- Sidebar End -->




</body>

</html>