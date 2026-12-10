<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="pageTitle" value="Your cart"/>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="en">
<head><%@ include file="/WEB-INF/jspf/head.jspf" %></head>
<body class="bg-body-tertiary d-flex flex-column min-vh-100">
<%@ include file="/WEB-INF/jspf/store_nav.jspf" %>
<main class="container py-5 flex-grow-1">
  <h1 class="fw-bold mb-4">Your cart</h1>

  <c:if test="${not empty sessionScope.cartMsg}">
    <div class="alert alert-success"><i class="bi bi-check-circle"></i> <c:out value="${sessionScope.cartMsg}"/></div>
    <c:remove var="cartMsg" scope="session"/>
  </c:if>

  <c:choose>
    <c:when test="${sessionScope.orderPlaced}">
      <c:remove var="orderPlaced" scope="session"/>
      <div class="card border-0 shadow-sm text-center"><div class="card-body p-5">
        <i class="bi bi-bag-check text-success" style="font-size:3rem"></i>
        <h2 class="h3 fw-bold mt-3">Thank you for your order!</h2>
        <p class="text-secondary">This is a demo store, so no payment was taken and nothing will ship.</p>
        <a class="btn btn-primary" href="${ctx}/store">Continue shopping</a>
      </div></div>
    </c:when>

    <c:when test="${empty lines}">
      <div class="card border-0 shadow-sm text-center"><div class="card-body p-5">
        <i class="bi bi-cart3 text-secondary" style="font-size:3rem"></i>
        <h2 class="h4 fw-bold mt-3">Your cart is empty</h2>
        <a class="btn btn-primary mt-2" href="${ctx}/store">Start shopping</a>
      </div></div>
    </c:when>

    <c:otherwise>
      <div class="row g-4">
        <div class="col-lg-8">
          <div class="card border-0 shadow-sm"><div class="card-body p-0">
            <c:forEach var="line" items="${lines}">
              <div class="d-flex align-items-center gap-3 p-3 border-bottom">
                <a href="${ctx}/store?id=${line.product.productId}">
                  <img class="hd-cart-img" src="${ctx}/images/products/${line.product.productId}.png" alt="<c:out value='${line.product.productName}'/>"
                       onerror="this.onerror=null;this.src='${ctx}/images/placeholder.svg'">
                </a>
                <div class="flex-grow-1">
                  <a class="fw-semibold text-reset text-decoration-none" href="${ctx}/store?id=${line.product.productId}"><c:out value="${line.product.productName}"/></a>
                  <div class="small text-secondary"><c:out value="${line.product.productColor}"/> &middot; <c:out value="${line.product.productSize}"/></div>
                  <div class="small"><fmt:formatNumber value="${line.product.productPrice}" type="currency" currencySymbol="$"/> each</div>
                </div>
                <form action="${ctx}/cart" method="post" class="d-flex align-items-center gap-1 m-0">
                  <input type="hidden" name="action" value="update">
                  <input type="hidden" name="product_id" value="${line.product.productId}">
                  <select class="form-select form-select-sm" name="quantity" onchange="this.form.submit()" aria-label="Quantity">
                    <c:forEach var="q" begin="1" end="10">
                      <option value="${q}" ${q eq line.quantity ? 'selected' : ''}>${q}</option>
                    </c:forEach>
                  </select>
                  <noscript><button class="btn btn-sm btn-outline-secondary" type="submit">Update</button></noscript>
                </form>
                <div class="fw-bold text-end" style="min-width:110px"><fmt:formatNumber value="${line.lineTotal}" type="currency" currencySymbol="$"/></div>
                <form action="${ctx}/cart" method="post" class="m-0">
                  <input type="hidden" name="action" value="remove">
                  <input type="hidden" name="product_id" value="${line.product.productId}">
                  <button class="btn btn-sm btn-outline-danger" type="submit" title="Remove"><i class="bi bi-x-lg"></i></button>
                </form>
              </div>
            </c:forEach>
          </div></div>
          <form action="${ctx}/cart" method="post" class="mt-3">
            <input type="hidden" name="action" value="clear">
            <button class="btn btn-link text-secondary p-0" type="submit">Empty cart</button>
          </form>
        </div>

        <div class="col-lg-4">
          <div class="card border-0 shadow-sm"><div class="card-body p-4">
            <h2 class="h5 fw-bold mb-3">Order summary</h2>
            <div class="d-flex justify-content-between mb-2"><span>Items</span><span>${sessionScope.cartCount}</span></div>
            <div class="d-flex justify-content-between mb-2"><span>Shipping</span><span class="text-success">Free</span></div>
            <hr>
            <div class="d-flex justify-content-between fs-5 fw-bold mb-3"><span>Total</span><span><fmt:formatNumber value="${total}" type="currency" currencySymbol="$"/></span></div>
            <form action="${ctx}/cart" method="post" class="m-0">
              <input type="hidden" name="action" value="checkout">
              <button class="btn btn-dark w-100 btn-lg" type="submit"><i class="bi bi-lock"></i> Place order</button>
            </form>
            <a class="btn btn-outline-secondary w-100 mt-2" href="${ctx}/store">Keep shopping</a>
          </div></div>
        </div>
      </div>
    </c:otherwise>
  </c:choose>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
