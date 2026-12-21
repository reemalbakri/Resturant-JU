<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Contact.aspx.vb" Inherits="advsoft.Contact" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>التواصل مع المطعم</title>
     <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"
          rel="stylesheet" />
    <style>

        body {
            margin: 0;
            background: #f4f6f9;
            font-family: 'Segoe UI', sans-serif;
            direction: rtl;
        }
         .navbar {
    height: 90px;
    background: white;
    border-bottom: 1px solid #eee;

    display: flex;
    align-items: center;
    justify-content: center;

    padding: 0 80px;
}
        .logo {
            width: 55px;
            height: 55px;
            object-fit: contain;
            margin-left: 45px;
        }

        .nav-links {
            display: flex;
            gap: 48px;
            align-items: center;
        }

        .nav-links a {
            text-decoration: none;
            color: #4b3731;
            font-size: 17px;
            font-weight: 600;
        }

        .nav-links a:hover {
            color: #c52d16;
        }

        .logout {
            margin-right: auto;
        }

        .container {
            width: 90%;
            max-width: 800px;
            margin: 50px auto;
        }

        .contact-box {
            background: white;
            border-radius: 15px;
            padding: 40px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.10);
        }

        .title {
            text-align: center;
            color: #B51C00;
            font-size: 32px;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .description {
            text-align: center;
            color: #777;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #333;
        }

        .form-input {
            width: 100%;
            box-sizing: border-box;
            padding: 13px;
            border: 1px solid #ccc;
            border-radius: 7px;
            font-size: 16px;
            font-family: 'Segoe UI', sans-serif;
        }

        .form-input:focus {
            outline: none;
            border-color: #0b6e3d;
        }

        .message-input {
            min-height: 160px;
            resize: vertical;
        }

        .required {
            color: #c62828;
        }

        .send-button {
            width: 100%;
            padding: 14px;
            background: #B51C00;
            color: white;
            border: none;
            border-radius: 7px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
        }

        .send-button:hover {
            background: #B51C00;
        }

        .success-message {
            display: block;
            margin-top: 20px;
            padding: 15px;
            background: #e8f5e9;
            color: #0b6e3d;
            border-radius: 7px;
            text-align: center;
            font-weight: bold;
        }

        .error-message {
            display: block;
            margin-top: 20px;
            padding: 15px;
            background: #ffebee;
            color: #c62828;
            border-radius: 7px;
            text-align: center;
            font-weight: bold;
        }

        .back {
            text-align: center;
            margin-top: 20px;
        }

        .back a {
            color: #B51C00;
            text-decoration: none;
            font-weight: bold;
        }
        
        .footer {
            border-top: 1px solid #eeeeee;
            min-height: 75px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 70px;
            direction: rtl;
        }

        .footer-links {
            display: flex;
            gap: 40px;
            align-items: center;
        }

        .footer-links a {
            text-decoration: none;
            color: #333;
            font-size: 16px;
            font-weight: 500;
            transition: 0.3s;
        }

        .footer-links a:hover {
            color: #9c2d17;
        }

        .footer-links .active {
            color: #9c2d17;
            font-weight: bold;
        }

        .social-links {
            display: flex;
            gap: 25px;
            direction: ltr;
        }

        .social-links a {
            color: #111;
            font-size: 34px;
            transition: 0.3s;
        }

        .social-links a:hover {
            color: #9c2d17;
            transform: scale(1.1);
        }
    </style>

</head>

<body>

<form id="form1" runat="server">
    <div class="navbar">

        <img src="University_of_Jordan_Logo.svg.jpeg"
             class="logo"
             onerror="this.style.display='none';" />

        <div class="nav-links">

            <a href="Home.aspx">الرئيسية</a>

            <a href="About.aspx">عن المطعم</a>

            <a href="Rules.aspx">الأنظمة والقوانين</a>

            <a href="notificatons.aspx">الإشعارات</a>

            <a href="Login.aspx"
               class="logout">
                تسجيل الخروج
            </a>

        </div>

    </div>

    <div class="container">

        <div class="contact-box">

            <div class="title">
                التواصل مع المطعم
            </div>

            <div class="description">
                إذا كان لديك أي استفسار أو ملاحظة، يمكنك التواصل معنا من خلال النموذج التالي.
            </div>


            <!-- FULL NAME -->

            <div class="form-group">

                <label class="form-label">
                    الاسم الكامل
                    <span class="required">*</span>
                </label>

                <asp:TextBox
                    ID="txtFullName"
                    runat="server"
                    CssClass="form-input"
                    placeholder="أدخل اسمك الكامل">
                </asp:TextBox>

            </div>


            <!-- UNIVERSITY EMAIL -->

            <div class="form-group">

                <label class="form-label">
                    الإيميل الجامعي
                    <span class="required">*</span>
                </label>

                <asp:TextBox
                    ID="txtEmail"
                    runat="server"
                    CssClass="form-input"
                    TextMode="Email"
                    placeholder="example@ju.edu.jo">
                </asp:TextBox>

            </div>


            <!-- MESSAGE -->

            <div class="form-group">

                <label class="form-label">
                    رسالتك
                    <span class="required">*</span>
                </label>

                <asp:TextBox
                    ID="txtMessage"
                    runat="server"
                    CssClass="form-input message-input"
                    TextMode="MultiLine"
                    placeholder="اكتب رسالتك هنا...">
                </asp:TextBox>

            </div>


            <!-- SEND -->

            <asp:Button
                ID="btnSend"
                runat="server"
                Text="إرسال الرسالة"
                CssClass="send-button"
                OnClick="btnSend_Click" />


            <asp:Label
                ID="lblMessage"
                runat="server">
            </asp:Label>


            <div class="back">

                <a href="Menu.aspx">
                    العودة إلى القائمة
                </a>

            </div>

        </div>

    </div>
     <!-- FOOTER -->

            <div class="footer">

                <!-- Social Media -->

                <div class="social-links">

                    <!-- Facebook -->
                    <a href="https://web.facebook.com/imadmansour01?rdid=hK8PFXhBhehebvfP&share_url=https%3A%2F%2Fweb.facebook.com%2Fshare%2F1C4q6WPrk2%2F%3F_rdc%3D1%26_rdr#"
                       target="_blank"
                       title="Facebook">
                        <i class="fa-brands fa-facebook"></i>
                    </a>


                    <!-- Twitter / X -->
                    <a href="https://units.ju.edu.jo/ar/restaurantUnit/Home.aspx"
                       target="_blank"
                       title="Twitter">
                        <i class="fa-brands fa-twitter"></i>
                    </a>

                </div>


                <!-- Footer Pages -->

                <div class="footer-links">

                    <a href="policy.aspx" class="active">
                        سياسة الخصوصية
                    </a>

                    <a href="Contact.aspx">
                        اتصل بنا
                    </a>

                </div>

            </div>

</form>

</body>

</html>