extends Node

signal activate_puzzle(id:int,amount:float)
signal activate_meta(id:RoomPersistances.meta_puzzles, amount:float)
signal shake_screen(strength : float, time : float)
signal speaking(Control)
signal item_swap(item_picked : Item,item_dropped : Item)
