module Count
  extend ActiveSupport::Concern

  class_methods do
    def count
      self.count
    end
  end
end
