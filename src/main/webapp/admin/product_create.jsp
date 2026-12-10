<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%-- CREATE page. Reached through ProductCreateServlet (/admin/product/create). --%>
<c:set var="pageTitle" value="Create product"/>
<c:set var="active" value="create"/>
<!DOCTYPE html>
<html lang="en">
<head><%@ include file="/WEB-INF/jspf/head.jspf" %></head>
<body class="bg-body-tertiary d-flex flex-column min-vh-100">
<%@ include file="/WEB-INF/jspf/admin_nav.jspf" %>
<main class="container pb-5 flex-grow-1">
  <header class="mb-4">
    <p class="text-info fw-bold small text-uppercase mb-1">Product management</p>
    <h1 class="fw-bold">Create a product</h1>
    <p class="text-secondary">Add a new item to the <code>product</code> table.</p>
  </header>
  <div class="card border-0 shadow-sm"><div class="card-body p-4">
    <form action="${ctx}/admin/product/create" method="post" class="row g-3">
      <input type="hidden" name="csrf" value="<c:out value='${sessionScope.csrf}'/>">
      <%@ include file="/WEB-INF/jspf/product_fields.jspf" %>
      <div class="col-12 d-flex gap-2">
        <button class="btn btn-primary" type="submit"><i class="bi bi-plus-circle"></i> Create product</button>
        <a class="btn btn-outline-secondary" href="${ctx}/admin/product/read">Cancel</a>
      </div>
    </form>
  </div></div>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
