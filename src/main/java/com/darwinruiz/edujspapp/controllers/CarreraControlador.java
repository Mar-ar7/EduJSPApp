package com.darwinruiz.edujspapp.controllers;

import com.darwinruiz.edujspapp.models.Carrera;
import com.darwinruiz.edujspapp.services.CarreraService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;

@WebServlet("/carreras")
public class CarreraControlador extends HttpServlet {

    private CarreraService service = new CarreraService();

    private final List<String> facultades = Arrays.asList("Ingeniería","Ciencias","Humanidades","Economía");
    private final List<String> niveles = Arrays.asList("Técnico","Licenciatura","Maestría");
    private final List<String> modalidadesDisponibles = Arrays.asList("Presencial","Virtual","Semipresencial");

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String accion = req.getParameter("accion") != null ? req.getParameter("accion") : "listar";

        switch (accion) {
            case "nuevo":
                req.setAttribute("facultades", facultades);
                req.setAttribute("niveles", niveles);
                req.setAttribute("modalidadesDisponibles", modalidadesDisponibles);
                req.setAttribute("vista", "/views/carreras/form.jsp");
                req.getRequestDispatcher("/plantilla.jsp").forward(req, resp);
                break;
            case "editar":
                int idEditar = Integer.parseInt(req.getParameter("id"));
                Carrera carrera = service.obtenerPorId(idEditar);
                req.setAttribute("carrera", carrera);
                req.setAttribute("facultades", facultades);
                req.setAttribute("niveles", niveles);
                req.setAttribute("modalidadesDisponibles", modalidadesDisponibles);
                req.setAttribute("vista", "/views/carreras/form.jsp");
                req.getRequestDispatcher("/plantilla.jsp").forward(req, resp);
                break;
            case "eliminar":
                int idEliminar = Integer.parseInt(req.getParameter("id"));
                service.eliminar(idEliminar);
                resp.sendRedirect(req.getContextPath() + "/carreras");
                break;
            default:
                req.setAttribute("carreras", service.listar());
                req.setAttribute("vista", "/views/carreras/listar.jsp");
                req.getRequestDispatcher("/plantilla.jsp").forward(req, resp);
                break;
        }
    }


    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String idStr = req.getParameter("id");
        int id = (idStr != null && !idStr.isEmpty()) ? Integer.parseInt(idStr) : 0;

        String nombre = req.getParameter("nombre");
        String codigo = req.getParameter("codigo");
        String facultad = req.getParameter("facultad");
        String nivel = req.getParameter("nivel");
        String[] modalidadesArr = req.getParameterValues("modalidades");
        List<String> modalidades = modalidadesArr != null ? Arrays.asList(modalidadesArr) : null;
        boolean estadoActiva = req.getParameter("estadoActiva") != null;
        String descripcion = req.getParameter("descripcion");

        Carrera c = new Carrera(id, nombre, codigo, facultad, nivel, modalidades, estadoActiva, descripcion);
        service.guardar(c);

        resp.sendRedirect(req.getContextPath() + "/carreras");
    }
}

