package com.darwinruiz.edujspapp.services;

import com.darwinruiz.edujspapp.models.Carrera;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

public class CarreraService {
    private static List<Carrera> lista = new ArrayList<>();
    private static AtomicInteger idCounter = new AtomicInteger(1);

    static {
        // entrada de ejemplo
        lista.add(new Carrera(
                idCounter.getAndIncrement(),
                "Ingeniería en Sistemas",
                "SIS01",
                "Ingeniería",
                "Licenciatura",
                Arrays.asList("Presencial","Virtual"),
                true,
                "Carrera orientada a desarrollo de software."
        ));
    }

    public List<Carrera> listar() {
        return lista;
    }

    public Carrera obtenerPorId(int id) {
        return lista.stream().filter(c -> c.getId() == id).findFirst().orElse(null);
    }

    public void guardar(Carrera c) {
        if (c.getId() == 0) {
            c.setId(idCounter.getAndIncrement());
            lista.add(c);
        } else {
            Carrera ex = obtenerPorId(c.getId());
            if (ex != null) {
                ex.setNombre(c.getNombre());
                ex.setCodigo(c.getCodigo());
                ex.setFacultad(c.getFacultad());
                ex.setNivel(c.getNivel());
                ex.setModalidades(c.getModalidades());
                ex.setEstadoActiva(c.isEstadoActiva());
                ex.setDescripcion(c.getDescripcion());
            }
        }
    }

    public void eliminar(int id) {
        lista.removeIf(c -> c.getId() == id);
    }
}

