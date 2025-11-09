package com.example.servlet;

import com.example.model.MemberTable;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Kiểm tra xem user đã đăng nhập chưa
        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {
            // Chưa đăng nhập, redirect về trang login
            resp.sendRedirect(req.getContextPath() + "/auth?action=login");
            return;
        }

        // Lấy thông tin user
        MemberTable user = (MemberTable) session.getAttribute("loggedInUser");
        String role = user.getRole();

        // Kiểm tra role và điều hướng
        if ("STAFF".equalsIgnoreCase(role)) {
            // Admin -> vào trang Admin
            req.getRequestDispatcher("/WEB-INF/views/Admin/home.jsp").forward(req, resp);
        } else {
            // Mặc định -> vào trang Customer
            resp.sendRedirect(req.getContextPath() + "/customer/home");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
}
