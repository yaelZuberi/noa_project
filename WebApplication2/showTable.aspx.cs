using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication2
{
    public partial class WebForm8 : System.Web.UI.Page
    {
        public string st = "";
        public string msg = "";
        public string sqlSelect = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            string fileName = "efrathalfonDB.mdf";
            string tableName = "usersTbl";
            sqlSelect = "select * from " + tableName;
            DataTable table = Helper.ExecuteDataTable(fileName, sqlSelect);
            int len = table.Rows.Count;
            if (len == 0)
                msg = "no users";
            else
            {
                st += "<table>";
                st += "<tr>";
                st += "<th class='thTBL' style='width:100px'> user name</th>";
                st += "<th class='thTBL' style='width:80px'> first name</th>";
                st += "<th class='thTBL' style='width:140px'> last name</th>";
                st += "<th class='thTBL' style='width:70px'> yearBorn</th>";
                st += "<th class='thTBL' style='width:30px'> phone</th>";
                st += "<th class='thTBL' style='width:100px'>email</th>";
                st += "<th class='thTBL' style='width:100px'>city</th>";
                st += "<th class='thTBL' style='width:100px'>pw</th>";
                st += "</tr>";
                for (int i = 0; i < len; i++)
                {
                    st += "<tr>";
                    st += "<td>" + table.Rows[i]["userName"] + "</td>";
                    st += "<td>" + table.Rows[i]["firstName"] + "</td>";
                    st += "<td>" + table.Rows[i]["lastName"] + "</td>";
                    st += "<td>" + table.Rows[i]["yearBorn"] + "</td>";
                    st += "<td>" + table.Rows[i]["phone"] + "</td>";
                    st += "<td>" + table.Rows[i]["email"] + "</td>";
                    st += "<td>" + table.Rows[i]["city"] + "</td>";
                    st += "<td>" + table.Rows[i]["pw"] + "</td>";
                   
                    st += "</tr>";
                }
                st += "</table>";
                msg = len + " users";
            }
        }

    }
}