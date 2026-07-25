extends Label

func changeText(money):
	if money > 999999:
		money = snapped(money/1000000,0.01)
		money = str(money)+"m"
	elif money > 999:
		money = snapped(money/1000,0.01)
		money = str(money)+"k"
	text = str(money)
