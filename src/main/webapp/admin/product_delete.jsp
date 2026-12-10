<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%-- DELETE page. Reached through ProductDeleteServlet (/admin/product/delete).
     Step 1: choose a product (POST action=confirm).  Step 2: confirm deletion (POST action=delete). --%>
<c:set var="pageTitle" value="Delete product"/>
<c:set var="active" value="delete"/>
<!DOCTYPE html>
<html lang="en">
<head><%@ include file="/WEB-INF/jspf/head.jspf" %></head>
<body class="bg-body-tertiary d-flex flex-column min-vh-100">
<%@ include file="/WEB-INF/jspf/admin_nav.jspf" %>
<main class="container pb-5 flex-grow-1">
  <header class="mb-4">
    <p class="text-info fw-bold small text-uppercase mb-1">Product management</p>
    <h1 class="fw-bold">Delete a product</h1>
    <p class="text-secondary">Choose a product, review it, then confirm. Deletion cannot be undone.</p>
  </header>

  <%-- Step 1: choose the product --%>
  <div class="card border-0 shadow-sm mb-4"><div class="card-body p-4">
    <h2 class="h6 fw-bold">1. Select product</h2>
    <form action="${ctx}/admin/product/delete" method="post" class="row g-2 align-items-center">
      <input type="hidden" name="csrf" value="<c:out value='${sessionScope.csrf}'/>">
      <input type="hidden" name="action" value="confirm">
      <div class="col-md-9">
        <select class="form-select" name="product_id" required aria-label="Product">
          <option value="">Choose a product...</option>
          <c:forEach var="p" items="${products}">
            <option value="${p.productId}" ${p.productId eq product.productId ? 'selected' : ''}>#<c:out value="${p.productId}"/> &ndash; <c:out value="${p.productName}"/></option>
          </c:forEach>
        </select>
      </div>
      <div class="col-md-3 d-grid"><button class="btn btn-outline-danger" type="submit"><i class="bi bi-search"></i> Review</button></div>
    </form>
  </div></div>

  <%-- Step 2: confirm --%>
  <c:if test="${not empty product}">
    <div class="card border-0 shadow-sm border-start border-4 border-danger"><div class="card-body p-4">
      <h2 class="h6 fw-bold text-danger">2. Confirm deletion</h2>
      <div class="row g-4 align-items-center">
        <div class="col-md-3">
          <img class="img-fluid rounded-3 hd-thumb-lg" src="${ctx}/images/products/${product.productId}.png" alt="<c:out value='${product.productName}'/>"
               onerror="this.onerror=null;this.src='${ctx}/images/placeholder.svg'">
        </div>
        <div class="col-md-9">
          <table class="table table-sm mb-3">
            <tr><th class="w-25">product_id</th><td><c:out value="${product.productId}"/></td></tr>
            <tr><th>product_name</th><td><c:out value="${product.productName}"/></td></tr>
            <tr><th>product_description</th><td><c:out value="${product.productDescription}"/></td></tr>
            <tr><th>product_color</th><td><c:out value="${product.productColor}"/></td></tr>
            <tr><th>product_size</th><td><c:out value="${product.productSize}"/></td></tr>
            <tr><th>product_price</th><td><fmt:formatNumber value="${product.productPrice}" type="currency" currencySymbol="$"/></td></tr>
          </table>
          <form action="${ctx}/admin/product/delete" method="post" class="d-flex gap-2 m-0">
            <input type="hidden" name="csrf" value="<c:out value='${sessionScope.csrf}'/>">
            <input type="hidden" name="action" value="delete">
            <input type="hidden" name="product_id" value="${product.productId}">
            <button class="btn btn-danger" type="submit"><i class="bi bi-trash"></i> Delete permanently</button>
            <a class="btn btn-outline-secondary" href="${ctx}/admin/product/read">Cancel</a>
          </form>
        </div>
      </div>
    </div></div>
  </c:if>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
