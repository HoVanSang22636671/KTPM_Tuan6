const { Client } = require('pg');

const client = new Client({
  user: process.env.POSTGRES_USER || 'myuser',
  host: process.env.POSTGRES_HOST || 'db',
  database: process.env.POSTGRES_DB || 'mydb',
  password: process.env.POSTGRES_PASSWORD || 'mypassword',
  port: 5432,
});

async function connectDb() {
  try {
    await client.connect();
    console.log("==========================================");
    console.log("Kết nối tới PostgreSQL thành công!");
    const res = await client.query('SELECT * FROM users');
    console.log("Dữ liệu hiện tại trong DB (users):", res.rows);
    console.log("==========================================");
  } catch (err) {
    console.error("Lỗi kết nối CSDL:", err.stack);
  } finally {
    await client.end();
  }
}

// Chạy hàm kết nối DB. Thêm chút độ trễ 3s để chờ Postgres khởi động xong.
setTimeout(connectDb, 3000);
