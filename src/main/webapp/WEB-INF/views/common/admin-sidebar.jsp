<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%-- Admin sidebar — included via jsp:include on every admin page --%>
<div class="d-flex flex-column p-3 text-white bg-dark sidebar" style="min-height:100vh; width:240px; min-width:240px;">
    <a href="${pageContext.request.contextPath}/admin/dashboard"
       class="d-flex align-items-center mb-3 mb-md-0 me-md-auto text-white text-decoration-none">
        <i class="bi bi-cpu-fill fs-4 me-2 text-primary"></i>
        <span class="fs-5 fw-bold">TechParts</span>
    </a>
    <small class="text-muted mb-3">Admin Panel</small>
    <hr>
    <ul class="nav nav-pills flex-column mb-auto">
        <li class="nav-item mb-1">
            <a href="${pageContext.request.contextPath}/admin/dashboard"
               class="nav-link text-white ${activePage == 'dashboard' ? 'active' : ''}">
                <i class="bi bi-speedometer2 me-2"></i>Dashboard
            </a>
        </li>
        <li class="nav-item mb-1">
            <a href="${pageContext.request.contextPath}/admin/products"
               class="nav-link text-white ${activePage == 'products' ? 'active' : ''}">
                <i class="bi bi-box-seam me-2"></i>Products
            </a>
        </li>
        <li class="nav-item mb-1">
            <a href="${pageContext.request.contextPath}/admin/orders"
               class="nav-link text-white ${activePage == 'orders' ? 'active' : ''}">
                <i class="bi bi-receipt me-2"></i>Orders
            </a>
        </li>
        <li class="nav-item mb-1">
            <a href="${pageContext.request.contextPath}/admin/customers"
               class="nav-link text-white ${activePage == 'customers' ? 'active' : ''}">
                <i class="bi bi-people me-2"></i>Customers
            </a>
        </li>
        <li class="nav-item mb-1">
            <a href="${pageContext.request.contextPath}/"
               class="nav-link text-white">
                <i class="bi bi-shop me-2"></i>View Store
            </a>
        </li>
    </ul>
    <hr>
    <div>
        <form action="${pageContext.request.contextPath}/auth/logout" method="post">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <button type="submit" class="btn btn-outline-light btn-sm w-100">
                <i class="bi bi-box-arrow-right me-2"></i>Logout
            </button>
        </form>
    </div>
</div>
