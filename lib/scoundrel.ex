defmodule Scoundrel do
  defstruct deck: nil, room: {nil, nil, nil, nil}, health: 20

  def new() do
    %Scoundrel{deck: create_deck()}
    |> shuffle_deck()
  end

  def alive?(%Scoundrel{health: health}), do: health > 0

  def enter_room(%Scoundrel{deck: [card_1, card_2, card_3, card_4 | deck]} = t) do
    room = {card_1, card_2, card_3, card_4}

    %Scoundrel{t | deck: deck, room: room}
  end

  # def fight(%Scoundrel{room: room}, slot)
  #     when not is_nil(room) and slot in 1..4 do
  # end

  def fight(%Scoundrel{room: {slot_1, slot_2, slot_3, slot_4}} = t, 1) do
    case slot_1 do
      {monster, value} when monster in [:spades, :clubs] ->
        %Scoundrel{t | health: t.health - value, room: {nil, slot_2, slot_3, slot_4}}
    end
  end

  def shuffle_deck(%Scoundrel{deck: deck} = t) do
    %Scoundrel{t | deck: Enum.shuffle(deck)}
  end

  defp create_deck() do
    for suit <- [:hearts, :diamonds, :clubs, :spades],
        rank <- 1..13,
        not (suit in [:hearts, :diamonds] and rank > 10) do
      {suit, rank}
    end
  end
end
