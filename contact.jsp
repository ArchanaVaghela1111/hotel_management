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

    <!-- Theme Style -->
    <link rel="stylesheet" href="css/style.css">
  </head>
  <body>
     <jsp:include page="forms/navbar.jsp"/>

    <!-- <header role="banner">
     
      <nav class="navbar navbar-expand-md navbar-dark bg-light"style="font-size: 18px;">
        <div class="container">
          <a class="navbar-brand" href="index.jsp">LuxuryHotel</a>
          <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarsExample05" aria-controls="navbarsExample05" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
          </button>

          <div class="collapse navbar-collapse navbar-light" id="navbarsExample05">
            <ul class="navbar-nav ml-auto pl-lg-5 pl-0">
               <li class="nav-item">
                <a class="nav-link" href="index.jsp">Home</a>
              </li>
              <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="rooms.jsp" id="dropdown04" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Rooms</a>
                <div class="dropdown-menu" aria-labelledby="dropdown04">
                  <a class="dropdown-item" href="rooms.jsp">Rooms</a>
                  <a class="dropdown-item" href="banquet.jsp">Banquet Hall</a>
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
                <a class="nav-link" href="feedback.jsp">FeedBack</a>
              </li>

              <li class="nav-item">
                <a class="nav-link active" href="contact.jsp">Contact</a>
              </li>

               <li class="nav-item cta">
                <a class="nav-link" href="booking.jsp"><span>Book Now</span></a>
              </li>
            </ul>
            
          </div>
        </div>
      </nav>
    </header> -->
    <!-- END header -->

    <section class="site-hero site-hero-innerpage overlay"  style="background-image: url(images/bg7.jpg);background-repeat: no-repeat; background-size: cover;">
      <div class="container">
        <div class="row align-items-center site-hero-inner justify-content-center">
          <div class="col-md-12 text-center">

            <div class="mb-5 element-animate">
              <h1>Contact Us</h1>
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
            <h2 class="mb-5">Contact Form</h2>
          <form action="forms/contact_process.jsp" method="post">
                  <div class="row">
                    <div class="col-md-12 form-group">
                      <label for="name">Name</label>
                      <input type="text" id="name" name="name" class="form-control "required>
                    </div>
                  </div>
                  <div class="row">
                    <div class="col-md-12 form-group">
                      <label for="Phone">Phone</label>
                      <input type="text" id="mobile"name="mobile" class="form-control "required>
                    </div>
                  </div>
                  <div class="row">
                    <div class="col-md-12 form-group">
                      <label for="email">Email</label>
                      <input type="email" id="email"name="email" class="form-control "required>
                    </div>
                  </div>
                  <div class="row">
                    <div class="col-md-12 form-group">
                      <label for="message">Write Message</label>
                      <textarea name="message" id="message" name="message" class="form-control" cols="30" rows="8"required></textarea>
                    </div>
                  </div>
                  <div class="row">
                    <div class="col-md-6 form-group">
                      <input type="submit" value="Send Message" class="btn btn-primary">
                    </div>
                  </div>
                </form>
              </div>
              <div class="col-md-1"></div>
              <div class="col-md-5">
                <h3 class="mb-5">Experience Comfort & Elegance</h3>
                <p class="mb-5"><img src="images/img7.jpg" alt="" class="img-fluid"></p>
                <p>Experience a perfect blend of modern comfort and timeless elegance in every corner of our hotel. <p>
Our thoughtfully designed rooms offer a peaceful atmosphere, premium amenities, and a relaxing space 
that makes you feel at home.<p>Whether you are planning a short stay or a long visit, we ensure comfort, 
privacy, and personalized service that turns every stay into a memorable experience.</p>
</p>
             </div>
        </div>
      </div>
    </section>
    <!-- END section -->

<!-- END section -->

    <section class="section-cover" style="background-image: url(images/bg5.jpg);">
      <div class="container">
        <div class="row justify-content-center align-items-center intro">
          <div class="col-md-9 text-center element-animate">
            <h2>Relax and Enjoy your Holiday</h2>
            <p class="lead mb-5">Experience luxury and comfort in our beautifully designed rooms with
            world-class amenities.</div>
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
    <div id="loader" class="show fullscreen"><svg class="circular" width="48px" height="48px">
            <circle class="path-bg" cx="24" cy="24" r="22" fill="none" stroke-width="4" stroke="#eeeeee" />
            <circle class="path" cx="24" cy="24" r="22" fill="none" stroke-width="4" stroke-miterlimit="10"
                stroke="#f4b214" />
        </svg></div>

    <script src="js/jquery-3.2.1.min.js"></script>
    <script src="js/jquery-migrate-3.0.0.js"></script>
    <script src="js/popper.min.js"></script>
    <script src="js/bootstrap.min.js"></script>
    <script src="js/owl.carousel.min.js"></script>
    <script src="js/jquery.waypoints.min.js"></script>
    <script src="js/jquery.stellar.min.js"></script>

    <script src="js/jquery.magnific-popup.min.js"></script>
    <script src="js/magnific-popup-options.js"></script>

    <script src="js/main.js"></script>
</body>

</html>