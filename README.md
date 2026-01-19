
# Ruby Training Intern Assignment


## Assignment 1: Print User Details

### Task

Store name, age, and city in variables and print them in a readable sentence.

### Solution

```ruby
name = "Aviraj"
age = 21
city = "Pune"

puts "My name is #{name}, I am #{age} years old and I live in #{city}."
```

---

## Assignment 2: Count Word Frequency

### Task

Count how many times each word appears in a sentence.

### Solution

```ruby
sentence = gets
words = sentence.split(" ")

count = Hash.new(0)

words.each do |word|
  count[word] += 1
end

puts count
```

### Example Input

```
ruby is easy and ruby is fun
```

### Output

```
{"ruby"=>2, "is"=>2, "easy"=>1, "and"=>1, "fun"=>1}
```

---

## Assignment 3: Classes and Objects – Bank Account

### Solution

```ruby
class BankAccount
  attr_reader :account_holder, :balance

  def initialize(account_holder, balance = 0)
    @account_holder = account_holder
    @balance = balance
  end

  def deposit(amount)
    if amount <= 0
      puts "Deposit amount must be greater than 0"
      return
    end

    @balance += amount
    puts "Deposited #{amount}. New balance is #{balance}"
  end

  def withdraw(amount)
    if amount <= 0
      puts "Withdraw amount must be greater than 0"
      return
    end

    if amount > @balance
      puts "Insufficient balance"
      return
    end

    @balance -= amount
    puts "Withdrawn #{amount}. New balance is #{balance}"
  end

  def show_balance
    puts "Account Holder: #{@account_holder}"
    puts "Balance: #{@balance}"
  end
end

account = BankAccount.new("Aviraj", 1000)
account.show_balance
account.deposit(500)
account.withdraw(200)
account.show_balance
```

---

## Assignment 4: Ruby Style Fix

### Messy Code

```ruby
class bankaccount
def initialize(Name,BAL)
@Name=Name
@BAL=BAL
end
def showBalance
puts @Name+" balance is "+@BAL.to_s
end
end
```

### Correct Ruby Style Version

```ruby
class BankAccount
  attr_reader :name, :balance

  def initialize(name, balance)
    @name = name
    @balance = balance
  end

  def show_balance
    puts "#{@name} balance is #{@balance}"
  end
end
```

---

## Assignment 5: Conceptual Questions

### 1. Why do we use inheritance?

Inheritance allows child classes to reuse properties and methods from a parent class.
It reduces code duplication, improves maintainability, and represents real-world relationships between classes.

---

### 2. Why can’t we create objects from modules?

Modules cannot be instantiated because they do not have a `new` method.
They are used only for sharing behavior using `include` or `extend`, not for creating objects.

---

### 3. Difference between `include` and `extend`

| include                                 | extend                               |
| --------------------------------------- | ------------------------------------ |
| Adds module methods as instance methods | Adds module methods as class methods |
| Works on objects                        | Works on class                       |

---

### 4. When should we use a module instead of a class?

* When object creation is not required
* When sharing behavior across unrelated classes
* To avoid multiple inheritance problems
* For utility or helper functionality

---

## Assignment 6: Employee Management System

### Complete Ruby Program

```ruby
module LoggerModule
    def log(message)
        puts "[LOG] #{message}"
    end
end

class Employee 
    include LoggerModule

    attr :name, :employee_id, :base_salary

    def initialize (name,employee_id,base_salary)
        @name = name
        @employee_id = employee_id
        @base_salary = base_salary

        log("Employee created: #{@name}")
    end

    def display_details
        puts "Name: #{@name}"
        puts "Employee ID: #{@employee_id}"
    end

    def calculate_salary
        @base_salary
    end

    def log_employee(message)
        log(message)
    end
end


class Developer < Employee
    attr_reader :bonus

    def initialize(name,employee_id,base_salary,bonus)
        super(name,employee_id,base_salary)
        @bonus = bonus
    end

    def calculate_salary
        super + @bonus
    end

    def display_details
        super
        puts "Role: Developer"
    end
end


class Manager < Employee
  attr_reader :incentive

  def initialize(name, employee_id, base_salary, incentive)
    super(name, employee_id, base_salary)
    @incentive = incentive
  end

  def calculate_salary
    super + @incentive
  end

  def display_details
    super
    puts "Role: Manager"
  end
end

employees = []

dev = Developer.new("Rahul", 101, 50000, 5000)
mgr = Manager.new("Anita", 102, 70000, 5000)

employees << dev
employees << mgr

puts "\n----- Employee Details -----"

employees.each do |emp|
  emp.display_details
  puts "Salary: #{emp.calculate_salary}"
  puts
end
```

---

