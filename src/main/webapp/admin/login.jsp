<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%-- Admin sign-in. Posts to LoginServlet (/admin/login). --%>
<c:set var="pageTitle" value="Admin sign in"/>
<!DOCTYPE html>
<html lang="en">
<head><%@ include file="/WEB-INF/jspf/head.jspf" %></head>
<body class="hd-login d-flex flex-column min-vh-100">
<main class="container py-5 flex-grow-1 d-flex align-items-center">
  <div class="row justify-content-center w-100 m-0"><div class="col-md-7 col-lg-5">
    <div class="card border-0 shadow-lg rounded-4"><div class="card-body p-4 p-md-5">
      <div class="d-flex align-items-center gap-2 mb-3">
        <img src="${pageContext.request.contextPath}/images/logo.svg" alt="" width="40" height="40">
        <span class="fw-bold fs-5">AA <span class="text-info">Computers &amp; Technology</span></span>
      </div>
      <h1 class="h3 fw-bold">Admin sign in</h1>
      <p class="text-secondary">Sign in to manage the product catalog.</p>
      <c:if test="${param.error eq '1'}"><div class="alert alert-danger" role="alert">Invalid username or password.</div></c:if>
      <c:if test="${param.error eq 'config'}"><div class="alert alert-warning" role="alert">Admin password is not configured. Set the <code>TECHSTORE_ADMIN_PASSWORD</code> environment variable (or <code>-Dtechstore.admin.password</code>) and restart the server.</div></c:if>
      <c:if test="${param.logout eq '1'}"><div class="alert alert-success" role="alert">You have been signed out.</div></c:if>
      <form action="${pageContext.request.contextPath}/admin/login" method="post">
        <div class="mb-3"><label class="form-label" for="username">Username</label><input class="form-control" id="username" name="username" autocomplete="username" required></div>
        <div class="mb-4"><label class="form-label" for="password">Password</label><input class="form-control" id="password" type="password" name="password" autocomplete="current-password" required></div>
        <button class="btn btn-primary w-100" type="submit"><i class="bi bi-box-arrow-in-right"></i> Sign in</button>
      </form>
      <p class="text-center small mt-4 mb-0"><a href="${pageContext.request.contextPath}/store">&larr; Back to the store</a></p>
    </div></div>
  </div></div>
</main>
</body>
</html>
