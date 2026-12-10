<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="pageTitle" value="Shop"/>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="en">
<head><%@ include file="/WEB-INF/jspf/head.jspf" %></head>
<body class="bg-body-tertiary d-flex flex-column min-vh-100">
<%@ include file="/WEB-INF/jspf/store_nav.jspf" %>

<c:if test="${empty q}">
  <section class="hd-hero text-white" style="--hero-img: url('${ctx}/images/hero.jpg')">
    <div class="container py-5">
      <div class="col-lg-7 py-lg-4">
        <p class="text-info fw-bold text-uppercase small mb-2">AA Computers &amp; Technology</p>
        <h1 class="display-4 fw-bold">The latest Apple gear, <span class="text-info">all in one place.</span></h1>
        <p class="lead text-white-50 mb-4">Mac, iPhone, iPad, AirPods, Apple Watch and accessories, ready to ship.</p>
        <a class="btn btn-info btn-lg fw-semibold" href="#catalog">Shop the lineup <i class="bi bi-arrow-down"></i></a>
      </div>
    </div>
  </section>
</c:if>

<main id="catalog" class="container py-4 flex-grow-1">
  <div class="d-flex flex-wrap justify-content-between align-items-end mb-3 gap-2">
    <h2 class="fw-bold mb-0">
      <c:choose>
        <c:when test="${not empty q}">Results for "<c:out value='${q}'/>"</c:when>
        <c:otherwise>Featured products</c:otherwise>
      </c:choose>
    </h2>
    <span class="text-secondary small">${products.size()} item(s)<c:if test="${not empty q}"> &middot; <a href="${ctx}/store">show all</a></c:if></span>
  </div>

  <div class="row row-cols-1 row-cols-sm-2 row-cols-lg-4 g-4">
    <c:forEach var="p" items="${products}">
      <div class="col">
        <div class="card h-100 border-0 shadow-sm hd-card">
          <a href="${ctx}/store?id=${p.productId}" class="hd-img-wrap">
            <img class="card-img-top" src="${ctx}/images/products/${p.productId}.png" alt="<c:out value='${p.productName}'/>"
                 onerror="this.onerror=null;this.src='${ctx}/images/placeholder.svg'">
          </a>
          <div class="card-body d-flex flex-column">
            <div class="d-flex gap-1 mb-2">
              <span class="badge rounded-pill text-bg-light border"><c:out value="${p.productColor}"/></span>
              <span class="badge rounded-pill text-bg-light border"><c:out value="${p.productSize}"/></span>
            </div>
            <h3 class="h6 fw-bold"><a class="stretched-link text-reset text-decoration-none" href="${ctx}/store?id=${p.productId}"><c:out value="${p.productName}"/></a></h3>
            <p class="small text-secondary hd-clamp flex-grow-1"><c:out value="${p.productDescription}"/></p>
            <div class="fs-5 fw-bold"><fmt:formatNumber value="${p.productPrice}" type="currency" currencySymbol="$"/></div>
          </div>
        </div>
      </div>
    </c:forEach>
  </div>
  <c:if test="${empty products}">
    <div class="text-center text-secondary py-5"><i class="bi bi-search fs-1 d-block mb-2"></i>No products found.</div>
  </c:if>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
