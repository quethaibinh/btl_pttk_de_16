package com.example.servlet.User;

import com.example.dao.MembershipCardDAO;
import com.example.model.MemberTable;
import com.example.model.MembershipCardTable;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/customer/home")
public class CustomerHomeServlet extends HttpServlet {

    private MembershipCardDAO membershipCardDAO = new MembershipCardDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Kiểm tra đăng nhập
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/auth?action=login");
            return;
        }

        MemberTable loggedInUser = (MemberTable) session.getAttribute("loggedInUser");

        // Lấy thông tin thẻ thành viên (nếu có)
        MembershipCardTable membershipCard = membershipCardDAO.getCardByCustomerId(loggedInUser.getId());
        req.setAttribute("membershipCard", membershipCard);

        // Forward tới trang Customer Home
        req.getRequestDispatcher("/WEB-INF/views/User/CustomerHome.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
}
