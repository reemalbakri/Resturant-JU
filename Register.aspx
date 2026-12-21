<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Register.aspx.vb" Inherits="advsoft.Register" %>

<!DOCTYPE html> 
<html xmlns="http://www.w3.org/1999/xhtml"> 
<head runat="server"> 
<title>Register</title> 
<style>
body { margin: 0; padding: 0;  background: url('ju.jpeg') no-repeat center center fixed;background-size: cover; font-family: 'Segoe UI', sans-serif; } /* Main container */ 
.register-container { width: 100%; min-height: 100vh; display: flex; justify-content: center; align-items: center; } /* Register card */ 
.register-form { width: 400px; background-color: rgba(255, 255, 255, 0.95);padding: 35px; border-radius: 10px; box-shadow: 0px 4px 15px rgba(0,0,0,0.2); text-align: center; } /* Heading */ 
.register-form h2 { margin-bottom: 25px; color: #0b6e3d; font-weight: bold; } /* Input fields */ 
.input, .dropdown { width: 90%; padding: 10px; margin: 8px 0; border-radius: 5px; border: 1px solid #ccc; font-size: 16px; box-sizing: border-box; } 
.input:focus, .dropdown:focus { border-color: #007ACC; outline: none; box-shadow: 0 0 4px rgba(0,122,204,0.25); } /* Register button */ 
.btn { padding: 10px 25px; background-color: #007ACC; color: white; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; transition: 0.3s; width: 90%; } 
.btn:hover { background-color: #005F99; } /* Error / success message */ 
.error { color: red; margin: 8px 0; display: block; } /* Login link */ 
a { color: #007ACC; text-decoration: none; } a:hover { text-decoration: underline; }
.account-text { margin-top: 18px; font-size: 14px; } /* Labels */ 
.field-label { display: block; width: 90%; margin: 8px auto 2px auto; text-align: left; font-size: 14px; color: #555; } 

</style> 

</head> 
<body> 
<form id="form1" runat="server"> <div class="register-container"> 
 <div class="register-form">
 <h2>انشاء حساب</h2> 
<asp:Label ID="lblMessage" runat="server" CssClass="error"> 
</asp:Label> <asp:TextBox ID="txtName" runat="server" CssClass="input" Placeholder="الاسم الكامل"> 
 </asp:TextBox> <asp:TextBox ID="txtEmail" runat="server" CssClass="input" Placeholder="الايميل"> </asp:TextBox> 
<asp:TextBox ID="txtPhone" runat="server" CssClass="input" Placeholder="رقم الهاتف"> </asp:TextBox>
     <asp:TextBox ID="txtPassword" runat="server" CssClass="input" TextMode="Password" Placeholder="كلمة السر"> </asp:TextBox> 
     <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="input" TextMode="Password" Placeholder="تأكيد على كلمة السر"> </asp:TextBox> 
     <asp:DropDownList ID="ddlAccountType" runat="server" CssClass="dropdown">
     <asp:ListItem Text="اختر نوع الحساب" Value="" Selected="True"> </asp:ListItem> 
     <asp:ListItem Text="User" Value="User"> </asp:ListItem> 
     <asp:ListItem Text="Admin" Value="Admin"> </asp:ListItem> 
      <asp:ListItem Text="Casher" Value="Casher"> </asp:ListItem> 

     </asp:DropDownList> 
     <br /> 
     <asp:Button ID="btnRegister" runat="server" Text="انشأ حساب" CssClass="btn" OnClick="btnRegister_Click" /> 
     <p class="account-text"> لديك حساب؟ <a href="Login.aspx">سجل دخول هنا</a> </p> 
</div> 
 </div> 
</form>

</body>
 </html>