<%@ Page Language="vb"
    AutoEventWireup="false"
    CodeBehind="CashierNotifications.aspx.vb"
    Inherits="advsoft.CashierNotifications" %>

<!DOCTYPE html>

<html lang="ar" dir="rtl">

<head runat="server">

    <meta charset="utf-8" />

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0" />

    <title>الإشعارات - الكاشير</title>

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: "Segoe UI", Tahoma, Arial, sans-serif;
            background-color: #f8f8f8;
            color: #333;
        }

        .page {
            width: 100%;
            min-height: 100vh;
            background: #fff;
        }

        /* =========================
           NAVBAR
        ========================= */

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
            width: 65px;
            height: 65px;
            object-fit: contain;
        }

        .nav-links {
            display: flex;
            gap: 48px;
            align-items: center;
        }

        .navbar a {
            text-decoration: none;
            color: #333;
            font-size: 17px;
            font-weight: 600;
            transition: 0.2s;
        }

        .navbar a:hover {
            color: #d73525;
        }

        .navbar a.active {
            color: #d73525;
        }

        .logout {
            color: #d73525 !important;
        }


        /* =========================
           CONTENT
        ========================= */

        .content {
            width: 100%;
            max-width: 1100px;
            margin: auto;
            padding: 55px 40px 80px;
        }

        .page-title {
            text-align: right;
            margin-bottom: 45px;
        }

        .page-title h1 {
            color: #d73525;
            font-size: 32px;
            margin-bottom: 12px;
            font-weight: 700;
        }

        .page-title p {
            color: #777;
            font-size: 15px;
        }


        /* =========================
           NOTIFICATIONS
        ========================= */

        .notifications {
            width: 100%;
            max-width: 780px;
            margin-right: auto;
            margin-left: auto;
        }

        .notification-card {

            background: #ffffff;

            min-height: 105px;

            margin-bottom: 18px;

            border-radius: 8px;

            box-shadow: 0 2px 10px rgba(0,0,0,0.04);

            border-right: 4px solid #d73525;

            display: flex;

            align-items: center;

            justify-content: space-between;

            padding: 20px 25px;

            transition: 0.2s;
        }

        .notification-card:hover {

            box-shadow: 0 4px 16px rgba(0,0,0,0.08);

            transform: translateY(-1px);
        }


        /* =========================
           ICON
        ========================= */

        .notification-icon {

            width: 48px;
            height: 48px;

            border-radius: 7px;

            background: #ffe2dd;

            display: flex;

            align-items: center;

            justify-content: center;

            margin-left: 18px;

            flex-shrink: 0;
        }

        .notification-icon span {
            font-size: 23px;
        }


        /* =========================
           TEXT
        ========================= */

        .notification-content {
            flex: 1;
            text-align: right;
        }

        .notification-content h3 {

            font-size: 17px;

            color: #222;

            margin-bottom: 8px;

            font-weight: 700;
        }

        .notification-content p {

            color: #777;

            font-size: 13px;

            line-height: 1.7;

            margin-bottom: 5px;
        }

        .notification-time {

            color: #999;

            font-size: 11px;
        }


        /* =========================
           IMPORTANCE
        ========================= */

        .importance {

            display: inline-block;

            padding: 4px 10px;

            margin-top: 7px;

            border-radius: 15px;

            background: #fff0ed;

            color: #d73525;

            font-size: 11px;

            font-weight: bold;
        }


        /* =========================
           BUTTONS
        ========================= */

        .notification-actions {

            display: flex;

            gap: 8px;

            margin-right: 20px;
        }

        .read-btn,
        .delete-btn {

            border: none;

            border-radius: 5px;

            padding: 7px 12px;

            cursor: pointer;

            font-family: inherit;

            font-size: 11px;

            transition: 0.2s;
        }

        .read-btn {

            background: #eeeeee;

            color: #555;
        }

        .read-btn:hover {

            background: #dddddd;
        }

        .delete-btn {

            background: #ffe2dd;

            color: #d73525;
        }

        .delete-btn:hover {

            background: #ffd0c9;
        }


        /* =========================
           MARK ALL
        ========================= */

        .mark-all-container {

            text-align: left;

            margin-bottom: 20px;
        }

        .mark-all-btn {

            background: transparent;

            border: none;

            color: #d73525;

            font-family: inherit;

            font-size: 13px;

            cursor: pointer;
        }

        .mark-all-btn:hover {
            text-decoration: underline;
        }


        /* =========================
           EMPTY
        ========================= */

        .empty-notifications {

            text-align: center;

            padding: 60px 20px;

            color: #888;

            background: #fff;

            border-radius: 8px;
        }

        .empty-notifications .empty-icon {

            font-size: 40px;

            margin-bottom: 15px;
        }

        .empty-notifications p {

            font-size: 15px;
        }


        /* =========================
           RESPONSIVE
        ========================= */

        @media (max-width: 900px) {

            .navbar {
                padding: 0 25px;
            }

            .navbar a {
                font-size: 14px;
            }

            .content {
                padding: 40px 20px 60px;
            }
        }

        @media (max-width: 650px) {

            .navbar {
                height: auto;
                padding: 20px;
                flex-direction: column;
                gap: 20px;
            }

            .nav-links {
                flex-wrap: wrap;
                justify-content: center;
                gap: 15px;
            }

            .notification-card {
                align-items: flex-start;
            }

            .notification-actions {
                display: none;
            }
        }

    </style>

</head>


<body>

<form id="form1" runat="server">

<div class="page">


    <!-- =========================
         NAVBAR
    ========================= -->

    <div class="navbar">

        <div class="logo">

            <asp:Image
                ID="imgLogo"
                runat="server"
                ImageUrl="University_of_Jordan_Logo.svg.jpeg"
                AlternateText="شعار المطعم" />

        </div>


        <div class="nav-links">

            <a href="CashierHome.aspx">
                الرئيسية
            </a>

            <a href="ContactAdmin.aspx">
                تواصل مع الإدارة
            </a>

            <a href="CashierNotifications.aspx"
               class="active">
                الإشعارات
            </a>

            <a href="Login.aspx"
               class="logout">

                تسجيل الخروج

            </a>

        </div>

    </div>


    <!-- =========================
         CONTENT
    ========================= -->

    <main class="content">


        <div class="page-title">

            <h1>
                الإشعارات
            </h1>

            <p>
                الرسائل والإشعارات المرسلة من إدارة المطعم
            </p>

        </div>


        <div class="notifications">


            <!-- MARK ALL -->

            <div class="mark-all-container">

                <asp:Button
                    ID="btnMarkAll"
                    runat="server"
                    Text="تحديد الكل كمقروء"
                    CssClass="mark-all-btn"
                    OnClick="MarkAllAsRead" />

            </div>


            <!-- =========================
                 ADMIN MESSAGES
            ========================= -->

            <asp:Repeater
                ID="NotificationsRepeater"
                runat="server">

                <ItemTemplate>


                    <div class="notification-card">


                        <!-- ICON -->

                        <div class="notification-icon">
    <span>
        <%# GetNotificationIcon(Eval("Importance").ToString()) %>
    </span>
</div>


                        <!-- CONTENT -->

                        <div class="notification-content">


                            <!-- SUBJECT -->

                            <h3>

                                <%# Eval("Subject") %>

                            </h3>


                            <!-- MESSAGE -->

                            <p>

                                <%# Eval("MessageText") %>

                            </p>


                            <!-- IMPORTANCE -->

                            <span class="importance">

                                <%# Eval("Importance") %>

                            </span>


                            <!-- DATE -->

                            <div class="notification-time">

                                <%# Convert.ToDateTime(
                                                Eval("SentDate")
                                            ).ToString("dd/MM/yyyy hh:mm tt") %>

                            </div>


                        </div>


                        <!-- BUTTONS -->

                        <div class="notification-actions">


                            <asp:Button
                                ID="btnRead"
                                runat="server"
                                Text="تمت القراءة"
                                CommandArgument='<%# Eval("AdminMessageID") %>'
                                CssClass="read-btn"
                                OnClick="MarkAsRead" />


                            <asp:Button
                                ID="btnDelete"
                                runat="server"
                                Text="حذف"
                                CommandArgument='<%# Eval("AdminMessageID") %>'
                                CssClass="delete-btn"
                                OnClick="DeleteNotification" />


                        </div>


                    </div>


                </ItemTemplate>

            </asp:Repeater>


            <!-- =========================
                 EMPTY
            ========================= -->

            <asp:Panel
                ID="pnlEmpty"
                runat="server"
                CssClass="empty-notifications"
                Visible="false">

                <div class="empty-icon">
                    🔔
                </div>

                <p>
                    لا توجد رسائل من الإدارة حالياً
                </p>

            </asp:Panel>


        </div>


    </main>


</div>

</form>

</body>

</html>