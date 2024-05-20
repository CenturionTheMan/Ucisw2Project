library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use ieee.std_logic_signed.all;

entity PS2_F0_DISPLAY is
    Port ( CLK : in  STD_LOGIC;
           RESET : in  STD_LOGIC;
           DATA_RDY : in  STD_LOGIC;
			  F0_IN : in STD_LOGIC;
			  BUSY_IN : in STD_LOGIC;
           DATA_IN : in  STD_LOGIC_VECTOR (7 downto 0);
           DATA_OUT : out  STD_LOGIC_VECTOR (7 downto 0);
           DATA_RDY_OUT : out  STD_LOGIC);
end PS2_F0_DISPLAY;

architecture Behavioral of PS2_F0_DISPLAY is

	type state is (idle, readyFirst, waitBetween, readySecond);
	signal currentState, nextState : state;	
	
	constant WAS_F0 : STD_LOGIC_VECTOR (7 downto 0) := X"01"; -- 1 dla F0
	constant NOT_F0 : STD_LOGIC_VECTOR (7 downto 0) := X"02"; -- 2 dla nie F0
	
	signal wasF0 : STD_LOGIC := '0';
	signal currentData : STD_LOGIC_VECTOR (7 downto 0) := X"11";
	signal keyDataHolder : STD_LOGIC_VECTOR (7 downto 0);

begin
	-- assign state
	STATE_SETUP : process(CLK) begin
		if rising_edge(CLK) then
			currentState <= nextState; 
		end if;
	end process;

    -- handle states change
	STATE_MACHINE : process(currentState, DATA_RDY, F0_IN ) begin
		nextState <= currentState;
		
		case currentState is
			-- if was idle wait for first byte
			when idle => 		
				if DATA_RDY = '1' then
					keyDataHolder <= DATA_IN;
					nextState <= readyFirst;
				end if;

				if F0_IN = '1' then
					wasF0 <= '1';
				end if;
				
				
			-- first byte was pushed, wait for cycle
			when readyFirst =>
				if wasF0 = '1' then
					currentData <= WAS_F0;
					else
					currentData <= NOT_F0;
				end if;
				nextState <= waitBetween;
				
			when waitBetween =>
				if BUSY_IN = '0' then
					wasF0 <= '0';
					nextState <= readySecond;
				end if;
				
			-- push second byte
			when readySecond =>
				currentData <= keyDataHolder;
				nextState <= idle;
				
			when others => 
				nextState <= idle;
				
		end case;
	end process;
	
	DATA_RDY_OUT <= '1' when currentState = readyFirst or currentState = readySecond else '0';
	DATA_OUT <= currentData;

end Behavioral;

