<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditPatient.aspx.cs" Inherits="clinic1.EditPatient" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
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
</head>
<body>
    

    <%
        string p = Request.Params["x"];

        string path = "Data Source=DESKTOP-CC33II1\\SQLEXPRESS;Initial Catalog=clinic2;Trusted_Connection=True;";

        SqlConnection con = new SqlConnection(path);

        con.Open();

        SqlCommand cmd= new SqlCommand("Select * from patient2 where pid='"+p+"' ",con);

        SqlDataReader br = cmd.ExecuteReader();
        br.Read();

        //Response.Write(br["pid"]);
        //Response.Write(br["pname"]);
        //Response.Write(br["pphone"]);
        //Response.Write(br["pmail"]);
        //Response.Write(br["pdate"]);
        //Response.Write(br["ptime"]);
        //Response.Write(br["pdisc"]);


        %>
    <div class="x">
    <h2> Edit Appointment Form</h2>
    <form action="updatePatient.aspx" method="post">
        <input type="hidden" name="h" value="<%=br["pid"] %>" />
        <input type="text" name="t1" value="<%=br["pname"] %>" class="form-control" placeholder="Enter The Name" /><br /><br />
        <input type="text" name="t2" value="<%=br["pphone"] %>" class="form-control" placeholder="Enter Email" /><br /><br />
        <input type="text" name="t3" value="<%=br["pmail"] %>" class="form-control" placeholder="Enter Phone" /><br /><br />
        <input type="date" name="t4"  value="<%=br["pdate"] %>" class="form-control" placeholder="Enter Date" /><br /><br />
        <input type="time" name="t5" value="<%=br["ptime"] %>" class="form-control" placeholder="Enter Time" /><br /><br />

      

        <input type="text" name="t7" value="<%=br["pdisc"] %>" class="form-control" placeholder="Enter Description" /><br /><br />
        <button type="submit" class="btn btn-outline-primary">Update Here</button>
    </form>
</div>


</body>
</html>
