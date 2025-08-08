<?php
$conexion = new mysqli("localhost", "root", "", "proyecto1.5.2");
if ($conexion->connect_error) {
    die("Error de conexión: " . $conexion->connect_error);
}

$mensaje = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    if (isset($_POST['agregar_producto'])) {
        $stmt = $conexion->prepare("INSERT INTO producto (referencia, nit_tienda, descripcion, linea_producto, peso, detalles, precio, tiempo_garantia, costo_compra) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)");
        $stmt->bind_param("ssssdsddi",
            $_POST['referencia'], $_POST['nit_tienda'], $_POST['descripcion'], $_POST['linea'], $_POST['peso'],
            $_POST['detalles'], $_POST['precio'], $_POST['garantia'], $_POST['costo']);
        $mensaje = $stmt->execute() ? "Producto agregado." : "Error: " . $stmt->error;
        $stmt->close();
    }

    if (isset($_POST['registrar_cliente'])) {
        $stmt = $conexion->prepare("INSERT INTO cliente (cedula, nombre, telefono_fijo, celular, correo_principal, correo_alternativo) VALUES (?, ?, ?, ?, ?, ?)");
        $stmt->bind_param("ssssss",
            $_POST['cedula'], $_POST['nombre'], $_POST['fijo'], $_POST['celular'], $_POST['correo'], $_POST['alternativo']);
        $mensaje = $stmt->execute() ? "Cliente registrado." : "Error: " . $stmt->error;
        $stmt->close();
    }

    if (isset($_POST['eliminar_producto'])) {
        $stmt = $conexion->prepare("DELETE FROM producto WHERE referencia = ? AND nit_tienda = ?");
        $stmt->bind_param("ss", $_POST['ref_eliminar'], $_POST['tienda_eliminar']);
        $mensaje = $stmt->execute() ? "Producto eliminado." : "Error al eliminar producto.";
        $stmt->close();
    }

    if (isset($_POST['eliminar_cliente'])) {
        $stmt = $conexion->prepare("DELETE FROM cliente WHERE cedula = ?");
        $stmt->bind_param("s", $_POST['cedula_eliminar']);
        $mensaje = $stmt->execute() ? "Cliente eliminado." : "Error al eliminar cliente.";
        $stmt->close();
    }

    if (isset($_POST['registrar_pedido'])) {
        $conexion->begin_transaction();
        try {
            $stmt = $conexion->prepare("INSERT INTO pedido (fecha_pedido, cedula_cliente, id_direccion_entrega, total_pedido) VALUES (?, ?, ?, ?)");
            $stmt->bind_param("ssid", $_POST['fecha_pedido'], $_POST['cedula_cliente'], $_POST['id_direccion'], $_POST['total_pedido']);
            $stmt->execute();
            $numero_pedido = $conexion->insert_id;
            $stmt->close();

            for ($i = 0; $i < count($_POST['referencia']); $i++) {
                $stmt = $conexion->prepare("INSERT INTO detalle_pedido (numero_pedido, referencia_producto, nit_tienda, cantidad, valor_unitario, subtotal) VALUES (?, ?, ?, ?, ?, ?)");
                $stmt->bind_param("issidd", $numero_pedido, $_POST['referencia'][$i], $_POST['nit_tienda'][$i],
                    $_POST['cantidad'][$i], $_POST['valor_unitario'][$i], $_POST['subtotal'][$i]);
                $stmt->execute();
                $stmt->close();
            }
            $conexion->commit();
            $mensaje = "Pedido registrado.";
        } catch (Exception $e) {
            $conexion->rollback();
            $mensaje = "Error al registrar pedido.";
        }
    }

    if (isset($_POST['registrar_despacho'])) {
        $stmt = $conexion->prepare("INSERT INTO despacho (numero_pedido, fecha_despacho, id_empleado) VALUES (?, ?, ?)");
        $stmt->bind_param("isi", $_POST['numero_pedido'], $_POST['fecha_despacho'], $_POST['id_empleado']);
        $stmt->execute();
        $id_despacho = $conexion->insert_id;
        $stmt->close();

        for ($j = 0; $j < count($_POST['referencia_despacho']); $j++) {
            $stmt = $conexion->prepare("INSERT INTO detalle_despacho (id_despacho, referencia_producto, nit_tienda, cantidad_despachada) VALUES (?, ?, ?, ?)");
            $stmt->bind_param("issi", $id_despacho, $_POST['referencia_despacho'][$j],
                $_POST['nit_tienda_despacho'][$j], $_POST['cantidad_despachada'][$j]);
            $stmt->execute();
            $stmt->close();
        }
        $mensaje = "Despacho registrado.";
    }

    if (isset($_POST['eliminar_pedido'])) {
        $conexion->begin_transaction();
        try {
            $stmt = $conexion->prepare("DELETE FROM detalle_pedido WHERE numero_pedido = ?");
            $stmt->bind_param("i", $_POST['numero_pedido_eliminar']);
            $stmt->execute();
            $stmt->close();

            $stmt = $conexion->prepare("DELETE FROM detalle_despacho WHERE id_despacho IN (SELECT id_despacho FROM despacho WHERE numero_pedido = ?)");
            $stmt->bind_param("i", $_POST['numero_pedido_eliminar']);
            $stmt->execute();
            $stmt->close();

            $stmt = $conexion->prepare("DELETE FROM despacho WHERE numero_pedido = ?");
            $stmt->bind_param("i", $_POST['numero_pedido_eliminar']);
            $stmt->execute();
            $stmt->close();

            $stmt = $conexion->prepare("DELETE FROM pedido WHERE numero_pedido = ?");
            $stmt->bind_param("i", $_POST['numero_pedido_eliminar']);
            $stmt->execute();
            $stmt->close();

            $conexion->commit();
            $mensaje = "Pedido eliminado correctamente.";
        } catch (Exception $e) {
            $conexion->rollback();
            $mensaje = "Error al eliminar pedido.";
        }
    }

    if (isset($_POST['eliminar_despacho'])) {
        $conexion->begin_transaction();
        try {
            $stmt = $conexion->prepare("DELETE FROM detalle_despacho WHERE id_despacho = ?");
            $stmt->bind_param("i", $_POST['id_despacho_eliminar']);
            $stmt->execute();
            $stmt->close();

            $stmt = $conexion->prepare("DELETE FROM despacho WHERE id_despacho = ?");
            $stmt->bind_param("i", $_POST['id_despacho_eliminar']);
            $stmt->execute();
            $stmt->close();

            $conexion->commit();
            $mensaje = "Despacho eliminado correctamente.";
        } catch (Exception $e) {
            $conexion->rollback();
            $mensaje = "Error al eliminar despacho.";
        }
    }
}

// CONSULTAS PARA DESPLEGABLES Y DATOS
$clientes_result = $conexion->query("SELECT * FROM cliente");
$clientes = [];
$clientes_lista = [];
while ($fila = $clientes_result->fetch_assoc()) {
    $clientes[] = ['cedula' => $fila['cedula']];
    $clientes_lista[] = $fila;
}

$tiendas = $conexion->query("SELECT nit, nombre FROM tienda");
$productos = $conexion->query("SELECT * FROM producto");
$direcciones = $conexion->query("SELECT id_direccion, cedula_cliente FROM direccion");
$empleados = $conexion->query("SELECT id_empleado, nombre FROM empleado");
$pedidos = $conexion->query("SELECT numero_pedido, fecha_pedido, cedula_cliente FROM pedido");
$despachos = $conexion->query("SELECT id_despacho, numero_pedido, fecha_despacho FROM despacho");
?>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Sistema de Comercio Electrónico</title>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    min-height: 100vh;
    color: #333;
    line-height: 1.6;
}

.container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 20px;
}

.header {
    text-align: center;
    margin-bottom: 30px;
    background: rgba(255, 255, 255, 0.1);
    backdrop-filter: blur(10px);
    border-radius: 20px;
    padding: 30px;
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
}

.header h1 {
    color: white;
    font-size: 2.5em;
    margin-bottom: 10px;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
}

.header .subtitle {
    color: rgba(255, 255, 255, 0.9);
    font-size: 1.1em;
    font-weight: 300;
}

.alert {
    padding: 15px 20px;
    margin: 20px 0;
    border-radius: 10px;
    font-weight: 500;
    text-align: center;
    animation: slideIn 0.5s ease-out;
}

.alert.success {
    background: linear-gradient(45deg, #4CAF50, #45a049);
    color: white;
    border-left: 4px solid #2e7d32;
}

.alert.error {
    background: linear-gradient(45deg, #f44336, #da190b);
    color: white;
    border-left: 4px solid #c62828;
}

.tabs {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
    margin-bottom: 30px;
    justify-content: center;
}

.tab-button {
    background: linear-gradient(45deg, #ff6b6b, #ee5a6f);
    color: white;
    border: none;
    padding: 12px 24px;
    border-radius: 25px;
    cursor: pointer;
    font-size: 14px;
    font-weight: 600;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    display: flex;
    align-items: center;
    gap: 8px;
}

.tab-button:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(45deg, #ff5252, #e53e3e);
}

.tab-button.active {
    background: linear-gradient(45deg, #4CAF50, #45a049);
    transform: translateY(-2px);
}

.section {
    display: none;
    background: white;
    border-radius: 15px;
    padding: 30px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    margin-bottom: 20px;
    animation: fadeInUp 0.5s ease-out;
}

.section.visible {
    display: block;
}

.section h2 {
    color: #2c3e50;
    margin-bottom: 25px;
    font-size: 1.8em;
    border-bottom: 3px solid #3498db;
    padding-bottom: 10px;
    display: flex;
    align-items: center;
    gap: 10px;
}

.form-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
    gap: 20px;
    margin-bottom: 25px;
}

.form-group {
    display: flex;
    flex-direction: column;
}

label {
    font-weight: 600;
    margin-bottom: 8px;
    color: #2c3e50;
    font-size: 14px;
}

input, select, textarea {
    padding: 12px 15px;
    border: 2px solid #e1e8ed;
    border-radius: 8px;
    font-size: 14px;
    transition: all 0.3s ease;
    background: #f8f9fa;
}

input:focus, select:focus, textarea:focus {
    outline: none;
    border-color: #3498db;
    background: white;
    box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
}

textarea {
    resize: vertical;
    min-height: 80px;
}

.btn {
    background: linear-gradient(45deg, #3498db, #2980b9);
    color: white;
    border: none;
    padding: 12px 30px;
    border-radius: 25px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    display: inline-flex;
    align-items: center;
    gap: 8px;
}

.btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(45deg, #2980b9, #1abc9c);
}

.btn-danger {
    background: linear-gradient(45deg, #e74c3c, #c0392b);
}

.btn-danger:hover {
    background: linear-gradient(45deg, #c0392b, #a93226);
}

.product-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
    gap: 20px;
    margin-top: 20px;
}

.product-card {
    background: linear-gradient(45deg, #f8f9fa, #e9ecef);
    border: 1px solid #dee2e6;
    border-radius: 12px;
    padding: 20px;
    transition: all 0.3s ease;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.product-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
}

.product-card h3 {
    color: #2c3e50;
    margin-bottom: 10px;
    font-size: 1.2em;
}

.product-card .price {
    font-size: 1.4em;
    font-weight: bold;
    color: #27ae60;
    margin-top: 10px;
}

.product-card .category {
    background: linear-gradient(45deg, #3498db, #2980b9);
    color: white;
    padding: 4px 12px;
    border-radius: 15px;
    font-size: 12px;
    display: inline-block;
    margin-top: 10px;
}

.form-actions {
    display: flex;
    gap: 15px;
    justify-content: flex-end;
    margin-top: 25px;
    padding-top: 20px;
    border-top: 1px solid #eee;
}

.input-group {
    display: flex;
    gap: 10px;
    align-items: end;
    margin-bottom: 15px;
}

.input-group input {
    flex: 1;
}

.input-group label {
    margin-bottom: 5px;
    font-size: 13px;
}

@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes slideIn {
    from {
        opacity: 0;
        transform: translateX(-20px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

@media (max-width: 768px) {
    .container {
        padding: 10px;
    }
    
    .header h1 {
        font-size: 2em;
    }
    
    .tabs {
        flex-direction: column;
        align-items: center;
    }
    
    .tab-button {
        width: 100%;
        max-width: 300px;
        justify-content: center;
    }
    
    .form-grid {
        grid-template-columns: 1fr;
    }
    
    .form-actions {
        flex-direction: column;
    }
}
</style>
</head>
<body>
<div class="container">
    <div class="header">
        <h1><i class="fas fa-shopping-cart"></i> Sistema de Comercio Electrónico</h1>
        <p class="subtitle">Gestión integral de productos, clientes y pedidos</p>
    </div>

    <?php if ($mensaje): ?>
        <div class="alert <?= strpos($mensaje, 'Error') !== false ? 'error' : 'success' ?>">
            <i class="fas <?= strpos($mensaje, 'Error') !== false ? 'fa-exclamation-triangle' : 'fa-check-circle' ?>"></i>
            <?= $mensaje ?>
        </div>
    <?php endif; ?>

<div class="tabs">
    <button class="tab-button active" onclick="showSection('agregar_producto')">
        <i class="fas fa-plus"></i> Agregar Producto
    </button>
    <button class="tab-button" onclick="showSection('ver_clientes')">
        <i class="fas fa-users"></i> Ver Clientes
    </button>
    <button class="tab-button" onclick="showSection('registrar_cliente')">
        <i class="fas fa-user-plus"></i> Registrar Cliente
    </button>
    <button class="tab-button" onclick="showSection('ver_productos')">
        <i class="fas fa-box"></i> Ver Productos
    </button>
    <button class="tab-button" onclick="showSection('eliminar_producto')">
        <i class="fas fa-trash"></i> Eliminar Producto
    </button>
    <button class="tab-button" onclick="showSection('eliminar_cliente')">
        <i class="fas fa-user-times"></i> Eliminar Cliente
    </button>
    <button class="tab-button" onclick="showSection('registrar_pedido')">
        <i class="fas fa-clipboard-list"></i> Registrar Pedido
    </button>
    <button class="tab-button" onclick="showSection('registrar_despacho')">
        <i class="fas fa-shipping-fast"></i> Registrar Despacho
    </button>
    <button class="tab-button" onclick="showSection('eliminar_pedido')">
        <i class="fas fa-times-circle"></i> Eliminar Pedido
    </button>
    <button class="tab-button" onclick="showSection('eliminar_despacho')">
        <i class="fas fa-truck-moving"></i> Eliminar Despacho
    </button>
</div>

    <div id="agregar_producto" class="section visible">
        <h2><i class="fas fa-plus-circle"></i> Agregar Producto</h2>
        <form method="POST">
            <input type="hidden" name="agregar_producto">
            <div class="form-grid">
                <div class="form-group">
                    <label><i class="fas fa-barcode"></i> Referencia:</label>
                    <input name="referencia" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-store"></i> Tienda:</label>
                    <select name="nit_tienda" required>
                        <option value="">Seleccionar tienda...</option>
                        <?php foreach ($tiendas as $t) echo "<option value='{$t['nit']}'>{$t['nombre']}</option>"; ?>
                    </select>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-tag"></i> Descripción:</label>
                    <input name="descripcion" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-layer-group"></i> Línea:</label>
                    <input name="linea" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-weight"></i> Peso (kg):</label>
                    <input name="peso" type="number" step="0.01" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-dollar-sign"></i> Precio:</label>
                    <input name="precio" type="number" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-shield-alt"></i> Garantía (días):</label>
                    <input name="garantia" type="number" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-coins"></i> Costo compra:</label>
                    <input name="costo" type="number" required>
                </div>
            </div>
            <div class="form-group">
                <label><i class="fas fa-info-circle"></i> Detalles:</label>
                <textarea name="detalles" placeholder="Descripción detallada del producto..."></textarea>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn">
                    <i class="fas fa-save"></i> Agregar Producto
                </button>
            </div>
        </form>
    </div>
        



    <div id="registrar_cliente" class="section">
        <h2><i class="fas fa-user-plus"></i> Registrar Cliente</h2>
        <form method="POST">
            <input type="hidden" name="registrar_cliente">
            <div class="form-grid">
                <div class="form-group">
                    <label><i class="fas fa-id-card"></i> Cédula:</label>
                    <input name="cedula" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-user"></i> Nombre:</label>
                    <input name="nombre" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-phone"></i> Teléfono fijo:</label>
                    <input name="fijo">
                </div>
                <div class="form-group">
                    <label><i class="fas fa-mobile-alt"></i> Celular:</label>
                    <input name="celular" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-envelope"></i> Correo principal:</label>
                    <input name="correo" type="email" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-envelope-open"></i> Correo alternativo:</label>
                    <input name="alternativo" type="email">
                </div>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn">
                    <i class="fas fa-user-check"></i> Registrar Cliente
                </button>
            </div>
        </form>
    </div>

    <div id="ver_productos" class="section">
        <h2><i class="fas fa-box-open"></i> Catálogo de Productos</h2>
        <div class="product-grid">
            <?php foreach ($productos as $p): ?>
                <div class="product-card">
                    <h3><?= htmlspecialchars($p['descripcion']) ?></h3>
                    <span class="category"><?= htmlspecialchars($p['linea_producto']) ?></span>
                    <div class="price">$<?= number_format($p['precio']) ?> COP</div>
                    <p style="margin-top: 10px; font-size: 0.9em; color: #666;">
                        <i class="fas fa-weight"></i> <?= $p['peso'] ?> kg | 
                        <i class="fas fa-shield-alt"></i> <?= $p['tiempo_garantia'] ?> días
                    </p>
                </div>
            <?php endforeach; ?>
        </div>
    </div>

    <div id="eliminar_producto" class="section">
        <h2><i class="fas fa-trash-alt"></i> Eliminar Producto</h2>
        <form method="POST">
            <input type="hidden" name="eliminar_producto">
            <div class="form-grid">
                <div class="form-group">
                    <label><i class="fas fa-barcode"></i> Referencia:</label>
                    <input name="ref_eliminar" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-store"></i> NIT Tienda:</label>
                    <input name="tienda_eliminar" required>
                </div>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-danger">
                    <i class="fas fa-trash"></i> Eliminar Producto
                </button>
            </div>
        </form>
    </div>

    <div id="eliminar_cliente" class="section">
        <h2><i class="fas fa-user-times"></i> Eliminar Cliente</h2>
        <form method="POST">
            <input type="hidden" name="eliminar_cliente">
            <div class="form-grid">
                <div class="form-group">
                    <label><i class="fas fa-id-card"></i> Cédula del cliente:</label>
                    <input name="cedula_eliminar" required>
                </div>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-danger">
                    <i class="fas fa-user-minus"></i> Eliminar Cliente
                </button>
            </div>
        </form>
    </div>

    <div id="registrar_pedido" class="section">
        <h2><i class="fas fa-clipboard-list"></i> Registrar Pedido</h2>
        <form method="POST">
            <input type="hidden" name="registrar_pedido">
            <div class="form-grid">
                <div class="form-group">
                    <label><i class="fas fa-calendar"></i> Fecha:</label>
                    <input name="fecha_pedido" type="date" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-user"></i> Cliente:</label>
                    <select name="cedula_cliente" required>
                        <option value="">Seleccionar cliente...</option>
                        <?php foreach ($clientes as $c) echo "<option value='{$c['cedula']}'>{$c['cedula']}</option>"; ?>
                    </select>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-map-marker-alt"></i> Dirección:</label>
                    <select name="id_direccion" required>
                        <option value="">Seleccionar dirección...</option>
                        <?php foreach ($direcciones as $d) echo "<option value='{$d['id_direccion']}'>ID {$d['id_direccion']} ({$d['cedula_cliente']})</option>"; ?>
                    </select>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-dollar-sign"></i> Total:</label>
                    <input name="total_pedido" type="number" required>
                </div>
            </div>
            
            <h3 style="margin: 25px 0 15px 0; color: #2c3e50;">
                <i class="fas fa-shopping-cart"></i> Productos del Pedido
            </h3>
            <div class="input-group">
                <div class="form-group">
                    <label>Referencia:</label>
                    <input name="referencia[]" placeholder="Referencia del producto" required>
                </div>
                <div class="form-group">
                    <label>NIT Tienda:</label>
                    <input name="nit_tienda[]" placeholder="NIT de la tienda" required>
                </div>
                <div class="form-group">
                    <label>Cantidad:</label>
                    <input name="cantidad[]" type="number" min="1" required>
                </div>
                <div class="form-group">
                    <label>Valor Unitario:</label>
                    <input name="valor_unitario[]" type="number" min="0" required>
                </div>
                <div class="form-group">
                    <label>Subtotal:</label>
                    <input name="subtotal[]" type="number" min="0" required>
                </div>
            </div>
            
            <div class="form-actions">
                <button type="submit" class="btn">
                    <i class="fas fa-save"></i> Registrar Pedido
                </button>
            </div>
        </form>
    </div>

    <div id="registrar_despacho" class="section">
        <h2><i class="fas fa-shipping-fast"></i> Registrar Despacho</h2>
        <form method="POST">
            <input type="hidden" name="registrar_despacho">
            <div class="form-grid">
                <div class="form-group">
                    <label><i class="fas fa-receipt"></i> Número de Pedido:</label>
                    <input name="numero_pedido" type="number" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-calendar"></i> Fecha de Despacho:</label>
                    <input name="fecha_despacho" type="date" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-user-tie"></i> Empleado:</label>
                    <select name="id_empleado" required>
                        <option value="">Seleccionar empleado...</option>
                        <?php foreach ($empleados as $e) echo "<option value='{$e['id_empleado']}'>{$e['nombre']}</option>"; ?>
                    </select>
                </div>
            </div>
            
            <h3 style="margin: 25px 0 15px 0; color: #2c3e50;">
                <i class="fas fa-boxes"></i> Productos a Despachar
            </h3>
            <div class="input-group">
                <div class="form-group">
                    <label>Referencia:</label>
                    <input name="referencia_despacho[]" placeholder="Referencia del producto" required>
                </div>
                <div class="form-group">
                    <label>NIT Tienda:</label>
                    <input name="nit_tienda_despacho[]" placeholder="NIT de la tienda" required>
                </div>
                <div class="form-group">
                    <label>Cantidad:</label>
                    <input name="cantidad_despachada[]" type="number" min="1" required>
                </div>
            </div>
            
            <div class="form-actions">
                <button type="submit" class="btn">
                    <i class="fas fa-truck"></i> Registrar Despacho
                </button>
            </div>
        </form>
    </div>

    <div id="eliminar_pedido" class="section">
        <h2><i class="fas fa-times-circle"></i> Eliminar Pedido</h2>
        <form method="POST">
            <input type="hidden" name="eliminar_pedido">
            <div class="form-grid">
                <div class="form-group">
                    <label><i class="fas fa-receipt"></i> Número de Pedido:</label>
                    <select name="numero_pedido_eliminar" required>
                        <option value="">Seleccionar pedido...</option>
                        <?php foreach ($pedidos as $p) echo "<option value='{$p['numero_pedido']}'>Pedido #{$p['numero_pedido']} - {$p['fecha_pedido']} - Cliente: {$p['cedula_cliente']}</option>"; ?>
                    </select>
                </div>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-danger" onclick="return confirm('¿Estás seguro de que deseas eliminar este pedido? Esta acción no se puede deshacer.')">
                    <i class="fas fa-trash"></i> Eliminar Pedido
                </button>
            </div>
        </form>
    </div>
    <button class="tab-button" onclick="showSection('ver_clientes')">
        <i class="fas fa-users"></i> Ver Clientes
    </button>
</div>
<!-- Sección: Ver Clientes -->
<div id="ver_clientes" class="section">
    <h2><i class="fas fa-users"></i> Lista de Clientes Registrados</h2>
    <div class="product-grid">
        <?php if (!empty($clientes_lista)): ?>
            <?php foreach ($clientes_lista as $cli): ?>
                <div class="product-card">
                    <h3><?= htmlspecialchars($cli['nombre']) ?></h3>
                    <p><strong>Cédula:</strong> <?= $cli['cedula'] ?></p>
                    <p><strong>Celular:</strong> <?= $cli['celular'] ?></p>
                    <p><strong>Correo:</strong> <?= $cli['correo_principal'] ?></p>
                    <?php if (!empty($cli['correo_alternativo'])): ?>
                        <p><strong>Correo alternativo:</strong> <?= $cli['correo_alternativo'] ?></p>
                    <?php endif; ?>
                    <?php if (!empty($cli['telefono_fijo'])): ?>
                        <p><strong>Teléfono fijo:</strong> <?= $cli['telefono_fijo'] ?></p>
                    <?php endif; ?>
                </div>
            <?php endforeach; ?>
        <?php else: ?>
            <p style="color: gray;">No hay clientes registrados.</p>
        <?php endif; ?>
    </div>
</div>
<script></script>

    <div id="eliminar_despacho" class="section">
        <h2><i class="fas fa-truck-moving"></i> Eliminar Despacho</h2>
        <form method="POST">
            <input type="hidden" name="eliminar_despacho">
            <div class="form-grid">
                <div class="form-group">
                    <label><i class="fas fa-shipping-fast"></i> ID de Despacho:</label>
                    <select name="id_despacho_eliminar" required>
                        <option value="">Seleccionar despacho...</option>
                        <?php foreach ($despachos as $d) echo "<option value='{$d['id_despacho']}'>Despacho #{$d['id_despacho']} - Pedido #{$d['numero_pedido']} - {$d['fecha_despacho']}</option>"; ?>
                    </select>
                </div>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-danger" onclick="return confirm('¿Estás seguro de que deseas eliminar este despacho? Esta acción no se puede deshacer.')">
                    <i class="fas fa-trash"></i> Eliminar Despacho
                </button>
            </div>
        </form>
    </div>
</div>

<script>
function showSection(id) {
    // Ocultar todas las secciones
    const sections = document.querySelectorAll('.section');
    sections.forEach(sec => sec.classList.remove('visible'));
    
    // Remover clase activa de todos los botones
    const buttons = document.querySelectorAll('.tab-button');
    buttons.forEach(btn => btn.classList.remove('active'));
    
    // Mostrar la sección seleccionada
    document.getElementById(id).classList.add('visible');
    
    // Activar el botón correspondiente
    const clickedButton = event ? event.target : document.querySelector(`[onclick="showSection('${id}')"]`);
    if (clickedButton) {
        clickedButton.classList.add('active');
    }
}

// Inicializar la primera sección al cargar la página
document.addEventListener('DOMContentLoaded', function() {
    showSection('agregar_producto');
});
</script>
</body>
</html>
