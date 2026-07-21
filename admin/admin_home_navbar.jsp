<%@ page session="true" %>
<%
String currentPage = request.getRequestURI();
String admin = (String) session.getAttribute("admin");
String ctx = request.getContextPath();
%>

<header role="banner">

<nav class="navbar navbar-expand-md navbar-dark bg-light" style="font-size:18px;">
  <div class="container-fluid">
     
    

    <!-- Logo -->
    <a class="navbar-brand d-flex align-items-center" href="<%=ctx%>/admin/index.jsp">
      <div class="logo-bg">
        <img src="<%=ctx%>/images/25.png" class="navbar-logo">
      </div>
      
      <!-- <span class="navbar-brand">TEJASVI ADMIN</span> -->
    </a>

    <!-- Mobile Toggle -->
    <button class="navbar-toggler" type="button" data-toggle="collapse"
      data-target="#navbarsExample05">
      <span class="navbar-toggler-icon"></span>
    </button>

    <!-- Navbar Menu -->
    <div class="collapse navbar-collapse navbar-light" id="navbarsExample05">
      <ul class="navbar-nav ml-auto pl-lg-5 pl-0">

        <!-- Dashboard -->
        <li class="nav-item">
          <a class="nav-link <%= currentPage.endsWith("index.jsp") ? "active" : "" %>"
             href="<%=ctx%>/admin/index.jsp">Home</a>
        </li>

        <!-- Rooms Dropdown -->
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle"
             href="#" id="dropdown04" data-toggle="dropdown">
             Rooms
          </a>

          <div class="dropdown-menu">
            <a class="dropdown-item" href="<%=ctx%>/admin/rooms_data.jsp">Room</a>
            <a classa class="dropdown-item" href="<%=ctx%>/admin/banquet_data.jsp">Banquet</a>
          </div>
        </li>

        <!-- Login Data -->
        <li class="nav-item">
          <a class="nav-link <%= currentPage.endsWith("register_data.jsp") ? "active" : "" %>"
             href="<%=ctx%>/admin/register_data.jsp">Login & Register</a>
        </li>

        <!-- Feedback -->
        <li class="nav-item">
          <a class="nav-link <%= currentPage.endsWith("feedback_data.jsp") ? "active" : "" %>"
             href="<%=ctx%>/admin/feedback_data.jsp">Feedback</a>
        </li>

        
        <li class="nav-item">
          <a class="nav-link <%= currentPage.endsWith("booking_data.jsp") ? "active" : "" %>"
             href="<%=ctx%>/admin/booking_data.jsp">Bookings</a>
        </li>

        <!-- Contact -->
        <li class="nav-item">
          <a class="nav-link <%= currentPage.endsWith("contact_data.jsp") ? "active" : "" %>"
             href="<%=ctx%>/admin/contact_data.jsp">Contact</a>
        </li>

        <!-- Admin login & logout section  -->
         <% if(admin == null){ %>

        <li class="nav-item d-flex align-items-center">
          <a class="btn nav-login-btn ms-2 px-4 py-2" href="<%=ctx%>/admin/admin_login.jsp">
            Login
          </a>
        </li>

      <% } else { %>

      <li class="nav-item d-flex align-items-center">
        <a class="btn nav-logout-btn ms-2 px-4 py-2" href="<%=ctx%>/admin/logout.jsp">
          Logout
        </a>
      </li>

      <% } %>
      <!-- Admin login section end -->

      </ul>
    </div>

  </div>
</nav>
</header>