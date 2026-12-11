#pragma once

#include <string>

namespace inventra::engine
{
    class Engine
    {
    public:
        Engine() = default;

        [[nodiscard]] std::string getVersion() const;

        [[nodiscard]] bool isReady() const noexcept;
    };
}
