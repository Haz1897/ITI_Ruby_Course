require 'time'
module Logger
  def log_info(message)
    file=File.new("app.log", "a")
    file.puts("#{Time.now.iso8601} -- info -- #{message}")
  end
  def log_warning(message)
    file=File.new("app.log", "a")
    file.puts("#{Time.now.iso8601} -- warning -- #{message}")
  end
  def log_error(message)
    file=File.new("app.log", "a")
    file.puts("#{Time.now.iso8601} -- error -- #{message}")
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