defmodule SymphonyElixir.OrchestratorServerRefDstTest do
  use ExUnit.Case, async: true
  alias SymphonyElixir.Orchestrator

  test "snapshot/2 and request_refresh/1 accept pid GenServer.server() refs without ArgumentError" do
    dead_pid = spawn(fn -> :ok end)
    ref = Process.monitor(dead_pid)
    assert_receive {:DOWN, ^ref, :process, ^dead_pid, :normal}
    assert :unavailable == Orchestrator.snapshot(dead_pid, 100)
    assert :unavailable == Orchestrator.request_refresh(dead_pid)
    assert :unavailable == Orchestrator.request_refresh(:nonexistent_orchestrator_dst)
  end
end
