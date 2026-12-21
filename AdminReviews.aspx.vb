Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Public Class AdminReviews
    Inherits System.Web.UI.Page

    Private ReadOnly connectionString As String =
        ConfigurationManager.ConnectionStrings("JU").ConnectionString


    Protected Sub Page_Load(
        sender As Object,
        e As EventArgs
    ) Handles Me.Load

        If Not IsPostBack Then

            LoadReviews()

        End If

    End Sub


    ' =====================================================
    ' LOAD REVIEWS
    ' =====================================================

    Private Sub LoadReviews()

        Dim dt As New DataTable()

        Using con As New SqlConnection(connectionString)

            Dim sql As String =
                "SELECT ReviewID, " &
                "CustomerName, " &
                "UniversityEmail, " &
                "Rating, " &
                "Comment, " &
                "CreatedDate, " &
                "AdminReply, " &
                "ReplyDate " &
                "FROM Reviews " &
                "ORDER BY CreatedDate DESC"


            Using cmd As New SqlCommand(sql, con)

                Using da As New SqlDataAdapter(cmd)

                    da.Fill(dt)

                End Using

            End Using

        End Using


        rptReviews.DataSource = dt
        rptReviews.DataBind()


        If dt.Rows.Count = 0 Then

            pnlNoReviews.Visible = True

        Else

            pnlNoReviews.Visible = False

        End If

    End Sub


    ' =====================================================
    ' SEND ADMIN REPLY
    ' =====================================================

    Protected Sub btnReply_Click(
        sender As Object,
        e As EventArgs
    )

        Dim button As Button = CType(sender, Button)

        Dim reviewID As Integer =
            Convert.ToInt32(button.CommandArgument)


        ' Find the textbox in the same review card

        Dim item As RepeaterItem =
            CType(button.NamingContainer, RepeaterItem)


        Dim txtReply As TextBox =
            CType(item.FindControl("txtReply"), TextBox)


        If txtReply Is Nothing Then

            Return

        End If


        Dim reply As String =
            txtReply.Text.Trim()


        If reply = "" Then

            Return

        End If


        Try

            Dim sql As String =
                "UPDATE Reviews " &
                "SET AdminReply = @AdminReply, " &
                "ReplyDate = @ReplyDate " &
                "WHERE ReviewID = @ReviewID"


            Using con As New SqlConnection(connectionString)

                Using cmd As New SqlCommand(sql, con)

                    cmd.Parameters.Add(
                        "@AdminReply",
                        SqlDbType.NVarChar
                    ).Value = reply


                    cmd.Parameters.Add(
                        "@ReplyDate",
                        SqlDbType.DateTime
                    ).Value = DateTime.Now


                    cmd.Parameters.Add(
                        "@ReviewID",
                        SqlDbType.Int
                    ).Value = reviewID


                    con.Open()

                    cmd.ExecuteNonQuery()

                End Using

            End Using


            ' Reload reviews so the reply appears immediately

            LoadReviews()


        Catch ex As Exception

            ' You can add an error label later if needed.

        End Try

    End Sub


    ' =====================================================
    ' GENERATE STARS
    ' =====================================================

    Protected Function GenerateStars(
        ratingObject As Object
    ) As String

        If ratingObject Is Nothing OrElse
           ratingObject Is DBNull.Value Then

            Return ""

        End If


        Dim rating As Integer =
            Convert.ToInt32(ratingObject)


        If rating < 0 Then
            rating = 0
        End If


        If rating > 5 Then
            rating = 5
        End If


        Dim stars As String = ""


        For i As Integer = 1 To 5

            If i <= rating Then

                stars &= "★"

            Else

                stars &= "☆"

            End If

        Next


        Return stars

    End Function


    ' =====================================================
    ' FORMAT REVIEW DATE
    ' =====================================================

    Protected Function FormatReviewDate(
        dateObject As Object
    ) As String

        If dateObject Is Nothing OrElse
           dateObject Is DBNull.Value Then

            Return ""

        End If


        Dim reviewDate As DateTime =
            Convert.ToDateTime(dateObject)


        Return reviewDate.ToString("dd/MM/yyyy HH:mm")

    End Function


    ' =====================================================
    ' FORMAT REPLY DATE
    ' =====================================================

    Protected Function FormatReplyDate(
        dateObject As Object
    ) As String

        If dateObject Is Nothing OrElse
           dateObject Is DBNull.Value Then

            Return ""

        End If


        Dim replyDate As DateTime =
            Convert.ToDateTime(dateObject)


        Return "تم الرد بتاريخ " &
               replyDate.ToString("dd/MM/yyyy HH:mm")

    End Function

End Class