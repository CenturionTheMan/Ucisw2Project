library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use ieee.std_logic_signed.all;

entity PS2_Rx_Module is
    Port ( CLK : in  STD_LOGIC;
			  RESET : in STD_LOGIC;
           PS2_CLK : in  STD_LOGIC;
           PS2_DATA : in  STD_LOGIC;
           DATA_OUT : out  STD_LOGIC_VECTOR (7 downto 0);
           DATA_READY : out  STD_LOGIC);
end PS2_Rx_Module;

architecture Behavioral of PS2_Rx_Module is

	-- States declaration
	type state is (idle, busy, dataCheck, dataReady);
	
	-- variables for holding current state and next state to switch to
	signal currentState, nextState : state;
	
	-- variable for holding incoming bits from port. 8- data bits, 3- config bits
	signal dataReg: STD_LOGIC_VECTOR (10 downto 0) := "11111111111";
	
	-- variable for counting incoming bits (count how many bits was already received)
	signal bitCounter: STD_LOGIC_VECTOR (3 downto 0) := "0000";
	
	-- variable for idendifying ps2 clock (it is being used to identify faling edge of the clock)
	signal ps2ClockChangeReg: STD_LOGIC_VECTOR (1 downto 0) := "11";
	
	-- variable used to simplify 'if' statments. it is being set to '1' when it is faling edge of ps2 clock
	signal isPs2ClockFalingEdge: STD_LOGIC := '0';
	
	-- variable used to indentify parity of recevied bits
	signal parityCheck: STD_LOGIC := '0';
	
begin

	-- In this preocess falling edge of ps2 clock is being detected
	-- WARNING: if something do not work try swaping lines 44, 45
	PS2_CLOCK_SYNCH : process(CLK) begin
		if rising_edge(CLK) then -- whenever there is rising edge og MAIN clock
			ps2ClockChangeReg(0) <= ps2ClockChangeReg(1); -- assign previus value (from index 1) to index 0
			ps2ClockChangeReg(1) <= PS2_CLK; -- assign current value of ps2 clock into index 1 of ps2ClockChangeReg (current value of ps2 clock)
		end if;
	end process;
	
	-- assgin falling edge flag
	isPs2ClockFalingEdge <= ps2ClockChangeReg(0) and (not ps2ClockChangeReg(1)); -- from '1' to '0' == falling edge

	
	-- Count recived bits (used for state identyfication)
	COUNTER_PROCESS : process(CLK) begin
		if rising_edge(CLK) then
			if RESET = '1' or currentState = dataReady then
				bitCounter <= X"0";
			elsif (isPs2ClockFalingEdge = '1') then --check if PS2_CLOCK == faling edge
				bitCounter <= bitCounter + 1;
			end if;
		end if;
	end process;
	
	
	-- Save bits by shifting register to right each itearion (PS2 send from least to most signifi...)
	BITS_RECEIVER : process(CLK) begin
		if rising_edge(CLK) then
			if RESET = '1' then
				dataReg <= "11111111111";
			elsif (isPs2ClockFalingEdge = '1') then --check if PS2_CLOCK == faling edge
				dataReg(9 downto 0) <= dataReg(10 downto 1);
				dataReg(10) <= PS2_DATA;
			end if;
		end if;	
	end process;
	
	-- check parity
	parityCheck <= not(dataReg(8) xor dataReg(7) xor dataReg(6) xor dataReg(5) 
						xor dataReg(4) xor dataReg(3) xor dataReg(2) xor dataReg(1));

	
	-- assign state
	STATE_SETUP : process(CLK) begin
		if rising_edge(CLK) then
			if reset = '1' then
				currentState <= idle;
			else
				currentState <= nextState; 
			end if;
		end if;
	end process;
		
	
	-- handle states change
	STATE_MACHINE : process(currentState, dataReg, parityCheck, ps2ClockChangeReg, bitCounter) begin
		nextState <= currentState;
		
		case currentState is
			-- recived first (start) bit
			when idle => 
				if dataReg(10) = '0' then
					nextState <= busy;
				end if;
			
			-- receiving data
			when busy =>
				if bitCounter = "1011" then
					nextState <= dataCheck;
				end if;
		
			-- set to dataReady if correct, idle otherwise
			when dataCheck =>
				if parityCheck = dataReg(9) and dataReg(0) = '0' and dataReg(10) = '1' then
					nextState <= dataReady;
				else 
					nextState <= idle;
				end if;
			
			when others => 
				nextState <= idle;
			
		end case;
	end process;
	
	DATA_READY <= '1' when currentState = dataReady else '0';
	DATA_OUT <= dataReg(8 downto 1);
	
end Behavioral;