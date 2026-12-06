<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sign In | TechParts Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        * { box-sizing: border-box; }

        body {
            min-height: 100vh;
            margin: 0;
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            background: #f0f2f5;
            display: flex;
            flex-direction: column;
        }

        /* ── Split layout ── */
        .auth-wrapper {
            flex: 1;
            display: flex;
            min-height: 100vh;
        }

        /* Left panel — branding */
        .auth-left {
            flex: 1;
            background: linear-gradient(145deg, #0d0d1a 0%, #1a1a2e 40%, #0d6efd 100%);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 3rem;
            color: #fff;
            position: relative;
            overflow: hidden;
        }

        .auth-left::before {
            content: '';
            position: absolute;
            width: 500px; height: 500px;
            border-radius: 50%;
            background: rgba(13,110,253,.15);
            top: -100px; right: -100px;
        }

        .auth-left::after {
            content: '';
            position: absolute;
            width: 300px; height: 300px;
            border-radius: 50%;
            background: rgba(255,255,255,.05);
            bottom: -50px; left: -50px;
        }

        .auth-left-content { position: relative; z-index: 1; text-align: center; max-width: 400px; }

        .brand-logo {
            font-size: 2.2rem;
            font-weight: 800;
            letter-spacing: -1px;
            margin-bottom: 1rem;
        }

        .brand-logo i { color: #4d9fff; }

        .auth-left h2 {
            font-size: 1.75rem;
            font-weight: 700;
            margin-bottom: .75rem;
            line-height: 1.2;
        }

        .auth-left p {
            color: rgba(255,255,255,.7);
            font-size: .95rem;
            line-height: 1.6;
        }

        .feature-list {
            list-style: none;
            padding: 0;
            margin: 2rem 0 0;
            text-align: left;
        }

        .feature-list li {
            display: flex;
            align-items: center;
            gap: .75rem;
            padding: .5rem 0;
            color: rgba(255,255,255,.85);
            font-size: .9rem;
        }

        .feature-list li i {
            width: 28px; height: 28px;
            background: rgba(255,255,255,.1);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            font-size: .8rem;
            color: #4d9fff;
        }

        /* Right panel — form */
        .auth-right {
            width: 480px;
            flex-shrink: 0;
            background: #fff;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 3rem 2.5rem;
            overflow-y: auto;
        }

        .auth-right h1 {
            font-size: 1.6rem;
            font-weight: 700;
            color: #1a1a2e;
            margin-bottom: .25rem;
        }

        .auth-right .subtitle {
            color: #6c757d;
            font-size: .9rem;
            margin-bottom: 2rem;
        }

        .form-label {
            font-weight: 600;
            font-size: .85rem;
            color: #344054;
            margin-bottom: .4rem;
        }

        .form-control {
            height: 46px;
            border: 1.5px solid #d0d5dd;
            border-radius: 8px;
            font-size: .95rem;
            padding: .5rem 1rem;
            transition: border-color .2s, box-shadow .2s;
        }

        .form-control:focus {
            border-color: #0d6efd;
            box-shadow: 0 0 0 3px rgba(13,110,253,.12);
        }

        .input-group .form-control { border-right: none; }

        .input-group-text {
            background: #fff;
            border: 1.5px solid #d0d5dd;
            border-left: none;
            border-radius: 0 8px 8px 0;
            cursor: pointer;
            color: #6c757d;
            transition: color .2s;
        }

        .input-group-text:hover { color: #0d6efd; }

        .btn-signin {
            height: 48px;
            font-weight: 600;
            font-size: 1rem;
            border-radius: 8px;
            background: #0d6efd;
            border: none;
            transition: background .2s, transform .1s;
        }

        .btn-signin:hover { background: #0b5ed7; transform: translateY(-1px); }
        .btn-signin:active { transform: translateY(0); }

        .divider {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin: 1.5rem 0;
            color: #adb5bd;
            font-size: .85rem;
        }

        .divider::before,
        .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: #e9ecef;
        }

        .alert-error {
            background: #fff2f2;
            border: 1px solid #fecaca;
            border-radius: 8px;
            color: #dc2626;
            padding: .75rem 1rem;
            font-size: .875rem;
            display: flex;
            align-items: center;
            gap: .5rem;
            margin-bottom: 1.25rem;
        }

        .alert-success-bar {
            background: #f0fdf4;
            border: 1px solid #bbf7d0;
            border-radius: 8px;
            color: #16a34a;
            padding: .75rem 1rem;
            font-size: .875rem;
            display: flex;
            align-items: center;
            gap: .5rem;
            margin-bottom: 1.25rem;
        }

        .register-link {
            text-align: center;
            margin-top: 1.5rem;
            font-size: .9rem;
            color: #6c757d;
        }

        .register-link a {
            color: #0d6efd;
            font-weight: 600;
            text-decoration: none;
        }

        .register-link a:hover { text-decoration: underline; }

        /* Demo box */
        .demo-box {
            background: #f8f9ff;
            border: 1px dashed #b8c5f5;
            border-radius: 8px;
            padding: .875rem 1rem;
            margin-top: 1.5rem;
        }

        .demo-box .demo-title {
            font-size: .78rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .05em;
            color: #0d6efd;
            margin-bottom: .5rem;
        }

        .demo-box .demo-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: .3rem 0;
            font-size: .82rem;
            border-bottom: 1px solid #e8edff;
        }

        .demo-box .demo-row:last-child { border-bottom: none; }

        .demo-box .demo-label {
            color: #6c757d;
            display: flex;
            align-items: center;
            gap: .4rem;
        }

        .demo-box .demo-creds {
            font-family: monospace;
            color: #344054;
            font-size: .8rem;
        }

        .use-btn {
            border: none;
            background: #e8edff;
            color: #0d6efd;
            font-size: .75rem;
            font-weight: 600;
            padding: .2rem .5rem;
            border-radius: 4px;
            cursor: pointer;
            transition: background .15s;
        }

        .use-btn:hover { background: #c7d7ff; }

        /* Responsive */
        @media (max-width: 768px) {
            .auth-left { display: none; }
            .auth-right { width: 100%; padding: 2rem 1.5rem; }
        }
    </style>
</head>
<body>

<div class="auth-wrapper">

    <!-- Left branding panel -->
    <div class="auth-left">
        <div class="auth-left-content">
            <div class="brand-logo">
                <i class="bi bi-cpu-fill"></i> TechParts
            </div>
            <h2>Your PC Build Starts Here</h2>
            <p>Shop the latest CPUs, GPUs, RAM, storage and peripherals from top brands — all in one place.</p>

            <ul class="feature-list">
                <li>
                    <i class="bi bi-shield-check"></i>
                    Secure checkout with SSL encryption
                </li>
                <li>
                    <i class="bi bi-truck"></i>
                    Free shipping on orders over $50
                </li>
                <li>
                    <i class="bi bi-arrow-return-left"></i>
                    30-day hassle-free returns
                </li>
                <li>
                    <i class="bi bi-headset"></i>
                    24/7 technical support
                </li>
            </ul>
        </div>
    </div>

    <!-- Right form panel -->
    <div class="auth-right">

        <!-- Mobile logo -->
        <div class="d-md-none text-center mb-4">
            <a href="${pageContext.request.contextPath}/" class="text-decoration-none">
                <span style="font-size:1.5rem;font-weight:800;color:#1a1a2e">
                    <i class="bi bi-cpu-fill text-primary"></i> TechParts
                </span>
            </a>
        </div>

        <h1>Welcome back</h1>
        <p class="subtitle">Sign in to your account to continue shopping</p>

        <!-- Error alert -->
        <c:if test="${param.error != null}">
            <div class="alert-error">
                <i class="bi bi-exclamation-circle-fill"></i>
                Incorrect email or password. Please try again.
            </div>
        </c:if>

        <!-- Logout success -->
        <c:if test="${param.logout != null}">
            <div class="alert-success-bar">
                <i class="bi bi-check-circle-fill"></i>
                You have been signed out successfully.
            </div>
        </c:if>

        <!-- Registration success -->
        <c:if test="${not empty successMessage}">
            <div class="alert-success-bar">
                <i class="bi bi-check-circle-fill"></i>
                ${fn:escapeXml(successMessage)}
            </div>
        </c:if>

        <!-- Login form -->
        <form action="${pageContext.request.contextPath}/auth/login" method="post" id="loginForm">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

            <div class="mb-3">
                <label for="email" class="form-label">Email address</label>
                <input type="email" id="email" name="email" class="form-control"
                       placeholder="you@example.com" required autofocus
                       value="${fn:escapeXml(param.email)}">
            </div>

            <div class="mb-4">
                <div class="d-flex justify-content-between align-items-center mb-1">
                    <label for="password" class="form-label mb-0">Password</label>
                </div>
                <div class="input-group">
                    <input type="password" id="password" name="password"
                           class="form-control" placeholder="Enter your password" required>
                    <span class="input-group-text" onclick="togglePassword('password', this)"
                          title="Show/hide password">
                        <i class="bi bi-eye"></i>
                    </span>
                </div>
            </div>

            <button type="submit" class="btn btn-primary btn-signin w-100">
                Sign In <i class="bi bi-arrow-right ms-1"></i>
            </button>
        </form>

        <div class="divider">or</div>

        <a href="${pageContext.request.contextPath}/auth/register"
           class="btn btn-outline-secondary w-100"
           style="height:48px;font-weight:600;border-radius:8px;font-size:.95rem;display:flex;align-items:center;justify-content:center;gap:.5rem">
            <i class="bi bi-person-plus"></i> Create an account
        </a>

        <div class="register-link">
            Back to <a href="${pageContext.request.contextPath}/">store homepage</a>
        </div>

       

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
function togglePassword(fieldId, btn) {
    const input = document.getElementById(fieldId);
    const icon = btn.querySelector('i');
    if (input.type === 'password') {
        input.type = 'text';
        icon.className = 'bi bi-eye-slash';
    } else {
        input.type = 'password';
        icon.className = 'bi bi-eye';
    }
}

function fillCredentials(email, password) {
    document.getElementById('email').value = email;
    document.getElementById('password').value = password;
}
</script>
</body>
</html>
