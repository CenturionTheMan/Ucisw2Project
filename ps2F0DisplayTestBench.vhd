library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity PS2_F0_DISPLAY_tb is
end PS2_F0_DISPLAY_tb;

architecture Behavioral of PS2_F0_DISPLAY_tb is
    signal CLK : STD_LOGIC := '0';
    signal DATA_RDY : STD_LOGIC := '0';
    signal F0_IN : STD_LOGIC := '0';
    signal BUSY_IN : STD_LOGIC := '0';
    signal DATA_IN : STD_LOGIC_VECTOR (7 downto 0) := (others => '0');
    signal DATA_OUT : STD_LOGIC_VECTOR (7 downto 0);
    signal DATA_RDY_OUT : STD_LOGIC;

    component PS2_F0_DISPLAY is
        Port ( CLK : in  STD_LOGIC;
               DATA_RDY : in  STD_LOGIC;
               F0_IN : in STD_LOGIC;
               BUSY_IN : in STD_LOGIC;
               DATA_IN : in  STD_LOGIC_VECTOR (7 downto 0);
               DATA_OUT : out  STD_LOGIC_VECTOR (7 downto 0);
               DATA_RDY_OUT : out  STD_LOGIC);
    end component;

begin
    uut: PS2_F0_DISPLAY port map (
        CLK => CLK,
        DATA_RDY => DATA_RDY,
        F0_IN => F0_IN,
        BUSY_IN => BUSY_IN,
        DATA_IN => DATA_IN,
        DATA_OUT => DATA_OUT,
        DATA_RDY_OUT => DATA_RDY_OUT
    );

    clk_process :process
    begin
        CLK <= '0';
        wait for 10 ns;
        CLK <= '1';
        wait for 10 ns;
    end process;

    stim_proc: process
    begin
        wait for 100 ns;  

        DATA_RDY <= '1';
        F0_IN <= '0';
        BUSY_IN <= '0';
        DATA_IN <= "10101010";
        wait for 20 ns;

        DATA_RDY <= '0';
        F0_IN <= '0';
        BUSY_IN <= '1';
        DATA_IN <= "10101010";
        wait for 20 ns;

        DATA_RDY <= '0';
        F0_IN <= '1';
        BUSY_IN <= '0';
        DATA_IN <= "11110000";
        wait for 20 ns;

        DATA_RDY <= '0';
        F0_IN <= '1';
        BUSY_IN <= '0';
        DATA_IN <= "11110000";
        wait for 20 ns;

        DATA_RDY <= '1';
        F0_IN <= '1';
        BUSY_IN <= '1';
        DATA_IN <= "10101010";
        wait for 20 ns;

        DATA_RDY <= '0';
        F0_IN <= '0';
        BUSY_IN <= '0';
        DATA_IN <= "10101010";
        wait for 20 ns;

        wait;
    end process;
end Behavioral;