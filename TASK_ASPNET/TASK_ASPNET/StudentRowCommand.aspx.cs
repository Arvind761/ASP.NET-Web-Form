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
    public partial class StudentRowCommand : System.Web.UI.Page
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

            cmd = new SqlCommand("select StdId,StdName,EmailId,Address,stdPhone,Gender,Course from Stu", con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            gvUser.DataSource = dr;
            gvUser.DataBind();
            con.Close();
           
        }
        private void Clear()
        {
            txtId.Text = txtName.Text = txtEmail.Text = txtAddr.Text = txtPhone.Text = "";
            rdFemale.Checked = false;
            rdMale.Checked = false;
            slCourse.SelectedIndex = 0; 
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            
            if(btnInsert.Text == "Insert"){
                string str = "";
                if (rdMale.Checked)
                    str = "Male";
                if (rdFemale.Checked) str = "Female";
                cmd = new SqlCommand($"insert into Stu(StdId,StdName,EmailId,Address,stdPhone,Gender,Course) values(@id, @name, @email, @addr, @phone, @gen, @course)", con);
                cmd.Parameters.AddWithValue("@id", Convert.ToInt32(txtId.Text));
                cmd.Parameters.AddWithValue("@name", txtName.Text);
                cmd.Parameters.AddWithValue("@email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@addr", txtAddr.Text);
                cmd.Parameters.AddWithValue("@phone", txtPhone.Text);
                cmd.Parameters.AddWithValue("@gen", str);
                cmd.Parameters.AddWithValue("@course", slCourse.SelectedItem.Text);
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
                loadData();
                Clear();
            }
            else if(btnInsert.Text == "Update")
            {
                string str = "";
                if (rdMale.Checked)
                    str = "Male";
                if (rdFemale.Checked) str = "Female";
                string query = $"update Stu set StdId=@id,StdName=@name,EmailId=@email,Address=@addr,stdPhone=@phone,Gender=@gen,Course=@course where StdId={txtId.Text}";
                cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", txtId.Text);
                cmd.Parameters.AddWithValue("@name", txtName.Text);
                cmd.Parameters.AddWithValue("@email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@addr", txtAddr.Text);
                cmd.Parameters.AddWithValue("@phone", txtPhone.Text);
                cmd.Parameters.AddWithValue("@gen", str);
                cmd.Parameters.AddWithValue("@course", slCourse.SelectedItem.Text);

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
                btnInsert.Text = "Insert";

            }

        }
        protected void btnNew_Click(object sender, EventArgs e)
        {

            Clear();
            
            
        }

        protected void gvUser_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            
             if (e.CommandName == "A")
            {
                
                string query = $"select StdId,StdName,EmailId,Address,stdPhone,Gender,Course from Stu where StdId={e.CommandArgument}";
                cmd = new SqlCommand(query, con);
                con.Open();

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtId.Text = dr["StdId"].ToString();
                    txtName.Text = dr["StdName"].ToString();
                    txtEmail.Text = dr["EmailId"].ToString();
                    txtAddr.Text = dr["Address"].ToString();
                    txtPhone.Text = dr["stdPhone"].ToString();
                    string str = dr["Gender"].ToString();
                    if (str == "Male")
                        rdMale.Checked = true;
                    if (str == "Female")
                        rdFemale.Checked = true;
                    slCourse.SelectedItem.Text = dr["Course"].ToString();
                    btnInsert.Text = "Update";

                }
                else
                {
                    Response.Write("<script>alert('This id data not persented!');</script>");
                }
                con.Close();
            }
            else if (e.CommandName == "B")
            {
                string query = $"delete from Stu where StdId={e.CommandArgument}";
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
            }

        }
    }
}