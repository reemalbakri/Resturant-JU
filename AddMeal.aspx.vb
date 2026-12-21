Imports System.Data.SqlClient
Imports System.Configuration
Imports System.IO

Public Class AddMeal
    Inherits System.Web.UI.Page

    Private ReadOnly connectionString As String =
        ConfigurationManager.ConnectionStrings("JU").ConnectionString


    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load

    End Sub


    Protected Sub btnAddMeal_Click(
        sender As Object,
        e As EventArgs
    )

        lblMessage.Text = ""
        lblMessage.ForeColor = Drawing.Color.Red


        ' =========================
        ' VALIDATION
        ' =========================

        If String.IsNullOrWhiteSpace(txtItemName.Text) Then

            lblMessage.Text = "الرجاء إدخال اسم الوجبة."
            Return

        End If


        If String.IsNullOrWhiteSpace(txtPrice.Text) Then

            lblMessage.Text = "الرجاء إدخال السعر."
            Return

        End If


        Dim price As Decimal

        If Not Decimal.TryParse(txtPrice.Text, price) Then

            lblMessage.Text = "السعر غير صحيح."
            Return

        End If


        If price < 0 Then

            lblMessage.Text = "السعر لا يمكن أن يكون سالباً."
            Return

        End If


        If String.IsNullOrEmpty(ddlCategory.SelectedValue) Then

            lblMessage.Text = "الرجاء اختيار التصنيف."
            Return

        End If


        ' =========================
        ' IMAGE
        ' =========================

        Dim imageUrl As String = ""


        If fuImage.HasFile Then

            Dim extension As String =
                Path.GetExtension(fuImage.FileName).ToLower()


            Dim allowedExtensions() As String =
            {
                ".jpg",
                ".jpeg",
                ".png",
                ".webp"
            }


            If Not allowedExtensions.Contains(extension) Then

                lblMessage.Text =
                    "يرجى اختيار صورة بصيغة JPG أو PNG أو WEBP."

                Return

            End If


            Dim folder As String =
                Server.MapPath("~/Images/Menu/")


            If Not Directory.Exists(folder) Then

                Directory.CreateDirectory(folder)

            End If


            Dim fileName As String =
                Guid.NewGuid().ToString() & extension


            Dim filePath As String =
                Path.Combine(folder, fileName)


            fuImage.SaveAs(filePath)


            imageUrl = "Images/Menu/" & fileName

        End If


        ' =========================
        ' INSERT INTO DATABASE
        ' =========================

        Try

            Using con As New SqlConnection(connectionString)

                Dim sql As String =
                    "INSERT INTO MenuItems
                    (ItemName, Category, Price, Description, ImageUrl)
                    VALUES
                    (@ItemName, @Category, @Price, @Description, @ImageUrl)"


                Using cmd As New SqlCommand(sql, con)

                    cmd.Parameters.AddWithValue(
                        "@ItemName",
                        txtItemName.Text.Trim()
                    )

                    cmd.Parameters.AddWithValue(
                        "@Category",
                        ddlCategory.SelectedValue
                    )

                    cmd.Parameters.AddWithValue(
                        "@Price",
                        price
                    )

                    cmd.Parameters.AddWithValue(
                        "@Description",
                        txtDescription.Text.Trim()
                    )

                    cmd.Parameters.AddWithValue(
                        "@ImageUrl",
                        imageUrl
                    )


                    con.Open()

                    cmd.ExecuteNonQuery()

                End Using

            End Using


            Response.Redirect("AdminMenu.aspx")


        Catch ex As Exception

            lblMessage.Text =
                "حدث خطأ أثناء إضافة الوجبة: " &
                ex.Message

        End Try

    End Sub


    Protected Sub btnCancel_Click(
        sender As Object,
        e As EventArgs
    )

        Response.Redirect("AdminMenu.aspx")

    End Sub

End Class