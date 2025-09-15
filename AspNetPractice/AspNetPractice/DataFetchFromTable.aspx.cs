using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AspNetPractice
{
    public partial class DataFetchFromTable : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection("Data Source=DESKTOP-H468LH3\\SQLEXPRESS;Database=Northwind;Trusted_Connection=True");
            SqlCommand cmd = new SqlCommand("Select CustomerID, CompanyName, ContactName, City, Region,PostalCode, Country, Phone From Customers", con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            StringBuilder str = new StringBuilder();

            str.Append("<table width='100%' align='center'");
            str.Append("<caption align='center'> Coustomer Details</caption>");

            str.Append("<tr>");
            for (int i = 0; i < dr.FieldCount; i++)
            {
                str.Append("<th>" + dr.GetName(i) + "</th>");
            }
            str.Append("</tr>");


            while (dr.Read())

            {
                str.Append("<tr>");
                for (int i = 0; i < dr.FieldCount; i++)
                {
                    str.Append("<td>" + dr.GetValue(i) + "</td>");
                }
                str.Append("</tr>");
            }

            str.Append("</table>");

            con.Close();
            lbltable.Text = str.ToString();

        }
    }
}