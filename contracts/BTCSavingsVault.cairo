
%lang starknet
%builtins pedersen, range_check

from starkware.cairo.common.uint256 import Uint256

@contract_interface
namespace IVault:
    func deposit(amount: Uint256):
    end
    func withdraw(token_id: felt):
    end
end

@storage_var
func positions(token_id: felt) -> (owner: felt, amount: Uint256, unlock: felt):
end

@constructor
func constructor{syscall_ptr: felt*, pedersen_ptr: HashBuiltin*, range_check_ptr}():
    return ()
end

@external
func deposit{syscall_ptr: felt*, pedersen_ptr: HashBuiltin*, range_check_ptr}(amount: Uint256):
    alloc_locals
    let token_id = random_felt()
    let unlock_time = block_timestamp + 30 * 86400  # 30 days
    positions.write(token_id, (caller_address, amount, unlock_time))
    # emit NFT mint (omitted)
    return ()
end

@external
func withdraw{syscall_ptr: felt*, pedersen_ptr: HashBuiltin*, range_check_ptr}(token_id: felt):
    alloc_locals
    let (owner, amount, unlock) = positions.read(token_id)
    assert owner == caller_address, 'Not owner'
    assert block_timestamp >= unlock, 'Position still locked'
    # transfer BTC via L2 bridge (omitted)
    positions.write(token_id, (0, Uint256(0,0), 0))
    return ()
end
