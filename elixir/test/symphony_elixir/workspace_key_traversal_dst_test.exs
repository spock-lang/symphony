defmodule SymphonyElixir.WorkspaceKeyTraversalDstTest do
  use ExUnit.Case, async: true
  alias SymphonyElixir.Workspace

  test "workspace_key/1 never returns dot, dot-dot, or empty directory names" do
    for bad_id <- ["", ".", ".."] do
      key = Workspace.workspace_key(bad_id)
      refute key in ["", ".", ".."], "expected safe workspace key for #{inspect(bad_id)}, got #{inspect(key)}"
      refute String.contains?(key, "/")
    end
    assert Workspace.workspace_key(".") != Workspace.workspace_key("..")
  end
end
