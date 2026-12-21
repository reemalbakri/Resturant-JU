<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="OrderTracking.aspx.vb" Inherits="advsoft.OrderTracking" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>تتبع طلباتي</title>

    <style>

        body {
            margin: 0;
            background: #f4f6f9;
            font-family: 'Segoe UI', sans-serif;
            direction: rtl;
        }

        .container {
            width: 90%;
            max-width: 950px;
            margin: 40px auto;
        }

        .page-title {
            text-align: center;
            color: #B51C00;
            font-size: 32px;
            font-weight: bold;
            margin-bottom: 30px;
        }

        .message {
            display: block;
            text-align: center;
            color: #c62828;
            font-weight: bold;
            margin: 20px;
        }

        /* ORDER CARD */

        .order-card {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.10);
            margin-bottom: 30px;
        }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            border-bottom: 2px solid #B51C00;
            padding-bottom: 20px;
            margin-bottom: 25px;
            gap: 15px;
        }

        .order-number {
            font-size: 24px;
            font-weight: bold;
            color: #B51C00;
        }

        .current-status {
            background: linen;
            color: #B51C00;
            padding: 10px 18px;
            border-radius: 20px;
            font-weight: bold;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #B51C00;
        }

        .info-label {
            font-weight: bold;
            color: #555;
        }

        .info-value {
            color: #333;
        }

        /* SECTION TITLE */

        .section-title {
            color: #B51C00;
            font-size: 23px;
            font-weight: bold;
            margin-top: 25px;
            margin-bottom: 20px;
            border-bottom: 2px solid #B51C00;
            padding-bottom: 10px;
        }
/* =========================
   TRACKING
========================= */

.tracking {
    position: relative;
    margin-top: 20px;
}

.tracking-item {
    position: relative;
    padding: 15px 55px 20px 10px;
    margin-bottom: 10px;

    border-right: 4px solid #ddd;

    color: #999;
}

/* Inactive dot */

.tracking-item::before {
    content: "";
    position: absolute;
    right: -12px;
    top: 15px;
    width: 18px;
    height: 18px;
    border-radius: 50%;
    background: #ddd;
    border: 3px solid #ddd;
}

.tracking-active::before {
    background: #B51C00;
    border-color: #B51C00;
}

/* Active step */

.tracking-active {
    border-right-color: #B51C00;
}


.tracking-status {
    font-size: 18px;
    font-weight: bold;
    color: #999;
}

.tracking-active .tracking-status {
    color: #B51C00;
}

.tracking-date {
    color: #999;
    font-size: 14px;
    margin-top: 5px;
}

.tracking-active .tracking-date {
    color: #777;
}

        /* INVOICE */

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th,
        td {
            padding: 13px;
            border-bottom: 1px solid #B51C00;
            text-align: right;
        }

        th {
            color: #B51C00;
            font-size: 16px;
        }

        .total {
            text-align: left;
            font-size: 22px;
            font-weight: bold;
            color: #B51C00;
            margin-top: 20px;
        }

        .back-button {
            display: inline-block;
            padding: 12px 25px;
            background: #B51C00;
            color: white;
            text-decoration: none;
            border-radius: 7px;
            margin-top: 10px;
        }

        .back-button:hover {
            background: #B51C00;
        }

        .no-orders {
            background: white;
            padding: 40px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 5px 20px rgba(0,0,0,0.10);
            color: #777;
            font-size: 20px;
        }

        @media(max-width:700px) {

            .container {
                width: 95%;
            }

            .order-header {
                flex-direction: column;
                align-items: flex-start;
            }

            .info-row {
                gap: 15px;
            }

            table {
                font-size: 14px;
            }

        }

    </style>

</head>


<body>

<form id="form1" runat="server">

<div class="container">

    <!-- PAGE TITLE -->

    <div class="page-title">
        تتبع طلباتي
    </div>


    <!-- MESSAGE -->

    <asp:Label
        ID="lblMessage"
        runat="server"
        CssClass="message">
    </asp:Label>


    <!-- ORDERS -->

    <asp:Repeater
        ID="rptOrders"
        runat="server"
        OnItemDataBound="rptOrders_ItemDataBound">

        <ItemTemplate>

            <div class="order-card">


                <!-- ORDER HEADER -->

                <div class="order-header">

                    <div class="order-number">

                        رقم الطلب:
                        <%# Eval("OrderNumber") %>

                    </div>


                    <div class="current-status">

                        <%# Eval("Status") %>

                    </div>

                </div>


                <!-- ORDER INFORMATION -->

                <div class="info-row">

                    <span class="info-label">
                        تاريخ الطلب
                    </span>

                    <span class="info-value">

                        <%# Convert.ToDateTime(Eval("OrderDate")).ToString("yyyy/MM/dd hh:mm tt") %>

                    </span>

                </div>


                <div class="info-row">

                    <span class="info-label">
                        المبلغ الإجمالي
                    </span>

                    <span class="info-value">

                        <%# Convert.ToDecimal(Eval("TotalAmount")).ToString("0.00") %>
                        JD

                    </span>

                </div>


                <div class="tracking">

    <!-- STEP 1 -->

    <asp:Panel
        ID="pnlStep1"
        runat="server"
        CssClass="tracking-item">

        <div class="tracking-status">
            تم استلام الطلب
        </div>

        <div class="tracking-date">
            تم استلام طلبك من المطعم
        </div>

    </asp:Panel>


    <!-- STEP 2 -->

    <asp:Panel
        ID="pnlStep2"
        runat="server"
        CssClass="tracking-item">

        <div class="tracking-status">
            قيد التنفيذ
        </div>

        <div class="tracking-date">
            جاري تحضير طلبك
        </div>

    </asp:Panel>


    <!-- STEP 3 -->

    <asp:Panel
        ID="pnlStep3"
        runat="server"
        CssClass="tracking-item">

        <div class="tracking-status">
            جاهز للاستلام
        </div>

        <div class="tracking-date">
            طلبك جاهز للاستلام
        </div>

    </asp:Panel>

</div>


                <!-- INVOICE -->

                <div class="section-title">
                    تفاصيل الطلب
                </div>


                <asp:Repeater
                    ID="rptInvoice"
                    runat="server">

                    <HeaderTemplate>

                        <table>

                            <tr>

                                <th>
                                    الوجبة
                                </th>

                                <th>
                                    الكمية
                                </th>

                                <th>
                                    السعر
                                </th>

                                <th>
                                    المجموع
                                </th>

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
                                <%# Eval("Price", "{0:0.00}") %>
                                JD
                            </td>

                            <td>
                                <%# Eval("Subtotal", "{0:0.00}") %>
                                JD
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
                        ID="lblInvoiceTotal"
                        runat="server">
                    </asp:Label>

                    JD

                </div>


            </div>

        </ItemTemplate>

    </asp:Repeater>


    <!-- NO ORDERS -->

    <asp:Panel
        ID="pnlNoOrders"
        runat="server"
        CssClass="no-orders"
        Visible="false">

        لا يوجد لديك أي طلبات حالياً.

        <br /><br />

        <a href="Menu.aspx"
           class="back-button">

            تصفح قائمة الطعام

        </a>

    </asp:Panel>


    <div style="text-align:center;">

        <a href="Home.aspx"
           class="back-button">

            العودة إلى الرئيسية

        </a>

    </div>


</div>

</form>

</body>

</html>