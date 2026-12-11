#include "inventra/controllers/HealthController.hpp"

namespace inventra::controllers
{
    void HealthController::health(
        const drogon::HttpRequestPtr&,
        std::function<void(
            const drogon::HttpResponsePtr&
        )>&& callback
    ) const
    {
        Json::Value response;

        response["status"] = "healthy";
        response["service"] = "inventra-backend";
        response["version"] = "0.1.0";

        callback(
            drogon::HttpResponse::newHttpJsonResponse(response)
        );
    }
}
