using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;


namespace TASK_ASPNET
{
    public partial class RegistrationADO : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        string str = ConfigurationManager.ConnectionStrings["conStr"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) {
                txtId.Focus();

                }
            loadData();
            
        }
        private void loadData()
        {
            con=new SqlConnection(str);
            string query = $"select StdId,StdName,StdlstName,Addr,stdPhone from task";
            cmd=new SqlCommand(query, con);
            con.Open();
            SqlDataReader dr=cmd.ExecuteReader();
            gvStudent.DataSource = dr;
            gvStudent.DataBind();
            
        }


        protected void btnInsert_Click(object sender, EventArgs e)
        {
            //string str = "Data Source=DESKTOP-H468LH3\\SQLEXPRESS;Integrated Security=True;Database=ASPWITHADO;";
            //string str = ConfigurationManager.ConnectionStrings["conStr"].ConnectionString;
            con = new SqlConnection(str);
            string query = $"insert into task(StdId,StdName,StdlstName,Addr,stdPhone) values({txtId.Text},'{txtName.Text}','{txtLName.Text}','{txtAddr.Text}',{txtPhone.Text})";
            cmd=new SqlCommand(query, con);
            con.Open();
            int i=cmd.ExecuteNonQuery();
            if (i > 0)
            {
                lblMsg.Text = $"Data Inserted in Database";
            }
            else{
                lblMsg.Text = $"Data not Inserted in Database";
            }

            con.Close();
            loadData();


        }

        protected void txtAddr_TextChanged(object sender, EventArgs e)
        {
             
        }
    }
}