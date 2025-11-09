def chain(n: int) -> list[int]:
    output = [n]
    while n != 1:
        n = n // 2 if n % 2 == 0 else 3 * n + 1
        output.append(n)
    return output

def main():
    num = int(input("Enter a number: "))
    print(chain(num))

if __name__ == "__main__":
    main()
