Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Public Class AdminMenu
    Inherits System.Web.UI.Page

    Private ReadOnly connectionString As String =
        ConfigurationManager.ConnectionStrings("JU").ConnectionString


    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load

        btnDeleteSelected.Attributes.Add(
        "onclick",
        "return confirm('هل أنت متأكد من حذف قائمة الطعام بالكامل؟ لا يمكن التراجع عن هذا الإجراء.');"
    )

        If Not IsPostBack Then
            LoadMenu("الكل")
        End If

    End Sub


    Private Sub LoadMenu(category As String)

        Dim dt As New DataTable()

        Using con As New SqlConnection(connectionString)

            Dim sql As String

            If category = "الكل" Then

                sql = "SELECT ItemID, ItemName, Category, Price, IsAvailable, Description, ImageUrl
                       FROM MenuItems
                       ORDER BY ItemID DESC"

            Else

                sql = "SELECT ItemID, ItemName, Category, Price, IsAvailable, Description, ImageUrl
                       FROM MenuItems
                       WHERE Category = @Category
                       ORDER BY ItemID DESC"

            End If


            Using cmd As New SqlCommand(sql, con)

                If category <> "الكل" Then
                    cmd.Parameters.AddWithValue("@Category", category)
                End If

                Using da As New SqlDataAdapter(cmd)

                    da.Fill(dt)

                End Using

            End Using

        End Using


        ' Search
        If txtSearch.Text.Trim() <> "" Then

            Dim searchText As String = txtSearch.Text.Trim()

            Dim filteredRows() As DataRow =
                dt.Select(
                    "ItemName LIKE '%" &
                    searchText.Replace("'", "''") &
                    "%'"
                )

            If filteredRows.Length > 0 Then

                dt = filteredRows.CopyToDataTable()

            Else

                dt.Clear()

            End If

        End If


        rptMenu.DataSource = dt
        rptMenu.DataBind()

    End Sub


    Protected Sub btnAdd_Click(sender As Object, e As EventArgs)

        Response.Redirect("AddMeal.aspx")

    End Sub


    Protected Sub Filter_Click(sender As Object, e As EventArgs)

        Dim btn As Button = CType(sender, Button)

        Dim category As String = btn.CommandArgument

        LoadMenu(category)

    End Sub


    Protected Sub txtSearch_TextChanged(
        sender As Object,
        e As EventArgs
    )

        LoadMenu("الكل")

    End Sub


    Protected Sub rptMenu_ItemCommand(
        source As Object,
        e As RepeaterCommandEventArgs
    ) Handles rptMenu.ItemCommand

        Dim id As Integer =
            Convert.ToInt32(e.CommandArgument)


        If e.CommandName = "DeleteMeal" Then

            DeleteMeal(id)

            LoadMenu("الكل")


        ElseIf e.CommandName = "EditMeal" Then

            Response.Redirect(
                "EditMeal.aspx?id=" & id
            )

        End If

    End Sub


    Private Sub DeleteMeal(id As Integer)

        Using con As New SqlConnection(connectionString)

            Dim sql As String =
                "DELETE FROM MenuItems
                 WHERE ItemID = @ID"

            Using cmd As New SqlCommand(sql, con)

                cmd.Parameters.AddWithValue("@ID", id)

                con.Open()

                cmd.ExecuteNonQuery()

            End Using

        End Using

    End Sub


    Protected Sub btnDeleteSelected_Click(sender As Object, e As EventArgs)

        Try

            Using con As New SqlConnection(connectionString)

                Dim sql As String = "DELETE FROM MenuItems"

                Using cmd As New SqlCommand(sql, con)

                    con.Open()

                    cmd.ExecuteNonQuery()

                End Using

            End Using

            ' Reload menu
            LoadMenu("الكل")

            ClientScript.RegisterStartupScript(
            Me.GetType(),
            "alert",
            "alert('تم حذف قائمة الطعام بالكامل بنجاح');",
            True
        )

        Catch ex As Exception

            ClientScript.RegisterStartupScript(
            Me.GetType(),
            "alert",
            "alert('حدث خطأ أثناء حذف القائمة: " &
            ex.Message.Replace("'", "") &
            "');",
            True
        )

        End Try

    End Sub


    Protected Function GetImage(imageUrl As Object) As String

        If imageUrl Is Nothing OrElse
           imageUrl Is DBNull.Value OrElse
           String.IsNullOrWhiteSpace(imageUrl.ToString()) Then

            Return "Images/no-image.png"

        End If

        Return imageUrl.ToString()

    End Function

End Class