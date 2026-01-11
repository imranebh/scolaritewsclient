<%--
  Created by IntelliJ IDEA.
  User: gianlucaaaa
  Date: 12/29/2025
  Time: 3:19 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="proxy.ScolariteWS"%>
<%@page import="proxy.ScolariteWS_Service"%>


<% String numIns = request.getParameter("numInscription");
String matiere = request.getParameter("matiere");
double note = Double.parseDouble(request.getParameter("note"));
ScolariteWS proxy = new ScolariteWS_Service().getScolariteWSPort();
var newNote = proxy.addNote(numIns, matiere, note);
System.out.println("Note ajoutée. ID = " + newNote);
%>

<html>
<head>
    <title>Title</title>
</head>
<body>
     <h1> Note ajoutée
         Matiere =  <%= newNote.getMatiere()  %>
         Note : <%= newNote.getNote()  %>
     </h1>
</body>
</html>
