package com.example.servlet.Admin;

import com.example.dao.RevenueStatisticsMovieDAO;
import com.example.dto.MovieStatistics;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/admin/movie-statistics")
public class RevenueStatisticsMovieServlet extends HttpServlet {

    private RevenueStatisticsMovieDAO revenueStatisticsMovieDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        this.revenueStatisticsMovieDAO = new RevenueStatisticsMovieDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        // Kiểm tra authentication
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            res.sendRedirect(req.getContextPath() + "/auth?action=login");
            return;
        }

        // Set encoding
        req.setCharacterEncoding("UTF-8");
        res.setCharacterEncoding("UTF-8");
        res.setContentType("text/html; charset=UTF-8");

        // Mặc định: từ đầu năm đến hôm nay
        LocalDate startDate = session.getAttribute("startDate") != null ? (LocalDate) session.getAttribute("startDate") : LocalDate.parse("2025-01-01");
        LocalDate endDate = session.getAttribute("endDate") != null ? (LocalDate) session.getAttribute("endDate") : LocalDate.parse("2025-12-31");;

        // Lấy danh sách thống kê phim
        List<MovieStatistics> movieStatisticsList = revenueStatisticsMovieDAO.getMovieStatisticsByDate(startDate,
                endDate);

        // Set attributes
        session.setAttribute("startDate", startDate);
        session.setAttribute("endDate", endDate);

        req.setAttribute("movieStatisticsList", movieStatisticsList);

        // Forward to JSP
        req.getRequestDispatcher("/WEB-INF/views/Admin/RevenueStatisticsMovie.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        // Xử lý POST giống GET (cho form submit)
        doGet(req, res);
    }
}
