package com.controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.DAO.StudentDAO;
import com.bean.Student;

public class StuentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		doPost(request,response);
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		RequestDispatcher rd=null;
		response.setContentType("text/html");
		//int option2=Integer.parseInt(request.getParameter("option2"));
		System.out.println("Request val=="+request.getParameter("option"));
		int option=Integer.parseInt(request.getParameter("option"));
		System.out.println("Inside servlet---"+option);
		if(option==1)
		{
			System.out.println("insert");
			int count=0;
			int srno=Integer.parseInt(request.getParameter("rollno"));
			String sname=request.getParameter("name");
			double smarks=Double.parseDouble(request.getParameter("marks"));
			Student s=new Student();
			s.setRollno(srno);
			s.setName(sname);
			s.setMarks(smarks);
			StudentDAO sdao=new StudentDAO();
			count=sdao.addStudent(s);
			if(count!=0)
			{
				
				rd=request.getRequestDispatcher("success.html");
				rd.forward(request, response);
				
			}
			else
			{
				rd=request.getRequestDispatcher("failure.html");
				rd.forward(request, response);
			}
		}
		else if(option==2)
		{
			System.out.println("Display one Student");
			StudentDAO sdao=new StudentDAO();
			int srno=Integer.parseInt(request.getParameter("rollno"));
			Student stud=sdao.getStudent(srno);
			if(stud!=null)
			{
				request.setAttribute("list", stud);
				rd=request.getRequestDispatcher("jsp/tabledispone.jsp");
				rd.forward(request, response);
			}
			else
			{
				rd=request.getRequestDispatcher("failure.html");
				rd.forward(request, response);
			}
		}
		else if(option==3)
		{
			System.out.println("Display all");
			StudentDAO sdao=new StudentDAO();
			ArrayList <Student> slist=sdao.getAllStudent();
			if(slist!=null)
			{
				request.setAttribute("list", slist);
				rd=request.getRequestDispatcher("jsp/tabledisallp.jsp");
				rd.forward(request, response);
			}
			else
			{
				rd=request.getRequestDispatcher("failure.html");
				rd.forward(request, response);
			}
		}
		else if(option==4)
		{
			System.out.println("Delete");
			StudentDAO sdao=new StudentDAO();
			int srno=Integer.parseInt(request.getParameter("rollno"));
			int studcount=sdao.deleteStudent(srno);
			if(studcount!=0)
			{

				rd=request.getRequestDispatcher("success.html");
				rd.forward(request, response);
			}
			else
			{
				rd=request.getRequestDispatcher("failure.html");
				rd.forward(request, response);
			}
		}
		else if(option==5)
		{
			System.out.println("update");
			int count=0;
			int srno=Integer.parseInt(request.getParameter("rollno"));
			String sname=request.getParameter("name");
			double smarks=Double.parseDouble(request.getParameter("marks"));
			Student s=new Student();
			s.setRollno(srno);
			s.setName(sname);
			s.setMarks(smarks);
			StudentDAO sdao=new StudentDAO();
			count=sdao.updateStudent(s);
			if(count!=0)
			{
				
				rd=request.getRequestDispatcher("success.html");
				rd.forward(request, response);
				
			}
			else
			{
				rd=request.getRequestDispatcher("failure.html");
				rd.forward(request, response);
			}
		}
	}

}
