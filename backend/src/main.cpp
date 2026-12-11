#include <drogon/drogon.h>
#include <iostream>

int main()
{
    std::cout << "Starting Inventra Backend..." << std::endl;

    drogon::app()
        .addListener("127.0.0.1", 8080)
        .setThreadNum(4)
        .run();

    return 0;
}
