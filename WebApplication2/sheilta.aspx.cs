using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication2
{
    public partial class sheilta : System.Web.UI.Page
    {
        public string st = "";
        public string msg = "";
        public string sql = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.Form["submit"] != null)
            {
                //משתנים לשמירת שם השדה שנבחר וערך השדה שנבחר
                string field = Request.Form["field"];
                string value = Request.Form["value"];
                //משתנים לשמירת שם מסד הנתונים ושם הטבלה
                string fileName = "efrathalfon.mdf1";
                string tableName = "usersTbl";
                string sqlSelect = "";

                if (field == "gender" || field == "prefix")
                    sqlSelect = "SELECT * FROM " + tableName + " WHERE (" + field + " = '" + value + "');";
                else
                    if (field == "yearBorn")
                    sqlSelect = "SELECT * FROM " + tableName + " WHERE (" + field + " = " + value + ");";
                else

                    if (field == "city")
                {
                    switch (value)
                    {
                        case "c1": value = "פתח תקוה"; break;
                        case "c2": value = "חיפה"; break;
                        case "c3": value ="רעננה"; break;
                        case "c4": value = "אשדוד"; break;
                        case "c5": value = "תל אביב"; break;
                        case "c6": value = "ירושלים"; break;
                       
                    }
                    sqlSelect = "SELECT * FROM " + tableName + " WHERE (" + field + " = N'" + value + "');";
                }

                else
                    if (field == "email")
                    sqlSelect = "SELECT * FROM " + tableName + " WHERE (" + field + " like '%" + value + "%');";
                else
                    sqlSelect = "SELECT * FROM " + tableName + " WHERE (" + field + " like N'" + value + "%');";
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