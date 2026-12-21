Imports System.Data
Imports System.Data.SqlClient

Public Class OrderConfirmation
    Inherits System.Web.UI.Page

    Private connectionString As String =
    "Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=JU;Integrated Security=True"


    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load

        If Not IsPostBack Then

            If Request.QueryString("OrderID") Is Nothing Then
                Response.Redirect("Menu.aspx")
                Return
            End If

            Dim orderID As Integer

            If Not Integer.TryParse(
            Request.QueryString("OrderID"),
            orderID) Then

                Response.Redirect("Menu.aspx")
                Return

            End If

            LoadOrder(orderID)
            LoadInvoice(orderID)

        End If

    End Sub


    '========================================
    ' LOAD ORDER
    '========================================

    Private Sub LoadOrder(orderID As Integer)

        Using con As New SqlConnection(connectionString)

            Dim sql As String =
                "SELECT OrderNumber, OrderDate, TotalAmount " &
                "FROM Orders " &
                "WHERE OrderID=@OrderID"

            Using cmd As New SqlCommand(sql, con)

                cmd.Parameters.AddWithValue("@OrderID", orderID)

                con.Open()

                Using reader As SqlDataReader = cmd.ExecuteReader()

                    If reader.Read() Then

                        lblOrderNumber.Text =
                            reader("OrderNumber").ToString()

                        lblOrderDate.Text =
                            Convert.ToDateTime(
                                reader("OrderDate")
                            ).ToString("yyyy/MM/dd hh:mm tt")

                        lblTotal.Text =
                            Convert.ToDecimal(
                                reader("TotalAmount")
                            ).ToString("0.00")

                    Else

                        Response.Redirect("Menu.aspx")
                        Return

                    End If

                End Using

            End Using

        End Using

    End Sub


    '========================================
    ' LOAD TRACKING
    '========================================




    '========================================
    ' LOAD INVOICE
    '========================================

    Private Sub LoadInvoice(orderID As Integer)

        Dim dt As New DataTable()

        Using con As New SqlConnection(connectionString)

            Dim sql As String =
                "SELECT " &
                "m.ItemName, " &
                "od.Quantity, " &
                "od.Price, " &
                "(od.Quantity * od.Price) AS Subtotal " &
                "FROM OrderDetails od " &
                "INNER JOIN MenuItems m " &
                "ON od.ItemID = m.ItemID " &
                "WHERE od.OrderID=@OrderID"

            Using cmd As New SqlCommand(sql, con)

                cmd.Parameters.AddWithValue("@OrderID", orderID)

                Using da As New SqlDataAdapter(cmd)

                    da.Fill(dt)

                End Using

            End Using

        End Using

        rptInvoice.DataSource = dt
        rptInvoice.DataBind()

    End Sub


    '========================================
    ' TRACKING STYLE
    '========================================


End Class
