<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Statistics.aspx.vb" Inherits="advsoft.Statistics" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <meta charset="utf-8" />

    <title>الإحصائيات</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;

            background: #faf8f7;

            font-family: "Segoe UI", Tahoma, Arial, sans-serif;

            direction: rtl;

            color: #29211f;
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


        .logo {

            width: 55px;

            height: 55px;

            object-fit: contain;

            margin-left: 45px;
        }


        .nav-links {

            display: flex;

            gap: 45px;

            align-items: center;
        }


        .nav-links a {

            text-decoration: none;

            color: #4b3731;

            font-size: 16px;

            font-weight: 600;
        }


        .nav-links a:hover {

            color: #c52d16;
        }


        /* ================= PAGE ================= */

        .page {

            width: 850px;

            max-width: 92%;

            margin: 50px auto;
        }


        .title {

            color: #c52d16;

            font-size: 30px;

            font-weight: 800;

            margin-bottom: 5px;
        }


        .subtitle {

            color: #6f625e;

            font-size: 15px;

            margin-bottom: 45px;
        }


        /* ================= STATISTICS ================= */

        .stats-grid {

            display: grid;

            grid-template-columns: repeat(2, 1fr);

            gap: 25px;
        }


        .stat-card {

            height: 155px;

            background: white;

            border: 1px solid #e8e0dd;

            border-radius: 12px;

            display: flex;

            flex-direction: column;

            align-items: center;

            justify-content: center;

            box-shadow: 0 2px 7px rgba(0,0,0,.02);
        }


        .stat-icon {

            width: 38px;

            height: 38px;

            border-radius: 8px;

            background: #fff0ec;

            color: #c52d16;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 20px;

            margin-bottom: 8px;
        }


        .stat-label {

            font-size: 13px;

            color: #6c625e;

            font-weight: 600;

            text-align: center;

        }


        .stat-value {

            font-size: 25px;

            font-weight: 800;

            margin-top: 4px;

            color: #29211f;
        }


        .sales {

            direction: ltr;
        }


        /* ================= FOOTER ================= */

        .footer {

            margin-top: 80px;

            height: 80px;

            background: white;

            border-top: 1px solid #eee;

            display: flex;

            align-items: center;

            justify-content: space-between;

            padding: 0 70px;
        }


        .footer a {

            color: #4b3731;

            text-decoration: none;

            margin-left: 25px;

            font-weight: 600;
        }


        .social {

            font-size: 25px;
        }


        @media(max-width:700px) {

            .navbar {

                padding: 0 20px;
            }

            .nav-links {

                gap: 15px;
            }

            .stats-grid {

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
             alt="شعار الجامعة"
             onerror="this.style.display='none';" />


        <div class="nav-links">

            <a href="admin.aspx">
                الرئيسية
            </a>

            <a href="AdminSendNotification.aspx">
                التواصل مع المطعم
            </a>

            <a href="AdminNotifications.aspx">
                الإشعارات
            </a>

            <a href="Login.aspx">
                تسجيل الخروج
            </a>

        </div>

    </div>


    <!-- PAGE -->

    <div class="page">

        <div class="title">
            الاحصائيات
        </div>

        <div class="subtitle">
            نظرة عامة عن حالة المطعم
        </div>


        <div class="stats-grid">


            <!-- ORDERS TODAY -->

            <div class="stat-card">

                <div class="stat-icon">
                    🛒
                </div>

                <div class="stat-label">
                    عدد الطلبات اليوم
                </div>

                <div class="stat-value">

                    <asp:Label
                        ID="lblTodayOrders"
                        runat="server"
                        Text="0">
                    </asp:Label>

                </div>

            </div>


            <!-- SALES -->

            <div class="stat-card">

                <div class="stat-icon">
                    💰
                </div>

                <div class="stat-label">
                    إجمالي المبيعات
                </div>

                <div class="stat-value sales">

                    <asp:Label
                        ID="lblTotalSales"
                        runat="server"
                        Text="0.00 JD">
                    </asp:Label>

                </div>

            </div>


            <!-- LUNCH -->

            <div class="stat-card">

                <div class="stat-icon">
                    🍴
                </div>

                <div class="stat-label">
                    عدد أصناف في قائمة الطعام
                    <br />
                    "الغداء"
                </div>

                <div class="stat-value">

                    <asp:Label
                        ID="lblLunchItems"
                        runat="server"
                        Text="0">
                    </asp:Label>

                    <span>
                        أصناف
                    </span>

                </div>

            </div>


            <!-- BREAKFAST -->

            <div class="stat-card">

                <div class="stat-icon">
                    🍴
                </div>

                <div class="stat-label">
                    عدد أصناف في قائمة الطعام
                    <br />
                    "الفطور"
                </div>

                <div class="stat-value">

                    <asp:Label
                        ID="lblBreakfastItems"
                        runat="server"
                        Text="0">
                    </asp:Label>

                    <span>
                        أصناف
                    </span>

                </div>

            </div>


        </div>

    </div>


</form>

</body>

</html>