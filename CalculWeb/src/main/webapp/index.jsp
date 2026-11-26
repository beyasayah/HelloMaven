<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="tn.enis.calcul.CalculMetier"%>
<%
double a=0; double b=0; double res=0;
String action=request.getParameter("action");
if (action!=null){
	a=Double.parseDouble(request.getParameter("a"));
	b=Double.parseDouble(request.getParameter("b"));
	CalculMetier metier=new CalculMetier();
	if(action.equals("addition")){ res=metier.addition(a, b); }
	else{ res=metier.multiplication(a, b); }
}
%>
<html>
<body>
<form action="index.jsp" method="post">
<table>
<tr>
<td>A:</td> <td><input type="text" name="a" value="<%=a%>"/></td>
<td>B:</td> <td><input type="text" name="b" value="<%=b%>"/></td>
</tr>
<tr>
<td><input type="submit" value="addition" name="action"/></td>
<td><input type="submit" value="multiplication" name="action"/></td>
</tr>
<tr>
<td>Résultat:</td> <td><%=res%></td>
</tr>
</table>
</form>
</body>
</html>
