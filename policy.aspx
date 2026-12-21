<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="policy.aspx.vb" Inherits="advsoft.policy" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>سياسة الخصوصية - مطعم الجامعة الأردنية</title>

    <!-- Font Awesome for Facebook and Twitter icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"
          rel="stylesheet" />

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Arial, sans-serif;
            background-color: #f5f5f5;
            direction: rtl;
        }

        .container {
            width: 90%;
            max-width: 1100px;
            margin: auto;
            background: white;
            min-height: 100vh;
            box-shadow: 0 0 15px rgba(0,0,0,0.08);
        }

        /* ================= NAVBAR ================= */

         .navbar {
    height: 90px;
    background: white;
    border-bottom: 1px solid #eee;

    display: flex;
    align-items: center;
    justify-content: center;

    padding: 0 80px;
}

        .logo img {
            width: 55px;
            height: 55px;
            object-fit: contain;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 45px;
        }

        .nav-links a {
            text-decoration: none;
            color: #333;
            font-size: 17px;
            font-weight: 500;
            transition: 0.3s;
        }

        .nav-links a:hover {
            color: #8f2d18;
        }

        /* ================= CONTENT ================= */

        .content {
            min-height: 580px;
            padding: 70px 90px;
            text-align: center;
        }

        .content h1 {
            color: #9c2d17;
            font-size: 27px;
            margin-bottom: 35px;
            font-weight: bold;
        }

        .intro {
            font-size: 18px;
            font-weight: bold;
            color: #333;
            margin-bottom: 25px;
            line-height: 2;
        }

        .privacy-list {
            max-width: 850px;
            margin: auto;
            text-align: right;
            list-style-position: inside;
        }

        .privacy-list li {
            font-size: 17px;
            font-weight: 600;
            color: #333;
            line-height: 2.3;
            padding-right: 10px;
        }

        .privacy-list li::marker {
            color: #9c2d17;
            font-size: 18px;
        }

        /* ================= FOOTER ================= */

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

        <div class="container">

            <!-- NAVBAR -->
            <div class="navbar">

                <div class="logo">
                    <!-- Change logo path if needed -->
                    <img src="University_of_Jordan_Logo.svg.jpeg" alt="شعار الجامعة الأردنية" />
                </div>

                <div class="nav-links">

                    <a href="Home.aspx">الرئيسية</a>

                    <a href="About.aspx">عن المطعم</a>

                    <a href="Rules.aspx">الأنظمة والقوانين</a>

                    <a href="notificatons.aspx">الإشعارات</a>

                    <a href="Logout.aspx">تسجيل الخروج</a>

                </div>

            </div>


            <!-- PAGE CONTENT -->

            <div class="content">

                <h1>سياسة الخصوصية - مطعم الجامعة الأردنية</h1>

                <p class="intro">
                    نحن نحترم خصوصيتك، وملتزمون بحماية بياناتك الشخصية عند استخدامك لتطبيق مطعم الجامعة.
                </p>

                <ul class="privacy-list">

                    <li>
                        لا نقوم بجمع أي معلومات شخصية حساسة دون علمك أو موافقتك.
                    </li>

                    <li>
                        لا تتم مشاركة بياناتك مع أي طرف ثالث.
                    </li>

                    <li>
                        جميع البيانات يتم تخزينها بشكل آمن، وتُستخدم فقط لتحسين تجربة المستخدم داخل التطبيق.
                    </li>

                    <li>
                        باستخدامك للتطبيق، فإنك توافق على سياسة الخصوصية هذه.
                    </li>

                    <li>
                        قد نطلب بيانات محددة مثل الاسم الجامعي ورقم الطالب فقط لتسهيل الطلبات وتأكيد الهوية.
                    </li>

                </ul>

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

        </div>

    </form>

</body>
</html>