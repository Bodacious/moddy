
module DomainA
  class Entity
    def self.domain_root_path
      Rails.root.join('app/models')
    end

    def test

    end

    alias foo_test test
  end
end

module DomainB
  class Entity
    def booest
      test
    end
    def test
      DomainA::Entity.new.foo_test
    end
  end
end

DomainB::Entity.new.booest
