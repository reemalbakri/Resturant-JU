<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Login.aspx.vb" Inherits="advsoft.Login" %>

<!DOCTYPE html>
<html>
<head>
    <title>تسجيل دخول</title>
    <style>
        body {
            margin: 0;
            font-family: Arial;
            background: url('ju.jpeg') no-repeat center center fixed;
            background-size: cover;
        }

        .login-container {
            width: 100%;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .login-form {
            width: 350px;
            background-color: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 4px 15px rgba(0,0,0,0.2);
            text-align: center;
        }

        .login-form h2 {
            margin-bottom: 20px;
            color: #0b6e3d;
        }

        .input, .dropdown {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
            border-radius: 5px;
            border: 1px solid #ccc;
            font-size: 16px;
        }

        .btn {
            padding: 10px 25px;
            background-color: #007ACC;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            transition: 0.3s;
        }

        .btn:hover {
            background-color: #005F99;
        }

        .error {
            color: red;
            margin-bottom: 10px;
        }

        a {
            color: #007ACC;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="login-container">
            <div class="login-form">
                <h2>تسجيل الدخول</h2>

                <asp:Label ID="lblError" runat="server" CssClass="error"></asp:Label><br />

                <asp:TextBox ID="txtEmail" runat="server" CssClass="input" Placeholder="الايميل"></asp:TextBox><br />
                <asp:TextBox ID="txtPassword" runat="server" CssClass="input" TextMode="Password" Placeholder="كلمة السر"></asp:TextBox><br />

                <!-- DropDownList لتحديد نوع الحساب -->
                <asp:DropDownList ID="ddlAccountType" runat="server" CssClass="dropdown">
                    <asp:ListItem Text="User" Value="User" Selected="True"></asp:ListItem>
                    <asp:ListItem Text="Admin" Value="Admin"></asp:ListItem>
                     <asp:ListItem Text="Casher" Value="Casher"></asp:ListItem>
                </asp:DropDownList><br /><br />

                <asp:Button ID="btnLogin" runat="server" Text="تسجيل دخول" CssClass="btn" OnClick="btnLogin_Click" /><br /><br />

                <p>ليس لديك حساب؟ <a href="Register.aspx"> انشئ حساب هنا</a></p>
            </div>
        </div>
    </form>
</body>
</html>
