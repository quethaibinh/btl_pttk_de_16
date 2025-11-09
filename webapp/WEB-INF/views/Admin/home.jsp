<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.MemberTable" %>
<%
    // Kiểm tra session
    MemberTable loggedInUser = (MemberTable) session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth?action=login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang Chủ - Hệ Thống Rạp Chiếu Phim</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f7fa;
        }

        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .navbar-brand {
            font-size: 24px;
            font-weight: bold;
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
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: white;
            color: #667eea;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 18px;
        }

        .user-details {
            text-align: right;
        }

        .user-name {
            font-weight: 600;
            font-size: 16px;
        }

        .user-role {
            font-size: 12px;
            opacity: 0.9;
            background: rgba(255, 255, 255, 0.2);
            padding: 2px 8px;
            border-radius: 10px;
            display: inline-block;
            margin-top: 2px;
        }

        .btn-logout {
            padding: 8px 20px;
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 2px solid white;
            border-radius: 20px;
            cursor: pointer;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .btn-logout:hover {
            background: white;
            color: #667eea;
        }

        .container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .welcome-card {
            background: white;
            border-radius: 15px;
            padding: 40px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
            text-align: center;
        }

        .welcome-card h1 {
            color: #333;
            font-size: 32px;
            margin-bottom: 15px;
        }

        .welcome-card p {
            color: #666;
            font-size: 16px;
            line-height: 1.6;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-top: 30px;
        }

        .info-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
        }

        .info-card h3 {
            color: #667eea;
            font-size: 18px;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #f0f0f0;
        }

        .info-row:last-child {
            border-bottom: none;
        }

        .info-label {
            color: #666;
            font-weight: 500;
        }

        .info-value {
            color: #333;
            font-weight: 600;
        }

        .feature-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .feature-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            cursor: pointer;
        }

        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
        }

        .feature-icon {
            font-size: 48px;
            margin-bottom: 15px;
        }

        .feature-title {
            color: #333;
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .feature-desc {
            color: #666;
            font-size: 14px;
            line-height: 1.5;
        }

        .section-title {
            color: #333;
            font-size: 24px;
            margin-bottom: 20px;
            font-weight: 600;
        }
    </style>
</head>

<body>
    <!-- Navigation Bar -->
    <div class="navbar">
        <div class="navbar-brand">Cinema Management</div>
        <div class="navbar-user">
            <div class="user-info">
                <div class="user-avatar">
                    <%= loggedInUser.getName().substring(0, 1).toUpperCase() %>
                </div>
                <div class="user-details">
                    <div class="user-name"><%= loggedInUser.getName() %></div>
                    <div class="user-role"><%= loggedInUser.getRole() %></div>
                </div>
            </div>
            <a href="<%= request.getContextPath() %>/auth?action=logout" class="btn-logout">Đăng Xuất</a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="container">
        <!-- Welcome Card -->
        <div class="welcome-card">
            <h1>Xin chào, <%= loggedInUser.getName() %>!</h1>
            <p>Chào mừng bạn đến với Hệ Thống Quản Lý Rạp Chiếu Phim</p>
        </div>

        <!-- User Information -->
        <h2 class="section-title">Thông Tin Cá Nhân</h2>
        <div class="info-grid">
            <div class="info-card">
                <h3>Thông tin tài khoản</h3>
                <div class="info-row">
                    <span class="info-label">Tên đăng nhập:</span>
                    <span class="info-value"><%= loggedInUser.getUsername() %></span>
                </div>
                <div class="info-row">
                    <span class="info-label">Họ và tên:</span>
                    <span class="info-value"><%= loggedInUser.getName() %></span>
                </div>
                <div class="info-row">
                    <span class="info-label">Vai trò:</span>
                    <span class="info-value"><%= loggedInUser.getRole() %></span>
                </div>
                <div class="info-row">
                    <span class="info-label">ID:</span>
                    <span class="info-value">#<%= loggedInUser.getId() %></span>
                </div>
            </div>

            <div class="info-card">
                <h3>Thông tin liên hệ</h3>
                <div class="info-row">
                    <span class="info-label">Email:</span>
                    <span
                        class="info-value"><%= loggedInUser.getEmail() != null ? loggedInUser.getEmail() : "Chưa cập nhật" %></span>
                </div>
                <div class="info-row">
                    <span class="info-label">Số điện thoại:</span>
                    <span
                        class="info-value"><%= loggedInUser.getPhone() != null ? loggedInUser.getPhone() : "Chưa cập nhật" %></span>
                </div>
                <div class="info-row">
                    <span class="info-label">Địa chỉ:</span>
                    <span
                        class="info-value"><%= loggedInUser.getAddress() != null ? loggedInUser.getAddress() : "Chưa cập nhật" %></span>
                </div>
                <div class="info-row">
                    <span class="info-label">Ngày sinh:</span>
                    <span
                        class="info-value"><%= loggedInUser.getBirth() != null ? loggedInUser.getBirth() : "Chưa cập nhật" %></span>
                </div>
            </div>
        </div>

        <!-- Features -->
        <h2 class="section-title" style="margin-top: 40px;">⚡ Chức Năng Chính</h2>
        <div class="feature-grid">
            <div class="feature-card">
                <div class="feature-icon">🎥</div>
                <div class="feature-title">Quản Lý Phim</div>
                <div class="feature-desc">Thêm, sửa, xóa thông tin phim đang chiếu</div>
            </div>

            <div class="feature-card">
                <div class="feature-icon">🎫</div>
                <div class="feature-title">Quản Lý Vé</div>
                <div class="feature-desc">Bán vé, hủy vé, tra cứu thông tin vé</div>
            </div>

            <div class="feature-card">
                <div class="feature-icon">📅</div>
                <div class="feature-title">Lịch Chiếu</div>
                <div class="feature-desc">Sắp xếp và quản lý lịch chiếu phim</div>
            </div>

            <div class="feature-card">
                <div class="feature-icon">👥</div>
                <div class="feature-title">Quản Lý Khách Hàng</div>
                <div class="feature-desc">Thông tin khách hàng và thẻ thành viên</div>
            </div>

            <div class="feature-card">
                <div class="feature-icon">🪑</div>
                <div class="feature-title">Quản Lý Phòng Chiếu</div>
                <div class="feature-desc">Thông tin phòng chiếu và ghế ngồi</div>
            </div>

            <div class="feature-card"
                onclick="window.location.href='<%= request.getContextPath() %>/admin/statistics'">
                <div class="feature-icon">📊</div>
                <div class="feature-title">Báo Cáo Thống Kê</div>
                <div class="feature-desc">Thống kê doanh thu và hiệu suất</div>
            </div>
        </div>
    </div>
</body>

</html>