Imports System.Data.SqlClient
Imports System.Configuration
Imports System.Data

Public Class CashierHome

    Inherits System.Web.UI.Page


    ' ==========================================
    ' CURRENT SECTION
    ' ==========================================

    Private Property CurrentSection As String

        Get

            If ViewState("CurrentSection") Is Nothing Then
                Return "New"
            End If

            Return ViewState("CurrentSection").ToString()

        End Get

        Set(value As String)

            ViewState("CurrentSection") = value

        End Set

    End Property


    ' ==========================================
    ' PAGE LOAD
    ' ==========================================

    Protected Sub Page_Load(
    ByVal sender As Object,
    ByVal e As EventArgs
) Handles Me.Load

        ' ==========================================
        ' CHECK LOGIN
        ' ==========================================

        If Session("UserID") Is Nothing Then

            Response.Redirect("Login.aspx")
            Return

        End If


        ' ==========================================
        ' CHECK ACCOUNT TYPE
        ' ==========================================

        If Session("AccountType") Is Nothing Then

            Session.Clear()

            Response.Redirect("Login.aspx")
            Return

        End If


        Dim accountType As String =
        Session("AccountType").ToString().Trim()


        If Not String.Equals(
        accountType,
        "Casher",
        StringComparison.OrdinalIgnoreCase
    ) Then

            Response.Redirect("CashierHome.aspx")
            Return

        End If


        ' ==========================================
        ' LOAD DASHBOARD
        ' ==========================================

        If Not IsPostBack Then

            CurrentSection = "New"

            LoadDashboard()

        End If

    End Sub

    ' ==========================================
    ' CONNECTION
    ' ==========================================

    Private Function GetConnectionString() As String

        Return ConfigurationManager.
            ConnectionStrings("JU").
            ConnectionString

    End Function


    ' ==========================================
    ' LOAD DASHBOARD
    ' ==========================================

    Private Sub LoadDashboard()

        Try

            LoadCounts()

            LoadOrders()

        Catch ex As Exception

            lblMessage.ForeColor =
                Drawing.Color.Red

            lblMessage.Text =
                "حدث خطأ: " & ex.Message

        End Try

    End Sub


    ' ==========================================
    ' LOAD COUNTS
    ' ==========================================

    Private Sub LoadCounts()

        Using con As New SqlConnection(
            GetConnectionString()
        )

            con.Open()


            ' ==================================
            ' NEW ORDERS
            ' تم استلام الطلب
            ' ==================================

            Dim newQuery As String =
                "SELECT COUNT(*) " &
                "FROM Orders " &
                "WHERE Status = N'تم استلام الطلب'"


            Using cmd As New SqlCommand(
                newQuery,
                con
            )

                btnNewOrders.Text =
                    "طلبات جديدة" & vbCrLf &
                    cmd.ExecuteScalar().ToString()

            End Using


            ' ==================================
            ' PROCESSING
            ' قيد التنفيذ
            ' ==================================

            Dim processingQuery As String =
                "SELECT COUNT(*) " &
                "FROM Orders " &
                "WHERE Status = N'قيد التنفيذ'"


            Using cmd As New SqlCommand(
                processingQuery,
                con
            )

                btnProcessing.Text =
                    "قيد التنفيذ" & vbCrLf &
                    cmd.ExecuteScalar().ToString()

            End Using


            ' ==================================
            ' COMPLETED TODAY
            ' تم التسليم
            ' ==================================

            Dim completedQuery As String =
                "SELECT COUNT(*) " &
                "FROM Orders " &
                "WHERE Status = N'تم التسليم' " &
                "AND DeliveredDate >= CAST(GETDATE() AS DATE) " &
                "AND DeliveredDate < DATEADD(DAY, 1, CAST(GETDATE() AS DATE))"


            Using cmd As New SqlCommand(
                completedQuery,
                con
            )

                btnCompleted.Text =
                    "مكتملة اليوم" & vbCrLf &
                    cmd.ExecuteScalar().ToString()

            End Using

        End Using

    End Sub


    ' ==========================================
    ' LOAD ORDERS
    ' ==========================================

    Private Sub LoadOrders()

        Dim query As String = ""


        ' ==========================================
        ' NEW ORDERS
        ' ==========================================

        If CurrentSection = "New" Then

            lblSectionTitle.Text =
                "الطلبات الجديدة"


            query =
                "SELECT " &
                "O.OrderID, " &
                "O.UserID, " &
                "U.FullName, " &
                "U.Email, " &
                "O.OrderDate, " &
                "O.TotalAmount, " &
                "O.Status, " &
                "O.OrderNumber " &
                "FROM Orders O " &
                "LEFT JOIN Users U " &
                "ON O.UserID = U.UserID " &
                "WHERE O.Status = N'تم استلام الطلب' " &
                "ORDER BY O.OrderDate DESC"


            ' ==========================================
            ' PROCESSING ORDERS
            ' ==========================================

        ElseIf CurrentSection = "Processing" Then

            lblSectionTitle.Text =
                "الطلبات قيد التنفيذ"


            query =
                "SELECT " &
                "O.OrderID, " &
                "O.UserID, " &
                "U.FullName, " &
                "U.Email, " &
                "O.OrderDate, " &
                "O.TotalAmount, " &
                "O.Status, " &
                "O.OrderNumber " &
                "FROM Orders O " &
                "LEFT JOIN Users U " &
                "ON O.UserID = U.UserID " &
                "WHERE O.Status = N'قيد التنفيذ' " &
                "ORDER BY O.OrderDate ASC"


            ' ==========================================
            ' COMPLETED TODAY
            ' ==========================================

        ElseIf CurrentSection = "Completed" Then

            lblSectionTitle.Text =
                "الطلبات المكتملة اليوم"


            query =
                "SELECT " &
                "O.OrderID, " &
                "O.UserID, " &
                "U.FullName, " &
                "U.Email, " &
                "O.OrderDate, " &
                "O.DeliveredDate, " &
                "O.TotalAmount, " &
                "O.Status, " &
                "O.OrderNumber " &
                "FROM Orders O " &
                "LEFT JOIN Users U " &
                "ON O.UserID = U.UserID " &
                "WHERE O.Status = N'تم التسليم' " &
                "AND O.DeliveredDate >= CAST(GETDATE() AS DATE) " &
                "AND O.DeliveredDate < DATEADD(DAY, 1, CAST(GETDATE() AS DATE)) " &
                "ORDER BY O.DeliveredDate DESC"

        End If


        ' ==========================================
        ' GET DATA
        ' ==========================================

        Dim dt As New DataTable()


        Using con As New SqlConnection(
            GetConnectionString()
        )

            Using cmd As New SqlCommand(
                query,
                con
            )

                Using adapter As New SqlDataAdapter(cmd)

                    adapter.Fill(dt)

                End Using

            End Using

        End Using


        ' ==========================================
        ' SHOW / HIDE ORDERS
        ' ==========================================

        If dt.Rows.Count = 0 Then

            pnlOrders.Visible = False

            pnlEmpty.Visible = True

        Else

            pnlOrders.Visible = True

            pnlEmpty.Visible = False

            rptOrders.DataSource = dt

            rptOrders.DataBind()

        End If

    End Sub


    ' ==========================================
    ' NEW ORDERS BUTTON
    ' ==========================================

    Protected Sub btnNewOrders_Click(
        ByVal sender As Object,
        ByVal e As EventArgs
    )

        CurrentSection = "New"

        lblMessage.Text = ""

        LoadDashboard()

    End Sub


    ' ==========================================
    ' PROCESSING BUTTON
    ' ==========================================

    Protected Sub btnProcessing_Click(
        ByVal sender As Object,
        ByVal e As EventArgs
    )

        CurrentSection = "Processing"

        lblMessage.Text = ""

        LoadDashboard()

    End Sub


    ' ==========================================
    ' COMPLETED BUTTON
    ' ==========================================

    Protected Sub btnCompleted_Click(
        ByVal sender As Object,
        ByVal e As EventArgs
    )

        CurrentSection = "Completed"

        lblMessage.Text = ""

        LoadDashboard()

    End Sub


    ' ==========================================
    ' LOAD ORDER ITEMS
    ' ==========================================

    Protected Sub rptOrders_ItemDataBound(
        ByVal sender As Object,
        ByVal e As RepeaterItemEventArgs
    )

        If e.Item.ItemType <> ListItemType.Item AndAlso
           e.Item.ItemType <> ListItemType.AlternatingItem Then

            Return

        End If


        ' Get OrderID

        Dim orderID As Integer =
            Convert.ToInt32(
                DataBinder.Eval(
                    e.Item.DataItem,
                    "OrderID"
                )
            )


        ' ==========================================
        ' GET PANELS
        ' ==========================================

        Dim pnlNewActions As Panel =
            CType(
                e.Item.FindControl("pnlNewActions"),
                Panel
            )


        Dim pnlProcessingActions As Panel =
            CType(
                e.Item.FindControl("pnlProcessingActions"),
                Panel
            )


        Dim pnlCompleted As Panel =
            CType(
                e.Item.FindControl("pnlCompleted"),
                Panel
            )


        ' ==========================================
        ' SHOW CORRECT BUTTONS
        ' ==========================================

        If CurrentSection = "New" Then

            pnlNewActions.Visible = True

            pnlProcessingActions.Visible = False

            pnlCompleted.Visible = False


        ElseIf CurrentSection = "Processing" Then

            pnlNewActions.Visible = False

            pnlProcessingActions.Visible = True

            pnlCompleted.Visible = False


        Else

            pnlNewActions.Visible = False

            pnlProcessingActions.Visible = False

            pnlCompleted.Visible = True

        End If


        ' ==========================================
        ' LOAD ORDER ITEMS
        ' ==========================================

        Dim dtItems As New DataTable()


        Dim query As String =
            "SELECT " &
            "OD.Quantity, " &
            "OD.Price, " &
            "M.ItemName " &
            "FROM OrderDetails OD " &
            "LEFT JOIN MenuItems M " &
            "ON OD.ItemID = M.ItemID " &
            "WHERE OD.OrderID = @OrderID " &
            "ORDER BY OD.OrderDetailID"


        Using con As New SqlConnection(
            GetConnectionString()
        )

            Using cmd As New SqlCommand(
                query,
                con
            )

                cmd.Parameters.Add(
                    "@OrderID",
                    SqlDbType.Int
                ).Value = orderID


                Using adapter As New SqlDataAdapter(cmd)

                    adapter.Fill(dtItems)

                End Using

            End Using

        End Using


        ' ==========================================
        ' DISPLAY ITEMS
        ' ==========================================

        Dim rptItems As Repeater =
            CType(
                e.Item.FindControl("rptItems"),
                Repeater
            )


        rptItems.DataSource = dtItems

        rptItems.DataBind()

    End Sub


    ' ==========================================
    ' ACCEPT / REJECT / DELIVER
    ' ==========================================

    Protected Sub OrderCommand(
        ByVal sender As Object,
        ByVal e As CommandEventArgs
    )

        Dim orderID As Integer


        If Not Integer.TryParse(
            e.CommandArgument.ToString(),
            orderID
        ) Then

            Return

        End If


        Try

            Using con As New SqlConnection(
                GetConnectionString()
            )

                con.Open()


                ' ==================================
                ' ACCEPT
                ' ==================================

                If e.CommandName = "Accept" Then

                    Dim query As String =
                        "UPDATE Orders " &
                        "SET Status = N'قيد التنفيذ' " &
                        "WHERE OrderID = @OrderID " &
                        "AND Status = N'تم استلام الطلب'"


                    Using cmd As New SqlCommand(
                        query,
                        con
                    )

                        cmd.Parameters.Add(
                            "@OrderID",
                            SqlDbType.Int
                        ).Value = orderID


                        cmd.ExecuteNonQuery()

                    End Using


                    lblMessage.ForeColor =
                        Drawing.Color.Green

                    lblMessage.Text =
                        "تم قبول الطلب بنجاح."


                    ' ==================================
                    ' REJECT
                    ' ==================================

                ElseIf e.CommandName = "Reject" Then

                    Dim query As String =
                        "UPDATE Orders " &
                        "SET Status = N'مرفوض' " &
                        "WHERE OrderID = @OrderID " &
                        "AND Status = N'تم استلام الطلب'"


                    Using cmd As New SqlCommand(
                        query,
                        con
                    )

                        cmd.Parameters.Add(
                            "@OrderID",
                            SqlDbType.Int
                        ).Value = orderID


                        cmd.ExecuteNonQuery()

                    End Using


                    lblMessage.ForeColor =
                        Drawing.Color.Green

                    lblMessage.Text =
                        "تم رفض الطلب."


                    ' ==================================
                    ' DELIVER
                    ' ==================================

                ElseIf e.CommandName = "Deliver" Then

                    Dim query As String =
                        "UPDATE Orders " &
                        "SET Status = N'تم التسليم', " &
                        "DeliveredDate = GETDATE() " &
                        "WHERE OrderID = @OrderID " &
                        "AND Status = N'قيد التنفيذ'"


                    Using cmd As New SqlCommand(
                        query,
                        con
                    )

                        cmd.Parameters.Add(
                            "@OrderID",
                            SqlDbType.Int
                        ).Value = orderID


                        cmd.ExecuteNonQuery()

                    End Using


                    lblMessage.ForeColor =
                        Drawing.Color.Green

                    lblMessage.Text =
                        "تم تسجيل تسليم الطلب بنجاح."

                End If

            End Using


            ' Refresh dashboard

            LoadDashboard()


        Catch ex As Exception

            lblMessage.ForeColor =
                Drawing.Color.Red

            lblMessage.Text =
                "حدث خطأ: " & ex.Message

        End Try

    End Sub

End Class