package com.example.servlet.Admin;

import com.example.dao.RevenueStatisticsDAO;
import com.example.dto.RevenueStatistics;

import java.io.IOException;
import java.time.LocalDate;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/statistics")
public class RevenueStatisticsServlet extends HttpServlet {

    private RevenueStatisticsDAO revenueStatisticsDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        revenueStatisticsDAO = new RevenueStatisticsDAO();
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

        // Lấy năm hiện tại
        int currentYear = LocalDate.now().getYear();

        // Lấy doanh thu của năm hiện tại
        RevenueStatistics yearRevenue = revenueStatisticsDAO.getRevenueOfYear(currentYear);

        // Set attributes
        req.setAttribute("currentYear", currentYear);
        req.setAttribute("yearRevenue", yearRevenue);

        // Forward to JSP
        req.getRequestDispatcher("/WEB-INF/views/Admin/RevenueStatistics.jsp").forward(req, res);
    }

}
