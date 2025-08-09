<%--
  Created by IntelliJ IDEA.
  User: danii
  Date: 8/08/2025
  Time: 17:49
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>


<div class="container mt-4">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h4>Lista de Carreras</h4>
    <a href="${pageContext.request.contextPath}/carreras?accion=nuevo" class="btn btn-success">Nueva Carrera</a>
  </div>

  <table class="table table-striped">
    <thead>
    <tr>
      <th>ID</th>
      <th>Nombre</th>
      <th>Código</th>
      <th>Facultad</th>
      <th>Nivel</th>
      <th>Modalidades</th>
      <th>Estado</th>
      <th>Acciones</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="carrera" items="${carreras}">
      <tr>
        <td>${carrera.id}</td>
        <td>${carrera.nombre}</td>
        <td>${carrera.codigo}</td>
        <td>${carrera.facultad}</td>
        <td>${carrera.nivel}</td>
        <td>
          <c:forEach var="m" items="${carrera.modalidades}" varStatus="vs">
            ${m}<c:if test="${!vs.last}">, </c:if>
          </c:forEach>
        </td>
        <td>
          <c:choose>
            <c:when test="${carrera.estadoActiva}">
              <span class="badge bg-success">Activa</span>
            </c:when>
            <c:otherwise>
              <span class="badge bg-secondary">Suspendida</span>
            </c:otherwise>
          </c:choose>
        </td>
        <td>
          <a class="btn btn-sm btn-primary" href="${pageContext.request.contextPath}/carreras?accion=editar&id=${carrera.id}">Editar</a>
          <a class="btn btn-sm btn-danger" href="${pageContext.request.contextPath}/carreras?accion=eliminar&id=${carrera.id}"
             onclick="return confirm('¿Eliminar la carrera ${carrera.nombre}?');">Eliminar</a>
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
</div>



