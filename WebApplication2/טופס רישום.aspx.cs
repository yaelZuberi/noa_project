using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication2
{
    public partial class WebForm4 : System.Web.UI.Page
    {
      
        
        protected string str = "";
        public string st = "";
        public string msg = "";
        public string sqlSelect = "";
        public string sqlInsert = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            {
                string fileName = "efrathalfonDB.mdf";
                string tableName = "userTbl";
                sqlSelect = "select * from " + tableName;
                if (Request.Form["submit"] != null)
                {
                    var username = Request.Form["username"];
                    var firstname = Request.Form["firstname"];
                    var familyname = Request.Form["familyname"];
                    var phone = Request.Form["phone"];
                    var email = Request.Form["email"];
                    var year = Request.Form["year"];
                    var password = Request.Form["password"];
                    var passwordCheck = Request.Form["passwordCheck"];
                    sqlSelect += " where mail=N'" + email + "'";
                    bool res = Helper.IsExist(fileName, sqlSelect);
                    if (res == true)
                    {
                        msg = "There is already a user with that name";
                    }
                    else
                    {
                        sqlInsert = "insert into " + tableName + "( username, firstname, familyname, phone, email , year, password,passwordCheck)";
                        sqlInsert += " values ('N" + username + "' ,N'" + firstname + "' ,N'" + familyname + "' ,'" + phone + "' ,'" + email + "' ,'" + year + "','" + password + "','"+ passwordCheck+ "')";
                        Helper.DoQuery(fileName, sqlInsert);
                        msg = "succses!!!!!!!!!!;";
                    }
                }
            }
        }
    }
}

        
    
