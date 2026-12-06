<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><c:out value="${pageTitle != null ? pageTitle : 'TechParts Store'}"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/custom.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm sticky-top">
    <div class="container">
        <!-- Brand / Logo -->
        <a class="navbar-brand fw-bold fs-4" href="${pageContext.request.contextPath}/">
            <i class="bi bi-cpu-fill text-primary me-1"></i>TechParts
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbarMain" aria-controls="navbarMain">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarMain">
            <!-- Centre — nav links -->
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/shop">
                        <i class="bi bi-grid me-1"></i>All Products
                    </a>
                </li>
                <%-- Category dropdown — built from allCategories injected by BaseController
                     so links use real MongoDB ObjectId strings, not hardcoded numbers --%>
                <c:if test="${not empty allCategories}">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                            <i class="bi bi-tags me-1"></i>Categories
                        </a>
                        <ul class="dropdown-menu">
                            <c:forEach var="cat" items="${allCategories}">
                                <li>
                                    <a class="dropdown-item"
                                       href="${pageContext.request.contextPath}/shop?categoryId=${cat.id}">
                                        ${fn:escapeXml(cat.name)}
                                    </a>
                                </li>
                            </c:forEach>
                        </ul>
                    </li>
                </c:if>
            </ul>

            <!-- Search bar -->
            <form class="d-flex me-3" action="${pageContext.request.contextPath}/shop" method="get">
                <div class="input-group">
                    <input class="form-control form-control-sm" type="search" name="search"
                           placeholder="Search products..." value="${fn:escapeXml(search)}"
                           style="min-width:200px;">
                    <button class="btn btn-primary btn-sm" type="submit">
                        <i class="bi bi-search"></i>
                    </button>
                </div>
            </form>

            <!-- Right — auth / cart -->
            <ul class="navbar-nav ms-auto">
                <sec:authorize access="isAuthenticated()">
                    <!-- Cart icon with badge -->
                    <li class="nav-item me-2">
                        <a class="nav-link position-relative" href="${pageContext.request.contextPath}/cart">
                            <i class="bi bi-cart3 fs-5"></i>
                            <c:if test="${cartItemCount > 0}">
                                <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                                    ${cartItemCount}
                                </span>
                            </c:if>
                        </a>
                    </li>

                    <!-- User dropdown -->
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle me-1"></i>
                            <sec:authentication property="name"/>
                            <sec:authorize access="hasRole('ADMIN')">
                                <span class="badge bg-warning text-dark ms-1">Admin</span>
                            </sec:authorize>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <sec:authorize access="hasRole('ADMIN')">
                                <li><a class="dropdown-item"
                                       href="${pageContext.request.contextPath}/admin/dashboard">
                                    <i class="bi bi-speedometer2 me-2"></i>Dashboard</a></li>
                                <li><hr class="dropdown-divider"></li>
                            </sec:authorize>
                            <sec:authorize access="hasRole('CUSTOMER')">
                                <li><a class="dropdown-item"
                                       href="${pageContext.request.contextPath}/orders/my-orders">
                                    <i class="bi bi-bag me-2"></i>My Orders</a></li>
                                <li><hr class="dropdown-divider"></li>
                            </sec:authorize>
                            <li>
                                <form action="${pageContext.request.contextPath}/auth/logout"
                                      method="post" class="d-inline">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                    <button type="submit" class="dropdown-item text-danger">
                                        <i class="bi bi-box-arrow-right me-2"></i>Logout
                                    </button>
                                </form>
                            </li>
                        </ul>
                    </li>
                </sec:authorize>

                <sec:authorize access="isAnonymous()">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/auth/login">
                            <i class="bi bi-box-arrow-in-right me-1"></i>Login
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="btn btn-primary btn-sm ms-2 mt-1"
                           href="${pageContext.request.contextPath}/auth/register">Register</a>
                    </li>
                </sec:authorize>
            </ul>
        </div>
    </div>
</nav>

<!-- Flash messages -->
<c:if test="${not empty successMessage}">
    <div class="alert alert-success alert-dismissible fade show m-0 rounded-0" role="alert">
        <div class="container"><i class="bi bi-check-circle me-2"></i>${fn:escapeXml(successMessage)}</div>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
<c:if test="${not empty cartMessage}">
    <div class="alert alert-info alert-dismissible fade show m-0 rounded-0" role="alert">
        <div class="container"><i class="bi bi-cart-check me-2"></i>${fn:escapeXml(cartMessage)}</div>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
