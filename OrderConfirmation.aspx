<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="OrderConfirmation.aspx.vb" Inherits="advsoft.OrderConfirmation" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

<title>تم إتمام الطلب بنجاح</title>

<style>

    body {
        margin: 0;
        background: #f4f6f9;
        font-family: 'Segoe UI', sans-serif;
        direction: rtl;
    }

    .container {
        width: 90%;
        max-width: 900px;
        margin: 50px auto;
    }

    .success-box {
        background: white;
        border-radius: 15px;
        padding: 40px;
        text-align: center;
        box-shadow: 0 5px 20px rgba(0,0,0,0.12);
        margin-bottom: 25px;
    }

    .success-icon {
        font-size: 60px;
        color: #B51C00;
    }

    .success-title {
        color: #B51C00;
        font-size: 32px;
        font-weight: bold;
        margin: 15px 0;
    }

    .order-number {
        font-size: 24px;
        font-weight: bold;
        color: #B51C00;
        margin: 15px;
    }

    .section {
        background: white;
        border-radius: 15px;
        padding: 30px;
        margin-bottom: 25px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.08);
    }

    .section-title {
        color: #B51C00;
        font-size: 24px;
        font-weight: bold;
        margin-bottom: 20px;
        border-bottom: 2px solid #B51C00;
        padding-bottom: 10px;
    }

    .tracking {
        display: flex;
        flex-direction: column;
        gap: 15px;
    }

    .tracking-item {
        padding: 15px;
        border-radius: 8px;
        background: #B51C00;
    }

    .tracking-active {
        background: #e8f5e9;
        color: #B51C00;
        font-weight: bold;
    }

    .tracking-date {
        font-size: 13px;
        color: #777;
    }

    table {
        width: 100%;
        border-collapse: collapse;
    }

    th, td {
        padding: 12px;
        border-bottom: 1px solid #ddd;
        text-align: right;
    }

    th {
        color: #B51C00;
    }

    .total {
        font-size: 22px;
        font-weight: bold;
        color: #B51C00;
        margin-top: 20px;
        text-align: left;
    }

    .buttons {
        text-align: center;
        margin-top: 25px;
    }

    .btn {
        display: inline-block;
        padding: 12px 25px;
        margin: 5px;
        background: #B51C00;
        color: white;
        text-decoration: none;
        border-radius: 7px;
    }

    .btn:hover {
        background: #07552e;
    }

</style>

</head>

<body>

<form id="form1" runat="server">

<div class="container">

    <!-- SUCCESS -->

    <div class="success-box">

        <div class="success-icon">
            ✓
        </div>

        <div class="success-title">
            تم إتمام الطلب بنجاح
        </div>

        <div>
            شكراً لك، تم استلام طلبك بنجاح.
        </div>

        <div class="order-number">

            رقم الطلب:

            <asp:Label
                ID="lblOrderNumber"
                runat="server">
            </asp:Label>

        </div>

        <div>

            تاريخ الطلب:

            <asp:Label
                ID="lblOrderDate"
                runat="server">
            </asp:Label>

        </div>

    </div>


    <!-- INVOICE -->

    <div class="section">

        <div class="section-title">
            تفاصيل الفاتورة
        </div>

        <asp:Repeater
            ID="rptInvoice"
            runat="server">

            <HeaderTemplate>

                <table>

                    <tr>

                        <th>الوجبة</th>

                        <th>الكمية</th>

                        <th>السعر</th>

                        <th>المجموع</th>

                    </tr>

            </HeaderTemplate>

            <ItemTemplate>

                <tr>

                    <td>
                        <%# Eval("ItemName") %>
                    </td>

                    <td>
                        <%# Eval("Quantity") %>
                    </td>

                    <td>
                        <%# Eval("Price", "{0:0.00}") %> JD
                    </td>

                    <td>
                        <%# Eval("Subtotal", "{0:0.00}") %> JD
                    </td>

                </tr>

            </ItemTemplate>

            <FooterTemplate>

                </table>

            </FooterTemplate>

        </asp:Repeater>


        <div class="total">

            المجموع:

            <asp:Label
                ID="lblTotal"
                runat="server">
            </asp:Label>

            JD

        </div>

    </div>


    <div class="buttons">

        <a href="OrderTracking.aspx"
           class="btn">

            تتبع الطلب

        </a>

        <a href="Menu.aspx"
           class="btn">

            العودة إلى القائمة

        </a>

    </div>

</div>

</form>

</body>

</html>
