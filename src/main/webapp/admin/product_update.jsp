<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%-- UPDATE page. Reached through ProductUpdateServlet (/admin/product/update).
     Step 1: choose a product (POST action=load).  Step 2: edit and save (POST action=save). --%>
<c:set var="pageTitle" value="Update product"/>
<c:set var="active" value="update"/>
<!DOCTYPE html>
<html lang="en">
<head><%@ include file="/WEB-INF/jspf/head.jspf" %></head>
<body class="bg-body-tertiary d-flex flex-column min-vh-100">
<%@ include file="/WEB-INF/jspf/admin_nav.jspf" %>
<main class="container pb-5 flex-grow-1">
  <header class="mb-4">
    <p class="text-info fw-bold small text-uppercase mb-1">Product management</p>
    <h1 class="fw-bold">Update a product</h1>
    <p class="text-secondary">Choose a product, change any detail, then save.</p>
  </header>

  <%-- Step 1: choose the product --%>
  <div class="card border-0 shadow-sm mb-4"><div class="card-body p-4">
    <h2 class="h6 fw-bold">1. Select product</h2>
    <form action="${ctx}/admin/product/update" method="post" class="row g-2 align-items-center">
      <input type="hidden" name="csrf" value="<c:out value='${sessionScope.csrf}'/>">
      <input type="hidden" name="action" value="load">
      <div class="col-md-9">
        <select class="form-select" name="product_id" required aria-label="Product">
          <option value="">Choose a product...</option>
          <c:forEach var="p" items="${products}">
            <option value="${p.productId}" ${p.productId eq product.productId ? 'selected' : ''}>#<c:out value="${p.productId}"/> &ndash; <c:out value="${p.productName}"/></option>
          </c:forEach>
        </select>
      </div>
      <div class="col-md-3 d-grid"><button class="btn btn-outline-primary" type="submit"><i class="bi bi-box-arrow-in-down"></i> Load</button></div>
    </form>
  </div></div>

  <%-- Step 2: edit the loaded product --%>
  <c:if test="${not empty product}">
    <div class="card border-0 shadow-sm"><div class="card-body p-4">
      <h2 class="h6 fw-bold">2. Edit product <span class="badge text-bg-dark">ID <c:out value="${product.productId}"/></span></h2>
      <form action="${ctx}/admin/product/update" method="post" class="row g-3">
        <input type="hidden" name="csrf" value="<c:out value='${sessionScope.csrf}'/>">
        <input type="hidden" name="action" value="save">
        <input type="hidden" name="product_id" value="${product.productId}">
        <%@ include file="/WEB-INF/jspf/product_fields.jspf" %>
        <div class="col-12 d-flex gap-2">
          <button class="btn btn-primary" type="submit"><i class="bi bi-check2-circle"></i> Save changes</button>
          <a class="btn btn-outline-secondary" href="${ctx}/admin/product/read">Cancel</a>
        </div>
      </form>
    </div></div>
  </c:if>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
