<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Page Title="" Language="C#" MasterPageFile="~/mainClinic.Master" AutoEventWireup="true" CodeBehind="savedoctorinfo.aspx.cs" Inherits="clinic1.savedoctorinfo" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <%
        SqlConnection con = new SqlConnection("Data Source=DESKTOP-CC33II1\\SQLEXPRESS;Initial Catalog=clinic2;Trusted_Connection=True;");
        con.Open();

        SqlCommand cmd = new SqlCommand( "INSERT INTO doctor VALUES ('" + Request.Params["d1"] + "','" + Request.Params["d2"] + "','" + Request.Params["d3"] + "')", con);

        cmd.ExecuteNonQuery();

        Response.Redirect("index.aspx");

        %>


</asp:Content>
