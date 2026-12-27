<?php declare(strict_types=1);
header('Content-Type: application/json; charset=utf-8');
$pdo = require __DIR__ . '/../../config/db.php';

if ($_SERVER['REQUEST_METHOD'] === 'GET') {
    $stmt = $pdo->query('SELECT id, nome, email FROM alunos ORDER BY id DESC');
    echo json_encode($stmt->fetchAll());
    exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        $dados = json_decode(
            file_get_contents('php://input'),
            true,
            512,
            JSON_THROW_ON_ERROR
        );
    } catch (JsonException $e) {
        http_response_code(400);
        echo json_encode(['erro' => 'O corpo do pedido não contém JSON válido.']);
        exit;
    }

    if (!is_array($dados)) {
        http_response_code(400);
        echo json_encode(['erro' => 'O corpo do pedido deve ser um objeto JSON.']);
        exit;
    }

    $nome = trim((string) ($dados['nome'] ?? ''));
    $email = trim((string) ($dados['email'] ?? ''));

    if ($nome === '' || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        http_response_code(422);
        echo json_encode(['erro' => 'Nome e email válidos são obrigatórios.']);
        exit;
    }

    $stmt = $pdo->prepare('INSERT INTO alunos (nome, email) VALUES (:nome, :email)');
    $stmt->execute(['nome' => $nome, 'email' => $email]);

    http_response_code(201);
    echo json_encode(['id' => (int) $pdo->lastInsertId()]);
    exit;
}

http_response_code(405);
echo json_encode(['erro' => 'Método não permitido.']);
