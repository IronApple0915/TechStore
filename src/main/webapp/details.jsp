<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="pageTitle" value="${product.productName}"/>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="en">
<head><%@ include file="/WEB-INF/jspf/head.jspf" %></head>
<body class="bg-body-tertiary d-flex flex-column min-vh-100">
<%@ include file="/WEB-INF/jspf/store_nav.jspf" %>
<main class="container py-5 flex-grow-1">
  <nav aria-label="breadcrumb"><ol class="breadcrumb small">
    <li class="breadcrumb-item"><a href="${ctx}/store">Shop</a></li>
    <li class="breadcrumb-item active" aria-current="page"><c:out value="${product.productName}"/></li>
  </ol></nav>
  <div class="row g-5 align-items-center">
    <div class="col-md-6">
      <div class="bg-white rounded-4 shadow-sm p-3">
        <img class="img-fluid rounded-3 w-100 hd-detail-img" src="${ctx}/images/products/${product.productId}.png" alt="<c:out value='${product.productName}'/>"
             onerror="this.onerror=null;this.src='${ctx}/images/placeholder.svg'">
      </div>
    </div>
    <div class="col-md-6">
      <p class="text-info fw-bold small text-uppercase mb-1">Item #<c:out value="${product.productId}"/></p>
      <h1 class="fw-bold"><c:out value="${product.productName}"/></h1>
      <div class="display-6 fw-bold my-3"><fmt:formatNumber value="${product.productPrice}" type="currency" currencySymbol="$"/></div>
      <p class="lead text-secondary"><c:out value="${product.productDescription}"/></p>
      <dl class="row mt-4">
        <dt class="col-4 text-secondary fw-normal">Color</dt><dd class="col-8 fw-semibold"><c:out value="${product.productColor}"/></dd>
        <dt class="col-4 text-secondary fw-normal">Size</dt><dd class="col-8 fw-semibold"><c:out value="${product.productSize}"/></dd>
      </dl>
      <form action="${ctx}/cart" method="post" class="d-flex flex-wrap gap-2 mt-4">
        <input type="hidden" name="action" value="add">
        <input type="hidden" name="product_id" value="${product.productId}">
        <select class="form-select form-select-lg w-auto" name="quantity" aria-label="Quantity">
          <c:forEach var="q" begin="1" end="10"><option value="${q}">${q}</option></c:forEach>
        </select>
        <button class="btn btn-dark btn-lg" type="submit"><i class="bi bi-bag-plus"></i> Add to cart</button>
        <a class="btn btn-outline-secondary btn-lg" href="${ctx}/store">Keep shopping</a>
      </form>
      <p class="small text-secondary mt-3"><i class="bi bi-truck"></i> Free 2-day shipping &middot; <i class="bi bi-arrow-repeat"></i> 30-day returns</p>
    </div>
  </div>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
