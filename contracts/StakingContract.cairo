
%lang starknet
%builtins pedersen, range_check

@contract_interface
namespace IStakingContract:
    func deposit(amount: felt):
    end
    func withdraw(amount: felt):
    end
    func balance_of(user: felt) -> (balance: felt):
    end
end

@storage_var
func balances(address: felt) -> (balance: felt):
end

@constructor
func constructor{syscall_ptr: felt*, pedersen_ptr: HashBuiltin*, range_check_ptr}():
    return ()
end

@external
func deposit{syscall_ptr: felt*, pedersen_ptr: HashBuiltin*, range_check_ptr}(amount: felt):
    # effects
    let (current) = balances.read(caller_address)
    balances.write(caller_address, current + amount)
    return ()
end

@external
func withdraw{syscall_ptr: felt*, pedersen_ptr: HashBuiltin*, range_check_ptr}(amount: felt):
    let (current) = balances.read(caller_address)
    assert current >= amount, 'Insufficient balance'
    balances.write(caller_address, current - amount)
    return ()
end

@view
func balance_of{syscall_ptr: felt*, pedersen_ptr: HashBuiltin*, range_check_ptr}(user: felt) -> (balance: felt):
    let (bal) = balances.read(user)
    return (bal)
end
