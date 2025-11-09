<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.MemberTable" %>
<%@ page import="com.example.model.MembershipCardTable" %>
<%
    MemberTable loggedInUser = (MemberTable) session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth?action=login");
        return;
    }

    MembershipCardTable membershipCard = (MembershipCardTable) request.getAttribute("membershipCard");
%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang Chủ - Khách Hàng</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
            background: #f8f9fa;
            color: #212529;
        }

        .navbar {
            background: #ffffff;
            border-bottom: 1px solid #e5e7eb;
            color: #1f2937;
            padding: 16px 32px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.05);
        }

        .navbar-brand {
            font-size: 20px;
            font-weight: 600;
            color: #2563eb;
        }

        .navbar-menu {
            display: flex;
            gap: 24px;
        }

        .navbar-menu a {
            color: #374151;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            transition: color 0.2s;
        }

        .navbar-menu a:hover {
            color: #2563eb;
        }

        .navbar-user {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .user-avatar {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: #eff6ff;
            color: #2563eb;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 14px;
        }

        .user-name {
            font-weight: 500;
            font-size: 14px;
            color: #374151;
        }

        .btn-logout {
            padding: 8px 16px;
            background: #ffffff;
            color: #374151;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.2s ease;
        }

        .btn-logout:hover {
            background: #fee2e2;
            border-color: #fecaca;
            color: #991b1b;
        }

        .container {
            max-width: 1200px;
            margin: 32px auto;
            padding: 0 24px;
        }

        .welcome-section {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 32px;
            margin-bottom: 24px;
        }

        .welcome-section h1 {
            color: #111827;
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .welcome-section p {
            color: #6b7280;
            font-size: 16px;
        }

        .membership-card-section {
            margin-bottom: 24px;
        }

        .membership-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 12px;
            padding: 32px;
            color: white;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
        }

        .card-type {
            font-size: 20px;
            font-weight: 600;
        }

        .card-status {
            padding: 4px 12px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 12px;
            font-size: 12px;
            font-weight: 600;
        }

        .card-number {
            font-size: 24px;
            font-weight: 600;
            letter-spacing: 2px;
            margin-bottom: 24px;
        }

        .card-info {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
        }

        .card-info-item {
            display: flex;
            flex-direction: column;
            gap: 4px;
        }

        .card-info-label {
            font-size: 12px;
            opacity: 0.8;
        }

        .card-info-value {
            font-size: 16px;
            font-weight: 600;
        }

        .no-card {
            background: #ffffff;
            border: 2px dashed #d1d5db;
            border-radius: 8px;
            padding: 48px;
            text-align: center;
        }

        .no-card h3 {
            color: #111827;
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .no-card p {
            color: #6b7280;
            font-size: 14px;
            margin-bottom: 24px;
        }

        .btn-register {
            padding: 12px 32px;
            background: #2563eb;
            color: white;
            border-radius: 6px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            display: inline-block;
            transition: all 0.2s ease;
        }

        .btn-register:hover {
            background: #1d4ed8;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .feature-card {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 24px;
            text-align: center;
            transition: all 0.2s ease;
            cursor: pointer;
        }

        .feature-card:hover {
            border-color: #2563eb;
            box-shadow: 0 4px 6px rgba(37, 99, 235, 0.1);
        }

        .feature-icon {
            font-size: 48px;
            margin-bottom: 16px;
        }

        .feature-card h3 {
            color: #111827;
            font-size: 16px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .feature-card p {
            color: #6b7280;
            font-size: 14px;
        }
    </style>
</head>

<body>
    <!-- Navigation Bar -->
    <div class="navbar">
        <div class="navbar-brand">🎬 Cinema Management</div>
        <div class="navbar-menu">
            <a href="<%= request.getContextPath() %>/customer/home">Trang Chủ</a>
            <a href="#">Đặt Vé</a>
            <a href="#">Lịch Chiếu</a>
            <a href="#">Khuyến Mãi</a>
        </div>
        <div class="navbar-user">
            <div class="user-info">
                <div class="user-avatar">
                    <%= loggedInUser.getName().substring(0, 1).toUpperCase() %>
                </div>
                <div class="user-name"><%= loggedInUser.getName() %></div>
            </div>
            <a href="<%= request.getContextPath() %>/auth?action=logout" class="btn-logout">Đăng xuất</a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="container">
        <!-- Welcome Section -->
        <div class="welcome-section">
            <h1>Xin chào, <%= loggedInUser.getName() %>! 👋</h1>
            <p>Chào mừng bạn đến với hệ thống rạp chiếu phim</p>
        </div>

        <!-- Membership Card Section -->
        <div class="membership-card-section">
            <% if (membershipCard != null) { %>
            <!-- Có thẻ thành viên -->
            <div class="membership-card">
                <div class="card-header">
                    <div class="card-type">🎫 <%= membershipCard.getCardType() %> Member</div>
                    <div class="card-status"><%= membershipCard.getStatus() %></div>
                </div>
                <div class="card-number"><%= membershipCard.getCardNumber() %></div>
                <div class="card-info">
                    <div class="card-info-item">
                        <div class="card-info-label">Ngày đăng ký</div>
                        <div class="card-info-value"><%= membershipCard.getRegisterDate() %></div>
                    </div>
                    <div class="card-info-item">
                        <div class="card-info-label">Ngày hết hạn</div>
                        <div class="card-info-value">
                            <%= membershipCard.getExpiryDate() != null ? 
                                    membershipCard.getExpiryDate().format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy")) : 
                                    "N/A" %>
                        </div>
                    </div>
                    <div class="card-info-item">
                        <div class="card-info-label">Điểm thưởng</div>
                        <div class="card-info-value"><%= String.format("%.0f", membershipCard.getRewardPoint()) %></div>
                    </div>
                </div>
            </div>
            <% } else { %>
            <!-- Chưa có thẻ thành viên -->
            <div class="no-card">
                <h3>Chưa có thẻ thành viên</h3>
                <p>Đăng ký thẻ thành viên để tích điểm và nhận ưu đãi đặc biệt</p>
                <a href="<%= request.getContextPath() %>/customer/membership-card/register" class="btn-register">
                    Đăng Ký Ngay
                </a>
            </div>
            <% } %>
        </div>

        <!-- Features Grid -->
        <div class="features-grid">
            <div class="feature-card">
                <div class="feature-icon">🎬</div>
                <h3>Đặt Vé Nhanh</h3>
                <p>Đặt vé xem phim online dễ dàng</p>
            </div>

            <div class="feature-card">
                <div class="feature-icon">📅</div>
                <h3>Lịch Sử Giao Dịch</h3>
                <p>Xem lại lịch sử mua vé của bạn</p>
            </div>

            <div class="feature-card">
                <div class="feature-icon">🎁</div>
                <h3>Ưu Đãi Đặc Biệt</h3>
                <p>Nhận các ưu đãi dành cho thành viên</p>
            </div>

            <div class="feature-card">
                <div class="feature-icon">👤</div>
                <h3>Thông Tin Cá Nhân</h3>
                <p>Quản lý thông tin tài khoản</p>
            </div>
        </div>
    </div>
</body>

</html>