<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="DailyMenu.aspx.vb" Inherits="advsoft.DailyMenu" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>القائمة اليومية</title>

    <meta charset="utf-8" />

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


        /* =========================================
           NAVBAR
        ========================================= */

       .navbar {
            width: 100%;
            height: 75px;
            background: white;
            display: flex;
            align-items: center;
            padding: 0 7%;
            box-shadow: 0 2px 8px rgba(0,0,0,0.12);
        }

        .logo {
            width: 58px;
            height: 58px;
            object-fit: contain;
            flex-shrink: 0;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 38px;
            flex: 1;
        }

        .nav-links a {
            text-decoration: none;
            color: #4b3731;
            font-size: 16px;
            font-weight: 600;
            transition: 0.2s;
            white-space: nowrap;
        }

        .nav-links a:hover {
            color: #c52d16;
        }

        .logout {
            margin-right: auto;
            color: #c52d16 !important;
        }


        /* =========================================
           PAGE HEADER
        ========================================= */

        .page-header {
            text-align: center;
            padding: 55px 20px 25px;
        }

        .page-header h1 {
            margin: 0 0 12px;
            font-size: 38px;
            font-weight: 800;
            color: #29211f;
        }

        .page-header p {
            margin: 0;
            color: #c52d16;
            font-size: 16px;
            font-weight: 600;
        }


        /* =========================================
           MAIN CONTAINER
        ========================================= */

        .container {
            width: 760px;
            max-width: calc(100% - 40px);
            margin: 0 auto 70px;
        }


        /* =========================================
           DATE
        ========================================= */

        .today {
            text-align: center;
            margin-bottom: 22px;
            color: #777;
            font-size: 15px;
        }


        /* =========================================
           DISH CARD
        ========================================= */

        .dish-card {
            background: #ffffff;
            border-radius: 24px;
            border: 1px solid #eee3df;
            padding: 42px 45px;
            text-align: center;
            box-shadow: 0 8px 30px rgba(70, 40, 30, 0.07);
            position: relative;
            overflow: hidden;
        }

        .dish-card::before {
            content: "";
            position: absolute;
            top: 0;
            right: 0;
            left: 0;
            height: 6px;
            background: #c52d16;
        }


        /* =========================================
           SPECIAL TITLE
        ========================================= */

        .special-title {
            display: inline-block;
            background: #fff1ed;
            color: #c52d16;
            padding: 9px 18px;
            border-radius: 30px;
            font-size: 14px;
            font-weight: 700;
            margin-bottom: 22px;
        }


        /* =========================================
           DISH NAME
        ========================================= */

        .dish-name {
            font-size: 32px;
            font-weight: 800;
            color: #29211f;
            margin-bottom: 14px;
        }


        /* =========================================
           DESCRIPTION
        ========================================= */

        .description {
            max-width: 580px;
            margin: 0 auto 22px;
            color: #777;
            font-size: 16px;
            line-height: 1.8;
        }


        /* =========================================
           PRICE
        ========================================= */

        .price {
            color: #c52d16;
            font-size: 27px;
            font-weight: 800;
            margin-bottom: 28px;
        }


        /* =========================================
           QUANTITY
        ========================================= */

        .quantity-box {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 12px;
            margin-bottom: 25px;
        }

        .quantity-box label {
            font-size: 15px;
            font-weight: 700;
            color: #4b3731;
        }

        .quantity {
            width: 80px;
            height: 42px;
            border: 1px solid #ddd1cc;
            border-radius: 10px;
            text-align: center;
            font-size: 16px;
            outline: none;
        }

        .quantity:focus {
            border-color: #c52d16;
        }


        /* =========================================
           ORDER BUTTON
        ========================================= */

        .order-button {
            border: none;
            background: #c52d16;
            color: white;
            padding: 13px 32px;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.2s;
        }

        .order-button:hover {
            background: #a92311;
            transform: translateY(-1px);
        }


        /* =========================================
           MESSAGE
        ========================================= */

        .message {
            display: block;
            margin-top: 18px;
            font-size: 14px;
            color: #2d7a46;
            font-weight: 600;
        }


        /* =========================================
           NO DISH
        ========================================= */

        .no-dish {
            background: #ffffff;
            border: 1px solid #eee3df;
            border-radius: 20px;
            padding: 45px 30px;
            text-align: center;
            box-shadow: 0 5px 20px rgba(70, 40, 30, 0.05);
        }

        .no-dish h2 {
            margin: 0 0 10px;
            font-size: 23px;
            color: #4b3731;
        }

        .no-dish p {
            margin: 0;
            color: #888;
            font-size: 15px;
        }


        /* =========================================
           FOOTER
        ========================================= */

        .footer {
            min-height: 80px;
            background: #ffffff;
            border-top: 1px solid #eee5e1;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #777;
            font-size: 14px;
            padding: 20px;
            text-align: center;
        }


        /* =========================================
           MOBILE
        ========================================= */

        @media (max-width: 750px) {

            .navbar {
                height: auto;
                padding: 18px 20px;
                flex-wrap: wrap;
                justify-content: center;
                gap: 18px;
            }

            .logo {
                width: 52px;
                height: 52px;
            }

            .nav-links {
                width: 100%;
                justify-content: center;
                gap: 18px;
                flex-wrap: wrap;
            }

            .logout {
                margin-right: 0;
            }

            .page-header {
                padding-top: 35px;
            }

            .page-header h1 {
                font-size: 30px;
            }

            .container {
                max-width: calc(100% - 25px);
            }

            .dish-card {
                padding: 35px 20px;
            }

            .dish-name {
                font-size: 26px;
            }

            .description {
                font-size: 14px;
            }

        }

    </style>

</head>


<body>

<form id="form1" runat="server">


    <!-- =========================================
         NAVBAR
    ========================================= -->

    <div class="navbar">

        <img src="University_of_Jordan_Logo.svg.jpeg"
             class="logo"
             alt="شعار الجامعة"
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



    <!-- =========================================
         PAGE HEADER
    ========================================= -->

    <div class="page-header">

        <h1>
            القائمة اليومية
        </h1>

        <p>
            طبقنا الخاص لهذا اليوم
        </p>

    </div>



    <!-- =========================================
         CONTENT
    ========================================= -->

    <div class="container">


        <!-- DATE -->

        <div class="today">

            <asp:Label
                ID="lblToday"
                runat="server">
            </asp:Label>

        </div>



        <!-- =====================================
             DAILY DISH
        ====================================== -->

        <asp:Panel
            ID="pnlDish"
            runat="server"
            CssClass="dish-card">


            <div class="special-title">
                ⭐ طبق اليوم المميز ⭐
            </div>


            <div class="dish-name">

                <asp:Label
                    ID="lblDishName"
                    runat="server">
                </asp:Label>

            </div>


            <div class="description">

                <asp:Label
                    ID="lblDescription"
                    runat="server">
                </asp:Label>

            </div>


            <div class="price">

                <asp:Label
                    ID="lblPrice"
                    runat="server">
                </asp:Label>

                دينار

            </div>


            <!-- QUANTITY -->

            <div class="quantity-box">

                <label>
                    الكمية:
                </label>

                <asp:TextBox
                    ID="txtQuantity"
                    runat="server"
                    CssClass="quantity"
                    Text="1">
                </asp:TextBox>

            </div>


            <!-- ORDER BUTTON -->

            <asp:Button
                ID="btnAddToOrder"
                runat="server"
                Text="إضافة إلى الطلب"
                CssClass="order-button"
                OnClick="btnAddToOrder_Click" />


            <!-- MESSAGE -->

            <asp:Label
                ID="lblMessage"
                runat="server"
                CssClass="message">
            </asp:Label>


        </asp:Panel>



        <!-- =====================================
             NO DISH
        ====================================== -->

        <asp:Panel
            ID="pnlNoDish"
            runat="server"
            CssClass="no-dish"
            Visible="False">

            <h2>
                لا يوجد طبق خاص لهذا اليوم.
            </h2>

            <p>
                يمكنك تصفح القائمة العادية وطلب ما يناسبك.
            </p>

        </asp:Panel>


    </div>



    <!-- =========================================
         FOOTER
    ========================================= -->

    <div class="footer">

        © 2026 مطعم الجامعة - جميع الحقوق محفوظة

    </div>


</form>

</body>

</html>

