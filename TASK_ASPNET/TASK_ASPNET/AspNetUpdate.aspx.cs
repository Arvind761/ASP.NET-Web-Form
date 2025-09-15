using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TASK_ASPNET
{
    public partial class AspNetUpdate : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        string str = ConfigurationManager.ConnectionStrings["conStr"].ConnectionString;
        
        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection(str);
            if (!IsPostBack)
            {
                txtId.Focus(); 
            }
            loadData();

        }
        public void loadData()
        {
            
            cmd = new SqlCommand("select Uid, UName, UEmail, UAddr, UAge from Users",con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            gvUser.DataSource = dr;
            gvUser.DataBind();
            con.Close();
        }
        private void Clear()
        {
            txtId.Text = txtName.Text = txtEmail.Text = txtAddr.Text = txtAge.Text = "";
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            //con = new SqlConnection(str);

            cmd = new SqlCommand($"insert into Users(Uid, UName, UEmail, UAddr, UAge) values(@id, @name, @email, @addr, @age)", con);
            cmd.Parameters.AddWithValue("@id", txtId.Text);
            cmd.Parameters.AddWithValue("@name", txtName.Text);
            cmd.Parameters.AddWithValue("@email", txtEmail.Text);
            cmd.Parameters.AddWithValue("@addr", txtAddr.Text);
            cmd.Parameters.AddWithValue("@age", txtAge.Text);
            con.Open();
            int i = cmd.ExecuteNonQuery();
            if (i > 0)
            {
                Response.Write("<script>alert('Data Inserted');</script>");
            }
            else
            {
                Response.Write("<script>alert('Data not Inserted');</script>");
            }
            con.Close();
            Clear();
            loadData();

        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            string query = $"update Users set Uid=@id, UName=@name, UEmail=@email, UAddr=@addr, UAge=@age  where Uid={txtId.Text}";
            cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@id", txtId.Text);
            cmd.Parameters.AddWithValue("@name", txtName.Text);
            cmd.Parameters.AddWithValue("@email", txtEmail.Text);
            cmd.Parameters.AddWithValue("@addr", txtAddr.Text);
            cmd.Parameters.AddWithValue("@age", txtAge.Text);
            
            con.Open();
            if (cmd.ExecuteNonQuery() > 0)
            {
                Response.Write("<script>alert('Data Updated!');</script>");

            }
            else
            {
                Response.Write("<script>alert('Data Not Updated!');</script>");
            }
            con.Close();
            loadData();
            Clear();
            btnInsert.Enabled = true;

        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            string query = $"delete from Users where Uid={txtId.Text}";
            cmd = new SqlCommand(query, con);
            con.Open();
            if (cmd.ExecuteNonQuery() > 0)
            {
                Response.Write("<script>alert('Data deleted!');</script>");

            }
            else
            {
                Response.Write("<script>alert('Data Not deleted!');</script>");
            }
            con.Close();
            loadData();
            Clear();
            btnDelete.Enabled = true;

        }

        protected void btnShow_Click(object sender, EventArgs e)
        {
            btnInsert.Enabled = false;
            string query = $"select Uid, UName, UEmail, UAddr, UAge from Users where Uid={txtId.Text}";
            cmd = new SqlCommand(query, con);
            con.Open();
              
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                txtId.Text = dr["Uid"].ToString();
                txtName.Text = dr["UName"].ToString();
                txtEmail.Text = dr["UEmail"].ToString();
                txtAddr.Text = dr["UAddr"].ToString();
                txtAge.Text = dr["UAge"].ToString();
                
            }
            else
            {
                Response.Write("<script>alert('data not load!');</script>");
            }
            con.Close();


        }
    }
}