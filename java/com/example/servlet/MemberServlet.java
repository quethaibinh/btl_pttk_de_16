package com.example.servlet;

import com.example.dao.MemberDAO;
import com.example.model.MemberTable;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/auth")
public class MemberServlet extends HttpServlet {

    private MemberDAO memberDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        memberDAO = new MemberDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if (action == null) {
            action = "login";
        }

        switch (action) {
            case "login":
                showLoginPage(req, resp);
                break;
            case "logout":
                handleLogout(req, resp);
                break;
            default:
                showLoginPage(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if (action == null) {
            action = "login";
        }

        switch (action) {
            case "login":
                handleLogin(req, resp);
                break;
            default:
                showLoginPage(req, resp);
                break;
        }
    }

    private void showLoginPage(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
    }

    private void handleLogin(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Set encoding để hỗ trợ tiếng Việt
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html; charset=UTF-8");

        // Lấy thông tin từ form
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        // Validate input
        if (username == null || username.trim().isEmpty() ||
                password == null || password.trim().isEmpty()) {
            req.setAttribute("errorMessage", "Vui lòng nhập đầy đủ tên đăng nhập và mật khẩu!");
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
            return;
        }

        // Tìm member trong database
        MemberTable member = memberDAO.findMemberByUserName(username.trim());

        // Kiểm tra thông tin đăng nhập
        if (member != null && member.getPassword().equals(password)) {
            // Đăng nhập thành công
            HttpSession session = req.getSession();
            session.setAttribute("loggedInUser", member);
            session.setAttribute("username", member.getUsername());
            session.setAttribute("name", member.getName());
            session.setAttribute("role", member.getRole());
            session.setMaxInactiveInterval(30 * 60); // Session timeout 30 phút

            // Chuyển đến trang home
            resp.sendRedirect(req.getContextPath() + "/home");
        } else {
            // Đăng nhập thất bại
            req.setAttribute("errorMessage", "Tên đăng nhập hoặc mật khẩu không đúng!");
            req.setAttribute("username", username);
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
        }
    }

    private void handleLogout(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        resp.sendRedirect(req.getContextPath() + "/auth?action=login");
    }
}
