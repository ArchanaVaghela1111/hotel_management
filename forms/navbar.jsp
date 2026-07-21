<%@ page session="true" %>

<%
String currentPage = request.getRequestURI();
String user = (String) session.getAttribute("user");
String ctx = request.getContextPath();
%>

<header role="banner">

  <nav class="navbar navbar-expand-md navbar-dark bg-light" style="font-size:18px;">
    <div class="container-fluid">

      <a class="navbar-brand d-flex align-items-center" href="<%=ctx%>/index.jsp">
        <div class="logo-bg">
          <img src="<%=ctx%>/images/25.png" alt="Tejasvi Logo" class="navbar-logo">
        </div>
        <!-- <span class="navbar-brand">TEJASVI</span> -->
      </a>

      <button class="navbar-toggler" type="button" data-toggle="collapse"
        data-target="#navbarsExample05">
        <span class="navbar-toggler-icon"></span>
      </button>

      <div class="collapse navbar-collapse navbar-light" id="navbarsExample05">
        <ul class="navbar-nav ml-auto pl-lg-5 pl-0">

          <li class="nav-item">
            <a class="nav-link <%= currentPage.endsWith("index.jsp") ? "active" : "" %>"
               href="<%=ctx%>/index.jsp">Home</a>
          </li>

          <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle <%= currentPage.endsWith("rooms.jsp") || currentPage.endsWith("banquet.jsp") ? "active" : "" %>"
               href="#" id="dropdown04" data-toggle="dropdown">
               Rooms
            </a>
            <div class="dropdown-menu">
              <a class="dropdown-item" href="<%=ctx%>/rooms.jsp">Room</a>
              <a class="dropdown-item" href="<%=ctx%>/banquet.jsp">Banquet</a>
            </div>
          </li>

          <li class="nav-item">
            <a class="nav-link <%= currentPage.endsWith("service.jsp") ? "active" : "" %>"
               href="<%=ctx%>/service.jsp">Service</a>
          </li>

          <li class="nav-item">
            <a class="nav-link <%= currentPage.endsWith("about.jsp") ? "active" : "" %>"
               href="<%=ctx%>/about.jsp">About</a>
          </li>

          <li class="nav-item">
            <a class="nav-link <%= currentPage.endsWith("booking.jsp") ? "active" : "" %>"
               href="<%=ctx%>/booking.jsp">Booking</a>
          </li>

          <li class="nav-item">
            <a class="nav-link <%= currentPage.endsWith("feedback.jsp") ? "active" : "" %>"
               href="<%=ctx%>/feedback.jsp">Feedback</a>
          </li>

          <li class="nav-item">
            <a class="nav-link <%= currentPage.endsWith("contact.jsp") ? "active" : "" %>"
               href="<%=ctx%>/contact.jsp">Contact</a>
          </li>
        <!-- Login & logout section -->
          <% if(user == null){ %>

          <li class="nav-item d-flex align-items-center">
            <a class="btn nav-login-btn ms-2 px-4 py-2" href="<%=ctx%>/login.jsp">
              Login
            </a>
          </li>

          <% } else { %>

          <li class="nav-item d-flex align-items-center">
            <a class="btn nav-logout-btn ms-2 px-4 py-2" href="<%=ctx%>/forms/logout.jsp">
              Logout
            </a>
          </li>

        <% } %>
        <!-- Login & logout section  End -->

        </ul>
      </div>

    </div>
  </nav>
</header>