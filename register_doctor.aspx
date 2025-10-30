<%@ Page Title="" Language="C#" MasterPageFile="~/mainClinic.Master" AutoEventWireup="true" CodeBehind="register_doctor.aspx.cs" Inherits="clinic1.register_doctor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .x{
            width:500px;
            height:500px;
            border:groove;
            text-align:center;
            align-content:center;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <center>
        <div>
            <form class="x" action="savedoctorinfo.aspx" method="post">
    <h2>Doctor Registration form</h2>
                <input type="text" class="from-control" name="d1" placeholder="Enter Doctor name : " /><br />
                <input type="text" class="from-control"  name="d2" placeholder="Enter Email : " /><br />
                <input type="text"  class="from-control" name="d3" placeholder="Enter Education : " /><br />

                <button class="btn btn-outline-primary" type="submit">Register</button>
        </form>
            </div>
    </center>
</asp:Content>
