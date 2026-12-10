<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%-- READ page. Reached through ProductReadServlet (/admin/product/read). --%>
<c:set var="pageTitle" value="Read products"/>
<c:set var="active" value="read"/>
<!DOCTYPE html>
<html lang="en">
<head><%@ include file="/WEB-INF/jspf/head.jspf" %></head>
<body class="bg-body-tertiary d-flex flex-column min-vh-100">
<%@ include file="/WEB-INF/jspf/admin_nav.jspf" %>
<main class="container pb-5 flex-grow-1">
  <header class="mb-4 d-flex flex-wrap justify-content-between align-items-end gap-3">
    <div>
      <p class="text-info fw-bold small text-uppercase mb-1">Product management</p>
      <h1 class="fw-bold mb-1">Products</h1>
      <p class="text-secondary mb-0">Every row in the <code>product</code> table.</p>
    </div>
    <a class="btn btn-primary" href="${ctx}/admin/product/create"><i class="bi bi-plus-circle"></i> New product</a>
  </header>

  <div class="row g-4 mb-4">
    <%-- Look up one product by ID (HTTP POST) --%>
    <div class="col-md-6"><div class="card border-0 shadow-sm h-100"><div class="card-body p-4">
      <h2 class="h6 fw-bold">Find by product ID</h2>
      <form action="${ctx}/admin/product/read" method="post" class="d-flex gap-2">
        <input type="hidden" name="csrf" value="<c:out value='${sessionScope.csrf}'/>">
        <input class="form-control" name="product_id" type="number" min="1" required placeholder="e.g. 3" aria-label="Product ID">
        <button class="btn btn-outline-primary text-nowrap" type="submit"><i class="bi bi-search"></i> Read</button>
      </form>
    </div></div></div>
    <%-- Filter by keyword (HTTP POST) --%>
    <div class="col-md-6"><div class="card border-0 shadow-sm h-100"><div class="card-body p-4">
      <h2 class="h6 fw-bold">Filter by keyword</h2>
      <form action="${ctx}/admin/product/read" method="post" class="d-flex gap-2">
        <input type="hidden" name="csrf" value="<c:out value='${sessionScope.csrf}'/>">
        <input class="form-control" name="keyword" type="text" maxlength="100" placeholder="name, description or color" value="<c:out value='${keyword}'/>" aria-label="Keyword">
        <button class="btn btn-outline-primary text-nowrap" type="submit"><i class="bi bi-funnel"></i> Filter</button>
      </form>
    </div></div></div>
  </div>

  <c:if test="${not empty lookupError}"><div class="alert alert-warning"><c:out value="${lookupError}"/></div></c:if>

  <%-- Result of a single-product lookup --%>
  <c:if test="${not empty selected}">
    <div class="card border-0 shadow-sm mb-4 border-start border-4 border-info"><div class="card-body p-4">
      <div class="row g-4 align-items-center">
        <div class="col-md-3">
          <img class="img-fluid rounded-3 hd-thumb-lg" src="${ctx}/images/products/${selected.productId}.png" alt="<c:out value='${selected.productName}'/>"
               onerror="this.onerror=null;this.src='${ctx}/images/placeholder.svg'">
        </div>
        <div class="col-md-9">
          <span class="badge text-bg-dark mb-2">ID <c:out value="${selected.productId}"/></span>
          <h2 class="h4 fw-bold"><c:out value="${selected.productName}"/></h2>
          <p class="text-secondary"><c:out value="${selected.productDescription}"/></p>
          <dl class="row mb-3 small">
            <dt class="col-sm-2">Color</dt><dd class="col-sm-4"><c:out value="${selected.productColor}"/></dd>
            <dt class="col-sm-2">Size</dt><dd class="col-sm-4"><c:out value="${selected.productSize}"/></dd>
            <dt class="col-sm-2">Price</dt><dd class="col-sm-4"><fmt:formatNumber value="${selected.productPrice}" type="currency" currencySymbol="$"/></dd>
          </dl>
          <div class="d-flex gap-2">
            <form action="${ctx}/admin/product/update" method="post" class="m-0">
              <input type="hidden" name="csrf" value="<c:out value='${sessionScope.csrf}'/>"><input type="hidden" name="action" value="load">
              <input type="hidden" name="product_id" value="${selected.productId}">
              <button class="btn btn-sm btn-outline-primary" type="submit"><i class="bi bi-pencil-square"></i> Update</button>
            </form>
            <form action="${ctx}/admin/product/delete" method="post" class="m-0">
              <input type="hidden" name="csrf" value="<c:out value='${sessionScope.csrf}'/>"><input type="hidden" name="action" value="confirm">
              <input type="hidden" name="product_id" value="${selected.productId}">
              <button class="btn btn-sm btn-outline-danger" type="submit"><i class="bi bi-trash"></i> Delete</button>
            </form>
          </div>
        </div>
      </div>
    </div></div>
  </c:if>

  <div class="card border-0 shadow-sm"><div class="card-body p-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
      <h2 class="h5 mb-0">Product list</h2>
      <span class="text-secondary small">${products.size()} product(s)
        <c:if test="${not empty keyword}"> matching "<c:out value='${keyword}'/>" &middot; <a href="${ctx}/admin/product/read">clear</a></c:if>
      </span>
    </div>
    <div class="table-responsive"><table class="table table-hover align-middle mb-0">
      <thead class="table-dark"><tr>
        <th scope="col">ID</th><th scope="col"></th><th scope="col">Name</th><th scope="col">Description</th>
        <th scope="col">Color</th><th scope="col">Size</th><th scope="col" class="text-end">Price</th><th scope="col" class="text-end">Actions</th>
      </tr></thead>
      <tbody>
        <c:forEach var="p" items="${products}">
          <tr>
            <td class="fw-semibold"><c:out value="${p.productId}"/></td>
            <td><img class="hd-thumb" src="${ctx}/images/products/${p.productId}.png" alt="" onerror="this.onerror=null;this.src='${ctx}/images/placeholder.svg'"></td>
            <td class="fw-semibold"><c:out value="${p.productName}"/></td>
            <td class="text-secondary small hd-desc"><c:out value="${p.productDescription}"/></td>
            <td><c:out value="${p.productColor}"/></td>
            <td><c:out value="${p.productSize}"/></td>
            <td class="text-end"><fmt:formatNumber value="${p.productPrice}" type="currency" currencySymbol="$"/></td>
            <td class="text-end text-nowrap">
              <form action="${ctx}/admin/product/update" method="post" class="d-inline">
                <input type="hidden" name="csrf" value="<c:out value='${sessionScope.csrf}'/>"><input type="hidden" name="action" value="load">
                <input type="hidden" name="product_id" value="${p.productId}">
                <button class="btn btn-sm btn-outline-primary" type="submit" title="Update"><i class="bi bi-pencil-square"></i></button>
              </form>
              <form action="${ctx}/admin/product/delete" method="post" class="d-inline">
                <input type="hidden" name="csrf" value="<c:out value='${sessionScope.csrf}'/>"><input type="hidden" name="action" value="confirm">
                <input type="hidden" name="product_id" value="${p.productId}">
                <button class="btn btn-sm btn-outline-danger" type="submit" title="Delete"><i class="bi bi-trash"></i></button>
              </form>
            </td>
          </tr>
        </c:forEach>
        <c:if test="${empty products}"><tr><td colspan="8" class="text-center text-secondary py-4">No products to display.</td></tr></c:if>
      </tbody>
    </table></div>
  </div></div>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
