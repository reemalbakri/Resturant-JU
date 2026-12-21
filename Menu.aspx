<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Menu.aspx.vb" Inherits="advsoft.Menu" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>قائمة الطعام - مطعم الجامعة الأردنية</title>

    <meta charset="utf-8" />
     <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"
          rel="stylesheet" />
    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            background: #f4f6f9;
            font-family: 'Segoe UI', Tahoma, Arial, sans-serif;
            direction: rtl;
            color: #4B3731;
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

        .navbar-brand {
            color: white;
            font-size: 23px;
            font-weight: bold;
            margin-left: auto;
        }

        .nav-links {
            display: flex;
            gap: 30px;
            align-items: center;
        }

        .nav-link {
            color: #4B3731;
            text-decoration: none;
            font-size: 16px;
            transition: 0.3s;
        }

        .nav-link:hover {
            color: #FFD54F;
        }


        /* =========================
           MAIN CONTAINER
        ========================= */

        .menu-container {
            width: 92%;
            max-width: 1150px;
            margin: 45px auto;
        }


        /* =========================
           PAGE TITLE
        ========================= */

        .page-title {
            text-align: center;
            color: #B51C00;
            font-size: 34px;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .page-subtitle {
            text-align: center;
            color: #777;
            font-size: 15px;
            margin-bottom: 35px;
        }


        /* =========================
           MESSAGE
        ========================= */

        .message {
            display: block;
            text-align: center;
            color: #c0392b;
            font-weight: bold;
            margin-bottom: 15px;
        }


        /* =========================
           TWO MENU COLUMNS
        ========================= */

        .menu-columns {
            display: flex;
            gap: 25px;
            align-items: flex-start;
        }

        .menu-section {
            width: 50%;
            background: white;
            padding: 22px;
            border-radius: 14px;
            box-shadow: 0 4px 18px rgba(0,0,0,0.08);
        }


        /* =========================
           SECTION TITLE
        ========================= */

        .section-title {
            text-align: center;
            color: #B51C00;
            font-size: 23px;
            font-weight: bold;
            margin-bottom: 15px;
            padding-bottom: 12px;
            border-bottom: 2px solid #B51C00;
        }


        /* =========================
           FOOD ITEM
        ========================= */

        .food-item {
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 15px 5px;
            border-bottom: 1px solid #eeeeee;
            min-height: 105px;
        }

        .food-item:last-child {
            border-bottom: none;
        }


        /* =========================
           FOOD IMAGE
        ========================= */

        .food-image {
            width: 85px;
            height: 85px;
            object-fit: cover;
            border-radius: 12px;
            border: 1px solid #e5e5e5;
            flex-shrink: 0;
            background: #f5f5f5;
        }


        /* =========================
           FOOD INFORMATION
        ========================= */

        .food-info {
            flex: 1;
            min-width: 0;
        }

        .food-name {
            display: block;
            font-size: 18px;
            font-weight: bold;
            color: #333;
            margin-bottom: 7px;
        }

        .food-price {
            display: block;
            color: #B51C00;
            font-size: 16px;
            font-weight: bold;
        }


        /* =========================
           QUANTITY
        ========================= */

        .quantity-control {
            display: flex;
            align-items: center;
            gap: 6px;
            flex-shrink: 0;
        }

        .quantity-button {
            width: 32px;
            height: 32px;
            border: none;
            border-radius: 6px;
            background: #B51C00;
            color: white;
            font-size: 20px;
            line-height: 30px;
            padding: 0;
            cursor: pointer;
            transition: 0.2s;
        }

        .quantity-button:hover {
            background: #B51C00;
        }

        .quantity {
            width: 28px;
            text-align: center;
            font-weight: bold;
            font-size: 16px;
            color: #333;
        }


        /* =========================
           ORDER SUMMARY
        ========================= */

        .order-summary {
            margin-top: 25px;
            background: white;
            padding: 25px;
            border-radius: 14px;
            box-shadow: 0 4px 18px rgba(0,0,0,0.08);
            text-align: center;
        }

        .total {
            font-size: 24px;
            font-weight: bold;
            color: #B51C00;
            margin-bottom: 18px;
        }

        .order-button {
            padding: 12px 40px;
            background: #B51C00;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 17px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .order-button:hover {
            background: #B51C00;
        }


        /* =========================
           RESPONSIVE
        ========================= */

        @media(max-width: 850px) {

            .menu-columns {
                flex-direction: column;
            }

            .menu-section {
                width: 100%;
            }

            .navbar {
                padding: 0 20px;
            }

            .nav-links {
                gap: 12px;
            }

        }


        @media(max-width: 550px) {

            .menu-container {
                width: 95%;
            }

            .food-image {
                width: 65px;
                height: 65px;
            }

            .food-name {
                font-size: 16px;
            }

            .food-price {
                font-size: 14px;
            }

            .quantity-button {
                width: 28px;
                height: 28px;
                font-size: 18px;
            }

            .quantity {
                width: 22px;
            }

            .nav-links {
                display: none;
            }
            /* ===== FOOTER ===== */


            
        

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
             onerror="this.style.display='none';" />

        <div class="nav-links">

            <a href="Home.aspx" class="nav-link">
                الرئيسية
            </a>

            <a href="About.aspx" class="nav-link">
                عن المطعم
            </a>

            <a href="rules.aspx" class="nav-link">
                الأنظمة والقوانين
            </a>

            <a href="Notifications.aspx" class="nav-link">
                الإشعارات
            </a>

            <a href="Login.aspx" class="nav-link">
                تسجيل الخروج
            </a>

        </div>

    </div>


    <!-- =========================
         MENU
    ========================= -->

    <div class="menu-container">


        <!-- TITLE -->

        <div class="page-title">
            قائمة الطعام
        </div>

        <div class="page-subtitle">
            اختر وجبتك المفضلة وأضفها إلى طلبك
        </div>


        <!-- MESSAGE -->

        <asp:Label
            ID="lblMessage"
            runat="server"
            CssClass="message">
        </asp:Label>


        <!-- =========================
             TWO COLUMNS
        ========================= -->

        <div class="menu-columns">


            <!-- =========================
                 LUNCH
            ========================= -->

            <div class="menu-section">

                <div class="section-title">
                    🍽️ وجبة الغذاء
                </div>


                <asp:Repeater
                    ID="rptLunch"
                    runat="server">

                    <ItemTemplate>

                        <div class="food-item">


                            <!-- IMAGE -->

                            <img
                                class="food-image"
                                src='<%# Eval("ImageUrl") %>'
                                alt='<%# Eval("ItemName") %>' />


                            <!-- INFORMATION -->

                            <div class="food-info">

                                <span class="food-name">
                                    <%# Eval("ItemName") %>
                                </span>

                                <span class="food-price">
                                    <%# Eval("Price", "{0:0.00}") %> JD
                                </span>

                            </div>


                            <!-- QUANTITY -->

                            <div class="quantity-control">

                                <asp:Button
                                    ID="btnMinus"
                                    runat="server"
                                    Text="−"
                                    CssClass="quantity-button"
                                    CommandName="Minus"
                                    CommandArgument='<%# Eval("ItemID") %>'
                                    OnCommand="Food_Command" />

                                <asp:Label
                                    ID="lblQuantity"
                                    runat="server"
                                    CssClass="quantity"
                                    Text='<%# GetQuantity(Eval("ItemID")) %>'>
                                </asp:Label>

                                <asp:Button
                                    ID="btnPlus"
                                    runat="server"
                                    Text="+"
                                    CssClass="quantity-button"
                                    CommandName="Plus"
                                    CommandArgument='<%# Eval("ItemID") %>'
                                    OnCommand="Food_Command" />

                            </div>


                        </div>

                    </ItemTemplate>

                </asp:Repeater>

            </div>


            <!-- =========================
                 BREAKFAST
            ========================= -->

            <div class="menu-section">

                <div class="section-title">
                    ☕ وجبة الفطور
                </div>


                <asp:Repeater
                    ID="rptBreakfast"
                    runat="server">

                    <ItemTemplate>

                        <div class="food-item">


                            <!-- IMAGE -->

                            <img
                                class="food-image"
                                src='<%# Eval("ImageUrl") %>'
                                alt='<%# Eval("ItemName") %>' />


                            <!-- INFORMATION -->

                            <div class="food-info">

                                <span class="food-name">
                                    <%# Eval("ItemName") %>
                                </span>

                                <span class="food-price">
                                    <%# Eval("Price", "{0:0.00}") %> JD
                                </span>

                            </div>


                            <!-- QUANTITY -->

                            <div class="quantity-control">

                                <asp:Button
                                    ID="btnMinus"
                                    runat="server"
                                    Text="−"
                                    CssClass="quantity-button"
                                    CommandName="Minus"
                                    CommandArgument='<%# Eval("ItemID") %>'
                                    OnCommand="Food_Command" />

                                <asp:Label
                                    ID="lblQuantity"
                                    runat="server"
                                    CssClass="quantity"
                                    Text='<%# GetQuantity(Eval("ItemID")) %>'>
                                </asp:Label>

                                <asp:Button
                                    ID="btnPlus"
                                    runat="server"
                                    Text="+"
                                    CssClass="quantity-button"
                                    CommandName="Plus"
                                    CommandArgument='<%# Eval("ItemID") %>'
                                    OnCommand="Food_Command" />

                            </div>


                        </div>

                    </ItemTemplate>

                </asp:Repeater>

            </div>


        </div>


        <!-- =========================
             ORDER SUMMARY
        ========================= -->

        <div class="order-summary">

            <div class="total">

                المجموع:

                <asp:Label
                    ID="lblTotal"
                    runat="server"
                    Text="0.00">
                </asp:Label>

                JD

            </div>


            <asp:Button
                ID="btnCompleteOrder"
                runat="server"
                Text="إتمام الطلب"
                CssClass="order-button"
                OnClick="btnCompleteOrder_Click" />

        </div>


    </div>


</form>

</body>

</html>