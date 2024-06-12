library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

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

    -- stany automatu
    type state is (waitingForByte, checkByte, isKey, isF0, clean);
	signal currentState, nextState : state;	

	-- zmienne przechowujace poprzedni i obecny bajt
	signal prevData: STD_LOGIC_VECTOR (7 downto 0) := "11111111";
	signal currentData : STD_LOGIC_VECTOR (7 downto 0) := "11111111";
	
	-- sygnaly wyjsciowe
	signal f0Signal : STD_LOGIC := '0';
	signal dataReadyOutSignal : STD_LOGIC := '0';
begin
    -- standardowy proces zmiany stanow
	STATE_SETUP : process(CLK) begin
		if rising_edge(CLK) then
			currentState <= nextState; 
		end if;
	end process;

	-- maszyna stanów
	STATE_MACHINE : process(currentState, DATA_READY) begin
        nextState <= currentState;
		
		case currentState is

			-- stan poczatkowy 
            when waitingForByte =>
				-- jezeli jest nowy bajt
                if DATA_READY = '1' then
					-- przypisz obecny bajt do poprzedniego
					prevData <= currentData;
					-- przypisz nowy bajt do obecnego
					currentData <= DATA_IN;
					
					-- przejdz dalej
					nextState <= checkByte;
                end if;
				 
			-- sprawdzanie czy bajt jest F0
			when checkByte =>
				-- jezeli bajt jest F0
				if currentData = F0_CODE then
					-- idz do stanu isF0
					nextState <= isF0;
				else
					-- inaczej, idz do stanu isKey
					nextState <= isKey;
				end if;

			-- bajt jest klawiszem
            when isKey =>
				-- sygnalizuj gotowosc danych
                dataReadyOutSignal <= '1';
				-- idz dalej
				nextState <= clean;

			-- bajt jest F0
            when isF0 =>
				-- ustaw flage F0
                f0Signal <= '1';
				-- wroc na poczatek
                nextState <= waitingForByte;

			-- wyczysc flagii
            when clean =>
				-- wyczysc flage gotowosci danych
                dataReadyOutSignal <= '0';
				-- wyczysc flage F0
                f0Signal <= '0';
				-- wroc na poczatek
                nextState <= waitingForByte;

			-- w innych przypadkach
            when others => 
				-- wroc na poczatek
				nextState <= waitingForByte;
		end case;
    end process;

-- przekazanie dalej bajtu do wyswietlenia
DATA_OUT <= DATA_IN;

-- przekazanie sygnalow do wyjsc
F0 <= f0Signal;
DATA_READY_OUT <= dataReadyOutSignal;

end Behavioral;