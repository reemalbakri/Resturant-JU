Imports System.Data.SqlClient
Imports System.Data
Imports System.Collections.Generic

Public Class Menu
    Inherits System.Web.UI.Page

    Private connectionString As String =
        "Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=JU;Integrated Security=True"


    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load

        If Session("Cart") Is Nothing Then
            Session("Cart") = New Dictionary(Of Integer, Integer)()
        End If

        If Not IsPostBack Then
            LoadMenu()
        End If

        UpdateTotal()

    End Sub


    '========================================
    ' LOAD MENU
    '========================================

    Private Sub LoadMenu()

        Dim dt As New DataTable()

        Using con As New SqlConnection(connectionString)

            Dim sql As String =
            "SELECT ItemID, ItemName, Category, Price, ImageUrl " &
            "FROM MenuItems " &
            "WHERE IsAvailable = 1 " &
            "ORDER BY ItemID"

            Using cmd As New SqlCommand(sql, con)

                Using da As New SqlDataAdapter(cmd)

                    da.Fill(dt)

                End Using

            End Using

        End Using


        '========================================
        ' BREAKFAST
        '========================================

        Dim breakfastRows =
        dt.Select("Category = 'وجبة الفطور'")

        Dim breakfastTable As DataTable = dt.Clone()

        For Each row As DataRow In breakfastRows
            breakfastTable.ImportRow(row)
        Next


        '========================================
        ' LUNCH
        '========================================

        Dim lunchRows =
        dt.Select("Category = 'وجبة الغذاء'")

        Dim lunchTable As DataTable = dt.Clone()

        For Each row As DataRow In lunchRows
            lunchTable.ImportRow(row)
        Next


        '========================================
        ' DISPLAY
        '========================================

        rptBreakfast.DataSource = breakfastTable
        rptBreakfast.DataBind()

        rptLunch.DataSource = lunchTable
        rptLunch.DataBind()

    End Sub


    '========================================
    ' GET QUANTITY
    '========================================

    Public Function GetQuantity(itemIDObject As Object) As String

        Dim itemID As Integer =
            Convert.ToInt32(itemIDObject)

        Dim cart =
            CType(Session("Cart"),
                  Dictionary(Of Integer, Integer))


        If cart.ContainsKey(itemID) Then
            Return cart(itemID).ToString()
        End If


        Return "0"

    End Function


    '========================================
    ' PLUS / MINUS
    '========================================

    Protected Sub Food_Command(
        sender As Object,
        e As CommandEventArgs)

        Dim itemID As Integer =
            Convert.ToInt32(e.CommandArgument)


        Dim cart =
            CType(Session("Cart"),
                  Dictionary(Of Integer, Integer))


        If e.CommandName = "Plus" Then

            If cart.ContainsKey(itemID) Then

                cart(itemID) += 1

            Else

                cart.Add(itemID, 1)

            End If


        ElseIf e.CommandName = "Minus" Then

            If cart.ContainsKey(itemID) Then

                cart(itemID) -= 1

                If cart(itemID) <= 0 Then
                    cart.Remove(itemID)
                End If

            End If

        End If


        Session("Cart") = cart


        'Reload menu with new quantities
        LoadMenu()

        UpdateTotal()

    End Sub


    '========================================
    ' TOTAL
    '========================================

    Private Sub UpdateTotal()

        Dim cart =
            CType(Session("Cart"),
                  Dictionary(Of Integer, Integer))


        If cart.Count = 0 Then

            lblTotal.Text = "0.00"

            Return

        End If


        Dim total As Decimal = 0D


        Using con As New SqlConnection(connectionString)

            con.Open()


            For Each item In cart

                Using cmd As New SqlCommand(
                    "SELECT Price FROM MenuItems WHERE ItemID=@ItemID",
                    con)

                    cmd.Parameters.AddWithValue(
                        "@ItemID",
                        item.Key)

                    Dim result = cmd.ExecuteScalar()


                    If result IsNot Nothing Then

                        Dim price As Decimal =
                            Convert.ToDecimal(result)

                        total +=
                            price * item.Value

                    End If

                End Using

            Next

        End Using


        lblTotal.Text =
            total.ToString("0.00")

    End Sub


    '========================================
    ' COMPLETE ORDER
    '========================================

    Protected Sub btnCompleteOrder_Click(
    sender As Object,
    e As EventArgs)

        Dim cart =
        CType(Session("Cart"),
              Dictionary(Of Integer, Integer))

        '========================================
        ' CHECK CART
        '========================================

        If cart.Count = 0 Then

            lblMessage.Text =
            "الرجاء اختيار وجبة واحدة على الأقل."

            Return

        End If


        '========================================
        ' CHECK LOGIN
        '========================================

        If Session("UserID") Is Nothing Then
            Response.Redirect("Login.aspx")
            Return
        End If


        Dim userID As Integer =
        Convert.ToInt32(Session("UserID"))


        Using con As New SqlConnection(connectionString)

            con.Open()

            Dim transaction =
            con.BeginTransaction()


            Try

                '========================================
                ' CALCULATE TOTAL
                '========================================

                Dim total As Decimal = 0D


                For Each item In cart

                    Using cmd As New SqlCommand(
                    "SELECT Price FROM MenuItems WHERE ItemID=@ItemID",
                    con,
                    transaction)

                        cmd.Parameters.AddWithValue(
                        "@ItemID",
                        item.Key)

                        Dim result = cmd.ExecuteScalar()


                        If result Is Nothing Then

                            Throw New Exception(
                            "لم يتم العثور على الوجبة رقم " &
                            item.Key.ToString())

                        End If


                        Dim price As Decimal =
                        Convert.ToDecimal(result)


                        total +=
                        price * item.Value

                    End Using

                Next


                '========================================
                ' CREATE ORDER
                '========================================

                Dim orderID As Integer


                Using cmd As New SqlCommand(
                "INSERT INTO Orders " &
                "(UserID, OrderNumber, OrderDate, TotalAmount, Status) " &
                "OUTPUT INSERTED.OrderID " &
                "VALUES " &
                "(@UserID, NULL, GETDATE(), @TotalAmount, N'تم استلام الطلب')",
                con,
                transaction)

                    cmd.Parameters.AddWithValue(
                    "@UserID",
                    userID)

                    cmd.Parameters.AddWithValue(
                    "@TotalAmount",
                    total)


                    orderID =
                    Convert.ToInt32(
                        cmd.ExecuteScalar())

                End Using


                '========================================
                ' CREATE ORDER NUMBER
                '========================================

                Dim orderNumber As String =
                "ORD-" & orderID.ToString("00000")


                Using cmd As New SqlCommand(
                "UPDATE Orders " &
                "SET OrderNumber=@OrderNumber " &
                "WHERE OrderID=@OrderID",
                con,
                transaction)

                    cmd.Parameters.AddWithValue(
                    "@OrderNumber",
                    orderNumber)

                    cmd.Parameters.AddWithValue(
                    "@OrderID",
                    orderID)

                    cmd.ExecuteNonQuery()

                End Using


                '========================================
                ' CREATE ORDER DETAILS
                '========================================

                For Each item In cart

                    Dim price As Decimal


                    Using cmd As New SqlCommand(
                    "SELECT Price FROM MenuItems WHERE ItemID=@ItemID",
                    con,
                    transaction)

                        cmd.Parameters.AddWithValue(
                        "@ItemID",
                        item.Key)

                        price =
                        Convert.ToDecimal(
                            cmd.ExecuteScalar())

                    End Using


                    Using cmd As New SqlCommand(
                    "INSERT INTO OrderDetails " &
                    "(OrderID, ItemID, Quantity, Price) " &
                    "VALUES (@OrderID,@ItemID,@Quantity,@Price)",
                    con,
                    transaction)

                        cmd.Parameters.AddWithValue(
                        "@OrderID",
                        orderID)

                        cmd.Parameters.AddWithValue(
                        "@ItemID",
                        item.Key)

                        cmd.Parameters.AddWithValue(
                        "@Quantity",
                        item.Value)

                        cmd.Parameters.AddWithValue(
                        "@Price",
                        price)

                        cmd.ExecuteNonQuery()

                    End Using

                Next


                '========================================
                ' CREATE FIRST TRACKING STATUS
                '========================================

                Using cmd As New SqlCommand(
                "INSERT INTO OrderTracking " &
                "(OrderID, Status, StatusDate) " &
                "VALUES (@OrderID, N'تم استلام الطلب', GETDATE())",
                con,
                transaction)

                    cmd.Parameters.AddWithValue(
                    "@OrderID",
                    orderID)

                    cmd.ExecuteNonQuery()

                End Using


                '========================================
                ' COMMIT
                '========================================

                transaction.Commit()


                '========================================
                ' CLEAR CART
                '========================================

                Session("Cart") =
                New Dictionary(Of Integer, Integer)()


                '========================================
                ' GO TO SUCCESS PAGE
                '========================================

                Response.Redirect(
                "OrderConfirmation.aspx?OrderID=" &
                orderID.ToString())


            Catch ex As Exception

                transaction.Rollback()

                lblMessage.Text =
                "حدث خطأ أثناء إتمام الطلب: " &
                ex.Message

            End Try

        End Using

    End Sub

End Class