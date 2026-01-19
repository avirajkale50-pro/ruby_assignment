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

