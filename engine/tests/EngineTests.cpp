#include <gtest/gtest.h>

#include "Engine.hpp"

TEST(EngineTests, ReturnsCorrectVersion)
{
    inventra::engine::Engine engine;

    EXPECT_EQ(engine.getVersion(), "0.1.0");
}

TEST(EngineTests, EngineIsReady)
{
    inventra::engine::Engine engine;

    EXPECT_TRUE(engine.isReady());
}
