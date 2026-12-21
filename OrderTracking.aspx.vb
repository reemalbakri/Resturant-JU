Imports System.Data.SqlClient
Imports System.Data

Public Class OrderTracking
    Inherits System.Web.UI.Page

    Private connectionString As String =
        "Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=JU;Integrated Security=True"


    '========================================================
    ' PAGE LOAD
    '========================================================

    Protected Sub Page_Load(
        sender As Object,
        e As EventArgs) Handles Me.Load


        'Customer must be logged in

        If Session("UserID") Is Nothing Then

            Response.Redirect("Login.aspx")

            Return

        End If


        If Not IsPostBack Then

            LoadOrders()

        End If

    End Sub


    '========================================================
    ' LOAD CUSTOMER ORDERS
    '========================================================

    Private Sub LoadOrders()

        Dim userID As Integer =
            Convert.ToInt32(Session("UserID"))


        Dim dt As New DataTable()


        Using con As New SqlConnection(connectionString)

            Dim sql As String =
                "SELECT OrderID, OrderNumber, OrderDate, " &
                "TotalAmount, Status " &
                "FROM Orders " &
                "WHERE UserID = @UserID " &
                "ORDER BY OrderDate DESC"


            Using cmd As New SqlCommand(sql, con)

                cmd.Parameters.AddWithValue(
                    "@UserID",
                    userID
                )


                Using da As New SqlDataAdapter(cmd)

                    da.Fill(dt)

                End Using

            End Using

        End Using


        '========================================
        ' CHECK IF CUSTOMER HAS ORDERS
        '========================================

        If dt.Rows.Count = 0 Then

            pnlNoOrders.Visible = True

            rptOrders.Visible = False

            Return

        End If


        pnlNoOrders.Visible = False

        rptOrders.Visible = True


        rptOrders.DataSource = dt

        rptOrders.DataBind()

    End Sub


    '========================================================
    ' REPEATER ITEM DATA BOUND
    '========================================================

    Protected Sub rptOrders_ItemDataBound(
    sender As Object,
    e As RepeaterItemEventArgs
)

        If e.Item.ItemType = ListItemType.Item OrElse
       e.Item.ItemType = ListItemType.AlternatingItem Then


            ' ==========================================
            ' GET ORDER STATUS
            ' ==========================================

            Dim status As String =
            DataBinder.Eval(
                e.Item.DataItem,
                "Status"
            ).ToString()


            ' ==========================================
            ' GET TRACKING PANELS
            ' ==========================================

            Dim step1 As Panel =
            CType(
                e.Item.FindControl("pnlStep1"),
                Panel
            )

            Dim step2 As Panel =
            CType(
                e.Item.FindControl("pnlStep2"),
                Panel
            )

            Dim step3 As Panel =
            CType(
                e.Item.FindControl("pnlStep3"),
                Panel
            )


            ' ==========================================
            ' SET TRACKING STATUS
            ' ==========================================

            SetTrackingStatus(
            status,
            step1,
            step2,
            step3
        )


            ' ==========================================
            ' GET ORDER ID
            ' ==========================================

            Dim orderID As Integer =
            Convert.ToInt32(
                DataBinder.Eval(
                    e.Item.DataItem,
                    "OrderID"
                )
            )


            ' ==========================================
            ' LOAD INVOICE
            ' ==========================================

            Dim rptInvoice As Repeater =
            CType(
                e.Item.FindControl("rptInvoice"),
                Repeater
            )


            Dim lblInvoiceTotal As Label =
            CType(
                e.Item.FindControl("lblInvoiceTotal"),
                Label
            )


            Dim invoiceTable As DataTable =
            GetInvoice(orderID)


            ' ==========================================
            ' DISPLAY INVOICE ITEMS
            ' ==========================================

            rptInvoice.DataSource = invoiceTable

            rptInvoice.DataBind()


            ' ==========================================
            ' CALCULATE TOTAL
            ' ==========================================

            Dim total As Decimal = 0D


            For Each row As DataRow In invoiceTable.Rows

                total += Convert.ToDecimal(
                row("Subtotal")
            )

            Next


            lblInvoiceTotal.Text =
            total.ToString("0.00")


        End If

    End Sub

    '========================================================
    ' GET INVOICE
    '========================================================

    Private Function GetInvoice(
        orderID As Integer) As DataTable


        Dim dt As New DataTable()


        Using con As New SqlConnection(connectionString)

            Dim sql As String =
                "SELECT " &
                "M.ItemName, " &
                "OD.Quantity, " &
                "OD.Price, " &
                "(OD.Quantity * OD.Price) AS Subtotal " &
                "FROM OrderDetails OD " &
                "INNER JOIN MenuItems M " &
                "ON OD.ItemID = M.ItemID " &
                "WHERE OD.OrderID = @OrderID"


            Using cmd As New SqlCommand(
                sql,
                con)


                cmd.Parameters.AddWithValue(
                    "@OrderID",
                    orderID
                )


                Using da As New SqlDataAdapter(cmd)

                    da.Fill(dt)

                End Using

            End Using

        End Using


        Return dt

    End Function
    Private Sub SetTrackingStatus(
        currentStatus As String,
        step1 As Panel,
        step2 As Panel,
        step3 As Panel
    )

        ' Reset all steps
        step1.CssClass = "tracking-item"
        step2.CssClass = "tracking-item"
        step3.CssClass = "tracking-item"

        currentStatus = currentStatus.Trim()

        ' ==========================================
        ' STEP 1 - ORDER RECEIVED
        ' ==========================================

        If currentStatus = "تم استلام الطلب" Then

            step1.CssClass = "tracking-item tracking-active"


            ' ==========================================
            ' STEP 2 - PREPARING
            ' ==========================================

        ElseIf currentStatus = "قيد التنفيذ" Then

            step1.CssClass = "tracking-item tracking-active"
            step2.CssClass = "tracking-item tracking-active"


            ' ==========================================
            ' STEP 3 - READY FOR PICKUP
            ' ==========================================

        ElseIf currentStatus = "جاهز للاستلام" Then

            step1.CssClass = "tracking-item tracking-active"
            step2.CssClass = "tracking-item tracking-active"
            step3.CssClass = "tracking-item tracking-active"


            ' ==========================================
            ' DELIVERED
            ' ==========================================

        ElseIf currentStatus = "تم التسليم" Then

            step1.CssClass = "tracking-item tracking-active"
            step2.CssClass = "tracking-item tracking-active"
            step3.CssClass = "tracking-item tracking-active"

        End If

    End Sub
End Class