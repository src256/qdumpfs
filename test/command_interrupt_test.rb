require "test_helper"

class CommandInterruptTest < Minitest::Test
  def test_ctrl_c_reports_interruption_without_a_backtrace
    Qdumpfs::Command.stub(:run, ->(_args) { raise Interrupt }) do
      stdout, stderr = capture_io do
        error = assert_raises(SystemExit, Interrupt) do
          load File.expand_path("../exe/qdumpfs", __dir__)
        end
        assert_instance_of SystemExit, error
        assert_equal 130, error.status
      end
      assert_empty stdout
      assert_equal "qdumpfs: interrupted\n", stderr
    end
  end
end
