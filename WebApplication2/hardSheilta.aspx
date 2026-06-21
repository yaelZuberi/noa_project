<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="hardSheilta.aspx.cs" Inherits="WebApplication2.hardSheilta" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
      h1{ text-align:center; color:chocolate;}
      h2{ direction:ltr; text-align:center;}
      h3{ text-align:center;}
      div{text-align:center;}
      .table{  margin: 0px auto; text-align:center;}
      .tblTD1{border:1px solid black; text-align:center;}
      .tblTD2{border:1px solid black;}
      .tblTD3{border:1px solid black; text-align:left;}
 </style>
    
 <script>
     function detectField1()
     {     
         var a = document.getElementById("field1").value;
         
             if (a == "yearBorn") {
                 var yearStr = "<select name = 'value1'><option value='0'>בחר שנה</option>";
                 var year = new Date().getFullYear();
                 var fromYear = year - 30;
                 var toYear = year - 10;
                 for (var i = fromYear; i < toYear; i++)
                     yearStr += "<option value1='" + i + "'>" + i + "</option>\n";
                 document.getElementById("query1").innerHTML = yearStr + "</select>";

             }
                 else
                     if (a == "city")
                     {
                         var cityStr = "<select name='value1'>";
                         cityStr += "<option value='c0'>בחר עיר</option>";
                         cityStr += "<option value='c1'>פתח תקוה</option>";
                         cityStr += "<option value='c2'>תל אביב</option>";
                         cityStr += "<option value='c5'>ירושלים</option>";
                         cityStr += "<option value='c8'>חיפה</option>";
                         cityStr += "<option value='c9'>רעננה</option>";
                         cityStr += "<option value='c10'>אשדוד</option>";
                        
                         cityStr += "</select>";
                         document.getElementById("query1").innerHTML = cityStr;
                     }
                     
                         else
                             document.getElementById("query1").innerHTML = "<input type='text' name='value1'/>";
     }


     function detectField2()
     {
         var b = document.getElementById("field2").value;
             if (b == "yearBorn") {
                 var yearStr = "<select name = 'value2'><option value='0'>בחר שנה</option>";
                 var year = new Date().getFullYear();
                 var fromYear = year - 30;
                 var toYear = year - 10;
                 for (var i = fromYear; i < toYear; i++)
                     yearStr += "<option value2='" + i + "'>" + i + "</option>\n";
                 document.getElementById("query2").innerHTML = yearStr + "</select>";

             }
             
                 else
                     if (b == "city") {
                         var cityStr = "<select name='value1'>";
                         cityStr += "<option value='c0'>בחר עיר</option>";
                         cityStr += "<option value='c1'>פתח תקוה</option>";
                         cityStr += "<option value='c2'>תל אביב</option>";
                         cityStr += "<option value='c5'>ירושלים</option>";
                         cityStr += "<option value='c8'>חיפה</option>";
                         cityStr += "<option value='c9'>רעננה</option>";
                         cityStr += "<option value='c10'>אשדוד</option>";

                         document.getElementById("query2").innerHTML = cityStr;
                     }
                     
                         else
                             document.getElementById("query2").innerHTML = "<input type='text' name='value2'/>";
     }
 </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    לתגית השניה
<form id="form1" method="post" runat="server">
    <h1>חיפוש רשומות </h1>
    
       <table class="table" >
            <tr>
                <td >
                    <select name="field1" id ="field1" onclick="detectField1();">
                        <option value="lastName">שם משפחה</option>
                        <option value="firstName">שם פרטי</option>
                        <option value="email">דוא"ל</option>
                        <option value="yearBorn">שנת לידה</option>
                        <option value="phone">טלפון</option>
                        <option value="city">עיר</option>
                    </select>
                </td>
                <td >
                    <div id ="query1"></div>
                </td>
            </tr>
            <tr>
                <td colspan ="2" style="direction:ltr;">
                    <input type ="radio" name="op" value="and"/>AND
                    &nbsp &nbsp &nbsp &nbsp &nbsp
                    <input type ="radio" name ="op" value="or" checked />OR
                </td>
            </tr>
            <tr>
                <td >
                    <select name="field2" id ="field2" onclick="detectField2();">
                        <option value="lastName">שם משפחה</option>
                        <option value="firstName">שם פרטי</option>
                        <option value="email">דוא"ל</option>
                        <option value="yearBorn">שנת לידה</option>
                        <option value="phone">טלפון</option>
                        <option value="city">עיר</option>
                    </select>
                </td>
                <td >
                    <div id ="query2"></div>
                </td>
            </tr>
            <tr>
                <td colspan ="2">
                    <input type="submit" name="submit" id="submit"  value="  חפש  "/>                    
                </td>
            </tr>
        </table>
        
        
        <h2>
            <%= sql %>
        </h2>
        <table style ="direction:rtl; margin: 0px auto;border:1px solid black" >
            <%= st %>
        </table>
    <h3><%= msg %></h3>
        
  </form>  

</asp:Content>
