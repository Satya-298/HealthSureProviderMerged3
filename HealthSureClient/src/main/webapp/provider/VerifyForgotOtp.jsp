<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsf/core" prefix="f" %>
<%@ taglib uri="http://java.sun.com/jsf/html" prefix="h" %>
<f:view>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8"/>
    <title>Verify OTP Reset Password</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"/>

    <style>
      body {
        background: #f8f9fa;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      }
      .card {
        border-radius: 1rem;
        background-color: #ffffff;
        box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
        padding: 2rem;
      }
      .card-title {
        font-size: 1.5rem;
        font-weight: 700;
        color: #343a40;
      }
      .form-label {
        font-size: 0.95rem;
        font-weight: 600;
      }
      .form-control {
        font-size: 1rem;
      }
      .form-text {
        font-size: .85rem;
        color: #6c757d;
        margin-top: .25rem;
      }
      .error {
        color: #e3342f;
        font-size: 0.875rem;
      }
      .btn-primary {
        background: #007bff;
        border: none;
        font-weight: 600;
        padding: 0.75rem;
        font-size: 1rem;
        transition: background-color 0.3s ease;
      }
      .btn-primary:hover {
        background: #0069d9;
      }
      .btn-link {
        color: #007bff;
        text-decoration: none;
      }
      input:focus, .form-control:focus {
        border-color: #007bff;
        box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25);
      }
      #successPopup {
        opacity: 1;
        transition: opacity 1s ease-in-out;
      }
      #successPopup.fade-out {
        opacity: 0;
      }
    </style>
  </head>

  <body>
    <h:form id="resetForm">
      <div class="container py-5">
        <div class="row justify-content-center">
          <div class="col-lg-5 col-md-7 col-sm-10 col-12">
            <div class="card">

              <h2 class="card-title text-center mb-4">Reset Your Password</h2>
              <h:messages globalOnly="true" layout="list" styleClass="error mb-3"/>

              <!-- Hidden Email -->
              <h:inputText id="email" value="#{providerController.email}" readonly="true" rendered="false" />

              <!-- OTP -->
              <div class="form-group">
                <h:outputLabel for="otp" value="OTP Code" styleClass="form-label"/>
                <h:inputText id="otp" value="#{providerController.otp}" styleClass="form-control"/>
                <h:message for="otp" styleClass="error mt-1"/>
                <small class="form-text">Enter the 6-digit code we emailed you.</small>
                <div id="countdown" class="mt-2 text-center text-danger">
                  ⏳ Time remaining: <span id="minutes">02</span>:<span id="seconds">00</span>
                </div>
                <div id="resendContainer" class="mt-2 text-center text-danger" style="display:none;">
                  <h:commandLink value="Resend OTP" action="#{providerController.resendOtps}" styleClass="btn btn-link text-danger btn-sm"/>
                </div>
                <h:inputHidden id="expiry" value="#{providerController.otpExpiryMillis}" />
              </div>

              <!-- New Password + Strength Meter -->
              <div class="form-group">
                <h:outputLabel for="newPwd" value="New Password" styleClass="form-label"/>
                <h:inputSecret id="newPwd" value="#{providerController.newPassword}" styleClass="form-control" onkeyup="checkStrength(this.value);"/>
                <h:message for="newPwd" styleClass="error mt-1"/>
                <small class="form-text">Use 8–12 characters with symbols, digits & uppercase.</small>

                <div class="progress mt-2">
                  <div id="strengthBar" class="progress-bar" role="progressbar" style="width: 0%;" aria-valuenow="0"
                       aria-valuemin="0" aria-valuemax="100">Strength</div>
                </div>
                <small class="form-text font-weight-bold" id="pwdTip"></small>
              </div>

              <!-- Confirm Password -->
              <div class="form-group">
                <h:outputLabel for="confirmPwd" value="Confirm Password" styleClass="form-label"/>
                <h:inputSecret id="confirmPwd" value="#{providerController.confirmPassword}" styleClass="form-control"/>
                <h:message for="confirmPwd" styleClass="error mt-1"/>
              </div>

              <!-- Submit Button -->
              <div class="form-group">
                <h:commandButton value="Reset Password" action="#{providerController.verifyOtpAndReset}" styleClass="btn btn-primary btn-block"/>
              </div>

              <!-- Back to Login -->
                            <!-- Success Message -->
             <h:panelGroup rendered="#{providerController.resetSuccess}">
            <div id="successPopup" class="alert alert-success text-center mt-4" role="alert">
           ✅ Password updated successfully. Redirecting to login page
          </div>
          <script>
          setTimeout(() => {
          document.getElementById('successPopup').classList.add('fade-out');
          }, 2500); // Optional fade-out before redirect

         setTimeout(() => {
         window.location.href = 'ResetSucces.jsf?faces-redirect=true';
        }, 3000); // Redirect after 3 seconds
        </script>
        </h:panelGroup>

            </div>
          </div>
        </div>
      </div>
    </h:form>

    <!-- Countdown Script -->
    <script>
      function pad(n){ return n<10 ? '0'+n : n; }
      window.onload = function(){
        const expiryEl = document.getElementById('resetForm:expiry');
        if (!expiryEl) return;
        let secs = Math.floor((parseInt(expiryEl.value,10) - Date.now())/1000);
        secs = secs > 0 ? secs : 0;

        const minS = document.getElementById('minutes'),
              secS = document.getElementById('seconds'),
              cd = document.getElementById('countdown'),
              rs = document.getElementById('resendContainer');

        const timer = setInterval(function(){
          if (secs <= 0) {
            clearInterval(timer);
            cd.style.display = 'none';
            rs.style.display = 'block';
          } else {
            minS.textContent = pad(Math.floor(secs / 60));
            secS.textContent = pad(secs % 60);
            secs--;
          }
        }, 1000);
      };
    </script>

    <!-- Strength Meter -->
    <script>
      function checkStrength(password) {
        const bar = document.getElementById("strengthBar");
        const tip = document.getElementById("pwdTip");

        let strength = 0;
        if (password.length >= 8) strength += 25;
        if (/[A-Z]/.test(password)) strength += 25;
        if (/[0-9]/.test(password)) strength += 25;
        if (/[^A-Za-z0-9]/.test(password)) strength += 25;

        bar.style.width = strength + "%";
        bar.setAttribute("aria-valuenow", strength);

        if (strength < 50) {
          bar.className = "progress-bar bg-danger";
          bar.textContent = "Weak";
          tip.textContent = "Try adding uppercase letters, numbers, or symbols.";
        } else if (strength < 75) {
          bar.className = "progress-bar bg-warning";
          bar.textContent = "Moderate";
          tip.textContent = "Almost strong—consider a longer password.";
        } else {
          bar.className = "progress-bar bg-success";
          bar.textContent = "Strong";
          tip.textContent = "Looks solid. Great job!";
        }
      }
    </script>

    <!-- Bootstrap Scripts -->
  <!-- Bootstrap Scripts -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
  </body>
</html>
</f:view>