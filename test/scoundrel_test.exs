defmodule ScoundrelTest do
  use ExUnit.Case

  test "new/0" do
    assert %Scoundrel{} = Scoundrel.new()
  end

  test "should have a deck of cards" do
    assert %Scoundrel{deck: deck} = Scoundrel.new()

    assert Enum.count(deck) > 0
  end

  test "should have a shuffled deck of cards" do
    %{deck: deck_1} = Scoundrel.new()
    %{deck: deck_b} = Scoundrel.new()

    assert deck_1 != deck_b
  end

  test "the biggest heart value should be 10" do
    %Scoundrel{deck: deck} = Scoundrel.new()

    assert [_ | _] =
             for({:hearts, value} <- deck, do: assert(value <= 10))
  end

  test "deck should have all suits" do
    %Scoundrel{deck: deck} = Scoundrel.new()

    assert Enum.any?(deck, fn {suit, _} -> suit == :hearts end)
    assert Enum.any?(deck, fn {suit, _} -> suit == :diamonds end)
    assert Enum.any?(deck, fn {suit, _} -> suit == :spades end)
    assert Enum.any?(deck, fn {suit, _} -> suit == :clubs end)
    refute Enum.any?(deck, fn {suit, _} -> suit == :mickey_mouse end)
  end

  describe "enter_room" do
    test "" do
      game = Scoundrel.new()

      assert %Scoundrel{room: _room} = Scoundrel.enter_room(game)
    end
  end

  describe "fight/2" do
    test "" do
      game = Scoundrel.new()
      game = %{game | room: {{:spades, 4}, {:hearts, 2}, {:diamonds, 5}, nil}}

      assert %{health: 16, room: {nil, {:hearts, 2}, {:diamonds, 5}, nil}} =
               Scoundrel.fight(game, 1)

      assert Scoundrel.alive?(game)
    end

    test "and dying" do
      game = Scoundrel.new()
      game = %{game | room: {{:spades, 7}, {:hearts, 2}, {:diamonds, 5}, nil}, health: 5}

      assert game =
               %{health: -2} =
               %{room: {nil, {:hearts, 2}, {:diamonds, 5}, nil}} =
               Scoundrel.fight(game, 1)

      refute Scoundrel.alive?(game)
    end
  end
end
