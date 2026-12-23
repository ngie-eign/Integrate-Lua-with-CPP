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
#include <gmock/gmock-matchers.h>
#include <gtest/gtest.h>

using ::testing::MatchesRegex;

namespace asio = boost::asio;
namespace proc = boost::process;

TEST(Basic, TestLuaVerPrint) {
  std::filesystem::path exe_path = std::filesystem::canonical(
      std::filesystem::absolute("./project-with-lua-src"));

  asio::io_context ctx;
  asio::readable_pipe read_pipe{ctx};
  std::string output;
  boost::system::error_code err_code;

  proc::popen proc(ctx, exe_path.c_str(), {});
  asio::read(proc, asio::dynamic_buffer(output), err_code);

  EXPECT_EQ(proc.wait(), 0);
  EXPECT_EQ(proc.exit_code(), 0);

  EXPECT_TRUE(!err_code || err_code == asio::error::eof);
  EXPECT_THAT(output.c_str(), MatchesRegex("Lua version number is [[:digit:]]+\n"));
}
