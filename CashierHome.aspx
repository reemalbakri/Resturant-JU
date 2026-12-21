<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="CashierHome.aspx.vb" Inherits="advsoft.CashierHome" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>لوحة الكاشير</title>

    <meta charset="utf-8" />

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #f7f7f7;
            font-family: 'Segoe UI', Tahoma, Arial, sans-serif;
            direction: rtl;
            color: #333;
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
            gap: 12px;
            align-items: center;
        }

        .nav-links a {
            text-decoration: none;
            color: #555;
            padding: 12px 16px;
            font-weight: 600;
            border-radius: 6px;
        }

        .nav-links a:hover {
            color: #d62828;
        }

        .logout {
            color: #d62828 !important;
        }

        /* ================= PAGE ================= */

        .page {
            width: 90%;
            max-width: 1200px;
            margin: 35px auto;
        }

        .page-title {
            margin-bottom: 30px;
        }

        .page-title h1 {
            margin: 0;
            font-size: 30px;
        }

        .page-title p {
            color: #777;
            margin-top: 8px;
        }

        /* ================= STAT CARDS ================= */

        .stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            margin-bottom: 35px;
        }

        .stat-button {
            border: none;
            background: white;
            border-radius: 10px;
            padding: 25px;
            cursor: pointer;
            text-align: right;
            box-shadow: 0 2px 12px rgba(0,0,0,0.06);
            border-right: 4px solid #ddd;
            transition: 0.2s;
        }

        .stat-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 18px rgba(0,0,0,0.1);
        }

        .stat-button.new {
            border-right-color: #d62828;
        }

        .stat-button.processing {
            border-right-color: #2878e8;
        }

        .stat-button.completed {
            border-right-color: #12a84a;
        }

        .stat-title {
            color: #666;
            font-size: 16px;
            display: block;
            margin-bottom: 10px;
        }

        .stat-number {
            font-size: 32px;
            font-weight: bold;
        }

        .new .stat-number {
            color: #d62828;
        }

        .processing .stat-number {
            color: #2878e8;
        }

        .completed .stat-number {
            color: #12a84a;
        }

        /* ================= SECTION ================= */

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .section-header h2 {
            margin: 0;
            font-size: 22px;
        }

        /* ================= ORDERS ================= */

        .orders {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
        }

        .order-card {
            background: white;
            border-radius: 10px;
            border: 1px solid #eee;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .order-top {
            padding: 18px;
            border-bottom: 1px solid #eee;
        }

        .order-number {
            background: #ffe4df;
            color: #d62828;
            border-radius: 20px;
            padding: 7px 12px;
            font-weight: bold;
            display: inline-block;
        }

        .order-total {
            float: left;
            font-weight: bold;
            color: #333;
            font-size: 17px;
        }

        .customer {
            margin-top: 15px;
            font-size: 16px;
            font-weight: bold;
        }

        .order-time {
            color: #888;
            margin-top: 5px;
            font-size: 13px;
        }

        .items {
            padding: 15px;
            min-height: 120px;
        }

        .item {
            background: #fafafa;
            border: 1px solid #eee;
            border-radius: 6px;
            padding: 10px;
            margin-bottom: 8px;
            font-size: 14px;
        }

        .item-price {
            float: left;
            font-weight: bold;
        }

        .actions {
            padding: 15px;
            border-top: 1px solid #eee;
            display: flex;
            gap: 10px;
        }

        .btn {
            flex: 1;
            border: none;
            padding: 12px;
            border-radius: 6px;
            color: white;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        .btn-accept {
            background: #12a84a;
        }

        .btn-accept:hover {
            background: #0d8c3c;
        }

        .btn-reject {
            background: #d62828;
        }

        .btn-reject:hover {
            background: #b51f1f;
        }

        .btn-deliver {
            background: #2878e8;
        }

        .btn-deliver:hover {
            background: #1764c7;
        }

        .status {
            padding: 15px;
            text-align: center;
            font-weight: bold;
        }

        .status-processing {
            color: #2878e8;
            background: #eef5ff;
        }

        .status-completed {
            color: #12a84a;
            background: #effbf3;
        }

        /* ================= EMPTY ================= */

        .empty {
            background: white;
            padding: 60px;
            text-align: center;
            border-radius: 10px;
            color: #888;
        }

        /* ================= MESSAGE ================= */

        .message {
            display: block;
            margin-bottom: 20px;
            padding: 12px;
            border-radius: 6px;
            text-align: center;
            font-weight: bold;
        }

        /* ================= FOOTER ================= */

        .footer {
            margin-top: 60px;
            background: white;
            border-top: 1px solid #eee;
            padding: 25px;
            text-align: center;
            color: #777;
        }

        @media(max-width: 900px) {

            .stats,
            .orders {
                grid-template-columns: 1fr;
            }

            .navbar {
                height: auto;
                padding: 15px;
                flex-direction: column;
                gap: 10px;
            }

            .nav-links {
                flex-wrap: wrap;
                justify-content: center;
            }
            .order-email {
    color: #888;
    font-size: 13px;
    margin-top: 4px;
    direction: ltr;
    text-align: right;
}

        }

    </style>

</head>


<body>

<form id="form1" runat="server">

    <!-- ================= NAVBAR ================= -->

    <nav class="navbar">

        <img src="University_of_Jordan_Logo.svg.jpeg"
             class="logo"
             onerror="this.style.display='none';" />

        <div class="nav-links">

            <a href="CashierHome.aspx">
                الرئيسية
            </a>

            <a href="ContactAdmin.aspx">
                تواصل مع الادارة
            </a>
            <a href="CashierNotifications.aspx">
                الاشعارات
            </a>

            <a href="Login.aspx" class="logout">
                تسجيل الخروج
            </a>

        </div>

    </nav>


    <!-- ================= PAGE ================= -->

    <div class="page">

        <div class="page-title">

            <h1>لوحة الكاشير</h1>

            <p>
                إدارة الطلبات والفواتير
            </p>

        </div>


        <asp:Label
            ID="lblMessage"
            runat="server"
            CssClass="message">
        </asp:Label>


        <!-- ================= STAT BUTTONS ================= -->

        <div class="stats">

            <asp:Button
                ID="btnNewOrders"
                runat="server"
                CssClass="stat-button new"
                Text="طلبات جديدة"
                OnClick="btnNewOrders_Click" />

            <asp:Button
                ID="btnProcessing"
                runat="server"
                CssClass="stat-button processing"
                Text="قيد التنفيذ"
                OnClick="btnProcessing_Click" />

            <asp:Button
                ID="btnCompleted"
                runat="server"
                CssClass="stat-button completed"
                Text="مكتملة اليوم"
                OnClick="btnCompleted_Click" />

        </div>


        <!-- ================= CURRENT SECTION ================= -->

        <div class="section-header">

            <h2>
                <asp:Label
                    ID="lblSectionTitle"
                    runat="server">
                </asp:Label>
            </h2>

        </div>


        <!-- ================= ORDERS ================= -->

        <asp:Panel
            ID="pnlOrders"
            runat="server">

            <div class="orders">

                <asp:Repeater
                    ID="rptOrders"
                    runat="server"
                    OnItemDataBound="rptOrders_ItemDataBound">

                    <ItemTemplate>

                        <div class="order-card">

                            <div class="order-top">

                                <span class="order-number">
                                    #<%# Eval("OrderNumber") %>
                                </span>

                                <span class="order-total">
                                    <%# Convert.ToDecimal(Eval("TotalAmount")).ToString("0.00") %>
                                    د.أ
                                </span>

                                <div style="clear:both;"></div>

                                <div class="customer">
                                 <%# Eval("FullName") %>
                                </div>

                              <div class="order-email">
                                <%# Eval("Email") %>
                                  </div>

                                <div class="order-time">
                                    <%# Convert.ToDateTime(Eval("OrderDate")).ToString("dd/MM/yyyy HH:mm") %>
                                </div>

                            </div>


                            <div class="items">

                                <asp:Repeater
                                    ID="rptItems"
                                    runat="server">

                                    <ItemTemplate>

                                        <div class="item">

                                            <%# Eval("ItemName") %>

                                            × <%# Eval("Quantity") %>

                                            <span class="item-price">

                                                <%# Convert.ToDecimal(Eval("Price")).
                                                    ToString("0.00") %> د.أ

                                            </span>

                                            <div style="clear:both;"></div>

                                        </div>

                                    </ItemTemplate>

                                </asp:Repeater>

                            </div>


                            <asp:Panel
                                ID="pnlNewActions"
                                runat="server"
                                CssClass="actions">

                                <asp:Button
                                    ID="btnReject"
                                    runat="server"
                                    Text="✕ إلغاء"
                                    CssClass="btn btn-reject"
                                    CommandName="Reject"
                                    CommandArgument='<%# Eval("OrderID") %>'
                                    OnCommand="OrderCommand" />

                                <asp:Button
                                    ID="btnAccept"
                                    runat="server"
                                    Text="✓ تأكيد"
                                    CssClass="btn btn-accept"
                                    CommandName="Accept"
                                    CommandArgument='<%# Eval("OrderID") %>'
                                    OnCommand="OrderCommand" />

                            </asp:Panel>


                            <asp:Panel
                                ID="pnlProcessingActions"
                                runat="server"
                                CssClass="actions"
                                Visible="False">

                                <asp:Button
                                    ID="btnDeliver"
                                    runat="server"
                                    Text="✓ تم التسليم"
                                    CssClass="btn btn-deliver"
                                    CommandName="Deliver"
                                    CommandArgument='<%# Eval("OrderID") %>'
                                    OnCommand="OrderCommand" />

                            </asp:Panel>


                            <asp:Panel
                                ID="pnlCompleted"
                                runat="server"
                                CssClass="status status-completed"
                                Visible="False">

                                ✓ تم تسليم الطلب

                            </asp:Panel>

                        </div>

                    </ItemTemplate>

                </asp:Repeater>

            </div>

        </asp:Panel>


        <asp:Panel
            ID="pnlEmpty"
            runat="server"
            CssClass="empty"
            Visible="False">

            <h2>
                لا توجد طلبات
            </h2>

            <p>
                لا توجد فواتير في هذا القسم حالياً.
            </p>

        </asp:Panel>

    </div>

</form>

</body>

</html>