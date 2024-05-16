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
			DATA_READY_OUT <= DATA_READY;
			if prevData = F0_CODE then
				F0 <= '1';
			else
				F0 <= '0';
			end if;
        end if;
    end process;

DATA_OUT <= DATA_IN;

end Behavioral;

