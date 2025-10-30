<%@ Page Title="" Language="C#" MasterPageFile="~/mainClinic.Master" AutoEventWireup="true" CodeBehind="doctor_login.aspx.cs" Inherits="clinic1.doctor_login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
    .x{
    height:300px;
    width:300px;
    text-align:center;
    align-content:center;
    border:groove;
    }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <center>
    <div class="x">
        <form action="DoctorCred.aspx" method="post">
            <h2>Doctor Login Form</h2>
            <input type="text" name="t1" class="from-control" placeholder ="Enter the name" /><br />
            <input type="text" name="t2" class="from-control" placeholder="Enter the password" /><br />
            <button type="submit" class="btn btn-outline-primary">Login</button>

        </form>

    </div>
        </center>
</asp:Content>
