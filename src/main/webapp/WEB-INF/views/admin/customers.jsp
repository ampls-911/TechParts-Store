<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Customers — Admin | TechParts Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/custom.css" rel="stylesheet">
</head>
<body>
<div class="d-flex" style="min-height:100vh">
    <c:set var="activePage" value="customers" scope="request"/>
    <jsp:include page="/WEB-INF/views/common/admin-sidebar.jsp"/>

    <main class="flex-grow-1 p-4 bg-light">
        <h2 class="fw-bold mb-4">Customers</h2>

        <div class="card border-0 shadow-sm">
            <div class="card-header bg-white d-flex justify-content-between align-items-center">
                <span class="fw-semibold">Registered Customers</span>
                <span class="badge bg-primary">${customerRows.size()} total</span>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th class="ps-3">ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Phone</th>
                                <th>Total Orders</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty customerRows}">
                                    <tr>
                                        <td colspan="5" class="text-center text-muted py-4">
                                            No customers registered yet.
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <%-- Each row: [userId, firstName, lastName, email, phone, orderCount] --%>
                                    <c:forEach var="row" items="${customerRows}">
                                        <tr>
                                            <td class="ps-3 text-muted small">${fn:escapeXml(row[0])}</td>
                                            <td>
                                                <div class="d-flex align-items-center gap-2">
                                                    <div class="rounded-circle bg-primary bg-opacity-10 text-primary
                                                                 d-flex align-items-center justify-content-center"
                                                         style="width:36px;height:36px;font-size:.8rem;font-weight:600">
                                                        ${fn:escapeXml(row[1].toString().charAt(0))}${fn:escapeXml(row[2].toString().charAt(0))}
                                                    </div>
                                                    <span class="fw-semibold small">${fn:escapeXml(row[1])} ${fn:escapeXml(row[2])}</span>
                                                </div>
                                            </td>
                                            <td class="small">${fn:escapeXml(row[3])}</td>
                                            <td class="small text-muted">
                                                <c:choose>
                                                    <c:when test="${row[4] != null && row[4] != ''}">
                                                        ${fn:escapeXml(row[4])}
                                                    </c:when>
                                                    <c:otherwise>—</c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <span class="badge ${row[5] > 0 ? 'bg-success' : 'bg-secondary'}">
                                                    ${row[5]} order${row[5] != 1 ? 's' : ''}
                                                </span>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </main>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
