package com.aplicacionweb.restaurante.Controllers;

import com.aplicacionweb.restaurante.Models.Menu;
import com.aplicacionweb.restaurante.Service.MenuService;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.domain.Page;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.nio.file.Path;

@Controller
@RequestMapping("/adminMenu")
public class MenuController {

    @Value("${imagenes.directorio}")
    private String directorioImagenes;

    private final MenuService menuService;

    public MenuController(MenuService menuService) {
        this.menuService = menuService;
    }

    @GetMapping("/listar")
    public String listarMenus(@RequestParam(defaultValue = "0") int page, Model model) {
        int pageSize = 5;
        Page<Menu> menuPage = menuService.obtenerMenusPaginados(page, pageSize);

        model.addAttribute("menus", menuPage.getContent());
        model.addAttribute("totalPages", menuPage.getTotalPages());
        model.addAttribute("currentPage", page);

        return "menu_lista";
    }

    @PostMapping
    public String registrarMenu(
            @ModelAttribute Menu menu,
            @RequestParam("imagen") MultipartFile archivo,
            @RequestParam("calificacionPromedio") double calificacionPromedio,
            Model model) {

        try {
            // Crear directorio si no existe
            File directorio = new File(directorioImagenes);
            if (!directorio.exists()) {
                directorio.mkdirs();
            }

            // Guardar imagen
            String nombreArchivo = archivo.getOriginalFilename();
            if (nombreArchivo == null || nombreArchivo.isEmpty()) {
                model.addAttribute("error", "Debe seleccionar una imagen");
                return "menu_lista";
            }

            Path rutaDestino = Path.of(directorioImagenes, nombreArchivo);
            archivo.transferTo(rutaDestino.toFile());

            // Guardar URL relativa de la imagen
            String imagenUrl = "/imagenes/" + nombreArchivo;

            menu.setImagenUrl(imagenUrl);
            menu.setCalificacionPromedio(calificacionPromedio);

            // Guardar menu
            menuService.registrarMenu(menu);

        } catch (Exception e) {
            model.addAttribute("error", "Error al registrar el menú: " + e.getMessage());
            return "menu_lista";
        }

        return "redirect:/adminMenu/listar";
    }

    @GetMapping("/eliminar/{id}")
    public String eliminarMenu(@PathVariable Long id) {
        menuService.eliminarMenu(id);
        return "redirect:/adminMenu/listar";
    }

    @PostMapping("/editar/{id}")
    public String actualizarMenu(
            @PathVariable("id") Long id,
            @ModelAttribute("menu") Menu menu,
            @RequestParam(value = "imagen", required = false) MultipartFile archivo) {

        try {
            if (archivo != null && !archivo.isEmpty()) {
                File directorio = new File(directorioImagenes);
                if (!directorio.exists()) {
                    directorio.mkdirs();
                }

                String nombreArchivo = archivo.getOriginalFilename();
                Path rutaDestino = Path.of(directorioImagenes, nombreArchivo);
                archivo.transferTo(rutaDestino.toFile());

                String imagenUrl = "/imagenes/" + nombreArchivo;
                menu.setImagenUrl(imagenUrl);
            }

            menu.setId(id);
            menuService.actualizarMenu(menu);

        } catch (IOException e) {
            System.out.println("Error al actualizar imagen: " + e.getMessage());
        }

        return "redirect:/adminMenu/listar";
    }
}
