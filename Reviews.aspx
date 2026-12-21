<%@ Page Language="VB" AutoEventWireup="false" CodeBehind="Reviews.aspx.vb" Inherits="advsoft.Reviews" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>الآراء والتقييمات</title>

    <meta charset="utf-8" />
     <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"
          rel="stylesheet" />
    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Arial, sans-serif;
            background: #f5f5f5;
            direction: rtl;
        }

        /* ===== MENU BAR ===== */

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

  

        /* ===== HEADER ===== */

        .page-header {
            background: #B51C00;
            color: white;
            text-align: center;
            padding: 25px 20px;
        }

        .page-header h1 {
            margin: 0;
            font-size: 36px;
        }

        .page-header p {
            margin-top: 10px;
            font-size: 17px;
        }

        /* ===== CONTAINER ===== */

        .container {
            width: 90%;
            max-width: 750px;
            margin: 45px auto;
        }

        .review-card {
            background: white;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        .review-card h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
            color: #333;
        }

        .form-control {
            width: 100%;
            padding: 13px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 15px;
            font-family: inherit;
        }

        .form-control:focus {
            border-color: #f39c12;
            outline: none;
        }

        textarea.form-control {
            resize: vertical;
            min-height: 130px;
        }

        /* ===== STARS ===== */

        .stars-container {
            text-align: center;
            direction: ltr;
            margin: 20px 0;
        }

        .star-option {
            display: inline-block;
            margin: 0 4px;
        }

        .star-option input {
            display: none;
        }

        .star-option label {
            font-size: 42px;
            color: #ccc;
            cursor: pointer;
            transition: 0.2s;
        }

        .star-option input:checked + label {
            color: #f39c12;
        }

        .star-option label:hover {
            color: #f39c12;
        }

        /* ===== BUTTON ===== */

        .submit-btn {
            width: 100%;
            background: #B51C00;
            color: white;
            border: none;
            padding: 14px;
            border-radius: 6px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
        }

        .submit-btn:hover {
            background: #d68910;
        }

        /* ===== MESSAGE ===== */

        .message {
            display: block;
            text-align: center;
            margin-top: 20px;
            font-size: 16px;
            font-weight: bold;
        }

        /* ===== FOOTER ===== */

       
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

        @media (max-width: 900px) {

            .navbar {
                padding: 15px;
                flex-direction: column;
                gap: 10px;
            }

            .nav-links {
                flex-wrap: wrap;
                justify-content: center;
            }

        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <!-- MENU BAR -->

    <nav class="navbar">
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

    </nav>


    <!-- HEADER -->

    <div class="page-header">

        <h1>الآراء والتقييمات</h1>

        <p>
            شاركنا رأيك وساعدنا على تحسين خدماتنا
        </p>

    </div>


    <!-- REVIEW FORM -->

    <div class="container">

        <div class="review-card">

            <h2>
                ⭐ قيّم تجربتك معنا
            </h2>


            <!-- NAME -->

            <div class="form-group">

                <label for="txtName">
                    الاسم الكامل
                </label>

                <asp:TextBox
                    ID="txtName"
                    runat="server"
                    CssClass="form-control"
                    placeholder="أدخل اسمك الكامل">
                </asp:TextBox>

            </div>


            <!-- EMAIL -->

            <div class="form-group">

                <label for="txtEmail">
                    الإيميل الجامعي
                </label>

                <asp:TextBox
                    ID="txtEmail"
                    runat="server"
                    CssClass="form-control"
                    TextMode="Email"
                    placeholder="أدخل إيميلك الجامعي">
                </asp:TextBox>

            </div>


            <!-- RATING -->

            <div class="form-group">

                <label style="text-align:center;">
                    كم نجمة يستحقها المطعم؟
                </label>

                <div class="stars-container">

                    <div class="star-option">

                        <asp:RadioButton
                            ID="star1"
                            runat="server"
                            GroupName="Rating"
                            Text="" />

                        <label for="star1">★</label>

                    </div>

                    <div class="star-option">

                        <asp:RadioButton
                            ID="star2"
                            runat="server"
                            GroupName="Rating"
                            Text="" />

                        <label for="star2">★</label>

                    </div>

                    <div class="star-option">

                        <asp:RadioButton
                            ID="star3"
                            runat="server"
                            GroupName="Rating"
                            Text="" />

                        <label for="star3">★</label>

                    </div>

                    <div class="star-option">

                        <asp:RadioButton
                            ID="star4"
                            runat="server"
                            GroupName="Rating"
                            Text="" />

                        <label for="star4">★</label>

                    </div>

                    <div class="star-option">

                        <asp:RadioButton
                            ID="star5"
                            runat="server"
                            GroupName="Rating"
                            Text="" />

                        <label for="star5">★</label>

                    </div>

                </div>

            </div>


            <!-- COMMENT -->

            <div class="form-group">

                <label for="txtComment">
                    تعليقك
                </label>

                <asp:TextBox
                    ID="txtComment"
                    runat="server"
                    CssClass="form-control"
                    TextMode="MultiLine"
                    placeholder="اكتب رأيك عن تجربتك معنا...">
                </asp:TextBox>

            </div>


            <!-- SUBMIT -->

            <asp:Button
                ID="btnSubmit"
                runat="server"
                Text="إرسال التقييم"
                CssClass="submit-btn"
                OnClick="btnSubmit_Click" />


            <!-- MESSAGE -->

            <asp:Label
                ID="lblMessage"
                runat="server"
                CssClass="message">
            </asp:Label>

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

                    <a href="call.aspx">
                        اتصل بنا
                    </a>

                </div>

            </div>


</form>

</body>

</html>