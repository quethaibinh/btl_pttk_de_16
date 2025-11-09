<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Chuyển hướng đến trang đăng nhập
    response.sendRedirect(request.getContextPath() + "/auth?action=login");
%>