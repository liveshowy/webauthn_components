defmodule WebauthnComponents.CoseKeyTest do
  use ExUnit.Case, async: true
  alias Ecto.Changeset
  alias WebauthnComponents.CoseKey

  @encoded CBOR.encode(%{1 => 2, 3 => -7})

  describe "cast/1" do
    test "accepts a CBOR binary through a changeset" do
      changeset =
        Changeset.cast({%{}, %{public_key: CoseKey}}, %{public_key: @encoded}, [:public_key])

      assert changeset.valid?
      assert Changeset.get_change(changeset, :public_key) == @encoded
    end

    test "rejects bytes trailing the CBOR value" do
      assert CoseKey.cast(@encoded <> <<0>>) == :error
    end

    test "rejects a truncated CBOR value" do
      assert CoseKey.cast(binary_part(@encoded, 0, byte_size(@encoded) - 1)) == :error
    end
  end

  describe "dump/1" do
    test "rejects bytes trailing the CBOR value" do
      assert CoseKey.dump(@encoded <> <<0>>) == :error
    end
  end
end
