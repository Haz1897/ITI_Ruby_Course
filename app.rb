require 'time'
module Logger
  def log_info(message)
    file=File.new("app.log", "a")
    file.puts("#{Time.now.iso8601} -- info -- #{message}")
    file.close()
  end
  def log_warning(message)
    file=File.new("app.log", "a")
    file.puts("#{Time.now.iso8601} -- warning -- #{message}")
    file.close()
  end
  def log_error(message)
    file=File.new("app.log", "a")
    file.puts("#{Time.now.iso8601} -- error -- #{message}")
    file.close()
  end
end
class User
  attr_accessor :name
  attr_accessor :balance
  def initialize(name,balance=0)
    if(!name.empty?)
      @name=name
    else
      raise ArgumentError, "Name cannot be empty."
    end
    if(balance>0)
      @balance=balance
    else
      raise ArgumentError, "Balance cannot be below 0."
    end
  end
end
class Transaction
  attr_reader :user
  attr_reader :amount
  def initialize(user,amount)
    @user = user
    @amount = amount
  end
end
class Bank
  def initialize
    raise "You cannot create an instance of #{self.class}."
  end
  def process_transactions(transactions,callback)
    raise "You cannot call function #{__method__} without overriding."
  end
end
class CBABank < Bank
  include Logger
  def initialize
    @users=[]
  end
  def add_user(user)
    @users.push(user)
  end
  def process_transactions(transactions,callback)
    message="Processing Transactions:"
    transactions.each do |transaction|
      message+=" User #{transaction.user.name} transaction with value #{transaction.amount},"
    end
    message.slice!(message.length-1) # Remove last ,
    log_info message
    
    # Processing transactions
    transactions.each do |transaction|
      message="User #{transaction.user.name} with value #{transaction.amount}"
      if(!@users.include?(transaction.user))
        message+=" failed with reason: #{transaction.user.name} is not a customer in the bank."
        log_error message
        callback.call message,1
      else
        remaining = transaction.user.balance + transaction.amount
        transaction.user.balance=remaining
        if(remaining < 0)
          message+=" failed with reason: Not enough balance."
          log_error message
          callback.call message,1
        else
          message+=" succeeded"
          log_info message
          callback.call message,0
          if(remaining == 0)
            message="#{transaction.user.name} has balance of 0."
            log_warning message
          end
        end
      end
    end
  end
end

users = [
  User.new("Ali", 200),
  User.new("Peter", 500),
  User.new("Manda", 100)
]
bank = CBABank.new
users.each do |user|
  bank.add_user user
end

out_side_bank_users = [
  User.new("Menna", 400),
]

transactions = [
  Transaction.new(users[0], -20),
  Transaction.new(users[0], -30),
  Transaction.new(users[0], -50),
  Transaction.new(users[0], -100),
  Transaction.new(users[0], -100),
  Transaction.new(out_side_bank_users[0], -100)
]
terminal_output = Proc.new do|message,status|
  if(status==1) # success
    puts "Transaction Failed."
    puts "Reason: #{message}"
    puts "Rolling back..."
  else
    puts "Transaction \"#{message}\" Successful."
    puts "Executing..."
  end
  puts "-------------------"
end
bank.process_transactions transactions, terminal_output