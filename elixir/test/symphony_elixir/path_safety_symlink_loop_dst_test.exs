defmodule SymphonyElixir.PathSafetySymlinkLoopDstTest do
  use ExUnit.Case, async: true
  alias SymphonyElixir.PathSafety

  test "canonicalize/1 returns :eloop error instead of hanging on cyclic symlinks" do
    dir = Path.join(System.tmp_dir!(), "symphony_symlink_loop_#{System.unique_integer([:positive])}")
    File.mkdir_p!(dir)
    on_exit(fn -> File.rm_rf!(dir) end)
    a = Path.join(dir, "a")
    b = Path.join(dir, "b")
    :ok = File.ln_s(b, a)
    :ok = File.ln_s(a, b)
    task = Task.async(fn -> PathSafety.canonicalize(a) end)
    assert {:ok, {:error, {:path_canonicalize_failed, _path, :eloop}}} =
             Task.yield(task, 500) || Task.shutdown(task, :brutal_kill)
  end
end
