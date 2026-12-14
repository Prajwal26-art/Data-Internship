
import statistics

def calculate_average(marks):
    if not marks:
        return 0
    return sum(marks) / len(marks)

def calculate_max(marks):
    if not marks:
        return 0
    highest = marks[0]
    for mark in marks:
        if mark > highest:
            highest = mark
        return highest

def calculate_min(marks):
    if not marks:
        return 0
    lowest = marks[0]
    for mark in marks:
        if mark < lowest:
            lowest = mark
        return lowest

def calculate_percentage(obtained_marks, total_marks):
    if total_marks <= 0:
        return 0
    return (obtained_marks / total_marks) * 100

def calculate_grade(percentage):
    if percentage >= 80:
        return "A"
    elif percentage >= 60:
        return "B"
    elif percentage >= 40:
        return "C"
    else:
        return "Fail"   

def main():
    print("--- Student Perfomance Analyzer ---")

    try:
        subjects = ["Python", "SQL", "Power BI", "Statistics", "Excel"]
        marks = []

        for sub in subjects:
            score = float(input(f"Enter marks for {sub} (out of 100): "))
            if score < 0 or score > 100:
                raise ValueError("Marks must be between 0 and 100.")
            marks.append(score)

        total_obtained = sum(marks)
        max_total = len(subjects) * 100
        avg = calculate_average(marks)
        highest = calculate_max(marks)
        lowest = calculate_min(marks)
        percentage = calculate_percentage(total_obtained, max_total)
        grade = calculate_grade(percentage)
        median_val = statistics.median(marks)

        distinction_marks = list(filter(lambda x: x >= 75, marks))

        report_card = {subjects[i]: marks[i] for i in range(len(subjects))}
        print("\n--- Final Report Card ---")
        for subject, score in report_card.items():
            print(f"{subject}: {score}")

        print("-" * 25)
        print(f"Total Marks: {total_obtained} / {max_total}")
        print(f"Average Marks: {avg:.2f}")
        print(f"Median Marks: {median_val:.2f}")
        print(f"Highest Mark: {highest}")
        print(f"Lowest Mark: {lowest}")
        print(f"Overall Percentage: {percentage:.2f}%")
        print(f"Final Grade: {grade}")
        print(f"Number of Distinctions (>=75): {len(distinction_marks)}")

    except ValueError as ve:
        print(f"\nInput Error: {ve}. Please enter valid numbers only.")
    except Exception as e:
        print(f"\nAn unexpected error occurred: {e}")

if __name__ == "__main__":
    main()


