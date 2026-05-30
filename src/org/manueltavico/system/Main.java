package org.manueltavico.system;

import org.manueltavico.model.Cliente;
import org.manueltavico.model.dao.ClienteDAOImpl;
import java.util.List;
import java.util.Scanner;

public class Main {

    public static void main(String[] args) {
        Scanner leer = new Scanner(System.in);
        ClienteDAOImpl clienteDAO = new ClienteDAOImpl();
        int opcion;

        do {
            System.out.println("\n--- MENU PRINCIPAL ---");
            System.out.println("1. Registrar Cliente");
            System.out.println("2. Ver Lista de Clientes");
            System.out.println("3. Salir");
            System.out.print("Seleccione una opcion:\n");
            opcion = leer.nextInt();

            switch (opcion) {
                case 1:
                    System.out.println("Módulo de registro en mantenimiento...");
                    break;
                    
                case 2:
                    System.out.println("\n+++ LISTA DE CLIENTES+++");
                    List<Cliente> lista = clienteDAO.listarClientes();
                    
                    if (lista.isEmpty()) {
                        System.out.println("No hay clientes registrados.");
                    } else {
                        for (Cliente c : lista) {
                            System.out.println(c.getCedula() + " " + c.getNombre());
                        }
                    }
                    break;
                    
                case 3:
                    System.out.println("Saliendo del programa...");
                    break;
                    
                default:
                    System.out.println("Opción no válida.");
            }
        } while (opcion != 3);
    }
}