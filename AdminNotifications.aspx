<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="AdminNotifications.aspx.vb" Inherits="advsoft.AdminNotifications" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>رسائل الكاشير</title>

    <meta charset="utf-8" />

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: "Segoe UI", Tahoma, Arial, sans-serif;
            background: #f5f6f8;
            direction: rtl;
            color: #333;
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

        .logo {
            width: 55px;
            height: 55px;
            object-fit: contain;
            margin-left: 45px;
        }

        .menu {
            display: flex;
            gap: 30px;
            align-items: center;
        }

        .menu a {
            text-decoration: none;
            color: #333;
            font-size: 16px;
            font-weight: 500;
        }

        .menu a:hover {
            color: #8b1e1e;
        }

        .logout {
            color: #8b1e1e !important;
        }


        /* =========================
           PAGE
        ========================= */

        .page-container {
            width: 90%;
            max-width: 900px;
            margin: 50px auto;
        }

        .page-title {
            text-align: center;
            margin-bottom: 35px;
        }

        .page-title h1 {
            margin: 0;
            color: #8b1e1e;
            font-size: 32px;
        }

        .page-title p {
            color: #777;
            margin-top: 10px;
        }


        /* =========================
           MESSAGE CARD
        ========================= */

        .message-card {
            background: white;
            padding: 30px;

            border-radius: 15px;

            box-shadow: 0 5px 25px rgba(0,0,0,0.08);

            margin-bottom: 25px;

            border-right: 4px solid #ddd;
        }

        .message-card.unread {
            border-right-color: #8b1e1e;
        }


        /* =========================
           HEADER
        ========================= */

        .message-header {
            display: flex;
            justify-content: space-between;
            align-items: center;

            gap: 15px;

            border-bottom: 1px solid #eee;

            padding-bottom: 15px;

            margin-bottom: 20px;
        }


        .subject {
            font-size: 21px;
            font-weight: bold;
            color: #8b1e1e;
        }


        .importance {
            padding: 7px 15px;

            border-radius: 20px;

            background: #f5eeee;

            color: #8b1e1e;

            font-size: 13px;

            font-weight: bold;
        }


        /* =========================
           INFO
        ========================= */

        .info-row {
            display: flex;
            justify-content: space-between;

            padding: 10px 0;

            border-bottom: 1px solid #eee;
        }

        .info-label {
            font-weight: bold;
            color: #555;
        }

        .info-value {
            color: #666;
        }


        /* =========================
           MESSAGE
        ========================= */

        .message-title {
            font-weight: bold;

            color: #333;

            margin-top: 20px;

            margin-bottom: 10px;
        }

        .message-text {
            background: #f8f8f8;

            padding: 18px;

            border-radius: 8px;

            line-height: 1.8;

            color: #444;

            white-space: pre-wrap;
        }


        /* =========================
           FOOTER
        ========================= */

        .message-footer {
            display: flex;

            justify-content: space-between;

            margin-top: 20px;

            padding-top: 15px;

            border-top: 1px solid #eee;

            font-size: 13px;
        }

        .new {
            color: #8b1e1e;
            font-weight: bold;
        }

        .read {
            color: #777;
        }


        /* =========================
           EMPTY
        ========================= */

        .empty-box {
            background: white;

            padding: 50px;

            text-align: center;

            border-radius: 15px;

            box-shadow: 0 5px 25px rgba(0,0,0,0.08);

            color: #777;

            font-size: 18px;
        }


        /* =========================
           RESPONSIVE
        ========================= */

        @media (max-width: 700px) {

            .navbar {
                padding: 0 20px;
            }

            .menu {
                gap: 12px;
            }

            .menu a {
                font-size: 13px;
            }

            .message-header {
                flex-direction: column;
                align-items: flex-start;
            }

            .info-row {
                flex-direction: column;
                gap: 5px;
            }

        }

    </style>

</head>


<body>

<form id="form1" runat="server">


    <!-- =========================
         NAVBAR
    ========================= -->

    <div class="navbar">

        <img src="University_of_Jordan_Logo.svg.jpeg"
             class="logo"
             alt="شعار الجامعة"
             onerror="this.style.display='none';" />


        <div class="menu">

            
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


    <!-- =========================
         PAGE
    ========================= -->

    <div class="page-container">


        <div class="page-title">

            <h1>
                اشعارات من المطعم
            </h1>

            <p>
                الرسائل المرسلة من الكاشير إلى إدارة المطعم
            </p>

        </div>


        <!-- =========================
             MESSAGES
        ========================= -->

        <asp:Repeater
            ID="rptMessages"
            runat="server">

            <ItemTemplate>

                <div class='<%# GetMessageClass(Eval("IsRead")) %>'>


                    <!-- HEADER -->

                    <div class="message-header">

                        <div class="subject">

                            <%# Eval("Subject") %>

                        </div>


                        <div class="importance">

                            <%# Eval("Importance") %>

                        </div>

                    </div>


                    <!-- CASHIER INFORMATION -->

                    <div class="info-row">

                        <span class="info-label">
                            اسم الكاشير
                        </span>

                        <span class="info-value">

                            <%# Eval("FullName") %>

                        </span>

                    </div>


                    <div class="info-row">

                        <span class="info-label">
                            البريد الجامعي
                        </span>

                        <span class="info-value">

                            <%# Eval("UniversityEmail") %>

                        </span>

                    </div>


                    <div class="info-row">

                        <span class="info-label">
                            تاريخ الإرسال
                        </span>

                        <span class="info-value">

                            <%# Convert.ToDateTime(
                                Eval("SentDate")
                            ).ToString("yyyy/MM/dd hh:mm tt") %>

                        </span>

                    </div>


                    <!-- MESSAGE -->

                    <div class="message-title">
                        الرسالة
                    </div>

                    <div class="message-text">

                        <%# Eval("MessageText") %>

                    </div>


                    <!-- FOOTER -->

                    <div class="message-footer">

                        <span>

                            الحالة:

                        </span>

                        <span>

                            <%# GetReadStatus(Eval("IsRead")) %>

                        </span>

                    </div>


                </div>

            </ItemTemplate>

        </asp:Repeater>


        <!-- EMPTY -->

        <asp:Panel
            ID="pnlEmpty"
            runat="server"
            CssClass="empty-box"
            Visible="false">

            لا توجد رسائل من الكاشير حالياً.

        </asp:Panel>


    </div>

</form>

</body>

</html>