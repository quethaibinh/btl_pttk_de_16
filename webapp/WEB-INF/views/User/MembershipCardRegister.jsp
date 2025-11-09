<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.MemberTable" %>
<%@ page import="com.example.model.MembershipCardTable" %>
<%
    MemberTable loggedInUser = (MemberTable) session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth?action=login");
        return;
    }

    String message = (String) request.getAttribute("message");
    String messageType = (String) request.getAttribute("messageType");
    MembershipCardTable newCard = (MembershipCardTable) request.getAttribute("newCard");
    String[] customerInfo = (String[]) request.getAttribute("customerInfo");
%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng Ký Thẻ Thành Viên</title>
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

        .btn-back {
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

        .btn-back:hover {
            background: #f9fafb;
            border-color: #9ca3af;
        }

        .container {
            max-width: 800px;
            margin: 32px auto;
            padding: 0 24px;
        }

        .page-header {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 24px;
            margin-bottom: 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .page-title h1 {
            color: #111827;
            font-size: 24px;
            font-weight: 600;
        }

        .alert {
            padding: 16px;
            border-radius: 6px;
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .alert-success {
            background: #d1fae5;
            border: 1px solid #a7f3d0;
            color: #065f46;
        }

        .alert-error {
            background: #fee2e2;
            border: 1px solid #fecaca;
            color: #991b1b;
        }

        .card {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 32px;
            margin-bottom: 24px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-weight: 500;
            color: #374151;
            margin-bottom: 8px;
            font-size: 14px;
        }

        .form-group input {
            width: 100%;
            padding: 10px 14px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 14px;
            transition: all 0.2s ease;
        }

        .form-group input:focus {
            outline: none;
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        .form-actions {
            display: flex;
            gap: 12px;
            justify-content: flex-end;
            margin-top: 24px;
        }

        .btn {
            padding: 10px 24px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.2s ease;
            border: none;
            text-decoration: none;
            display: inline-block;
        }

        .btn-primary {
            background: #2563eb;
            color: white;
        }

        .btn-primary:hover {
            background: #1d4ed8;
        }

        .btn-secondary {
            background: #ffffff;
            color: #374151;
            border: 1px solid #d1d5db;
        }

        .btn-secondary:hover {
            background: #f9fafb;
        }

        .success-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 12px;
            padding: 32px;
            color: white;
            margin-bottom: 24px;
        }

        .success-title {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 16px;
            text-align: center;
        }

        .success-card-number {
            font-size: 28px;
            font-weight: 600;
            letter-spacing: 2px;
            text-align: center;
            margin: 24px 0;
            padding: 20px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 8px;
        }

        .success-info {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 16px;
            margin-top: 24px;
        }

        .success-info-item {
            display: flex;
            flex-direction: column;
            gap: 4px;
        }

        .success-info-label {
            font-size: 13px;
            opacity: 0.8;
        }

        .success-info-value {
            font-size: 16px;
            font-weight: 600;
        }

        .info-section {
            background: #f9fafb;
            border: 1px solid #e5e7eb;
            border-radius: 6px;
            padding: 16px;
            margin-bottom: 24px;
        }

        .info-section h3 {
            color: #111827;
            font-size: 16px;
            font-weight: 600;
            margin-bottom: 12px;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px solid #e5e7eb;
        }

        .info-row:last-child {
            border-bottom: none;
        }

        .info-label {
            color: #6b7280;
            font-size: 14px;
        }

        .info-value {
            color: #111827;
            font-size: 14px;
            font-weight: 500;
        }
    </style>
</head>

<body>
    <!-- Navigation Bar -->
    <div class="navbar">
        <div class="navbar-brand">🎬 Cinema Management</div>
        <div class="navbar-user">
            <div class="user-info">
                <div class="user-avatar">
                    <%= loggedInUser.getName().substring(0, 1).toUpperCase() %>
                </div>
                <div class="user-name"><%= loggedInUser.getName() %></div>
            </div>
        </div>
    </div>

    <!-- Main Content -->
    <div class="container">
        <!-- Page Header -->
        <div class="page-header">
            <div class="page-title">
                <h1>Đăng Ký Thẻ Thành Viên</h1>
            </div>
            <a href="<%= request.getContextPath() %>/customer/home" class="btn-back">← Quay lại</a>
        </div>

        <!-- Alert Messages -->
        <% if (message != null) { %>
        <div class="alert alert-<%= messageType %>">
            <span><%= message %></span>
        </div>
        <% } %>

        <!-- Success Card Display -->
        <% if (newCard != null && customerInfo != null) { %>
        <div class="success-card">
            <div class="success-title">🎉 Chúc Mừng!</div>
            <p style="text-align: center; margin-bottom: 20px;">Bạn đã đăng ký thẻ thành viên thành công</p>

            <div class="success-card-number"><%= newCard.getCardNumber() %></div>

            <div class="success-info">
                <div class="success-info-item">
                    <div class="success-info-label">Loại thẻ</div>
                    <div class="success-info-value"><%= newCard.getCardType() %></div>
                </div>
                <div class="success-info-item">
                    <div class="success-info-label">Trạng thái</div>
                    <div class="success-info-value"><%= newCard.getStatus() %></div>
                </div>
                <div class="success-info-item">
                    <div class="success-info-label">Ngày đăng ký</div>
                    <div class="success-info-value"><%= newCard.getRegisterDate() %></div>
                </div>
                <div class="success-info-item">
                    <div class="success-info-label">Điểm thưởng</div>
                    <div class="success-info-value"><%= newCard.getRewardPoint() %></div>
                </div>
            </div>
        </div>

        <!-- Customer Information -->
        <div class="info-section">
            <h3>Thông Tin Khách Hàng</h3>
            <div class="info-row">
                <div class="info-label">Họ và tên</div>
                <div class="info-value"><%= customerInfo[0] %></div>
            </div>
            <div class="info-row">
                <div class="info-label">Số điện thoại</div>
                <div class="info-value"><%= customerInfo[1] %></div>
            </div>
            <div class="info-row">
                <div class="info-label">Email</div>
                <div class="info-value"><%= customerInfo[2] %></div>
            </div>
            <div class="info-row">
                <div class="info-label">Địa chỉ</div>
                <div class="info-value"><%= customerInfo[3] %></div>
            </div>
        </div>

        <div style="text-align: center;">
            <a href="<%= request.getContextPath() %>/customer/home" class="btn btn-primary">Về Trang Chủ</a>
        </div>

        <% } else { %>
        <!-- Registration Form -->
        <div class="card">
            <h2 style="color: #111827; font-size: 20px; font-weight: 600; margin-bottom: 24px;">Thông Tin Đăng Ký</h2>

            <form method="post" action="<%= request.getContextPath() %>/customer/membership-card/register">
                <div class="form-group">
                    <label for="name">Họ và tên <span style="color: red;">*</span></label>
                    <input type="text" id="name" name="name" required placeholder="Nhập họ và tên">
                </div>

                <div class="form-group">
                    <label for="phone">Số điện thoại <span style="color: red;">*</span></label>
                    <input type="tel" id="phone" name="phone" required placeholder="Nhập số điện thoại">
                </div>

                <div class="form-group">
                    <label for="email">Email <span style="color: red;">*</span></label>
                    <input type="email" id="email" name="email" required placeholder="Nhập email">
                </div>

                <div class="form-group">
                    <label for="address">Địa chỉ <span style="color: red;">*</span></label>
                    <input type="text" id="address" name="address" required placeholder="Nhập địa chỉ">
                </div>

                <div class="info-section">
                    <h3>📋 Chính Sách Đăng Ký</h3>
                    <p style="color: #6b7280; font-size: 14px; line-height: 1.6; margin-top: 8px;">
                        • Thẻ thành viên có hiệu lực 1 năm kể từ ngày đăng ký<br>
                        • Tích điểm thưởng (Reward Point) mỗi lần mua vé<br>
                        • Được hưởng các ưu đãi và khuyến mãi đặc biệt<br>
                        • Mặc định đăng ký thẻ Silver miễn phí
                    </p>
                </div>

                <div class="form-actions">
                    <a href="<%= request.getContextPath() %>/customer/home" class="btn btn-secondary">Hủy</a>
                    <button type="submit" class="btn btn-primary">Xác Nhận Đăng Ký</button>
                </div>
            </form>
        </div>
        <% } %>
    </div>
</body>

</html>