package com.example.servlet;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthenticationFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Khởi tạo filter
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        String uri = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();

        // Các trang không cần đăng nhập
        boolean isLoginPage = uri.endsWith("/auth") || uri.endsWith("/auth/");
        boolean isPublicResource = uri.contains("/css/") || uri.contains("/js/") ||
                uri.contains("/images/") || uri.equals(contextPath + "/") ||
                uri.equals(contextPath + "/index.jsp");

        // Kiểm tra session
        HttpSession session = httpRequest.getSession(false);
        boolean isLoggedIn = (session != null && session.getAttribute("loggedInUser") != null);

        // Cho phép truy cập nếu:
        // 1. Đang truy cập trang login
        // 2. Đang truy cập tài nguyên công khai
        // 3. Đã đăng nhập
        if (isLoginPage || isPublicResource || isLoggedIn) {
            chain.doFilter(request, response);
        } else {
            // Chưa đăng nhập, chuyển về trang login
            httpResponse.sendRedirect(contextPath + "/auth?action=login");
        }
    }

    @Override
    public void destroy() {
        // Dọn dẹp tài nguyên
    }
}
