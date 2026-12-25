defmodule WebauthnComponents.PackageJsonTest do
  use ExUnit.Case, async: true

  setup do
    %{package: "package.json" |> File.read!() |> Jason.decode!()}
  end

  # Bundlers resolve `import ... from "webauthn_components"` through `main`.
  test "main and files point at files that exist", %{package: package} do
    for path <- [package["main"] | package["files"]] do
      assert File.regular?(path), "package.json lists #{path}, which does not exist"
    end
  end

  test "version matches the Mix project", %{package: package} do
    assert package["version"] == Mix.Project.config()[:version]
  end
end
