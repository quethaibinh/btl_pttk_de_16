<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.MemberTable" %>
<%@ page import="com.example.dto.RevenueStatistics" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%
    // Kiểm tra session
    MemberTable loggedInUser = (MemberTable) session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth?action=login");
        return;
    }

    // Lấy dữ liệu từ servlet
    Integer currentYear = (Integer) request.getAttribute("currentYear");
    RevenueStatistics yearRevenue = (RevenueStatistics) request.getAttribute("yearRevenue");
    
    // Format tiền tệ
    NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(new Locale("vi", "VN"));
    String totalRevenueFormatted = yearRevenue != null ? currencyFormat.format(yearRevenue.getTotalRevenue()) : "0 ₫";
%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thống Kê Doanh Thu - Hệ Thống Rạp Chiếu Phim</title>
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
            cursor: pointer;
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

        .user-name {
            font-weight: 600;
            font-size: 16px;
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

        .btn-back {
            padding: 10px 24px;
            background: white;
            color: #667eea;
            border: none;
            border-radius: 20px;
            cursor: pointer;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-back:hover {
            background: #f0f0f0;
            transform: translateX(-3px);
        }

        .container {
            max-width: 1400px;
            margin: 30px auto;
            padding: 0 20px;
        }

        .page-header {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .page-title {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .page-title h1 {
            color: #333;
            font-size: 32px;
        }

        .year-badge {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 8px 20px;
            border-radius: 20px;
            font-size: 18px;
            font-weight: 600;
        }

        .revenue-summary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.3);
            margin-bottom: 30px;
            color: white;
            text-align: center;
        }

        .revenue-label {
            font-size: 18px;
            opacity: 0.9;
            margin-bottom: 15px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .revenue-amount {
            font-size: 56px;
            font-weight: bold;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.2);
        }

        .revenue-subtitle {
            font-size: 16px;
            opacity: 0.8;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(380px, 1fr));
            gap: 25px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            cursor: pointer;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
        }

        .stat-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
        }

        .stat-title {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 20px;
            font-weight: 600;
            color: #333;
        }

        .stat-icon {
            font-size: 36px;
        }

        .stat-badge {
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
        }

        .badge-movie {
            background: #e3f2fd;
            color: #1976d2;
        }

        .badge-customer {
            background: #f3e5f5;
            color: #7b1fa2;
        }

        .badge-schedule {
            background: #fff3e0;
            color: #f57c00;
        }

        .stat-description {
            color: #666;
            font-size: 15px;
            line-height: 1.6;
            margin-bottom: 20px;
        }

        .stat-action {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding-top: 20px;
            border-top: 2px solid #f0f0f0;
        }

        .view-detail-btn {
            padding: 10px 24px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 20px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .view-detail-btn:hover {
            transform: translateX(5px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }

        .stat-status {
            font-size: 14px;
            color: #999;
        }

        .info-box {
            background: #fff9e6;
            border-left: 4px solid #ffc107;
            padding: 20px;
            border-radius: 10px;
            margin-top: 20px;
        }

        .info-box p {
            color: #856404;
            font-size: 14px;
            line-height: 1.6;
        }

        .info-box strong {
            color: #533f03;
        }
    </style>
</head>

<body>
    <!-- Navigation Bar -->
    <div class="navbar">
        <div class="navbar-brand" onclick="window.location.href='<%= request.getContextPath() %>/home'">
            🎬 Cinema Management
        </div>
        <div class="navbar-user">
            <div class="user-info">
                <div class="user-avatar">
                    <%= loggedInUser.getName().substring(0, 1).toUpperCase() %>
                </div>
                <div class="user-name"><%= loggedInUser.getName() %></div>
            </div>
            <a href="<%= request.getContextPath() %>/auth?action=logout" class="btn-logout">Đăng Xuất</a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="container">
        <!-- Page Header -->
        <div class="page-header">
            <div class="page-title">
                <h1>📊 Thống Kê Doanh Thu</h1>
                <span class="year-badge">Năm <%= currentYear %></span>
            </div>
            <a href="<%= request.getContextPath() %>/home" class="btn-back">
                ← Quay lại
            </a>
        </div>

        <!-- Revenue Summary -->
        <div class="revenue-summary">
            <div class="revenue-label">Tổng Doanh Thu Năm <%= currentYear %></div>
            <div class="revenue-amount"><%= totalRevenueFormatted %></div>
            <div class="revenue-subtitle">Tính từ các hóa đơn đã thanh toán thành công</div>
        </div>

        <!-- Statistics Cards -->
        <div class="stats-grid">
            <!-- Thống kê theo phim -->
            <div class="stat-card"
                onclick="window.location.href='<%= request.getContextPath() %>/admin/movie-statistics'">
                <div class="stat-header">
                    <div class="stat-title">
                        <span class="stat-icon">🎬</span>
                        Thống Kê Theo Phim
                    </div>
                    <span class="stat-badge badge-movie">Phim</span>
                </div>
                <div class="stat-description">
                    Xem chi tiết doanh thu của từng bộ phim đang chiếu. Phân tích phim nào mang lại doanh thu cao nhất,
                    số lượng vé bán ra và tỷ lệ lấp đầy phòng chiếu.
                </div>
                <div class="stat-action">
                    <span class="stat-status">Sẵn sàng xem</span>
                    <button class="view-detail-btn" onclick="window.location.href='<%= request.getContextPath() %>/admin/movie-statistics'">Xem Chi Tiết →</button>
                </div>
            </div>

            <!-- Thống kê theo khách hàng -->
            <div class="stat-card"
                onclick="window.location.href='<%= request.getContextPath() %>/admin/revenue-statistics-customer'">
                <div class="stat-header">
                    <div class="stat-title">
                        <span class="stat-icon">👥</span>
                        Thống Kê Theo Khách Hàng
                    </div>
                    <span class="stat-badge badge-customer">Khách hàng</span>
                </div>
                <div class="stat-description">
                    Phân tích hành vi mua vé của khách hàng. Xác định khách hàng thân thiết, thống kê số lần mua vé và
                    tổng chi tiêu của từng khách hàng.
                </div>
                <div class="stat-action">
                    <span class="stat-status">Sẵn sàng xem</span>
                    <button class="view-detail-btn">Xem Chi Tiết →</button>
                </div>
            </div>

            <!-- Thống kê theo suất chiếu -->
            <div class="stat-card"
                onclick="window.location.href='<%= request.getContextPath() %>/admin/revenue-statistics-schedule'">
                <div class="stat-header">
                    <div class="stat-title">
                        <span class="stat-icon">📅</span>
                        Thống Kê Theo Suất Chiếu
                    </div>
                    <span class="stat-badge badge-schedule">Suất chiếu</span>
                </div>
                <div class="stat-description">
                    Theo dõi hiệu suất của từng suất chiếu trong ngày. Phân tích khung giờ vàng, tỷ lệ lấp đầy và doanh
                    thu theo từng khung giờ chiếu.
                </div>
                <div class="stat-action">
                    <span class="stat-status">Sẵn sàng xem</span>
                    <button class="view-detail-btn">Xem Chi Tiết →</button>
                </div>
            </div>
        </div>

        <!-- Info Box -->
        <div class="info-box">
            <p>
                <strong>Lưu ý:</strong> Tất cả các số liệu thống kê được tính toán dựa trên các hóa đơn có trạng thái
                <strong>"PAID" (Đã thanh toán)</strong>. Dữ liệu được cập nhật theo thời gian thực và có thể thay đổi
                khi có giao dịch mới.
            </p>
        </div>
    </div>

    <script>
        // Thêm animation khi load trang
        window.addEventListener('load', function () {
            const cards = document.querySelectorAll('.stat-card');
            cards.forEach((card, index) => {
                setTimeout(() => {
                    card.style.opacity = '0';
                    card.style.transform = 'translateY(20px)';
                    card.style.transition = 'all 0.5s ease';
                    setTimeout(() => {
                        card.style.opacity = '1';
                        card.style.transform = 'translateY(0)';
                    }, 50);
                }, index * 100);
            });
        });

        // Prevent default click on buttons inside cards
        document.querySelectorAll('.view-detail-btn').forEach(btn => {
            btn.addEventListener('click', function (e) {
                e.stopPropagation();
                // The parent card's onclick will handle navigation
            });
        });
    </script>
</body>

</html>