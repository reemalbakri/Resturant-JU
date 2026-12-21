Imports System.Data.SqlClient
Imports System.Configuration

Public Class Statistics
    Inherits System.Web.UI.Page


    Private ReadOnly connectionString As String =
        ConfigurationManager.ConnectionStrings("JU").ConnectionString


    Protected Sub Page_Load(
        sender As Object,
        e As EventArgs
    ) Handles Me.Load


        If Not IsPostBack Then

            LoadStatistics()

        End If

    End Sub


    Private Sub LoadStatistics()

        Try

            Using con As New SqlConnection(connectionString)

                con.Open()


                ' ==========================================
                ' 1. NUMBER OF ORDERS TODAY
                ' ==========================================

                Dim sqlOrders As String =
                    "SELECT COUNT(*)
                     FROM Orders
                     WHERE OrderDate >= CAST(GETDATE() AS DATE)
                     AND OrderDate < DATEADD(DAY, 1, CAST(GETDATE() AS DATE))"


                Using cmd As New SqlCommand(sqlOrders, con)

                    Dim result As Object =
                        cmd.ExecuteScalar()

                    If result Is Nothing OrElse
                       result Is DBNull.Value Then

                        lblTodayOrders.Text = "0"

                    Else

                        lblTodayOrders.Text =
                            Convert.ToInt32(result).ToString()

                    End If

                End Using


                ' ==========================================
                ' 2. TOTAL SALES
                ' ==========================================

                Dim sqlSales As String =
                    "SELECT ISNULL(SUM(TotalAmount), 0)
                     FROM Orders"


                Using cmd As New SqlCommand(sqlSales, con)

                    Dim result As Object =
                        cmd.ExecuteScalar()

                    Dim totalSales As Decimal = 0D


                    If result IsNot Nothing AndAlso
                       result IsNot DBNull.Value Then

                        totalSales =
                            Convert.ToDecimal(result)

                    End If


                    lblTotalSales.Text =
                        totalSales.ToString("0.00") & " JD"

                End Using


                ' ==========================================
                ' 3. LUNCH ITEMS
                ' ==========================================

                Dim sqlLunch As String =
                    "SELECT COUNT(*)
                     FROM MenuItems
                     WHERE Category = @Category
                     AND IsAvailable = 1"


                Using cmd As New SqlCommand(sqlLunch, con)

                    cmd.Parameters.AddWithValue(
                        "@Category",
                        "وجبة الغذاء"
                    )


                    Dim result As Object =
                        cmd.ExecuteScalar()


                    If result Is Nothing OrElse
                       result Is DBNull.Value Then

                        lblLunchItems.Text = "0"

                    Else

                        lblLunchItems.Text =
                            Convert.ToInt32(result).ToString()

                    End If

                End Using


                ' ==========================================
                ' 4. BREAKFAST ITEMS
                ' ==========================================

                Dim sqlBreakfast As String =
                    "SELECT COUNT(*)
                     FROM MenuItems
                     WHERE Category = @Category
                     AND IsAvailable = 1"


                Using cmd As New SqlCommand(sqlBreakfast, con)

                    cmd.Parameters.AddWithValue(
                        "@Category",
                        "وجبة الفطور"
                    )


                    Dim result As Object =
                        cmd.ExecuteScalar()


                    If result Is Nothing OrElse
                       result Is DBNull.Value Then

                        lblBreakfastItems.Text = "0"

                    Else

                        lblBreakfastItems.Text =
                            Convert.ToInt32(result).ToString()

                    End If

                End Using


            End Using


        Catch ex As Exception

            lblTodayOrders.Text = "خطأ"
            lblTotalSales.Text = "خطأ"
            lblLunchItems.Text = "خطأ"
            lblBreakfastItems.Text = "خطأ"

        End Try

    End Sub

End Class