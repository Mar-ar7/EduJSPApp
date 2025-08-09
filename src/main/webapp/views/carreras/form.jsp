<%--
  Created by IntelliJ IDEA.
  User: danii
  Date: 8/08/2025
  Time: 17:48
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>


<div class="container mt-4">
  <div class="card">
    <div class="card-header">
      <h5>${carrera != null ? 'Editar Carrera' : 'Nueva Carrera'}</h5>
    </div>
    <div class="card-body">
      <form action="${pageContext.request.contextPath}/carreras" method="post">
        <input type="hidden" name="id" value="${carrera.id}" />

        <div class="mb-3">
          <label class="form-label">Nombre</label>
          <input type="text" name="nombre" class="form-control" required
                 value="${carrera.nombre}" />
        </div>

        <div class="mb-3">
          <label class="form-label">Código</label>
          <input type="text" name="codigo" class="form-control" required
                 value="${carrera.codigo}" />
        </div>

        <div class="mb-3">
          <label class="form-label">Facultad</label>
          <select name="facultad" class="form-select">
            <option value="">-- Seleccione --</option>
            <c:forEach var="fac" items="${facultades}">
              <option value="${fac}" <c:if test="${carrera != null && carrera.facultad == fac}">selected</c:if>>
                  ${fac}
              </option>
            </c:forEach>
          </select>
        </div>

        <div class="mb-3">
          <label class="form-label">Nivel académico</label>
          <select name="nivel" class="form-select">
            <option value="">-- Seleccione --</option>
            <c:forEach var="n" items="${niveles}">
              <option value="${n}" <c:if test="${carrera != null && carrera.nivel == n}">selected</c:if>>
                  ${n}
              </option>
            </c:forEach>
          </select>
        </div>

        <div class="mb-3">
          <label class="form-label">Modalidades</label><br/>
          <c:forEach var="m" items="${modalidadesDisponibles}">
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="checkbox" name="modalidades" id="mod${m}" value="${m}"
                     <c:if test="${carrera != null && carrera.modalidades != null && fn:contains(carrera.modalidades, m)}">checked</c:if> />
              <label class="form-check-label" for="mod${m}">${m}</label>
            </div>
          </c:forEach>
        </div>

        <div class="mb-3 form-check">
          <input type="checkbox" class="form-check-input" id="estadoActiva" name="estadoActiva"
                 <c:if test="${carrera != null && carrera.estadoActiva}">checked</c:if> />
          <label class="form-check-label" for="estadoActiva">Activa</label>
        </div>

        <div class="mb-3">
          <label class="form-label">Descripción</label>
          <textarea name="descripcion" class="form-control" rows="3">${carrera.descripcion}</textarea>
        </div>

        <button type="submit" class="btn btn-primary">Guardar</button>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/carreras">Cancelar</a>
      </form>
    </div>
  </div>
</div>


