<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsf/core" prefix="f" %>
<%@ taglib uri="http://java.sun.com/jsf/html" prefix="h" %>

<f:view>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <title>Forgot Password</title>

  <!-- Font Awesome for icons -->
  <link
    rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css"
    crossorigin="anonymous"
  />

  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f0f4f8;
      display: flex;
      height: 100vh;
    }

    .container {
      display: flex;
      width: 100%;
    }

    .icon-section {
      flex: 1;
      background-color: #007bff;
      color: white;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      padding: 2rem;
    }

    .icon-section i {
      font-size: 4rem;
      margin-bottom: 1rem;
    }

    .icon-section h2 {
      font-size: 2rem;
      margin-bottom: 0.5rem;
    }

    .icon-section p {
      font-size: 1rem;
      text-align: center;
      max-width: 300px;
    }

    .form-section {
      flex: 1;
      background-color: white;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 2rem;
    }

    .form-box {
      width: 100%;
      max-width: 400px;
    }

    .form-box h2 {
      margin-bottom: 1rem;
      color: #343a40;
    }

    .form-box .subtitle {
      margin-bottom: 2rem;
      color: #6c757d;
    }

    .input-group {
      position: relative;
      margin-bottom: 1.5rem;
    }

    .input-group i.prefix {
      position: absolute;
      top: 50%;
      left: 10px;
      transform: translateY(-50%);
      color: #007bff;
    }

    .input-group input {
      width: 100%;
      padding: 0.75rem 0.75rem 0.75rem 2.5rem;
      border: 1px solid #ced4da;
      border-radius: 0.375rem;
      font-size: 1rem;
    }

    .btn-wrapper {
      margin-top: 1rem;
    }

    .btn {
      width: 100%;
      padding: 0.75rem;
      background-color: #007bff;
      color: white;
      border: none;
      border-radius: 0.375rem;
      font-weight: 600;
      cursor: pointer;
    }

    .btn:hover {
      background-color: #0069d9;
    }

    .link {
      display: block;
      margin-top: 1rem;
      text-align: center;
      color: #007bff;
      text-decoration: none;
    }

    .link:hover {
      text-decoration: underline;
    }

    .error-message {
      color: #e3342f;
      font-size: 0.875rem;
      margin-top: 0.25rem;
    }
  </style>
</head>

<body>
  <div class="container">
    <!-- Left Section -->
    <div class="icon-section">
      <i class="fas fa-key"></i>
      <h2>Reset Password</h2>
      <p>Securely recover your Infinite HealthSure account</p>
    </div>

    <!-- Right Section -->
    <div class="form-section">
      <div class="form-box">
        <h:form id="forgotForm">
          <h2>Forgot Password</h2>
          <div class="subtitle">Enter your registered email to receive an OTP</div>

          <h:messages globalOnly="true" layout="list" styleClass="error-message" />

          <div class="input-group">
            <i class="fas fa-envelope prefix"></i>
            <h:inputText id="email"
                         value="#{providerController.email}"
                         required="true"
                         requiredMessage="please enter the email"
                         styleClass="form-control" />
            <h:message for="email" styleClass="error-message" />
          </div>

          <div class="btn-wrapper">
            <h:commandButton value="Send OTP"
                             action="#{providerController.sendForgotOtp}"
                             styleClass="btn" />
          </div>

          <h:outputLink value="Login.jsp" styleClass="link">Back to Login</h:outputLink>
        </h:form>
      </div>
    </div>
  </div>
</body>
</html>
</f:view>
