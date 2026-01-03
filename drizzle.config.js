// D:\drizzleorm\drizzle.config.js

require('dotenv').config();

const { defineConfig } = require('drizzle-kit');

const config = defineConfig({
    out: './drizzle',
    schema: 'models/index.js',
    dialect: 'postgresql',
    
    
    dbCredentials: {
        host: 'localhost',
        port: 5433,        // PORT
        user: 'postgres',
        password: 'testpass1', // <--- آپ کا کنفرم شدہ پاسورڈ
        database: 'mystar',
        ssl: false,        // <--- SSL Error سے بچنے کے لیے
    },
});

module.exports = config;