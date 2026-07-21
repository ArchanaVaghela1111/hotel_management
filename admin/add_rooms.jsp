<%@page import="java.io.*" %>
  <%@page import="java.sql.*" %>

    <html>

    <head>
      <title>Add Rooms</title>
      <link rel="stylesheet" href="css/main.css">
      <meta charset="utf-8">
      <meta name="viewport" content="width=device-width, initial-scale=1">
      <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
      <script src="https://cdn.tailwindcss.com"></script>
      <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
      <link rel="stylesheet" href="css/main.css">
      <style>
        body {
          font-family: 'Poppins', sans-serif;
          color: #4a3b2c;
          background: #f6f2ea;
          animation: fadeIn 1s ease-in-out;
        }

        @keyframes fadeIn {
          from {
            opacity: 0;
          }

          to {
            opacity: 1;
          }
        }

        /* Container */
        .container {
          max-width: 95%;
          margin: 40px auto;
          background: rgba(255, 255, 255, 0.97);
          padding: 40px;
          border-radius: 15px;
          box-shadow: 0 10px 35px rgba(0, 0, 0, 0.25);
          border-top: 5px solid #c8a165;
          transform: scale(0.95);
          animation: popIn 0.5s ease-in-out forwards;
        }

        @keyframes popIn {
          from {
            transform: scale(0.8);
            opacity: 0;
          }

          to {
            transform: scale(1);
            opacity: 1;
          }
        }

        /* Heading */
        h3 {
          text-align: center;
          margin-bottom: 25px;
          color: #8b6b34;
          font-weight: 800;
          text-transform: uppercase;
          letter-spacing: 3px;
          text-shadow: 1px 1px 4px rgba(0, 0, 0, 0.2);
        }

        /* Table */
        .table {
          width: 100%;
          border-radius: 12px;
          overflow: hidden;
          background: #faf7f1;
        }

        /* Table Header */
        .table th {
          background: linear-gradient(135deg, #c8a165, #a67c3d);
          color: white;
          text-align: center;
          font-size: 18px;
          padding: 15px;
          font-weight: bold;
          border-bottom: 3px solid #fff;
        }

        /* Table Data */
        .table td,
        .table th {
          text-align: center;
          padding: 14px;
          font-size: 16px;
          border: none;
        }

        /* Zebra Strip */
        .table-striped tbody tr:nth-of-type(odd) {
          background-color: rgba(200, 161, 101, 0.08);
        }

        /* Hover Effect */
        .table tbody tr:hover {
          background-color: rgba(200, 161, 101, 0.25);
          transition: 0.4s ease-in-out;
        }

        /*.btn-success {
    background: #c8a165;
    border: none;
}

.btn-success:hover {
    background: #a67c3d;
}

.btn-danger {
    background: #6b4c2b;
    border: none;
}

.btn-danger:hover {
    background: #4a3420;
}*/
        .gold-btn_toggle {
          background: linear-gradient(135deg, #c8a165, #a67c3d);
          color: white;
          padding: 8px 24px;
          border-radius: 8px;
          transition: 0.3s;
          border: none;
        }

        .gold-btn_toggle:hover {
          background: linear-gradient(135deg, #a67c3d, #8b6b34);
        }

        .nav-link {
          color: #4a3b2c;
          /* normal text */
          text-decoration: none;
          font-weight: 500;
          padding-bottom: 4px;
        }

        /* REMOVE hover effect completely */
        .nav-link:hover {
          color: #4a3b2c;
          text-decoration: none;
        }

        /* ===== ACTIVE PAGE ===== */
        .nav-link.active {
          color: #c8a165;
          /* GOLD color */
          font-weight: 600;
          border-bottom: 2px solid #c8a165;
        }

        .btn-insert {
          display: inline-block;
          background: linear-gradient(135deg, #c8a165, #a67c3d);
          color: white;
          padding: 10px 22px;
          border-radius: 8px;
          font-weight: 600;
          letter-spacing: 1px;
          text-decoration: none;
          transition: 0.3s ease-in-out;
          box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        }

        .btn-insert:hover {
          background: linear-gradient(135deg, #a67c3d, #8b6b34);
          color: white;
          text-decoration: none;
          transform: translateY(-2px);
          box-shadow: 0 6px 18px rgba(0, 0, 0, 0.3);
        }

        /* ===== Form Container ===== */
        .form-box {
          max-width: 550px;
          margin: 50px auto;
          background: rgba(255, 255, 255, 0.97);
          padding: 35px;
          border-radius: 15px;
          box-shadow: 0 10px 35px rgba(0, 0, 0, 0.25);
          border-top: 5px solid #c8a165;
          animation: popIn 0.5s ease-in-out;
        }

        /* ===== Form Animation ===== */
        @keyframes popIn {
          from {
            transform: scale(0.8);
            opacity: 0;
          }

          to {
            transform: scale(1);
            opacity: 1;
          }
        }

        /* ===== Form Heading ===== */
        .form-title {
          text-align: center;
          margin-bottom: 25px;
          color: #8b6b34;
          font-weight: 800;
          letter-spacing: 2px;
          text-transform: uppercase;
        }

        /* ===== Input Styling ===== */
        .luxury-input {
          border-radius: 8px;
          border: 1px solid #d4c3a3;
          padding: 10px;
          transition: 0.3s;
        }

        .luxury-input:focus {
          border-color: #c8a165;
          box-shadow: 0 0 8px rgba(200, 161, 101, 0.5);
        }

        /* ===== Submit Button ===== */
        .luxury-btn {
          width: 100%;
          background: linear-gradient(135deg, #c8a165, #a67c3d);
          color: white;
          padding: 10px;
          border-radius: 8px;
          border: none;
          font-weight: 600;
          letter-spacing: 1px;
          transition: 0.3s ease-in-out;
        }

        .luxury-btn:hover {
          background: linear-gradient(135deg, #a67c3d, #8b6b34);
          transform: translateY(-2px);
          box-shadow: 0 6px 18px rgba(0, 0, 0, 0.3);
        }
      </style>
    </head>
    <% 
      if(session.getAttribute("admin")==null) 
      { 
        response.sendRedirect("admin_login.jsp"); return; 
      } 
    %>

      <body>
        <!-- <header class="bg-white shadow-lg sticky top-0 z-50">
          <nav class="container mx-auto px-6 py-4">
            <div class="flex justify-between items-center">
              <div class="flex items-center cursor-pointer" onclick="showPage('home')">
                <div class="w-12 h-12 rounded-full flex items-center justify-center mr-3">
                  <img src="images/logo.png">
                </div>
                <span class="navbar-brand">TEJASVI</span>
              </div>

              <div class="hidden md:flex space-x-8" id="desktopNav">
                <a href="index.jsp" class="nav-link">Home</a>
                <a href="rooms_data.jsp" class="nav-link active">Rooms</a>
                <a href="banquet_data.jsp" class="nav-link">Banquete</a>
                <a href="feedback_data.jsp" class="nav-link">Feedback</a>
                <a href="contact.jsp" class="nav-link">Contact</a>
                <a href="booking.jsp" class="nav-link">Bookings</a>
              </div>

              <div class="flex items-center space-x-4">

                <button class="gold-btn_toggle">
                  <a href="login_view.jsp" class="text-white text-decoration-none">
                    <i class="fas fa-sign-in-alt mr-2"></i>Login
                  </a>
                </button>

              </div>
            </div>
          </nav>
        </header> -->

        <div class="form-box">

          <h3 class="form-title">Add Room</h3>

          <form action="add_rooms_process.jsp" method="post" enctype="multipart/form-data">

            <div class="mb-3">
              <label>Room Image</label>
              <input type="file" class="form-control luxury-input" name="image" accept="image/*" required>
            </div>

            <div class="mb-3">
              <label>Room Type</label>
              <input type="text" class="form-control luxury-input" name="room_type" required>
            </div>

            <div class="mb-3">
              <label>Description</label>
              <input type="text" class="form-control luxury-input" name="description" required>
            </div>

            <div class="mb-3">
              <label>Price</label>
              <input type="text" class="form-control luxury-input" name="price" required>
            </div>

            <div class="mb-3">
              <label>Guest</label>
              <input type="text" class="form-control luxury-input" name="guest" required>
            </div>

            <input type="submit" class="luxury-btn mt-3" value="Add Room">

          </form>

        </div>


        <!-- Bootstrap Scripts -->
        <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
        <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

        <script src="https://kit.fontawesome.com/a076d05399.js"></script>
        <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
        <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
      </body>

    </html>