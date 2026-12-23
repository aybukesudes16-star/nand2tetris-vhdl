----------------------------------------------------------------------------------
-- Engineer: Aybüke
-- Create Date: 22.12.2026
-- Module Name: PC - Behavioral
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity PC is
    Port (
        in_pc  : in  STD_LOGIC_VECTOR (15 downto 0);
        load   : in  STD_LOGIC;
        inc    : in  STD_LOGIC;
        reset  : in  STD_LOGIC;
        clk    : in  STD_LOGIC;
        out_pc : out STD_LOGIC_VECTOR (15 downto 0)
    );
end PC;

architecture Behavioral of PC is

    component Inc16
        Port (
            a         : in  STD_LOGIC_VECTOR (15 downto 0);
            out_Inc16 : out STD_LOGIC_VECTOR (15 downto 0)
        );
    end component;

    component mux16_gate
        Port (
            a         : in  STD_LOGIC_VECTOR (15 downto 0);
            b         : in  STD_LOGIC_VECTOR (15 downto 0);
            sel       : in  STD_LOGIC;
            out_mux16 : out STD_LOGIC_VECTOR (15 downto 0)
        );
    end component;

    component Register16
        Port (
            in_reg  : in  STD_LOGIC_VECTOR (15 downto 0);
            load    : in  STD_LOGIC;
            clk     : in  STD_LOGIC;
            out_reg : out STD_LOGIC_VECTOR (15 downto 0)
        );
    end component;

    signal reg_out  : STD_LOGIC_VECTOR (15 downto 0);
    signal inc_out  : STD_LOGIC_VECTOR (15 downto 0);
    signal mux1_out : STD_LOGIC_VECTOR (15 downto 0);
    signal mux2_out : STD_LOGIC_VECTOR (15 downto 0);
    signal mux3_out : STD_LOGIC_VECTOR (15 downto 0);

    constant ZERO16 : STD_LOGIC_VECTOR (15 downto 0) := (others => '0');

begin

  U_INC:Inc16 port map(
   a=>reg_out,
   out_Inc16=>inc_out
);

U_MUX_INC: mux16_gate port map (
        a         => reg_out,
        b         => inc_out,
        sel       => inc,
        out_mux16 => mux1_out
    );


U_MUX_LOAD: mux16_gate port map (
        a         => mux1_out,
        b         => in_pc,
        sel       => load,
        out_mux16 => mux2_out
    );
--third is the most prior one
U_MUX_RESET: mux16_gate port map (
        a         => mux2_out,
        b         => ZERO16,
        sel       => reset,
        out_mux16 => mux3_out
    );
U_REG: Register16 port map (
        in_reg  => mux3_out,
        load    => '1',
        clk     => clk,
        out_reg => reg_out
    );
out_pc <= reg_out;

end Behavioral;
