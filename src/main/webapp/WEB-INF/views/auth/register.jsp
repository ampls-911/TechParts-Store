<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Create Account | TechParts Store</title>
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

        .auth-wrapper {
            flex: 1;
            display: flex;
            min-height: 100vh;
        }

        /* Left panel */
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

        .auth-left h2 { font-size: 1.75rem; font-weight: 700; margin-bottom: .75rem; }
        .auth-left p { color: rgba(255,255,255,.7); font-size: .95rem; line-height: 1.6; }

        .steps-list {
            list-style: none;
            padding: 0;
            margin: 2rem 0 0;
            text-align: left;
        }

        .steps-list li {
            display: flex;
            align-items: flex-start;
            gap: .875rem;
            padding: .6rem 0;
            color: rgba(255,255,255,.85);
            font-size: .9rem;
        }

        .step-num {
            width: 28px; height: 28px;
            background: rgba(77,159,255,.3);
            border: 1px solid rgba(77,159,255,.5);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            font-size: .75rem;
            font-weight: 700;
            color: #4d9fff;
        }

        /* Right panel */
        .auth-right {
            width: 520px;
            flex-shrink: 0;
            background: #fff;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 2.5rem 2.5rem;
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
            margin-bottom: 1.75rem;
        }

        .form-label {
            font-weight: 600;
            font-size: .85rem;
            color: #344054;
            margin-bottom: .4rem;
        }

        .form-control {
            height: 44px;
            border: 1.5px solid #d0d5dd;
            border-radius: 8px;
            font-size: .9rem;
            padding: .5rem 1rem;
            transition: border-color .2s, box-shadow .2s;
        }

        .form-control:focus {
            border-color: #0d6efd;
            box-shadow: 0 0 0 3px rgba(13,110,253,.12);
        }

        .form-control.is-invalid { border-color: #dc3545; }

        .invalid-feedback { font-size: .8rem; color: #dc3545; margin-top: .25rem; }

        .input-group .form-control { border-right: none; height: 44px; }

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

        .input-group.is-invalid-group .form-control,
        .input-group.is-invalid-group .input-group-text {
            border-color: #dc3545;
        }

        .password-strength {
            margin-top: .4rem;
        }

        .strength-bar {
            height: 4px;
            border-radius: 2px;
            background: #e9ecef;
            overflow: hidden;
            margin-bottom: .25rem;
        }

        .strength-fill {
            height: 100%;
            border-radius: 2px;
            transition: width .3s, background .3s;
            width: 0;
        }

        .strength-text { font-size: .75rem; color: #6c757d; }

        .optional-badge {
            font-size: .72rem;
            font-weight: 500;
            color: #adb5bd;
            background: #f8f9fa;
            border: 1px solid #dee2e6;
            border-radius: 4px;
            padding: 1px 6px;
            margin-left: .4rem;
            vertical-align: middle;
        }

        .btn-register {
            height: 48px;
            font-weight: 600;
            font-size: 1rem;
            border-radius: 8px;
            background: #0d6efd;
            border: none;
            transition: background .2s, transform .1s;
        }

        .btn-register:hover { background: #0b5ed7; transform: translateY(-1px); }
        .btn-register:active { transform: translateY(0); }

        .terms-text {
            font-size: .78rem;
            color: #adb5bd;
            text-align: center;
            margin-top: .75rem;
            line-height: 1.5;
        }

        .login-link {
            text-align: center;
            margin-top: 1.25rem;
            font-size: .9rem;
            color: #6c757d;
            padding-top: 1.25rem;
            border-top: 1px solid #f0f0f0;
        }

        .login-link a {
            color: #0d6efd;
            font-weight: 600;
            text-decoration: none;
        }

        .login-link a:hover { text-decoration: underline; }

        .section-divider {
            font-size: .72rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .06em;
            color: #adb5bd;
            margin: 1.25rem 0 .875rem;
            display: flex;
            align-items: center;
            gap: .75rem;
        }

        .section-divider::before,
        .section-divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: #f0f0f0;
        }

        @media (max-width: 768px) {
            .auth-left { display: none; }
            .auth-right { width: 100%; padding: 1.5rem; }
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
            <h2>Start Building Today</h2>
            <p>Join thousands of PC builders who trust TechParts for their component needs.</p>

            <ul class="steps-list">
                <li>
                    <span class="step-num">1</span>
                    Create your free account in under a minute
                </li>
                <li>
                    <span class="step-num">2</span>
                    Browse 30+ premium components from top brands
                </li>
                <li>
                    <span class="step-num">3</span>
                    Add items to cart and checkout securely
                </li>
                <li>
                    <span class="step-num">4</span>
                    Track your orders from your personal dashboard
                </li>
            </ul>
        </div>
    </div>

    <!-- Right form panel -->
    <div class="auth-right">

        <!-- Mobile logo -->
        <div class="d-md-none text-center mb-3">
            <a href="${pageContext.request.contextPath}/" class="text-decoration-none">
                <span style="font-size:1.5rem;font-weight:800;color:#1a1a2e">
                    <i class="bi bi-cpu-fill text-primary"></i> TechParts
                </span>
            </a>
        </div>

        <h1>Create your account</h1>
        <p class="subtitle">Fill in your details to get started — it's free</p>

        <form:form action="${pageContext.request.contextPath}/auth/register"
                   method="post" modelAttribute="registerDTO" id="registerForm">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

            <!-- Name row -->
            <div class="row g-3 mb-3">
                <div class="col-6">
                    <label class="form-label">First Name</label>
                    <form:input path="firstName" cssClass="form-control"
                               placeholder="John"
                               cssErrorClass="form-control is-invalid"/>
                    <form:errors path="firstName" cssClass="invalid-feedback d-block"/>
                </div>
                <div class="col-6">
                    <label class="form-label">Last Name</label>
                    <form:input path="lastName" cssClass="form-control"
                               placeholder="Doe"
                               cssErrorClass="form-control is-invalid"/>
                    <form:errors path="lastName" cssClass="invalid-feedback d-block"/>
                </div>
            </div>

            <!-- Email -->
            <div class="mb-3">
                <label class="form-label">Email address</label>
                <form:input path="email" cssClass="form-control" type="email"
                           placeholder="you@example.com"
                           cssErrorClass="form-control is-invalid"/>
                <form:errors path="email" cssClass="invalid-feedback d-block"/>
            </div>

            <!-- Password -->
            <div class="mb-3">
                <label class="form-label">Password <span style="color:#adb5bd;font-weight:400;font-size:.8rem">— min 8 characters</span></label>
                <div class="input-group" id="passwordGroup">
                    <form:password path="password" cssClass="form-control"
                                  placeholder="Create a strong password"
                                  id="passwordInput"
                                  cssErrorClass="form-control is-invalid"/>
                    <span class="input-group-text" onclick="togglePassword('passwordInput', this)">
                        <i class="bi bi-eye"></i>
                    </span>
                </div>
                <form:errors path="password" cssClass="invalid-feedback d-block"/>
                <div class="password-strength" id="strengthContainer" style="display:none">
                    <div class="strength-bar"><div class="strength-fill" id="strengthFill"></div></div>
                    <span class="strength-text" id="strengthText"></span>
                </div>
            </div>

            <!-- Optional section -->
            <div class="section-divider">Optional details</div>

            <!-- Phone -->
            <div class="mb-3">
                <label class="form-label">Phone <span class="optional-badge">optional</span></label>
                <form:input path="phone" cssClass="form-control"
                           placeholder="+216 55 000 000"/>
            </div>

            <!-- Address -->
            <div class="mb-4">
                <label class="form-label">
                    Shipping Address <span class="optional-badge">optional</span>
                    <span style="font-size:.75rem;color:#adb5bd;font-weight:400"> — pre-fills at checkout</span>
                </label>
                <form:input path="address" cssClass="form-control"
                           placeholder="12 Rue de Carthage, Tunis, 1002, Tunisie"/>
            </div>

            <!-- Submit -->
            <button type="submit" class="btn btn-primary btn-register w-100">
                Create Account <i class="bi bi-arrow-right ms-1"></i>
            </button>

            <p class="terms-text">
                By creating an account you agree to our
                <a href="#" class="text-muted">Terms of Service</a> and
                <a href="#" class="text-muted">Privacy Policy</a>.
            </p>
        </form:form>

        <div class="login-link">
            Already have an account?
            <a href="${pageContext.request.contextPath}/auth/login">Sign in</a>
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

// Live password strength indicator
document.getElementById('passwordInput').addEventListener('input', function () {
    const val = this.value;
    const container = document.getElementById('strengthContainer');
    const fill = document.getElementById('strengthFill');
    const text = document.getElementById('strengthText');

    if (val.length === 0) {
        container.style.display = 'none';
        return;
    }

    container.style.display = 'block';

    let score = 0;
    if (val.length >= 8) score++;
    if (val.length >= 12) score++;
    if (/[A-Z]/.test(val)) score++;
    if (/[0-9]/.test(val)) score++;
    if (/[^A-Za-z0-9]/.test(val)) score++;

    const levels = [
        { label: 'Too short',  color: '#dc3545', width: '15%' },
        { label: 'Weak',       color: '#fd7e14', width: '30%' },
        { label: 'Fair',       color: '#ffc107', width: '55%' },
        { label: 'Good',       color: '#20c997', width: '75%' },
        { label: 'Strong',     color: '#198754', width: '100%' },
    ];

    const level = levels[Math.min(score, 4)];
    fill.style.width = level.width;
    fill.style.background = level.color;
    text.textContent = level.label;
    text.style.color = level.color;
});
</script>
</body>
</html>
