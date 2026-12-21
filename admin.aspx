<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="admin.aspx.vb" Inherits="advsoft.admin" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <meta charset="utf-8" />

    <title>لوحة تحكم الإدارة</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #faf8f7;
            font-family: "Segoe UI", Tahoma, Arial, sans-serif;
            color: #29211f;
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
            width: 900px;
            max-width: 90%;
            margin: 55px auto;
        }

        .title {
            text-align: center;
            font-size: 34px;
            font-weight: 800;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #c52d16;
            font-size: 15px;
            font-weight: 600;
            margin-bottom: 35px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
        }

        .card {
            height: 180px;
            background: white;
            border: 1px solid #eee;
            border-radius: 18px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            color: #29211f;
            box-shadow: 0 2px 8px rgba(0,0,0,.03);
            transition: .2s;
        }

        .card:hover {
            transform: translateY(-3px);
            box-shadow: 0 7px 20px rgba(0,0,0,.08);
        }

        .icon {
            width: 50px;
            height: 50px;
            border-radius: 15px;
            background: #fff0ec;
            color: #c52d16;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 25px;
            margin-bottom: 14px;
        }

        .card-title {
            font-size: 18px;
            font-weight: 800;
            margin-bottom: 5px;
        }

        .card-description {
            font-size: 13px;
            color: #777;
        }

        .footer {
            margin-top: 70px;
            height: 85px;
            background: white;
            border-top: 1px solid #eee;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 80px;
        }

        .footer a {
            color: #4b3731;
            text-decoration: none;
            margin-left: 30px;
        }

        .social {
            font-size: 25px;
            display: flex;
            gap: 20px;
        }

        @media(max-width:700px) {

            .navbar {
                padding: 0 20px;
            }

            .nav-links {
                gap: 15px;
            }

            .cards {
                grid-template-columns: 1fr;
            }

            .footer {
                padding: 0 20px;
            }
        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <!-- NAVBAR -->

    <div class="navbar">

        <img src="University_of_Jordan_Logo.svg.jpeg"
             class="logo"
             onerror="this.style.display='none';" />

        <div class="nav-links">

            <a href="admin.aspx">الرئيسية</a>

            <a href="AdminSendNotification.aspx">
                التواصل مع المطعم
            </a>

            <a href="AdminNotifications.aspx">الإشعارات</a>

            <a href="Login.aspx"
               class="logout">
                تسجيل الخروج
            </a>

        </div>

    </div>


    <!-- CONTENT -->

    <div class="container">

        <div class="title">
            اهلا بك في مطعم الجامعة الأردنية
        </div>

        <div class="subtitle">
            اختر من الخيارات التالية للوصول السريع إلى خدماتنا
        </div>


        <div class="cards">

            <!-- CONTACT -->

            <a href="AdminSendNotification.aspx"
               class="card">

                <div class="icon">
                    🏪
                </div>

                <div class="card-title">
                    التواصل مع المطعم
                </div>

                <div class="card-description">
                    إرسال رسالة للمطعم
                </div>

            </a>


            <!-- MENU -->

            <a href="AdminMenu.aspx"
               class="card">

                <div class="icon">
                    🍴
                </div>

                <div class="card-title">
                    إدارة قائمة الطعام
                </div>

                <div class="card-description">
                    إضافة و تعديل المنيو
                </div>

            </a>


            <!-- STATISTICS -->

            <a href="Statistics.aspx"
               class="card">

                <div class="icon">
                    ▤
                </div>

                <div class="card-title">
                    إحصائيات
                </div>

                <div class="card-description">
                    مراقبة أحوال المطعم
                </div>

            </a>


            <!-- REVIEWS -->

            <a href="AdminReviews.aspx"
               class="card">

                <div class="icon">
                    ☆
                </div>

                <div class="card-title">
                    الآراء والتقييمات
                </div>

                <div class="card-description">
                    مراجعة آراء وتقييمات الزبائن
                </div>

            </a>

        </div>

    </div>

</form>

</body>
</html>
