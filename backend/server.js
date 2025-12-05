/**
 * Backend Node.js/Express para CRUD de Clientes e Produtos
 * API RESTful com endpoints GET, POST, PUT, DELETE
 */

const express = require('express');
const mysql = require('mysql2/promise');
const cors = require('cors');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3000;

// Middlewares
app.use(cors());
app.use(express.json());

// Configuração do banco de dados MySQL
const dbConfig = {
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  port: process.env.DB_PORT,
};

// Pool de conexões
let pool;

async function initDatabase() {
  try {
    pool = mysql.createPool(dbConfig);
    console.log('Conexão com banco de dados estabelecida!');
  } catch (error) {
    console.error('Erro ao conectar ao banco de dados:', error);
    process.exit(1);
  }
}

// ==================== ROTAS DE CLIENTES ====================

// GET /clientes - Buscar todos os clientes
app.get('/clientes', async (req, res) => {
  try {
    const [rows] = await pool.execute('SELECT * FROM clientes ORDER BY id DESC');
    res.json(rows);
  } catch (error) {
    console.error('Erro ao buscar clientes:', error);
    res.status(500).json({ error: 'Erro ao buscar clientes' });
  }
});

// GET /clientes/:id - Buscar cliente por ID
app.get('/clientes/:id', async (req, res) => {
  try {
    const [rows] = await pool.execute('SELECT * FROM clientes WHERE id = ?', [req.params.id]);
    if (rows.length === 0) {
      return res.status(404).json({ error: 'Cliente não encontrado' });
    }
    res.json(rows[0]);
  } catch (error) {
    console.error('Erro ao buscar cliente:', error);
    res.status(500).json({ error: 'Erro ao buscar cliente' });
  }
});

// POST /clientes - Criar novo cliente
app.post('/clientes', async (req, res) => {
  try {
    const { nome, sobrenome, email, idade, avatarUrl } = req.body;
    
    const [result] = await pool.execute(
      'INSERT INTO clientes (nome, sobrenome, email, idade, avatarUrl) VALUES (?, ?, ?, ?, ?)',
      [nome, sobrenome, email, idade, avatarUrl || null]
    );
    
    res.status(201).json({ 
      id: result.insertId, 
      nome, 
      sobrenome, 
      email, 
      idade, 
      avatarUrl,
      message: 'Cliente criado com sucesso' 
    });
  } catch (error) {
    console.error('Erro ao criar cliente:', error);
    res.status(500).json({ error: 'Erro ao criar cliente' });
  }
});

// PUT /clientes - Atualizar cliente existente
app.put('/clientes', async (req, res) => {
  try {
    const { id, nome, sobrenome, email, idade, avatarUrl } = req.body;
    
    if (!id) {
      return res.status(400).json({ error: 'ID é obrigatório para atualização' });
    }
    
    await pool.execute(
      'UPDATE clientes SET nome = ?, sobrenome = ?, email = ?, idade = ?, avatarUrl = ? WHERE id = ?',
      [nome, sobrenome, email, idade, avatarUrl || null, id]
    );
    
    res.json({ id, nome, sobrenome, email, idade, avatarUrl, message: 'Cliente atualizado com sucesso' });
  } catch (error) {
    console.error('Erro ao atualizar cliente:', error);
    res.status(500).json({ error: 'Erro ao atualizar cliente' });
  }
});

// DELETE /clientes/:id - Remover cliente
app.delete('/clientes/:id', async (req, res) => {
  try {
    const [result] = await pool.execute('DELETE FROM clientes WHERE id = ?', [req.params.id]);
    
    if (result.affectedRows === 0) {
      return res.status(404).json({ error: 'Cliente não encontrado' });
    }
    
    res.json({ message: 'Cliente removido com sucesso' });
  } catch (error) {
    console.error('Erro ao remover cliente:', error);
    res.status(500).json({ error: 'Erro ao remover cliente' });
  }
});

// ==================== ROTAS DE PRODUTOS ====================

// GET /produtos - Buscar todos os produtos
app.get('/produtos', async (req, res) => {
  try {
    const [rows] = await pool.execute('SELECT * FROM produtos ORDER BY id DESC');
    res.json(rows);
  } catch (error) {
    console.error('Erro ao buscar produtos:', error);
    res.status(500).json({ error: 'Erro ao buscar produtos' });
  }
});

// GET /produtos/:id - Buscar produto por ID
app.get('/produtos/:id', async (req, res) => {
  try {
    const [rows] = await pool.execute('SELECT * FROM produtos WHERE id = ?', [req.params.id]);
    if (rows.length === 0) {
      return res.status(404).json({ error: 'Produto não encontrado' });
    }
    res.json(rows[0]);
  } catch (error) {
    console.error('Erro ao buscar produto:', error);
    res.status(500).json({ error: 'Erro ao buscar produto' });
  }
});

// POST /produtos - Criar novo produto
app.post('/produtos', async (req, res) => {
  try {
    const { nome, descricao, preco, data_atualizado } = req.body;
    
    const [result] = await pool.execute(
      'INSERT INTO produtos (nome, descricao, preco, data_atualizado) VALUES (?, ?, ?, ?)',
      [nome, descricao || '', preco, data_atualizado || new Date()]
    );
    
    res.status(201).json({ 
      id: result.insertId, 
      nome, 
      descricao, 
      preco, 
      data_atualizado,
      message: 'Produto criado com sucesso' 
    });
  } catch (error) {
    console.error('Erro ao criar produto:', error);
    res.status(500).json({ error: 'Erro ao criar produto' });
  }
});

// PUT /produtos - Atualizar produto existente
app.put('/produtos', async (req, res) => {
  try {
    const { id, nome, descricao, preco, data_atualizado } = req.body;
    
    if (!id) {
      return res.status(400).json({ error: 'ID é obrigatório para atualização' });
    }
    
    await pool.execute(
      'UPDATE produtos SET nome = ?, descricao = ?, preco = ?, data_atualizado = ? WHERE id = ?',
      [nome, descricao || '', preco, data_atualizado || new Date(), id]
    );
    
    res.json({ id, nome, descricao, preco, data_atualizado, message: 'Produto atualizado com sucesso' });
  } catch (error) {
    console.error('Erro ao atualizar produto:', error);
    res.status(500).json({ error: 'Erro ao atualizar produto' });
  }
});

// DELETE /produtos/:id - Remover produto
app.delete('/produtos/:id', async (req, res) => {
  try {
    const [result] = await pool.execute('DELETE FROM produtos WHERE id = ?', [req.params.id]);
    
    if (result.affectedRows === 0) {
      return res.status(404).json({ error: 'Produto não encontrado' });
    }
    
    res.json({ message: 'Produto removido com sucesso' });
  } catch (error) {
    console.error('Erro ao remover produto:', error);
    res.status(500).json({ error: 'Erro ao remover produto' });
  }
});

// Rota raiz
app.get('/', (req, res) => {
  res.json({ 
    message: 'API CRUD - Clientes e Produtos',
    endpoints: {
      clientes: {
        GET: '/clientes',
        POST: '/clientes',
        PUT: '/clientes',
        DELETE: '/clientes/:id'
      },
      produtos: {
        GET: '/produtos',
        POST: '/produtos',
        PUT: '/produtos',
        DELETE: '/produtos/:id'
      }
    }
  });
});

// Iniciar servidor
initDatabase().then(() => {
  app.listen(PORT, () => {
    console.log(`Servidor rodando em http://localhost:${PORT}`);
  });
});
