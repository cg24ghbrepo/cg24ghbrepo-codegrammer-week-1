#include <iostream>
#include <string>
#include <sstream>
#include <cstring>
#include <ctime>
#include <sys/socket.h>
#include <netinet/in.h>
#include <unistd.h>

const int PORT = 3003;

std::string get_timestamp() {
    time_t now = time(nullptr);
    char buf[64];
    strftime(buf, sizeof(buf), "%Y-%m-%dT%H:%M:%SZ", gmtime(&now));
    return std::string(buf);
}

std::string make_response(int code, const std::string& body) {
    std::string status = (code == 200) ? "OK" : "Not Found";
    std::ostringstream r;
    r << "HTTP/1.1 " << code << " " << status << "\r\n"
      << "Content-Type: application/json\r\n"
      << "Content-Length: " << body.size() << "\r\n"
      << "Connection: close\r\n\r\n"
      << body;
    return r.str();
}

int main() {
    int srv = socket(AF_INET, SOCK_STREAM, 0);
    if (srv < 0) { std::cerr << "socket() failed\n"; return 1; }

    int opt = 1;
    setsockopt(srv, SOL_SOCKET, SO_REUSEADDR, &opt, sizeof(opt));

    sockaddr_in addr{};
    addr.sin_family      = AF_INET;
    addr.sin_port        = htons(PORT);
    addr.sin_addr.s_addr = INADDR_ANY;

    if (bind(srv, (sockaddr*)&addr, sizeof(addr)) < 0) {
        std::cerr << "[C++] Port " << PORT << " already in use\n";
        return 1;
    }
    listen(srv, 10);
    std::cout << "[C++] Running on port " << PORT << " | PID: " << getpid() << std::endl;

    while (true) {
        int cli = accept(srv, nullptr, nullptr);
        if (cli < 0) continue;

        char buf[4096] = {};
        read(cli, buf, sizeof(buf) - 1);

        std::string req(buf);
        std::string method, path;
        std::istringstream ss(req);
        ss >> method >> path;

        std::string resp;
        if (method == "GET" && path == "/") {
            std::ostringstream j;
            j << "{\n"
              << "  \"message\": \"Hello from C++\",\n"
              << "  \"language\": \"C++\",\n"
              << "  \"port\": " << PORT << ",\n"
              << "  \"timestamp\": \"" << get_timestamp() << "\",\n"
              << "  \"pid\": " << getpid() << "\n"
              << "}";
            resp = make_response(200, j.str());
        } else if (method == "GET" && path == "/health") {
            resp = make_response(200, "{\"status\":\"ok\"}");
        } else {
            resp = make_response(404, "{\"error\":\"not found\"}");
        }

        write(cli, resp.c_str(), resp.size());
        close(cli);
    }

    close(srv);
    return 0;
}
