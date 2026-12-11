#include "Engine.hpp"

namespace inventra::engine
{
    std::string Engine::getVersion() const
    {
        return "0.1.0";
    }

    bool Engine::isReady() const noexcept
    {
        return true;
    }
}
