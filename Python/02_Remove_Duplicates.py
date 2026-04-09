def remove_duplicates(input_string):
    result = ""
    
    for char in input_string:
        if char not in result:
            result += char
    
    return result


# test
input_string=input()
print(remove_duplicates(input_string))  # progamin