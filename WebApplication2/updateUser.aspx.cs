using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication2
{
    public partial class updateUser : System.Web.UI.Page
    {
        public string st = "";
        public string msg = "";
        public string sql = "";
        public string sqlSelect = "";
        public string userName;
        private object table;
        public string a = "";
        public string b = "";
        public string c = "";
        public string d = "";
        public string f = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            string fileName = "efrathalfonDB.mdf";
            string tableName = "usersTbl";
            userName = Session["userName"].ToString();
            if (userName == "אורח")
            {
                msg = "אינך משתמש רשום במערכת";
                Response.Redirect("דף הבית.aspx");
            }
            else
            {
                //---שליפת פרטי המשתמש ממסד הנתונים---
                sqlSelect = "SELECT * FROM " + tableName + " WHERE userName ='" + userName + "'";
                DataTable table = Helper.ExecuteDataTable(fileName, sqlSelect);

                //---בדיקה האם המשתמש נמצא במערכת---
                int length = table.Rows.Count;
                if (length == 0)
                    msg = "אינך משתמש רשום במערכת";
                else
                {
                    st += "<table style = 'border:1px solid black; margin:0px auto;' >";
                    st += "<tr>";
                    st += "<th class='tblTH' style = 'width:80px';>שם משתמש</th>";
                    st += "<th class='tblTH' style = 'width:60px';>שם פרטי</th>";
                    st += "<th class='tblTH' style = 'width:80px';>שם משפחה</th>";
                    st += "<th class='tblTH' style = 'width:130px';>מייל</th>";
                    st += "<th class='tblTH' style = 'width:60px';>שנת לידה</th>";
                    st += "<th class='tblTH' style = 'width:100px';>טלפון</th>";
                    st += "<th class='tblTH' style = 'width:80px';>עיר</th>";
                    st += "<th class='tblTH' style = 'width:80px';>סיסמה</th>";
                    st += "</tr>";
                    st += "<tr>";
                    st += "<td  class='tblTD1'>" + table.Rows[0]["userName"] + "</td>";
                    st += "<td  class='tblTD2'>" + table.Rows[0]["firstName"] + "</td>";
                    st += "<td  class='tblTD2'>" + table.Rows[0]["lastName"] + "</td>";
                    st += "<td  class='tblTD3'>" + table.Rows[0]["email"] + "</td>";
                    st += "<td  class='tblTD1'>" + table.Rows[0]["yearBorn"] + "</td>";
                    st += "<td  class='tblTD3'>" + table.Rows[0]["phone"] + "</td>";
                    st += "<td  class='tblTD1'>" + table.Rows[0]["city"] + "</td>";
                    st += "<td  class='tblTD1'>" + table.Rows[0]["pw"] + "</td>";
                    st += "</tr>";
                    st += "</table>";
                  
                }

            }

            if (Request.Form["submit"] != null)
            {
                //משתנים לשמירת שם השדה שנבחר וערך השדה שנבחר
                string field = Request.Form["field"];
                string value = Request.Form["value"];

                string sqlUpdate = "";
                if (field == "hobby")
                {
                    var val = int.Parse(value);
                    switch (val)
                    {
                        case 1:
                            field = "hob1";
                            if (a == "T")
                                value = "F";
                            else
                                value = "T";
                            break;
                        case 2:
                            field = "hob2";
                            if (b == "T")
                                value = "F";
                            else
                                value = "T";
                            break;
                        case 3:
                            field = "hob3";
                            if (c == "T")
                                value = "F";
                            else
                                value = "T";
                            break;
                        case 4:
                            field = "hob4";
                            if (d == "T")
                                value = "F";
                            else
                                value = "T"; break;
                        case 5:
                            field = "hob5";
                            if (f == "T")
                                value = "F";
                            else
                                value = "T";
                            break;
                    }

                }
                else
                    if (field == "city")
                {
                    switch (value)
                    {
                        case "c1": value = "אשדוד"; break;
                        case "c7": value = " רעננה"; break;
                        case "c8": value = "חיפה"; break;
                        case "c10": value = "תל אביב"; break;
                        case "c11": value = "ירושלים"; break;
                        case "c12": value = "פתח תקוה"; break;
                    }
                }
                if (field == "yearBorn")
                {
                    sqlUpdate = "UPDATE usersTbl";
                    sqlUpdate += " SET " + field + " =" + value;
                    sqlUpdate += " WHERE userName ='" + userName + "';";
                }
                else
                    if (field == "firstName" || field == "lastName" || field == "city")
                {
                    sqlUpdate = "UPDATE usersTbl";
                    sqlUpdate += " SET " + field + " =N'" + value + "'";
                    sqlUpdate += " WHERE userName ='" + userName + "';";
                }
                else
                {
                    sqlUpdate = "UPDATE usersTbl";
                    sqlUpdate += " SET " + field + " ='" + value + "'";
                    sqlUpdate += " WHERE userName ='" + userName + "';";
                }
                sql = sqlUpdate;
                Helper.DoQuery(fileName, sqlUpdate);


            }
        }


    }
}