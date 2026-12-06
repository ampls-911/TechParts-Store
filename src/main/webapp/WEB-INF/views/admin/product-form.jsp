<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${editMode ? 'Edit' : 'New'} Product — Admin | TechParts Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/custom.css" rel="stylesheet">
</head>
<body>
<div class="d-flex" style="min-height:100vh">
    <c:set var="activePage" value="products" scope="request"/>
    <jsp:include page="/WEB-INF/views/common/admin-sidebar.jsp"/>

    <main class="flex-grow-1 p-4 bg-light">
        <div class="d-flex align-items-center gap-3 mb-4">
            <a href="${pageContext.request.contextPath}/admin/products"
               class="btn btn-outline-secondary btn-sm">
                <i class="bi bi-arrow-left"></i>
            </a>
            <h2 class="fw-bold mb-0">
                ${editMode ? 'Edit Product' : 'Add New Product'}
            </h2>
        </div>

        <div class="card border-0 shadow-sm" style="max-width:800px">
            <div class="card-body p-4">
                <c:set var="actionUrl" value="${pageContext.request.contextPath}/admin/products/${editMode ? 'edit/'.concat(productForm.id) : 'new'}"/>

                <form:form action="${actionUrl}" method="post" modelAttribute="productForm">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

                    <div class="row g-3">
                        <!-- Name -->
                        <div class="col-12">
                            <label class="form-label fw-semibold small">Product Name *</label>
                            <form:input path="name" cssClass="form-control"
                                       placeholder="e.g. Intel Core i9-13900K"
                                       cssErrorClass="form-control is-invalid"/>
                            <form:errors path="name" cssClass="invalid-feedback"/>
                        </div>

                        <!-- Brand + Model -->
                        <div class="col-sm-6">
                            <label class="form-label fw-semibold small">Brand *</label>
                            <form:input path="brand" cssClass="form-control"
                                       placeholder="e.g. Intel"
                                       cssErrorClass="form-control is-invalid"/>
                            <form:errors path="brand" cssClass="invalid-feedback"/>
                        </div>
                        <div class="col-sm-6">
                            <label class="form-label fw-semibold small">Model *</label>
                            <form:input path="model" cssClass="form-control"
                                       placeholder="e.g. BX8071513900K"
                                       cssErrorClass="form-control is-invalid"/>
                            <form:errors path="model" cssClass="invalid-feedback"/>
                        </div>

                        <!-- Description -->
                        <div class="col-12">
                            <label class="form-label fw-semibold small">Description *</label>
                            <form:textarea path="description" cssClass="form-control"
                                          rows="4" placeholder="Describe this product..."
                                          cssErrorClass="form-control is-invalid"/>
                            <form:errors path="description" cssClass="invalid-feedback"/>
                        </div>

                        <!-- Price + Stock -->
                        <div class="col-sm-4">
                            <label class="form-label fw-semibold small">Prix (DT) *</label>
                            <form:input path="price" cssClass="form-control" type="number"
                                       step="0.01" min="0.01" placeholder="0.00"
                                       cssErrorClass="form-control is-invalid"/>
                            <form:errors path="price" cssClass="invalid-feedback"/>
                        </div>
                        <div class="col-sm-4">
                            <label class="form-label fw-semibold small">Stock Quantity *</label>
                            <form:input path="stockQuantity" cssClass="form-control" type="number"
                                       min="0" placeholder="0"
                                       cssErrorClass="form-control is-invalid"/>
                            <form:errors path="stockQuantity" cssClass="invalid-feedback"/>
                        </div>

                        <!-- Category -->
                        <div class="col-sm-4">
                            <label class="form-label fw-semibold small">Category *</label>
                            <form:select path="categoryId" cssClass="form-select"
                                        cssErrorClass="form-select is-invalid">
                                <form:option value="" label="— Select —"/>
                                <c:forEach var="cat" items="${categories}">
                                    <form:option value="${cat.id}" label="${fn:escapeXml(cat.name)}"/>
                                </c:forEach>
                            </form:select>
                            <form:errors path="categoryId" cssClass="invalid-feedback"/>
                        </div>

                        <!-- Image URL -->
                        <div class="col-12">
                            <label class="form-label fw-semibold small">Image URL</label>
                            <form:input path="imageUrl" cssClass="form-control"
                                       placeholder="https://placehold.co/600x500/..."/>
                            <div class="form-text">Use a public URL. Leave blank for no image.</div>
                        </div>

                        <!-- Featured toggle -->
                        <div class="col-12">
                            <div class="form-check">
                                <form:checkbox path="featured" cssClass="form-check-input" id="featuredCheck"/>
                                <label class="form-check-label fw-semibold" for="featuredCheck">
                                    Featured on Homepage
                                </label>
                            </div>
                        </div>

                        <!-- Buttons -->
                        <div class="col-12 d-flex gap-2 pt-2">
                            <button type="submit" class="btn btn-primary fw-semibold">
                                <i class="bi bi-save me-2"></i>${editMode ? 'Update Product' : 'Create Product'}
                            </button>
                            <a href="${pageContext.request.contextPath}/admin/products"
                               class="btn btn-outline-secondary">Cancel</a>
                        </div>
                    </div>
                </form:form>
            </div>
        </div>
    </main>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
