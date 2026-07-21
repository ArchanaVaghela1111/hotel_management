<%@ page import="java.sql.*" %>
<%
String selectedType = request.getParameter("type");
String selectedPrice = request.getParameter("price");

if(selectedType == null) selectedType = "";
if(selectedPrice == null) selectedPrice = "0";
%>
<!doctype html>
<html lang="en">

<head>
  <title>Tejasvi Hotel</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

  <link href="https://fonts.googleapis.com/css?family=Playfair+Display:400,700,900|Rubik:300,400,700" rel="stylesheet">

  <link rel="stylesheet" href="css/bootstrap.css">
  <link rel="stylesheet" href="css/animate.css">
  <link rel="stylesheet" href="css/owl.carousel.min.css">

  <link rel="stylesheet" href="fonts/ionicons/css/ionicons.min.css">
  <link rel="stylesheet" href="fonts/fontawesome/css/font-awesome.min.css">
  <link rel="stylesheet" href="css/magnific-popup.css">
  <link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.8.0/css/bootstrap-datepicker.min.css">

  <!-- Theme Style -->
  <link rel="stylesheet" href="css/style.css">
</head>

<body>
   <jsp:include page="forms/navbar.jsp"/>

  <!-- <header role="banner">

    <nav class="navbar navbar-expand-md navbar-dark bg-light" style="font-size:18px;">
      <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="index.jsp">
          <div class="logo-bg">
            <img src="images/logo.png" alt="Tejasvi Logo" class="navbar-logo">
          </div>
          <span class="navbar-brand">TEJASVI</span>
        </a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarsExample05"
          aria-controls="navbarsExample05" aria-expanded="false" aria-label="Toggle navigation">
          <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse navbar-light" id="navbarsExample05">
          <ul class="navbar-nav ml-auto pl-lg-5 pl-0">
            <li class="nav-item">
              <a class="nav-link" href="index.jsp">Home</a>
            </li>
            <li class="nav-item dropdown">
              <a class="nav-link dropdown-toggle" href="rooms.jsp" id="dropdown04" data-toggle="dropdown"
                aria-haspopup="true" aria-expanded="false">Rooms</a>
              <div class="dropdown-menu" aria-labelledby="dropdown04">
                <a class="dropdown-item" href="rooms.jsp">Room</a>
                <a class="dropdown-item" href="banquet.jsp">Banquet</a>
              </div>

            </li>
            <li class="nav-item">
              <a class="nav-link" href="service.jsp">Service</a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="about.jsp">About</a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="login.jsp">Login</a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="feedback.jsp">Feedback</a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="contact.jsp">Contact</a>
            </li>

            <li class="nav-item cta active">
              <a class="nav-link" href="book.jsp"><span>Book Now</span></a>
            </li>
          </ul>

        </div>
      </div>
    </nav>
  </header> -->
  <!-- END header -->

  <section class="site-hero site-hero-innerpage overlay" 
    style="background-image: url(images/bg7.jpg);background-repeat: no-repeat; background-size: cover;">
    <div class="container">
      <div class="row align-items-center site-hero-inner justify-content-center">
        <div class="col-md-12 text-center">

          <div class="mb-5 element-animate">
            <h1>Reservation</h1>
            <p>Discover our world's #1 Luxury Room For VIP.</p>
          </div>

        </div>
      </div>
    </div>
  </section>
  <!-- END section -->

  <section class="site-section">
    <div class="container">
      <div class="row">
        <div class="col-md-6">
          <h2 class="mb-5">Reservation Form</h2>
          <form action="forms/book_process.jsp" method="post" enctype="multipart/form-data">

            <div class="row">

              <div class="col-sm-6 form-group">
                <label for="name">Name </label>
                <div style="position: relative;">
                  <input type='text' class="form-control" name="name" id="name" required />
                </div>
              </div>

              <div class="col-sm-6 form-group">

                <label for="mobile">Mobile</label>
                <div style="position: relative;">
                  <input type='text' class="form-control" name="mobile" id="mobile" required />
                </div>
              </div>
            </div>

           <div class="row">
              <div class="col-md-6 mb-3">
                <label class="form-label">Check-In Date & Time</label>
                <input type="datetime-local" name="check_in" class="form-control" required>
              </div>
              
              <div class="col-md-6 mb-3">
                <label class="form-label">Check-Out Date & Time</label>
                <input type="datetime-local" name="check_out" class="form-control" required>
              </div>

            </div>

            <div class="row">
              <div class="col-md-12 form-group">
                <label for="room">Type of Room</label>
                <select name="room_type" id="room_type" class="form-control" required>

<option value="">--- Select Room Type ---</option>

<%
Class.forName("com.mysql.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/luxury","root","");

Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM rooms");

while(rs.next()){
%>

<option value="<%= rs.getString("room_type") %>" 
        data-price="<%= rs.getString("price") %>"

        <%= rs.getString("room_type").equals(selectedType) ? "selected" : "" %>>

    <%= rs.getString("room_type") %>

</option>

<%
}
con.close();
%>

</select>
              </div>
            </div>

            <div class="row">
              <div class="col-md-6 form-group">
                <label for="adults">Adults</label>
                <select name="adults" id="adults" class="form-control">
                  <option value="">--- Select ---</option>
                  <option value="1">1 </option>
                  <option value="2">2 </option>
                  <option value="3">3 </option>
                  <option value="4">4+</option>
                </select>
              </div>

              <div class="col-md-6 form-group">
                <label for="children">Children</label>
                <select name="children" id="children" class="form-control">
                  <option value="">--- Select ---</option>
                  <option value="0">0 </option>
                  <option value="1">1 </option>
                  <option value="2">2 </option>
                  <option value="3">3 </option>
                  <option value="4">4+</option>
                </select>
              </div>
            </div>

            <div class="row">
              <div class="col-md-12 form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" class="form-control ">
              </div>
            </div>

            <div class="row">
              <div class="col-md-12 form-group">
                <label>Payment Method</label>
                <select name="payment_method" id="payment_method" class="form-control" onchange="togglePaymentFields()"
                  required>
                  <option value="">--- Select Any One ---</option>
                  <option value="CASH">Pay at Counter</option>
                  <option value="CARD">Card</option>
                  <option value="UPI">UPI</option>
                </select>
              </div>
            </div>

            <!--Card Logic-->
            <div class="row" id="cardFields" style="display:none;">
              <div class="col-md-6 form-group">
                <label>Last 4 Digits of Card</label>
                <input type="text" name="card_last4" class="form-control" maxlength="4" pattern="[0-9]{4}"
                  placeholder="1234">
              </div>

              <div class="col-md-6 form-group">
                <label>Select Card</label>
                <select name="card_type" class="form-control">
                  <option value="">--- Select Card ---</option>
                  <option value="credit">Credit Card</option>
                  <option value="debit">Debit Card</option>
                </select>
              </div>
            </div>


            <!--UPI logic-->
            <div class="row" id="upiField" style="display:none; margin-top:15px;">
              <div class="col-md-12 form-group">
                <label>Scan QR & Pay</label><br>

                <img src="images/upi.jpeg" alt="UPI QR Code" style="width:180px; border:1px solid #ccc; padding:5px;">

                <br><br>

                <label>Upload Payment Screenshot</label>
                <input type="file" name="upi_screenshot" id="upi_screenshot" class="form-control" accept="image/*">
              </div>
            </div>

            <div class="row">
              <div class="col-md-6 form-group">
                <div class="total">
    Total Amount: Rs. 
    <span id="total"><%= selectedPrice %></span>

    <input type="hidden" name="total_amount" 
           id="totalAmount"
           value="<%= selectedPrice %>">
</div>
              </div>
            </div>

            <div class="row">
              <div class="col-md-6 form-group">
                <button type="submit" class="btn btn-primary">RESERVE NOW</button>
              </div>
            </div>
          </form>
        </div>
        <div class="col-md-1"></div>
        <div class="col-md-5">
          <h3 class="mb-5">Featured Room</h3>
          <div class="media d-block room mb-0">
            <figure>
              <img src="images/r4.jpg" alt="Generic placeholder image" class="img-fluid">
              <div class="overlap-text">
                <span>
                  Featured Room
                  <span class="ion-ios-star"></span>
                  <span class="ion-ios-star"></span>
                  <span class="ion-ios-star"></span>
                </span>
              </div>
            </figure>
            <div class="media-body">
              <h3 class="mt-0"><a href="#">Presidential Room</a></h3>
              <ul class="room-specs">
                <li><span class="ion-ios-people-outline"></span> 2 Guests</li>
                <li><span class="ion-ios-crop"></span> 22 ft <sup>2</sup></li>
              </ul>
              <p>Indulge in ultimate luxury with royal decor, premium facilities, and a truly exclusive experience. </p>
              <p><a href="#" class="btn btn-primary btn-sm">BOOK NOW FROM Rs.12999</a></p>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>
  <!-- END section -->

  <section class="section-cover" style="background-image: url(images/bg5.jpg);">
    <div class="container">
      <div class="row justify-content-center align-items-center intro">
        <div class="col-md-9 text-center element-animate">
          <h2>Relax and Enjoy your Holiday</h2>
          <p class="lead mb-5">Experience luxury and comfort in our beautifully designed rooms with
            world-class amenities.</p>
        </div>
      </div>
    </div>
  </section>
   <!-- END section -->

    <footer class="site-footer">
        <div class="container">
            <div class="row mb-5">
                <div class="col-md-4">
                    <h3>Phone Support</h3>
                    <p>24/7 Call us now.</p>
                    <p class="lead"><a href="tel://">+91 98099 99099</a></p>
                </div>
                <div class="col-md-4">
                    <h3>Connect With Us</h3>
                    <p>We are socialized. Follow us</p>
                    <p>
                        <a href="#" class="p-3"><span class="fa fa-instagram"></span></a>
                        <a href="#" class="pl-0 p-3"><span class="fa fa-facebook"></span></a>
                        <a href="#" class="p-3"><span class="fa fa-twitter"></span></a>
                        <a href="#" class="p-3"><span class="fa fa-vimeo"></span></a>
                        <a href="#" class="p-3"><span class="fa fa-youtube-play"></span></a>
                    </p>
                </div>
                <div class="col-md-4">
                    <h3>Thank You</h3>
                    <p>Thank you for visiting our hotel. We appreciate your interest!</p>
                </div>
            </div>
            <div class="row justify-content-center">
                <div class="col-md-7 text-center">
                    &copy; Tejasvi Business Plus
                    <script>document.write(new Date().getFullYear());</script> All rights reserved
                </div>
                <div class="col-md-7 text-center">
                        Developed By : Vaghela Archana 
                    </div>
            </div>
        </div>
    </footer>
   <!-- END footer -->

  <!-- loader -->
  <!-- <div id="loader" class="show fullscreen"><svg class="circular" width="48px" height="48px">
      <circle class="path-bg" cx="24" cy="24" r="22" fill="none" stroke-width="4" stroke="#eeeeee" />
      <circle class="path" cx="24" cy="24" r="22" fill="none" stroke-width="4" stroke-miterlimit="10"
        stroke="#f4b214" />
    </svg></div> -->

  <script src="js/jquery-3.2.1.min.js"></script>
  <script src="js/jquery-migrate-3.0.0.js"></script>
  <script src="js/popper.min.js"></script>
  <script src="js/bootstrap.min.js"></script>
  <script src="js/owl.carousel.min.js"></script>
  <script src="js/jquery.waypoints.min.js"></script>
  <script src="js/jquery.stellar.min.js"></script>

  <script src="js/jquery.magnific-popup.min.js"></script>
  <script src="js/magnific-popup-options.js"></script>
  <script
    src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.8.0/js/bootstrap-datepicker.min.js"></script>

  <script>

    $('#arrival_date, #departure_date').datepicker({});

  </script>
  <script>
function togglePaymentFields() {
  const method = document.getElementById("payment_method").value;

  const cardFields = document.getElementById("cardFields");
  const upiField = document.getElementById("upiField");
  const upiInput = document.getElementById("upi_screenshot");

  // Reset
  cardFields.style.display = "none";
  upiField.style.display = "none";
  upiInput.required = false;

  if (method === "CARD") {
    cardFields.style.display = "flex";
  }

  if (method === "UPI") {
    upiField.style.display = "block";
    upiInput.required = true;
  }
}
</script>
<script>

var roomDropdown = document.getElementById("room_type");

roomDropdown.addEventListener("change", function(){

    var selectedOption = this.options[this.selectedIndex];
    var price = selectedOption.getAttribute("data-price");

    if(price == null){
        price = 0;
    }

    document.getElementById("total").innerText = price;
    document.getElementById("totalAmount").value = price;

});

</script>

  <script src="js/main.js"></script>
</body>

</html>