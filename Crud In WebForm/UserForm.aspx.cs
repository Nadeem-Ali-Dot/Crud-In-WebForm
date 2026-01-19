using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace Crud_In_WebForm
{
    public partial class UserForm : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection
            ("data source=(localdb)\\MSSQLLocalDB;initial catalog=WebFormProject;integrated security=true;");
        protected void Page_Load(object sender, EventArgs e)
        {
            show();
        }

        public void show()
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("select * from tbluser", con);
            SqlDataAdapter ds = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            ds.Fill(dt);
            con.Close();
            gview.DataSource = dt;
            gview.DataBind();
        }
        protected void btninsert_Click(object sender, EventArgs e)
        {
            con.Open();
            SqlCommand command = new SqlCommand($@"insert into tblUser(UserName,city,salary,age)values('{txtName.Text}','{txtcity.Text}','{txtsalary.Text}','{txtage.Text}')", con);
            command.ExecuteNonQuery();
            con.Close();
            show();
        }

        protected void gview_RowCommand(object sender, GridViewCommandEventArgs e)
        {
          
            if (e.CommandName == "A")
            {
                con.Open();
                SqlCommand command = new SqlCommand("delete from  tblUser where id='" + e.CommandArgument + "'", con);
                command.ExecuteNonQuery();
                con.Close();
                show();
                
            }
            if (e.CommandName == "B")
            {
                con.Open();
                SqlCommand command = new SqlCommand("select * from  tblUser where id='" + e.CommandArgument + "'", con);
                DataTable table = new DataTable();
                SqlDataAdapter ds = new SqlDataAdapter(command);
                ds.Fill(table);
                con.Close();
                txtName.Text = table.Rows[0]["UserName"].ToString();
                txtcity.Text = table.Rows[0]["city"].ToString();
                txtsalary.Text = table.Rows[0]["salary"].ToString();
                txtage.Text = table.Rows[0]["age"].ToString();
               


                
                
            }


        }

      
    }
}