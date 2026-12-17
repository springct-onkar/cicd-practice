const http = require("http");

const PORT = process.env.PORT || 3000;
const VERSION = process.env.APP_VERSION || "Blue";

const server = http.createServer((req, res) => {
    res.writeHead(200, { "Content-Type": "text/html" });

    res.end(`
        <h1>Blue-Green Deployment Practice</h1>
        <h2>Version: ${VERSION}</h2>
        <p>Application running on port ${PORT}</p>
    `);
});

server.listen(PORT, () => {
    console.log(`${VERSION} application running on port ${PORT}`);
});
