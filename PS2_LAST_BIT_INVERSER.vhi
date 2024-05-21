
-- VHDL Instantiation Created from source file PS2_LAST_BIT_INVERSER.vhd -- 11:30:27 05/16/2024
--
-- Notes: 
-- 1) This instantiation template has been automatically generated using types
-- std_logic and std_logic_vector for the ports of the instantiated module
-- 2) To use this template to instantiate this entity, cut-and-paste and then edit

	COMPONENT PS2_LAST_BIT_INVERSER
	PORT(
		DATA_RDY : IN std_logic;
		RESET : IN std_logic;
		DATA_IN : IN std_logic_vector(7 downto 0);          
		DATA_OUT : OUT std_logic_vector(7 downto 0)
		);
	END COMPONENT;

	Inst_PS2_LAST_BIT_INVERSER: PS2_LAST_BIT_INVERSER PORT MAP(
		DATA_RDY => ,
		RESET => ,
		DATA_IN => ,
		DATA_OUT => 
	);


