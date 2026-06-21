using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication2
{
    public partial class hardSheilta : System.Web.UI.Page
    {
        public string st = "";
        public string msg = "";
        public string sql = "";
        protected void Page_Load(object sender, EventArgs e)
        {

            
                if (Request.Form["submit"] != null)
                {
                    string field1 = Request.Form["field1"];
                    string field2 = Request.Form["field2"];

                    string value1 = Request.Form["value1"];
                    string value2 = Request.Form["value2"];

                    string op = Request.Form["op"];

                    string qry1 = field1 + " like N'%" + value1 + "%'";
                    if (field1 == "gender" || field1 == "prefix" || field1 == "yearBorn")
                        qry1 = field1 + " = '" + value1 + "'";
                    if (field1 == "hobby")
                    {
                        switch (value1)
                        {
                            case "1": field1 = "hob1"; break;
                            case "2": field1 = "hob2"; break;
                            case "3": field1 = "hob3"; break;
                            case "4": field1 = "hob4"; break;
                            case "5": field1 = "hob5"; break;
                        }
                        qry1 = field1 + " = 'T'";
                    }

                    string qry2 = field2 + " like N'%" + value2 + "%'";
                    if (field2 == "gender" || field2 == "prefix" || field2 == "yearBorn")
                        qry2 = field2 + " = '" + value2 + "'";
                    if (field2 == "hobby")
                    {
                        switch (value2)
                        {
                            case "1": field2 = "hob1"; break;
                            case "2": field2 = "hob2"; break;
                            case "3": field2 = "hob3"; break;
                            case "4": field2 = "hob4"; break;
                            case "5": field2 = "hob5"; break;
                        }
                        qry2 = field2 + " = 'T'";
                    }
                    string fileName = "efrathalfonDB.mdf";//לשנות לשם של המסד נתונים שלך
                    string tableName = "usersTbl";
                    string sqlSelect = "";
                    if (op == "and")
                        sqlSelect = "SELECT * FROM " + tableName + " WHERE (" + qry1 + " and " + qry2 + ");";
                    else
                        sqlSelect = "SELECT * FROM " + tableName + " WHERE (" + qry1 + " or " + qry2 + ");";
                    sql = sqlSelect;

                    DataTable table = Helper.ExecuteDataTable(fileName, sqlSelect);

                    int length = table.Rows.Count;
                    if (length == 0)
                        msg = "לא נמצאו רשומות שמתאימות לחיפוש";

                    else
                    {
                    //st += "<table style = 'border:1px solid black; margin:0px auto;' >";
                    st += "<tr>";
                    st += "<th class='tblTH' style = 'width:80px';>שם משתמש</th>";
                    st += "<th class='tblTH' style = 'width:60px';>שם פרטי</th>";
                    st += "<th class='tblTH' style = 'width:80px';>שם משפחה</th>";
                    st += "<th class='tblTH' style = 'width:130px';> מייל</th>";
                    st += "<th class='tblTH' style = 'width:60px';>שנת לידה</th>";
                    st += "<th class='tblTH' style = 'width:100px';>טלפון</th>";
                    st += "<th class='tblTH' style = 'width:80px';>עיר</th>";
                    st += "<th class='tblTH' style = 'width:80px';>סיסמה</th>";
                    st += "</tr>";

                    for (int i = 0; i < length; i++)
                    {
                        st += "<tr>";
                        st += "<td  class='tblTD1'>" + table.Rows[i]["userName"] + "</td>";
                        st += "<td  class='tblTD2'>" + table.Rows[i]["firstName"] + "</td>";
                        st += "<td  class='tblTD2'>" + table.Rows[i]["lastName"] + "</td>";
                        st += "<td  class='tblTD3'>" + table.Rows[i]["email"] + "</td>";
                        st += "<td  class='tblTD1'>" + table.Rows[i]["yearBorn"] + "</td>";
                        st += "<td  class='tblTD3'>" + table.Rows[i]["phone"] + "</td>";
                        st += "<td  class='tblTD1'>" + table.Rows[i]["city"] + "</td>";
                        st += "<td  class='tblTD1'>" + table.Rows[i]["pw"] + "</td>";
                        st += "</tr>";
                    }
                    //st += "</table>";
                    msg = "נמצאו " + length + " רשומות מתאימות לחיפוש";

                }
            }
        }

    }
}