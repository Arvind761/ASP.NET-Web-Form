using AspNetPractice.App_Code;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace AspNetPractice
{
    public partial class DataFetchFromGridView : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {//3rd 
            SqlConnection con = new SqlConnection(ReadCS.NorthWind);
            //2nd
            //string conStr = ConfigurationManager.ConnectionStrings["NorthwindCS"].ConnectionString;
            //2nd SqlConnection con=new SqlConnection(conStr);
            //1st
            //SqlConnection con = new SqlConnection("Data Source=DESKTOP-H468LH3\\SQLEXPRESS;Database=Northwind;Integrated Security=True");
            SqlCommand cmd = new SqlCommand("Select CustomerID, CompanyName, ContactName, City, Region,PostalCode, Country, Phone From Customers;Select EmployeeId, LastName, FirstName, BirthDate, HireDate From Employees", con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            gvCustomer.DataSource = dr;
            gvCustomer.DataBind();
            dr.NextResult();
            gvEmployee.DataSource = dr;
            gvEmployee.DataBind();
            con.Close();

        }
    }
}