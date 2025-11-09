package com.example.servlet.Admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.example.dao.RevenueStatisticsScheduleMovieDAO;
import com.example.dao.RevenueStatisticsMovieDAO;
import com.example.dto.ScheduleMovieStatistics;
import com.example.dto.MovieStatistics;
import com.example.model.MemberTable;
import com.example.model.MovieTable;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/schedule-movie-statistics")
public class RevenueStatisticsScheduleMovieServlet extends HttpServlet {

    private RevenueStatisticsScheduleMovieDAO scheduleDAO;
    private RevenueStatisticsMovieDAO movieDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        this.scheduleDAO = new RevenueStatisticsScheduleMovieDAO();
        this.movieDAO = new RevenueStatisticsMovieDAO();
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
        // if (!"ADMIN".equals(loggedInUser.getRole())) {
        // response.sendRedirect(request.getContextPath() + "/home");
        // return;
        // }

        // Lấy movieId từ parameter
        String movieIdParam = request.getParameter("movieId");

        if (movieIdParam == null || movieIdParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/movie-statistics");
            return;
        }

        try {
            Long movieId = Long.parseLong(movieIdParam);

            // Lấy thông tin phim
            MovieStatistics selectedMovie = movieDAO.getMovieById(movieId);

            if (selectedMovie == null) {
                response.sendRedirect(request.getContextPath() + "/admin/movie-statistics");
                return;
            }

            // Lấy danh sách suất chiếu của phim
            List<ScheduleMovieStatistics> scheduleList = scheduleDAO.getScheduleByMovie(movieId);

            // Set attributes
            session.setAttribute("selectedMovie", selectedMovie);

            request.setAttribute("scheduleList", scheduleList);

            // Forward to JSP
            request.getRequestDispatcher("/WEB-INF/views/Admin/RevenueStatisticMovieSchedule.jsp")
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
