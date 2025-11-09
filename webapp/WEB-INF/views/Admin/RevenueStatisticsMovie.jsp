<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.MemberTable" %>
<%@ page import="com.example.dto.MovieStatistics" %>
<%@ page import="java.util.List" %>
<%@ page import="java.time.LocalDate" %>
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
    LocalDate startDate = (LocalDate) session.getAttribute("startDate");
    LocalDate endDate = (LocalDate) session.getAttribute("endDate");
    List<MovieStatistics> movieStatisticsList = (List<MovieStatistics>) request.getAttribute("movieStatisticsList");
    Integer totalMovies = (Integer) movieStatisticsList.size();
    Double totalRevenue = 0.0;
    for(MovieStatistics movieStatistics: movieStatisticsList){
        totalRevenue += movieStatistics.getRevenue();
    }
    
    // Format
    NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(new Locale("vi", "VN"));
    DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thống Kê Doanh Thu Theo Phim - Cinema Management</title>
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

        .page-title {
            display: flex;
            align-items: center;
            gap: 15px;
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

        .filter-card {
            background: white;
            border-radius: 15px;
            padding: 25px 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            margin-bottom: 25px;
        }

        .filter-title {
            font-size: 18px;
            font-weight: 600;
            color: #333;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .filter-form {
            display: grid;
            grid-template-columns: 1fr 1fr auto;
            gap: 15px;
            align-items: end;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .form-group label {
            font-size: 14px;
            font-weight: 500;
            color: #555;
        }

        .form-group input {
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .form-group input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .btn-filter {
            padding: 12px 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            height: 46px;
        }

        .btn-filter:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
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
        }

        .summary-card.primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .summary-icon {
            font-size: 36px;
            margin-bottom: 10px;
        }

        .summary-label {
            font-size: 14px;
            opacity: 0.8;
            margin-bottom: 8px;
        }

        .summary-value {
            font-size: 28px;
            font-weight: bold;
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
            cursor: pointer;
        }

        tbody tr:hover {
            background: #f8f9fa;
            transform: scale(1.01);
        }

        .movie-name {
            font-weight: 600;
            color: #667eea;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .movie-name:hover {
            text-decoration: underline;
        }

        .movie-link {
            color: inherit;
            text-decoration: none;
        }

        .movie-type {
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

        .revenue-high {
            color: #4caf50;
            font-weight: 700;
        }

        .revenue-medium {
            color: #ff9800;
            font-weight: 700;
        }

        .revenue-low {
            color: #f44336;
            font-weight: 700;
        }

        @media (max-width: 768px) {
            .filter-form {
                grid-template-columns: 1fr;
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
                <h1>Thống Kê Doanh Thu Theo Phim</h1>
            </div>
            <a href="<%= request.getContextPath() %>/admin/statistics" class="btn-back">
                ← Quay lại
            </a>
        </div>

        <!-- Filter Card -->
        <div class="filter-card">
            <div class="filter-title">
                📅 Lọc Theo Thời Gian
            </div>
            <form action="<%= request.getContextPath() %>/admin/movie-statistics" method="post" class="filter-form">
                <div class="form-group">
                    <label for="startDate">Ngày bắt đầu</label>
                    <input type="date" id="startDate" name="startDate" value="<%= startDate %>" required>
                </div>
                <div class="form-group">
                    <label for="endDate">Ngày kết thúc</label>
                    <input type="date" id="endDate" name="endDate" value="<%= endDate %>" required>
                </div>
                <button type="submit" class="btn-filter">🔍 Lọc dữ liệu</button>
            </form>
        </div>

        <!-- Summary Cards -->
        <div class="summary-grid">
            <div class="summary-card primary">
                <div class="summary-icon">💰</div>
                <div class="summary-label">Tổng Doanh Thu</div>
                <div class="summary-value"><%= currencyFormat.format(totalRevenue) %></div>
            </div>
            <div class="summary-card">
                <div class="summary-icon">🎥</div>
                <div class="summary-label">Tổng Số Phim</div>
                <div class="summary-value"><%= totalMovies %></div>
            </div>
            <div class="summary-card">
                <div class="summary-icon">📊</div>
                <div class="summary-label">Doanh Thu Trung Bình</div>
                <div class="summary-value">
                    <%= totalMovies > 0 ? currencyFormat.format(totalRevenue / totalMovies) : "0 ₫" %>
                </div>
            </div>
        </div>

        <!-- Table Card -->
        <div class="table-card">
            <div class="table-header">
                <div class="table-title">
                    📋 Chi Tiết Doanh Thu Từng Phim
                </div>
            </div>
            <div class="table-wrapper">
                <% if (movieStatisticsList != null && !movieStatisticsList.isEmpty()) { %>
                <table>
                    <thead>
                        <tr>
                            <th>STT</th>
                            <th>Tên Phim</th>
                            <th>Thể Loại</th>
                            <th>Thời Lượng</th>
                            <th>Ngày Phát Hành</th>
                            <th>Doanh Thu</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            int index = 1;
                            for (MovieStatistics movie : movieStatisticsList) { 
                                double revenue = movie.getRevenue();
                                String revenueClass = "";
                                if (revenue > totalRevenue / totalMovies * 1.5) {
                                    revenueClass = "revenue-high";
                                } else if (revenue > totalRevenue / totalMovies * 0.5) {
                                    revenueClass = "revenue-medium";
                                } else {
                                    revenueClass = "revenue-low";
                                }
                            %>
                        <tr onclick="window.location.href='<%= request.getContextPath() %>/admin/schedule-movie-statistics?movieId=<%= movie.getId() %>'"
                            style="cursor: pointer;">
                            <td><%= index++ %></td>
                            <td>
                                <a href="<%= request.getContextPath() %>/admin/schedule-movie-statistics?movieId=<%= movie.getId() %>"
                                    class="movie-name movie-link">
                                    <%= movie.getName() %>
                                    <span style="font-size: 12px;">→</span>
                                </a>
                            </td>
                            <td><span class="movie-type"><%= movie.getMovieType() %></span></td>
                            <td><%= movie.getDuration() %></td>
                            <td><%= movie.getReleaseDate().format(dateFormatter) %></td>
                            <td class="<%= revenueClass %>"><%= currencyFormat.format(revenue) %></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="no-data">
                    <div class="no-data-icon">📭</div>
                    <p>Không có dữ liệu trong khoảng thời gian này</p>
                </div>
                <% } %>
            </div>
        </div>
    </div>

    <script>
        // Validate form
        document.querySelector('.filter-form').addEventListener('submit', function (e) {
            const startDate = new Date(document.getElementById('startDate').value);
            const endDate = new Date(document.getElementById('endDate').value);

            if (startDate > endDate) {
                e.preventDefault();
                alert('Ngày bắt đầu không thể lớn hơn ngày kết thúc!');
            }
        });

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