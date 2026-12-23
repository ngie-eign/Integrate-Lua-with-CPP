// A test for `executable`.
//
// The process "snarfing" code came from [boost::process][1].
//
// [1]: https://github.com/boostorg/process/tree/develop/example/
//
// SPDX-License-Identifier: BSL-1.0

#include <filesystem>

#include <boost/asio.hpp>
#include <boost/process.hpp>
#include <boost/system/error_code.hpp>
#include <gtest/gtest.h>

namespace asio = boost::asio;
namespace proc = boost::process;

TEST(Basic, TestHelloWorld)
{
    std::filesystem::path exe_path = std::filesystem::canonical(std::filesystem::absolute("./executable"));

    asio::io_context ctx;
    asio::readable_pipe read_pipe{ctx};
    std::string output;
    boost::system::error_code err_code;

    proc::popen proc(ctx, exe_path.c_str(), {});
    asio::read(proc, asio::dynamic_buffer(output), err_code);

    EXPECT_EQ(proc.wait(), 0);
    EXPECT_EQ(proc.exit_code(), 0);

    EXPECT_TRUE(!err_code || err_code == asio::error::eof);
    EXPECT_STREQ("Hello C++!\n", output.c_str());
}
