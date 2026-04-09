def convert_minutes(minutes):
    hours = minutes // 60
    remaining_minutes = minutes % 60

    if hours > 0 and remaining_minutes > 0:
        return f"{hours} hrs {remaining_minutes} minutes"
    elif hours > 0:
        return f"{hours} hrs"
    else:
        return f"{remaining_minutes} minutes"


# main program
user_input = input("Enter number of minutes: ")

if user_input.isdigit():
    minutes = int(user_input)
    print("Output:", convert_minutes(minutes))
else:
    print("Invalid input. Please enter a valid number.")