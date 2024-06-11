library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Modul dziala tak, ze otrzymuje bajt z poprzedniego modulu (PS2_Rx_Module)
-- i sprawdza, czy poprzedni bajt byl F0 (puszczenie guzika).
-- Jezeli tak, to ustawia sygnal F0 na 1, w przeciwnym wypadku na 0.
-- Modul przekazuje dalej bajt do wyswietlenia (ignorujac bajt F0)

entity PS2_FILTER is
    Port ( 	DATA_IN : in  STD_LOGIC_VECTOR (7 downto 0);	-- bajt z klawiatury (z poprzedniego modulu)
			DATA_READY : in  STD_LOGIC;						-- sygnal gotowosci danych (z poprzeznego modulu)
			CLK : in  STD_LOGIC;							-- zegar
           	DATA_OUT : out  STD_LOGIC_VECTOR (7 downto 0);	-- bajt do wyswietlenia (po filtracji)
           	F0 : out  STD_LOGIC;							-- sygnal informujacy o tym, czy poprzedni bajt byl F0
			DATA_READY_OUT : out STD_LOGIC					-- sygnal gotowosci danych
			);
end PS2_FILTER;

architecture Behavioral of PS2_FILTER is
	-- kod bajtu F0
	constant F0_CODE : STD_LOGIC_VECTOR (7 downto 0) := X"F0";

	-- zmienne przechowujace poprzedni i obecny bajt
	signal prevData: STD_LOGIC_VECTOR (7 downto 0) := "11111111";
	signal currentData : STD_LOGIC_VECTOR (7 downto 0) := "11111111";
	
	-- sygnaly wyjsciowe
	signal f0Signal : STD_LOGIC := '0';
	signal dataReadyOutSignal : STD_LOGIC := '0';
begin

	-- proces przypisujacy obecny bajt do poprzedniego i nowy bajt do obecnego
	BYTES_ASSIGMENT : process(CLK, DATA_READY) begin
		if rising_edge(CLK) then
			-- jezeli jest nowy bajt
			if DATA_READY = '1' then
				-- przypisz obecny bajt do poprzedniego
				prevData <= currentData;
				-- przypisz nowy bajt do obecnego
				currentData <= DATA_IN;
			end if;
		end if;
	end process;

	-- proces sprawdzajacy, czy poprzedni bajt byl F0
	F0_PROCESS : process(CLK, DATA_READY) begin
        if rising_edge(CLK) then
			-- zmienna sygnalizujaca gotowosc danych
			dataReadyOutSignal <= DATA_READY;

			-- jezeli poprzedni bajt byl F0
			if prevData = F0_CODE then
				-- ustaw sygnal F0 na 1
				f0Signal <= '1';
			else
				-- w innym przypadku, ustaw sygnal F0 na 0
				f0Signal <= '0';
			end if;
        end if;
    end process;

-- przekazanie dalej bajtu do wyswietlenia
DATA_OUT <= DATA_IN;

-- przekazanie dalej sygnalow
F0 <= f0Signal;
DATA_READY_OUT <= '0' when currentData = F0_CODE else dataReadyOutSignal;

end Behavioral;