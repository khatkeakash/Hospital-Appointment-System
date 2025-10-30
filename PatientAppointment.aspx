<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Page Title="" Language="C#" MasterPageFile="~/mainClinic.Master" AutoEventWireup="true" CodeBehind="PatientAppointment.aspx.cs" Inherits="clinic1.PatientAppointment" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .x {
            height: 750px;
            width: 700px;
            align-content: center;
            border: groove;
            margin-top: 90px;
            padding: 20px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <center>
        <div class="x">
            <h2>Appointment Form</h2>
            <form action="savepataient.aspx" method="post">
                <input type="text" name="t1" class="form-control" placeholder="Enter The Name" /><br /><br />
                <input type="text" name="t2" class="form-control" placeholder="Enter Email" /><br /><br />
                <input type="text" name="t3" class="form-control" placeholder="Enter Phone" /><br /><br />
                <input type="date" name="t4" class="form-control" placeholder="Enter Date" /><br /><br />
                <input type="time" name="t5" class="form-control" placeholder="Enter Time" /><br /><br />

                <select  name="t6">
                    <%
                        string path = "Data Source=DESKTOP-CC33II1\\SQLEXPRESS;Initial Catalog=clinic2;Integrated Security=True;";

                        using (SqlConnection con = new SqlConnection(path))
                        {
                            con.Open();
                            SqlCommand cmd = new SqlCommand("SELECT Dname FROM doctor", con);
                            SqlDataReader br = cmd.ExecuteReader();

                            while (br.Read())
                            {
                                string doctorName = br["Dname"].ToString();
                    %>
                                <option value="<%= doctorName %>"><%= doctorName %></option>
                    <%
                            }
                            br.Close();
                        }
                    %>
                </select><br /><br />

                <input type="text" name="t7" class="form-control" placeholder="Enter Description" /><br /><br />
                <button type="submit" class="btn btn-outline-primary">Appointment Here</button>
            </form>
        </div>
    </center>
</asp:Content>
