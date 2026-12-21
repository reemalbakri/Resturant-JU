<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="AdminMenu.aspx.vb" Inherits="advsoft.AdminMenu" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <meta charset="utf-8" />

    <title>إدارة قائمة الطعام</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #faf8f7;
            font-family: "Segoe UI", Tahoma, Arial;
            direction: rtl;
            color: #29211f;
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
            margin-left: 40px;
        }

        .nav-links {
            display: flex;
            gap: 45px;
        }

        .nav-links a {
            text-decoration: none;
            color: #4b3731;
            font-weight: 600;
        }

        .page {
            width: 850px;
            max-width: 92%;
            margin: 45px auto;
        }

        .heading {
            color: #c52d16;
            font-size: 28px;
            font-weight: 800;
            margin-bottom: 20px;
        }

        .top-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 18px;
        }

        .btn {
            border-radius: 7px;
            padding: 10px 18px;
            border: 1px solid #c52d16;
            cursor: pointer;
            font-family: inherit;
            font-weight: 700;
        }

        .btn-add {
            background: #c52d16;
            color: white;
        }

        .btn-delete {
            background: white;
            color: #c52d16;
        }

        .search-box {
            background: white;
            border: 1px solid #e8d5d0;
            border-radius: 10px;
            height: 48px;
            display: flex;
            align-items: center;
            padding: 5px 10px;
            margin-bottom: 20px;
        }

        .search {
            border: none;
            outline: none;
            flex: 1;
            font-family: inherit;
            font-size: 14px;
            text-align: right;
        }

        .filters {
            display: flex;
            gap: 5px;
            margin-left: 15px;
        }

        .filter {
            border: none;
            background: #f1eeee;
            border-radius: 20px;
            padding: 7px 17px;
            cursor: pointer;
            font-family: inherit;
        }

        .filter.active {
            background: #c52d16;
            color: white;
        }

        .menu-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 15px;
        }

        .meal {
            background: white;
            border: 1px solid #eadbd7;
            border-radius: 10px;
            overflow: hidden;
        }

        .meal-image {
            width: 100%;
            height: 120px;
            object-fit: cover;
            background: #eee;
        }

        .meal-info {
            padding: 10px;
        }

        .meal-name {
            font-size: 15px;
            font-weight: 800;
            margin-bottom: 5px;
        }

        .price {
            color: #c52d16;
            font-weight: 800;
            font-size: 14px;
        }

        .meal-actions {
            display: flex;
            gap: 6px;
            margin-top: 10px;
        }

        .edit-btn,
        .delete-btn {
            flex: 1;
            padding: 7px;
            border-radius: 6px;
            cursor: pointer;
            font-family: inherit;
        }

        .edit-btn {
            background: #eee;
            border: none;
            color: #4b3731;
        }

        .delete-btn {
            background: white;
            border: 1px solid #f0c7be;
            color: #c52d16;
        }

        .empty {
            text-align: center;
            padding: 40px;
            color: #777;
            grid-column: 1 / -1;
        }

        .footer {
            margin-top: 60px;
            background: white;
            border-top: 1px solid #eee;
            height: 80px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 70px;
        }

        .footer a {
            text-decoration: none;
            color: #4b3731;
            margin-left: 25px;
        }

        @media(max-width:800px) {

            .menu-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .navbar {
                padding: 0 20px;
            }

            .nav-links {
                gap: 15px;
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
                التواصل مع ا
            </a>
            <a href="AdminNotifications.aspx">الإشعارات</a>

            <a href="Login.aspx">تسجيل الخروج</a>

        </div>

    </div>


    <div class="page">

        <div class="top-row">

            <div class="heading">
                إدارة قائمة الطعام
            </div>

            <div>

                <asp:Button
                    ID="btnDeleteSelected"
                    runat="server"
                    Text="حذف قائمة الطعام"
                    CssClass="btn btn-delete"
                    OnClick="btnDeleteSelected_Click" />

                <asp:Button
                    ID="btnAdd"
                    runat="server"
                    Text="إضافة وجبة +"
                    CssClass="btn btn-add"
                    OnClick="btnAdd_Click" />

            </div>

        </div>


        <!-- SEARCH -->

        <div class="search-box">

            <div class="filters">

    <asp:Button
        ID="btnAll"
        runat="server"
        Text="الكل"
        CssClass="filter active"
        OnClick="Filter_Click"
        CommandArgument="الكل" />

    <asp:Button
        ID="btnBreakfast"
        runat="server"
        Text="فطور"
        CssClass="filter"
        OnClick="Filter_Click"
        CommandArgument="وجبة الفطور" />

    <asp:Button
        ID="btnLunch"
        runat="server"
        Text="غداء"
        CssClass="filter"
        OnClick="Filter_Click"
        CommandArgument="وجبة الغذاء" />

</div>

            <asp:TextBox
                ID="txtSearch"
                runat="server"
                CssClass="search"
                placeholder="ابحث عن وجبة..."
                AutoPostBack="true"
                OnTextChanged="txtSearch_TextChanged">
            </asp:TextBox>

            🔍

        </div>


        <!-- MEALS -->

        <div class="menu-grid">

          <asp:Repeater ID="rptMenu" runat="server" OnItemCommand="rptMenu_ItemCommand">

    <ItemTemplate>

        <div class="meal">

            <img
                src='<%# GetImage(Eval("ImageUrl")) %>'
                class="meal-image"
                alt="صورة الوجبة" />

            <div class="meal-info">

                <div class="meal-name">
                    <%# Eval("ItemName") %>
                </div>

                <div class="price">
                    د.أ <%# Eval("Price", "{0:0.00}") %>
                </div>

                <div class="meal-actions">

                    <asp:Button
                        ID="btnDelete"
                        runat="server"
                        Text="حذف"
                        CssClass="delete-btn"
                        CommandName="DeleteMeal"
                        CommandArgument='<%# Eval("ItemID") %>' />

                    <asp:Button
                        ID="btnEdit"
                        runat="server"
                        Text="تعديل"
                        CssClass="edit-btn"
                        CommandName="EditMeal"
                        CommandArgument='<%# Eval("ItemID") %>' />

                </div>

            </div>

        </div>

    </ItemTemplate>

</asp:Repeater>

        </div>

    </div>


   

</form>

</body>
</html>