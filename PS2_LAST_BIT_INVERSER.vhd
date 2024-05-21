library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity PS2_LAST_BIT_INVERSER is
    Port (  DATA_RDY : in  STD_LOGIC;
            RESET : in STD_LOGIC;
            DATA_IN : in  STD_LOGIC_VECTOR (7 downto 0);
            DATA_OUT : out  STD_LOGIC_VECTOR (7 downto 0)
            );
end PS2_LAST_BIT_INVERSER;

architecture Behavioral of PS2_LAST_BIT_INVERSER is
    type state is (anyKey, f0Key);
    signal currentState, nextState : state;
	constant F0_CODE : STD_LOGIC_VECTOR (7 downto 0) := X"F0";
begin

	-- assign state
	STATE_SETUP : process(DATA_RDY, RESET, nextState) begin
		if DATA_RDY = '1' then
			if RESET = '1' then
				currentState <= anyKey;
			else
				currentState <= nextState; 
			end if;
		end if;
	end process;

    -- handle states change
	STATE_MACHINE : process(currentState, DATA_IN) begin
		nextState <= currentState;
		
		case currentState is
			when anyKey => 
				if DATA_IN = F0_CODE then
					nextState <= f0Key;
				end if;
			when others => 
                nextState <= anyKey;
		end case;
	end process;

    DATA_OUT <= DATA_IN when currentState = anyKey else DATA_IN(7 downto 1) & not DATA_IN(0);

end Behavioral;