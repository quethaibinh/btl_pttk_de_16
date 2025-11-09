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
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

@WebServlet("/customer/membership-card/register")
public class MembershipCardRegisterServlet extends HttpServlet {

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

        // Kiểm tra đã có thẻ chưa
        if (membershipCardDAO.hasActiveCard(loggedInUser.getId())) {
            req.setAttribute("message", "Bạn đã có thẻ thành viên. Không thể đăng ký thêm!");
            req.setAttribute("messageType", "error");
            req.getRequestDispatcher("/WEB-INF/views/User/CustomerHome.jsp").forward(req, resp);
            return;
        }

        // Hiển thị form đăng ký
        req.getRequestDispatcher("/WEB-INF/views/User/MembershipCardRegister.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        // Kiểm tra đăng nhập
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/auth?action=login");
            return;
        }

        MemberTable loggedInUser = (MemberTable) session.getAttribute("loggedInUser");

        try {
            // Lấy thông tin từ form
            String name = req.getParameter("name");
            String phone = req.getParameter("phone");
            String email = req.getParameter("email");
            String address = req.getParameter("address");

            // Validation
            if (name == null || name.trim().isEmpty() ||
                    phone == null || phone.trim().isEmpty() ||
                    email == null || email.trim().isEmpty() ||
                    address == null || address.trim().isEmpty()) {

                req.setAttribute("message", "Vui lòng điền đầy đủ thông tin!");
                req.setAttribute("messageType", "error");
                req.getRequestDispatcher("/WEB-INF/views/User/MembershipCardRegister.jsp").forward(req, resp);
                return;
            }

            // Kiểm tra lại đã có thẻ chưa
            if (membershipCardDAO.hasActiveCard(loggedInUser.getId())) {
                req.setAttribute("message", "Bạn đã có thẻ thành viên!");
                req.setAttribute("messageType", "error");
                req.getRequestDispatcher("/WEB-INF/views/User/MembershipCardRegister.jsp").forward(req, resp);
                return;
            }

            // Tạo thẻ mới
            MembershipCardTable newCard = new MembershipCardTable();
            newCard.setCustomerTableId(loggedInUser.getId());
            newCard.setCardNumber(membershipCardDAO.generateCardNumber());
            newCard.setCardType("Silver"); // Mặc định thẻ Silver
            newCard.setName(name);
            newCard.setEmail(email);
            newCard.setAddress(address);
            newCard.setPhone(phone);

            // Format ngày đăng ký
            LocalDate today = LocalDate.now();
            newCard.setRegisterDate(today);

            // Thẻ có hiệu lực 1 năm
            newCard.setExpiryDate(today.plusYears(1));
            newCard.setRewardPoint(0.0);
            newCard.setStatus("ACTIVE");

            // Lưu vào database
            Long cardId = membershipCardDAO.saveRegister(newCard);

            if (cardId != null) {
                newCard.setId(cardId);
                req.setAttribute("message", "Đăng ký thẻ thành viên thành công!");
                req.setAttribute("messageType", "success");
                req.setAttribute("newCard", newCard);
                req.setAttribute("customerInfo", new String[] { name, phone, email, address });
                req.getRequestDispatcher("/WEB-INF/views/User/MembershipCardRegister.jsp").forward(req, resp);
            } else {
                req.setAttribute("message", "Có lỗi xảy ra. Vui lòng thử lại!");
                req.setAttribute("messageType", "error");
                req.getRequestDispatcher("/WEB-INF/views/User/MembershipCardRegister.jsp").forward(req, resp);
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("message", "Có lỗi xảy ra: " + e.getMessage());
            req.setAttribute("messageType", "error");
            req.getRequestDispatcher("/WEB-INF/views/User/MembershipCardRegister.jsp").forward(req, resp);
        }
    }
}
