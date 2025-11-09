package com.example.servlet.Admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.example.dao.BillDAO;
import com.example.dao.RevenueStatisticsScheduleMovieDAO;
import com.example.dto.BillScheduleMovieStatistics;
import com.example.dto.MovieStatistics;
import com.example.dto.ScheduleMovieStatistics;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/bill-statistics")
public class BillStatisticsServlet extends HttpServlet {

    private BillDAO billDAO;
    private RevenueStatisticsScheduleMovieDAO scheduleDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        this.billDAO = new BillDAO();
        this.scheduleDAO = new RevenueStatisticsScheduleMovieDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Kiểm tra session
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/auth?action=login");
            return;
        }

        // MemberTable loggedInUser = (MemberTable)
        // session.getAttribute("loggedInUser");
        // if (!"STAFF".equals(loggedInUser.getRole())) {
        // response.sendRedirect(request.getContextPath() + "/home");
        // return;
        // }

        // Lấy scheduleId từ parameter
        String scheduleIdParam = request.getParameter("scheduleId");
        MovieStatistics movie = session.getAttribute("selectedMovie") != null
                ? (MovieStatistics) session.getAttribute("selectedMovie")
                : null;

        if (scheduleIdParam == null || scheduleIdParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/movie-statistics");
            return;
        }

        try {
            Long scheduleId = Long.parseLong(scheduleIdParam);

            // Lấy thông tin suất chiếu
            ScheduleMovieStatistics schedule = scheduleDAO.getScheduleByMovie(
                    movie.getId() != null ? movie.getId() : null).stream()
                    .filter(s -> s.getId().equals(scheduleId))
                    .findFirst()
                    .orElse(null);

            if (schedule == null) {
                response.sendRedirect(request.getContextPath() + "/admin/movie-statistics");
                return;
            }

            List<BillScheduleMovieStatistics> billList = billDAO.getBillsWithStatisticsByScheduleId(scheduleId);

            // Set attributes
            session.setAttribute("schedule", schedule);
            request.setAttribute("billList", billList);

            // Forward to JSP
            request.getRequestDispatcher("/WEB-INF/views/Admin/BillStatistics.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/movie-statistics");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Lỗi khi tải dữ liệu: " + e.getMessage());
        }
    }
}
