<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<footer class="bg-dark text-light pt-5 pb-3 mt-5">
    <div class="container">
        <div class="row g-4">
            <!-- Brand column -->
            <div class="col-lg-4">
                <h5 class="fw-bold mb-3">
                    <i class="bi bi-cpu-fill text-primary me-2"></i>TechParts Store
                </h5>
                <p class="text-muted small">
                    Votre destination pour les composants informatiques premium en Tunisie.
                    Qualité garantie, prix compétitifs, livraison rapide.
                </p>
            </div>

            <!-- Dynamic category links — uses allCategories from BaseController
                 so they always reflect real MongoDB ObjectIds -->
            <div class="col-lg-4">
                <h6 class="fw-semibold mb-3 text-uppercase text-muted"
                    style="font-size:.75rem;letter-spacing:.08em">Categories</h6>
                <ul class="list-unstyled small">
                    <c:forEach var="cat" items="${allCategories}">
                        <li class="mb-1">
                            <a href="${pageContext.request.contextPath}/shop?categoryId=${cat.id}"
                               class="text-decoration-none text-secondary">
                                ${fn:escapeXml(cat.name)}
                            </a>
                        </li>
                    </c:forEach>
                </ul>
            </div>

            <!-- Account + Contact -->
            <div class="col-lg-4">
                <h6 class="fw-semibold mb-3 text-uppercase text-muted"
                    style="font-size:.75rem;letter-spacing:.08em">Account</h6>
                <ul class="list-unstyled small mb-4">
                    <li class="mb-1">
                        <a href="${pageContext.request.contextPath}/auth/login"
                           class="text-decoration-none text-secondary">Login</a>
                    </li>
                    <li class="mb-1">
                        <a href="${pageContext.request.contextPath}/auth/register"
                           class="text-decoration-none text-secondary">Register</a>
                    </li>
                    <li class="mb-1">
                        <a href="${pageContext.request.contextPath}/orders/my-orders"
                           class="text-decoration-none text-secondary">My Orders</a>
                    </li>
                </ul>

                <h6 class="fw-semibold mb-2 text-uppercase text-muted"
                    style="font-size:.75rem;letter-spacing:.08em">Contact</h6>
                <ul class="list-unstyled small text-secondary">
                    <li class="mb-1"><i class="bi bi-envelope me-1"></i>support@techparts.tn</li>
                    <li class="mb-1"><i class="bi bi-telephone me-1"></i>+216 71 000 000</li>
                    <li class="mb-1"><i class="bi bi-geo-alt me-1"></i>Avenue Habib Bourguiba, Tunis</li>
                </ul>
            </div>
        </div>

        <hr class="border-secondary my-4">
        <div class="text-center text-muted small">
            &copy; 2026 TechParts Store. Tous droits réservés.
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
