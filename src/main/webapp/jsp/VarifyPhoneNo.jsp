<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Email Verification</title>
    <style>
        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
        }

        .card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(12px);
            border-radius: 16px;
            padding: 40px;
            width: 400px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.25);
            text-align: center;
            color: #fff;
        }

        .card h2 {
            margin-bottom: 10px;
            font-size: 24px;
        }

        .card p {
            font-size: 14px;
            margin-bottom: 20px;
            opacity: 0.9;
        }

        input {
            width: 90%;
            padding: 12px;
            margin: 10px 0;
            border: none;
            border-radius: 10px;
            outline: none;
            font-size: 14px;
        }

        .btn {
            width: 95%;
            padding: 12px;
            margin-top: 12px;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn.send {
            background: #ff9800;
            color: white;
        }

        .btn.send:hover {
            background: #e68900;
        }

        .btn.verify {
            background: #4caf50;
            color: white;
        }

        .btn.verify:hover {
            background: #3e8e41;
        }

        .otp-input {
            letter-spacing: 5px;
            text-align: center;
            font-size: 20px;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="card">
        <h2>Phone no Verification</h2>
        <p>We will send a One Time Password (OTP) to your registered mobile no for verification.</p>

        <form action="VerifyPhoneServlet" method="post">
            <input type="email" name="email" placeholder="Enter your phone no" required>
            <button type="submit" name="sendOtp" class="btn send">Send OTP</button>

            <input type="text" name="otp" class="otp-input" placeholder="Enter OTP" maxlength="6">
            <button type="submit" name="verifyOtp" class="btn verify">Verify OTP</button>
        </form>
    </div>
</body>
</html>
