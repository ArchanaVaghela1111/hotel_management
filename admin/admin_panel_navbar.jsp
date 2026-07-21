<%@ page session="true" %>
<%
String admin = (String) session.getAttribute("admin");
String ctx = request.getContextPath();
String currentPage = request.getRequestURI();
%>

<header class="bg-white shadow-lg sticky top-0 z-50">
    <nav class="container mx-auto px-6 py-4">
        <div class="flex justify-between items-center">

            <!-- Logo -->
            <div class="flex items-center cursor-pointer">
                <div class="w-12 h-12 rounded-full flex items-center justify-center mr-3">
                    <img src="<%=ctx%>/admin/images/A3.png">
                </div>
                <span class="navbar-brand">TEJASVI ADMIN</span>
            </div>

            <!-- Desktop Menu -->
            <div class="hidden md:flex space-x-8">

                <a href="<%=ctx%>/admin/index.jsp"
                   class="nav-link <%= currentPage.endsWith("index.jsp") ? "active" : "" %>">
                   Home
                </a>

                <a href="<%=ctx%>/admin/rooms_data.jsp"
                   class="nav-link <%= currentPage.endsWith("rooms_data.jsp") ? "active" : "" %>">
                   Rooms
                </a>

                <a href="<%=ctx%>/admin/banquet_data.jsp"
                   class="nav-link <%= currentPage.endsWith("banquet_data.jsp") ? "active" : "" %>">
                   Banquet
                </a>

                <a href="<%=ctx%>/admin/feedback_data.jsp"
                   class="nav-link <%= currentPage.endsWith("feedback_data.jsp") ? "active" : "" %>">
                   Feedback
                </a>

                <a href="<%=ctx%>/admin/register_data.jsp"
                   class="nav-link <%= currentPage.endsWith("register_data.jsp") ? "active" : "" %>">
                   Login & Register
                </a>

                <a href="<%=ctx%>/admin/contact_data.jsp"
                   class="nav-link <%= currentPage.endsWith("contact_data.jsp") ? "active" : "" %>">
                   Contact
                </a>

                <a href="<%=ctx%>/admin/booking_data.jsp"
                   class="nav-link <%= currentPage.endsWith("booking_data.jsp") ? "" : "" %>">
                   Bookings
                </a>

                <a href="<%=ctx%>/admin/banquet_booking_data.jsp"
                   class="nav-link <%= currentPage.endsWith("banquet_booking_data.jsp") ? "active" : "" %>">
                   Banquet Booking
                </a>
            </div>

            <!-- Login Logout Button -->
            <div class="flex items-center space-x-4">

                <% if(admin == null){ %>

                    <button class="gold-btn_toggle">
                        <a href="<%=ctx%>/admin/admin_login.jsp"
                           class="text-white text-decoration-none">
                           <i class="fas fa-sign-in-alt mr-2"></i>Login
                        </a>
                    </button>

                <% } else { %>

                    <button class="gold-btn_toggle">
                        <a href="<%=ctx%>/admin/logout.jsp"
                           class="text-white text-decoration-none">
                           <i class="fas fa-sign-out-alt mr-2"></i>Logout
                        </a>
                    </button>

                <% } %>

                <!-- Mobile Menu Button -->
                <button class="md:hidden" onclick="toggleMobileMenu()">
                    <i class="fas fa-bars text-2xl text-gray-700"></i>
                </button>

            </div>

        </div>
    </nav>
</header>