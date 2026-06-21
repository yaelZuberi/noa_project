using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication2
{
    public partial class login : System.Web.UI.Page
    {
        public string msg = "";
        public string sqlLogin = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.Form["submit"] != null)
            {
                string userName = Request.Form["userName"];
                string pw = Request.Form["pw"];

                string fileName = "efrathalfonDB.mdf";//לשנות לפי שם מסד הנתונים שלך
                string tableName = "usersTbl";

                sqlLogin = "SELECT * FROM " + tableName + " WHERE userName = '" + userName + "' AND pw ='" + pw + "'";
                DataTable table = Helper.ExecuteDataTable(fileName, sqlLogin);

                int length = table.Rows.Count;
                if (length == 0)
                {
                    msg = "משתמש לא נמצא";
                    //Response.Redirect("mpLogin.aspx");
                }
                else
                {
                    //---עדכון מונה מבקרים---
                    Application.Lock();
                    Application["counter"] = (int)Application["counter"] + 1;
                    Application.UnLock();

                    Session["userName"] = table.Rows[0]["userName"];
                    Session["userFName"] = table.Rows[0]["firstName"];
                    Response.Redirect("דף הבית.aspx");
                }

            }
        }

    }
}