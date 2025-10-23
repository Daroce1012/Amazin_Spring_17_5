<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Amazin</title>
    <link href="<c:url value='/resources/css/style.css' />" rel="stylesheet">
</head>
<body>
    <header>
        <h1 class="header">Amazin.com</h1>
        <h2 class="centered">Welcome to the <em>smallest</em> online shop in the world!!</h2>
    </header>
    <nav>
        <ul>
            <li><a href="#">Start</a></li>
            <li><a href="http://miw.uniovi.es">About</a></li>
            <li><a href="mailto:dd@email.com">Contact</a></li>
        </ul>
    </nav>
    <section>
        <article>
            <label class="mytitle">Introduce login and password:</label><br />
           <form method="post" action="<c:url value='/login' />">
           		 <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
			    <label for="username">Username:</label>
			    <input type="text" id="username" name="username">
			    <br>
			    <label for="password">Password:</label>
			    <input type="password" id="password" name="password">
			    <br>
			    <button type="submit">Login</button>
			</form>

            <p style="color: red;">
		    <c:if test="${not empty errorMessage}">
		        ${errorMessage}
		    </c:if>
			</p>
        </article>
    </section>
    <footer>
        <strong>Master in Web Engineering (miw.uniovi.es).</strong><br /> 
        <em>University of Oviedo</em>
    </footer>
</body>
</html>
