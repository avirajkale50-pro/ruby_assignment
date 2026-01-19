class BankAccount
    attr_reader :account_holder, :balance

    def initialize(account_holder,balance = 0)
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
        puts "Account Holder : #{@account_holder}"
        puts "Balance : #{@balance}"
    end
end

account = BankAccount.new("Aviraj", 1000)
account.show_balance
account.deposit(500)
account.withdraw(200)
account.show_balance