----------------------------------------------------------------------------------
-- Engineer: Aybüke
-- Create Date: 06.12.2026 22:05:46 
-- Module Name: RAM64 - Behavioral
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity RAM64 is
 Port ( 
        inRam  : in  STD_LOGIC_VECTOR (15 downto 0);
        load    : in  STD_LOGIC;
        address : in  STD_LOGIC_VECTOR (5 downto 0);
        clk     : in  STD_LOGIC;
        outRam : out STD_LOGIC_VECTOR (15 downto 0)
    );
end RAM64;

architecture Behavioral of RAM64 is

component dmux8way_gate
        Port (
            in_signal : in  STD_LOGIC;
            sel     : in  STD_LOGIC_VECTOR (2 downto 0);
            a, b, c, d, e, f, g, h : out STD_LOGIC
        );
    end component;

component RAM8
Port(
   inRam:in STD_LOGIC_VECTOR (15 downto 0);
   load:in STD_LOGIC;
   address:in STD_LOGIC_VECTOR (2 downto 0);
   clk:in STD_LOGIC;
   outRam: out STD_LOGIC_VECTOR(15 downto 0)
 );
end component;

component mux8way16_gate
        Port (
            a, b, c, d, e, f, g, h : in  STD_LOGIC_VECTOR (15 downto 0);
            sel           : in  STD_LOGIC_VECTOR (2 downto 0);
            out_mux8way16 : out STD_LOGIC_VECTOR (15 downto 0)
        );
    end component;

signal load0, load1, load2, load3, load4, load5, load6, load7 : STD_LOGIC;

signal out0, out1, out2, out3, out4, out5, out6, out7 : STD_LOGIC_VECTOR (15 downto 0);

begin
U_DMUX: Dmux8way_gate port map (
        in_signal => load,
        sel       => address(5 downto 3),
        a => load0, b => load1, c => load2, d => load3,
        e => load4, f => load5, g => load6, h => load7
    );

B0: RAM8 port map (
        inRam   => inRam,
        load    => load0,
        address => address(2 downto 0),
        clk     => clk,
        outRam  => out0
    );

    B1: RAM8 port map (
        inRam   => inRam,
        load    => load1,
        address => address(2 downto 0),
        clk     => clk,
        outRam  => out1
    );

    B2: RAM8 port map (
        inRam   => inRam,
        load    => load2,
        address => address(2 downto 0),
        clk     => clk,
        outRam  => out2
    );

    B3: RAM8 port map (
        inRam   => inRam,
        load    => load3,
        address => address(2 downto 0),
        clk     => clk,
        outRam  => out3
    );

    B4: RAM8 port map (
        inRam   => inRam,
        load    => load4,
        address => address(2 downto 0),
        clk     => clk,
        outRam  => out4
    );

    B5: RAM8 port map (
        inRam   => inRam,
        load    => load5,
        address => address(2 downto 0),
        clk     => clk,
        outRam  => out5
    );

    B6: RAM8 port map (
        inRam   => inRam,
        load    => load6,
        address => address(2 downto 0),
        clk     => clk,
        outRam  => out6
    );

    B7: RAM8 port map (
        inRam   => inRam,
        load    => load7,
        address => address(2 downto 0),
        clk     => clk,
        outRam  => out7
    );


U_MUX: mux8way16_gate port map (
        a => out0, b => out1, c => out2, d => out3,
        e => out4, f => out5, g => out6, h => out7,
        sel           => address(5 downto 3),
        out_mux8way16 => outRam
    );





end Behavioral;
