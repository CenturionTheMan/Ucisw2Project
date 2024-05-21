library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity PS2_FILTER is
    Port ( 	DATA_IN : in  STD_LOGIC_VECTOR (7 downto 0);
			DATA_READY : in  STD_LOGIC;
			CLK : in  STD_LOGIC;
           	DATA_OUT : out  STD_LOGIC_VECTOR (7 downto 0);
           	F0 : out  STD_LOGIC;
			DATA_READY_OUT : out STD_LOGIC
			);
end PS2_FILTER;

architecture Behavioral of PS2_FILTER is

	constant F0_CODE : STD_LOGIC_VECTOR (7 downto 0) := X"F0";

	signal prevData: STD_LOGIC_VECTOR (7 downto 0) := "11111111";
	signal currentData : STD_LOGIC_VECTOR (7 downto 0) := "11111111";
	
	signal f0Signal : STD_LOGIC := '0';
	signal dataReadyOutSignal : STD_LOGIC := '0';
begin

	BYTES_ASSIGMENT : process(CLK, DATA_READY) begin
		if rising_edge(CLK) then
			if DATA_READY = '1' then
				prevData <= currentData;
				currentData <= DATA_IN;
			end if;
		end if;
	end process;

	F0_PROCESS : process(CLK, DATA_READY) begin
        if rising_edge(CLK) then
			dataReadyOutSignal <= DATA_READY;
			if prevData = F0_CODE then
				f0Signal <= '1';
			else
				f0Signal <= '0';
			end if;
        end if;
    end process;

DATA_OUT <= DATA_IN;
F0 <= f0Signal;
DATA_READY_OUT <= '0' when currentData = F0_CODE else dataReadyOutSignal;

end Behavioral;