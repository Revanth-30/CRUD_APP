package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import com.bean.Student;
import com.helper.JdbcConnection;

public class StudentDAO 
{
	public int addStudent(Student s)
	{
		Connection con=JdbcConnection.getConnection();
		if(con!=null)
		{
		try 
		{
			String query1="insert into student values (?,?,?)";
			PreparedStatement pst=con.prepareStatement(query1);
			pst.setInt(1,s.getRollno());
			pst.setString(2,s.getName());
			pst.setDouble(3,s.getMarks());
			int count1=pst.executeUpdate();
			System.out.println(count1+" records upadated successfully");
			return count1;
			
		} 
		catch (SQLException e) 
		{
			e.printStackTrace();
		}
		finally
		{
			JdbcConnection.closeConnection(con);
		}
	  }
		return 0;
	}
	public int deleteStudent(int rollno)
	{
		Connection con=JdbcConnection.getConnection();
		try 
		{
			Statement st=con.createStatement();
			String query="delete from student where rollno="+rollno;
			int count=st.executeUpdate(query);
			System.out.println(count+" records deleted successfully");
			return count;
			
		} 
		catch (SQLException e) 
		{
			e.printStackTrace();
		}
		finally
		{
			JdbcConnection.closeConnection(con);
		}
		return 0;
	}
		
	public Student getStudent(int rno)
	{
		Student s=null;
		Connection con=JdbcConnection.getConnection();
		try 
		{
			Statement st=con.createStatement();
			String query="select * from student where rollno="+rno;
			ResultSet rs=st.executeQuery(query);
			while(rs.next())
			{
				s=new Student();
				int rollno=rs.getInt(1);
				String name=rs.getString(2);
				double marks=rs.getDouble(3);
				s.setRollno(rollno);
				s.setName(name);
				s.setMarks(marks);
				
			}
		
		} 
		catch (SQLException e) 
		{
			e.printStackTrace();
		}
		finally
		{
			JdbcConnection.closeConnection(con);
		}
		
		return s;
	}
	
	public ArrayList<Student> getAllStudent()
	{
		ArrayList<Student> studList= new ArrayList<Student>();
		Student s=null;
		Connection con=JdbcConnection.getConnection();
		try 
		{
			Statement st=con.createStatement();
			String query="select * from student";
			ResultSet rs=st.executeQuery(query);
			while(rs.next())
			{
				s=new Student();
				int rollno=rs.getInt(1);
				String name=rs.getString(2);
				double marks=rs.getDouble(3);
				s.setRollno(rollno);
				s.setName(name);
				s.setMarks(marks);
				studList.add(s);
			}
			JdbcConnection.closeConnection(con);
		} 
		catch (SQLException e) 
		{
			e.printStackTrace();
		}
		finally
		{
			JdbcConnection.closeConnection(con);
		}
		
		return studList;
	}
	
	public int updateStudent(Student s)
	{
		Connection con=JdbcConnection.getConnection();
		try 
		{	
			Statement st=con.createStatement();
			String query="delete from student where rollno="+s.getRollno();
			int count=st.executeUpdate(query);
			if(count==1)
			{
				String query1="insert into student values (?,?,?)";
				PreparedStatement pst=con.prepareStatement(query1);
				pst.setInt(1,s.getRollno());
				pst.setString(2,s.getName());
				pst.setDouble(3,s.getMarks());
				int count1=pst.executeUpdate();
				System.out.println(count1+" records upadated successfully");
				return count1;
				
			}
			else
			{
				System.out.println("no record found...");
				return 0;
			}
		} 
		catch (SQLException e) 
		{
			e.printStackTrace();
		}
		finally
		{
			JdbcConnection.closeConnection(con);
		}
		return 0;
		
	}
	

}
