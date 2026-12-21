Imports System.Data.SqlClient
Imports System.Configuration

Public Class DailyMenu
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load

            If Not IsPostBack Then

                LoadDailyDish()

            End If

        End Sub


        Private Sub LoadDailyDish()

            Try

                Dim today As DayOfWeek = DateTime.Now.DayOfWeek

                Dim dayNumber As Integer

                Select Case today

                    Case DayOfWeek.Sunday
                        dayNumber = 1

                    Case DayOfWeek.Monday
                        dayNumber = 2

                    Case DayOfWeek.Tuesday
                        dayNumber = 3

                    Case DayOfWeek.Wednesday
                        dayNumber = 4

                    Case DayOfWeek.Thursday
                        dayNumber = 5

                    Case DayOfWeek.Friday
                        dayNumber = 6

                    Case DayOfWeek.Saturday
                        dayNumber = 7

                End Select


                lblToday.Text =
                    "طبق اليوم - " &
                    DateTime.Now.ToString("dddd، dd/MM/yyyy")


                Dim connectionString As String =
                    ConfigurationManager.ConnectionStrings("JU").ConnectionString


                Using con As New SqlConnection(connectionString)

                    Dim query As String =
                        "SELECT TOP 1 " &
                        "M.ItemID, " &
                        "M.ItemName, " &
                        "M.Price, " &
                        "D.Description " &
                        "FROM DailyMenu D " &
                        "INNER JOIN MenuItems M ON D.ItemID = M.ItemID " &
                        "WHERE D.DayOfWeek = @DayOfWeek " &
                        "AND D.IsActive = 1 " &
                        "AND M.IsAvailable = 1"


                    Using cmd As New SqlCommand(query, con)

                        cmd.Parameters.AddWithValue(
                            "@DayOfWeek",
                            dayNumber
                        )


                        con.Open()


                        Using reader As SqlDataReader = cmd.ExecuteReader()

                            If reader.Read() Then

                                pnlDish.Visible = True
                                pnlNoDish.Visible = False


                                lblDishName.Text =
                                    reader("ItemName").ToString()


                                lblDescription.Text =
                                    reader("Description").ToString()


                                lblPrice.Text =
                                    Convert.ToDecimal(
                                        reader("Price")
                                    ).ToString("0.00")


                                ViewState("DailyItemID") =
                                    Convert.ToInt32(
                                        reader("ItemID")
                                    )

                            Else

                                pnlDish.Visible = False
                                pnlNoDish.Visible = True

                            End If

                        End Using

                    End Using

                End Using


            Catch ex As Exception

                pnlDish.Visible = False
                pnlNoDish.Visible = True

                lblToday.Text =
                    "حدث خطأ في تحميل طبق اليوم: " &
                    ex.Message

            End Try

        End Sub


        Protected Sub btnAddToOrder_Click(
            ByVal sender As Object,
            ByVal e As EventArgs)

            Try

                Dim itemID As Integer =
                    Convert.ToInt32(
                        ViewState("DailyItemID")
                    )


                Dim quantity As Integer

                If Not Integer.TryParse(
                    txtQuantity.Text,
                    quantity
                ) Then

                    lblMessage.Text =
                        "الرجاء إدخال كمية صحيحة."

                    Return

                End If


                If quantity <= 0 Then

                    lblMessage.Text =
                        "الكمية يجب أن تكون أكبر من صفر."

                    Return

                End If


                ' Get existing cart
                Dim cart As Dictionary(Of Integer, Integer) =
                    TryCast(
                        Session("Cart"),
                        Dictionary(Of Integer, Integer)
                    )


                ' Create cart if it doesn't exist
                If cart Is Nothing Then

                    cart =
                        New Dictionary(Of Integer, Integer)()

                End If


                ' Add item to SAME cart as normal menu
                If cart.ContainsKey(itemID) Then

                    cart(itemID) += quantity

                Else

                    cart.Add(itemID, quantity)

                End If


                Session("Cart") = cart


                lblMessage.ForeColor =
                    Drawing.Color.Green

                lblMessage.Text =
                    "تمت إضافة طبق اليوم إلى الطلب بنجاح! 🛒"


                txtQuantity.Text = "1"


            Catch ex As Exception

                lblMessage.ForeColor =
                    Drawing.Color.Red

                lblMessage.Text =
                    "حدث خطأ: " & ex.Message

            End Try

        End Sub

    End Class

