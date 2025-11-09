<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.MemberTable" %>
<%@ page import="com.example.dto.MovieStatistics" %>
<%@ page import="com.example.dto.BillScheduleMovieStatistics" %>
<%@ page import="com.example.dto.ScheduleMovieStatistics" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
    // Kiểm tra session
    MemberTable loggedInUser = (MemberTable) session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth?action=login");
        return;
    }

    // Lấy dữ liệu từ servlet
    ScheduleMovieStatistics schedule = (ScheduleMovieStatistics) session.getAttribute("schedule");
    MovieStatistics movie = (MovieStatistics) session.getAttribute("selectedMovie");
    List<BillScheduleMovieStatistics> billList = (List<BillScheduleMovieStatistics>) request.getAttribute("billList");
    
    // Kiểm tra null cho schedule
    if (schedule == null) {
        response.sendRedirect(request.getContextPath() + "/admin/schedule-movie-statistics");
        return;
    }
    
    // Kiểm tra null và lấy movieId
    Long movieId = movie != null ? movie.getId() : null;
    if (movieId == null) {
        response.sendRedirect(request.getContextPath() + "/admin/schedule-movie-statistics");
        return;
    }
    
    // Kiểm tra null cho billList
    if (billList == null) {
        response.sendRedirect(request.getContextPath() + "/admin/schedule-movie-statistics");
        return;
    }
    
    Double totalRevenue = 0.0;
    Integer totalTickets = 0;
    for(BillScheduleMovieStatistics bill: billList){
        totalRevenue += bill.getTotalAmountOfBillForSchedule();
        totalTickets += bill.getTotalTicketOfBillForSchedule();
    }
    Integer totalBills = billList.size();

    java.time.LocalDate startDate = (java.time.LocalDate) session.getAttribute("startDate");
    java.time.LocalDate endDate = (java.time.LocalDate) session.getAttribute("endDate");
    
    // Format
    NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(new Locale("vi", "VN"));
    DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    DateTimeFormatter timeFormatter = DateTimeFormatter.ofPattern("HH:mm");
    
    // Build back URL
    String backUrl = request.getContextPath() + "/admin/schedule-movie-statistics?movieId=" + movieId;
    if (startDate != null) {
        backUrl += "&startDate=" + startDate;
    }
    if (endDate != null) {
        backUrl += "&endDate=" + endDate;
    }
%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh Sách Hóa Đơn - Cinema Management</title>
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

        .container {
            max-width: 1400px;
            margin: 30px auto;
            padding: 0 20px;
        }

        .page-header {
            background: white;
            border-radius: 15px;
            padding: 25px 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            margin-bottom: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .page-title h1 {
            color: #333;
            font-size: 28px;
        }

        .btn-back {
            padding: 10px 24px;
            background: white;
            color: #667eea;
            border: 2px solid #667eea;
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
            background: #667eea;
            color: white;
        }

        .schedule-info-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            margin-bottom: 25px;
        }

        .schedule-info-content {
            display: grid;
            grid-template-columns: auto 1fr;
            gap: 25px;
            align-items: center;
        }

        .schedule-icon {
            font-size: 80px;
            opacity: 0.9;
        }

        .schedule-details h2 {
            font-size: 28px;
            margin-bottom: 10px;
        }

        .schedule-meta {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-top: 15px;
            opacity: 0.95;
        }

        .schedule-meta-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 15px;
        }

        .summary-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 25px;
        }

        .summary-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            text-align: center;
            transition: all 0.3s ease;
        }

        .summary-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        }

        .summary-icon {
            font-size: 36px;
            margin-bottom: 10px;
        }

        .summary-label {
            font-size: 14px;
            color: #666;
            margin-bottom: 8px;
        }

        .summary-value {
            font-size: 28px;
            font-weight: bold;
            color: #333;
        }

        .summary-card.primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .summary-card.primary .summary-label {
            color: rgba(255, 255, 255, 0.9);
        }

        .summary-card.primary .summary-value {
            color: white;
        }

        .table-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
        }

        .table-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .table-title {
            font-size: 20px;
            font-weight: 600;
            color: #333;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background: #f8f9fa;
        }

        th {
            padding: 15px;
            text-align: left;
            font-size: 14px;
            font-weight: 600;
            color: #555;
            border-bottom: 2px solid #e0e0e0;
        }

        th:last-child {
            text-align: right;
        }

        td {
            padding: 15px;
            font-size: 14px;
            color: #333;
            border-bottom: 1px solid #f0f0f0;
        }

        td:last-child {
            text-align: right;
            font-weight: 600;
            color: #667eea;
        }

        tbody tr {
            transition: all 0.2s ease;
        }

        tbody tr:hover {
            background: #f8f9fa;
        }

        .bill-id {
            font-weight: 600;
            color: #667eea;
        }

        .status-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 500;
        }

        .status-paid {
            background: #e8f5e9;
            color: #2e7d32;
        }

        .status-pending {
            background: #fff3e0;
            color: #f57c00;
        }

        .ticket-count {
            display: inline-block;
            padding: 4px 10px;
            background: #e3f2fd;
            color: #1976d2;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 500;
        }

        .no-data {
            text-align: center;
            padding: 40px;
            color: #999;
            font-size: 16px;
        }

        .no-data-icon {
            font-size: 48px;
            margin-bottom: 15px;
        }

        @media (max-width: 768px) {
            .schedule-info-content {
                grid-template-columns: 1fr;
                text-align: center;
            }

            .summary-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>
    <!-- Navigation Bar -->
    <div class="navbar">
        <div class="navbar-brand" onclick="window.location.href='<%= request.getContextPath() %>/home'">
            Cinema Management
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
                <h1>Danh Sách Hóa Đơn</h1>
            </div>
            <a href="<%= backUrl %>" class="btn-back">
                ← Quay lại
            </a>
        </div>

        <!-- Date Range Info -->
        <% if (startDate != null && endDate != null) { %>
        <div class="filter-card" style="margin-bottom: 25px;">
            <div style="display: flex; align-items: center; gap: 15px; justify-content: center;">
                <div style="font-size: 16px; color: #555;">
                    <strong>Khoảng thời gian:</strong>
                    <span style="color: #667eea; font-weight: 600;"><%= startDate.format(dateFormatter) %></span>
                    <span style="margin: 0 10px;">→</span>
                    <span style="color: #667eea; font-weight: 600;"><%= endDate.format(dateFormatter) %></span>
                </div>
            </div>
        </div>
        <% } %>

        <!-- Schedule Info Card -->
        <div class="schedule-info-card">
            <div class="schedule-info-content">
                <div class="schedule-icon">🎬</div>
                <div class="schedule-details">
                    <h2><%= movie.getName() %></h2>
                    <div class="schedule-meta">
                        <div class="schedule-meta-item">
                            📅 <strong>Ngày: <%= schedule.getDate().format(dateFormatter) %></strong>
                        </div>
                        <div class="schedule-meta-item">
                            🕐 <strong>Giờ: <%= schedule.getStartTime().format(timeFormatter) %> -
                                <%= schedule.getEndTime().format(timeFormatter) %></strong>
                        </div>
                        <div class="schedule-meta-item">
                            🏠 <strong>Phòng <%= schedule.getScreeningRoomTableId() %></strong>
                        </div>
                        <div class="schedule-meta-item">
                            💰 <strong>Doanh thu: <%= currencyFormat.format(schedule.getRevenue()) %></strong>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Summary Cards -->
        <div class="summary-grid">
            <div class="summary-card primary">
                <div class="summary-icon">💰</div>
                <div class="summary-label">Tổng Doanh Thu</div>
                <div class="summary-value"><%= currencyFormat.format(totalRevenue) %></div>
            </div>
            <div class="summary-card">
                <div class="summary-icon">🎫</div>
                <div class="summary-label">Tổng Số Vé</div>
                <div class="summary-value"><%= totalTickets %></div>
            </div>
            <div class="summary-card">
                <div class="summary-icon">🧾</div>
                <div class="summary-label">Số Hóa Đơn</div>
                <div class="summary-value"><%= totalBills %></div>
            </div>
            <div class="summary-card">
                <div class="summary-icon">📊</div>
                <div class="summary-label">Trung Bình/Hóa Đơn</div>
                <div class="summary-value">
                    <%= totalBills > 0 ? currencyFormat.format(totalRevenue / totalBills) : "0 ₫" %>
                </div>
            </div>
        </div>

        <!-- Table Card -->
        <div class="table-card">
            <div class="table-header">
                <div class="table-title">
                    📋 Chi Tiết Hóa Đơn
                </div>
            </div>
            <div class="table-wrapper">
                <% if (billList != null && !billList.isEmpty()) { %>
                <table>
                    <thead>
                        <tr>
                            <th>STT</th>
                            <th>Mã HĐ</th>
                            <th>Ngày Tạo</th>
                            <th>Số Vé</th>
                            <th>Trạng Thái</th>
                            <th>Doanh Thu (Suất này)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            int index = 1;
                            for (BillScheduleMovieStatistics bill : billList) {
                                int ticketCount = bill.getTotalTicketOfBillForSchedule();
                                double revenue = bill.getTotalAmountOfBillForSchedule();
                            %>
                        <tr>
                            <td><%= index++ %></td>
                            <td class="bill-id">#<%= bill.getId() %></td>
                            <td><%= bill.getCreatedDate().format(dateFormatter) %></td>
                            <td><span class="ticket-count"><%= ticketCount %> vé</span></td>
                            <td>
                                <span
                                    class="status-badge <%= "PAID".equals(bill.getStatus()) ? "status-paid" : "status-pending" %>">
                                    <%= "PAID".equals(bill.getStatus()) ? "Đã thanh toán" : "Chờ thanh toán" %>
                                </span>
                            </td>
                            <td><%= currencyFormat.format(revenue) %></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="no-data">
                    <div class="no-data-icon">📭</div>
                    <p>Chưa có hóa đơn nào cho suất chiếu này</p>
                </div>
                <% } %>
            </div>
        </div>
    </div>

    <script>
        // Animation for table rows
        window.addEventListener('load', function () {
            const rows = document.querySelectorAll('tbody tr');
            rows.forEach((row, index) => {
                setTimeout(() => {
                    row.style.opacity = '0';
                    row.style.transform = 'translateY(10px)';
                    row.style.transition = 'all 0.3s ease';
                    setTimeout(() => {
                        row.style.opacity = '1';
                        row.style.transform = 'translateY(0)';
                    }, 50);
                }, index * 50);
            });
        });
    </script>
</body>

</html>