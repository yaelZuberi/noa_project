using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication2
{
    public partial class deletUser : System.Web.UI.Page
    {
        public string msg = "";
        public string st = "";
        public string sqlDelete = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["admin"].ToString() == "no")
            {
                msg += "<h3>";
                msg += "אינך מנהל ";
                msg += "אין לך הרשאה להיכנס לדף ניהול";
                msg += "</h3>";
                msg += "<a href = 'דף הבית.aspx'>[המשך]</a>";
            }
            else
            {
                string fileName = "efrathalfonDB.mdf";//לשנות לשם של מסד הנתונים שלך
                string tableName = "usersTbl";
                string userToDelete;
                string sqlSelect = "SELECT * FROM " + tableName;
                DataTable table = Helper.ExecuteDataTable(fileName, sqlSelect);

                int length = table.Rows.Count;
                if (length == 0)
                    msg = "אין נרשמים";
                else
                {
                    //st += "<table style = 'border:1px solid black; margin:0px auto;' >";
                    st += "<tr>";
                    st += "<th class='tblTH' style = 'width:70px';>שם משתמש</th>";
                    st += "<th class='tblTH' style = 'width:50px';>שם פרטי</th>";
                    st += "<th class='tblTH' style = 'width:70px';>שם משפחה</th>";
                    st += "<th class='tblTH' style = 'width:120px';>דואל</th>";
                    st += "<th class='tblTH' style = 'width:50px';>שנת לידה</th>";
                    st += "<th class='tblTH' style = 'width:90px';>טלפון</th>";
                    st += "<th class='tblTH' style = 'width:70px';>עיר</th>";
                    st += "<th class='tblTH' style = 'width:70px';>סיסמה</th>";
                    st += "</tr>";

                    for (int i = 0; i < length; i++)
                    {
                        st += "<tr>";
                        st += "<td  class='tblTD1'>" + table.Rows[i]["userName"] + "</td>";
                        st += "<td  class='tblTD2'>" + table.Rows[i]["firstName"] + "</td>";
                        st += "<td  class='tblTD2'>" + table.Rows[i]["lastName"] + "</td>";
                        st += "<td  class='tblTD3'>" + table.Rows[i]["email"] + "</td>";
                        st += "<td  class='tblTD1'>" + table.Rows[i]["yearBorn"] + "</td>";
                        st += "<td  class='tblTD1'>" + table.Rows[i]["city"] + "</td>";
                        st += "<td  class='tblTD1'>" + table.Rows[i]["pw"] + "</td>";
                        st += "<td  class='tblTD1'>" + table.Rows[i]["phone"] + "</td>";
                        userToDelete = table.Rows[i]["userName"].ToString();
                        st += "<td style = 'text-align:center; border: 1px solid black;'>";
                        st += "<a href ='DeleteRecord.aspx?userName=" + userToDelete + "'>[delete]</a>";

                        st += "</tr>";
                    }

                }
            }
        }

    }
}