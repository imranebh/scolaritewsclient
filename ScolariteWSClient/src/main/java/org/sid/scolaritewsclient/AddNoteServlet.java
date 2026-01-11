package org.sid.scolaritewsclient;

import java.io.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import proxy.AddNote;
import proxy.ScolariteWS;
import proxy.ScolariteWS_Service;

    @WebServlet(name="addNoteServlet" , value="/addnote-servlet")
    public class AddNoteServlet extends HttpServlet {

        /*@Override
        protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
            doPost(req,resp);
        }*/

        @Override
        protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
            resp.setContentType("text/html");

            PrintWriter out = resp.getWriter();

            String numIns = req.getParameter("numInscription");
            String matiere = req.getParameter("matiere");
            double note = Double.parseDouble(req.getParameter("note"));

            ScolariteWS proxy = new ScolariteWS_Service().getScolariteWSPort();

            var newNote =proxy.addNote(numIns,matiere,note);


            out.println("<body>");
            out.println("<h1>");
            out.println(newNote);
            out.println("</h1>");
            out.println("</body>");

            out.close();









        }
    }

