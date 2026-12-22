----------------------------------------------------------------------------------
-- Engineer: Aybüke
-- Create Date: 22.12.2026
-- Module Name: RAM16K - Behavioral
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity RAM16K is
    Port (
        inRam   : in  STD_LOGIC_VECTOR (15 downto 0);
        load    : in  STD_LOGIC;
        address : in  STD_LOGIC_VECTOR (13 downto 0);
        clk     : in  STD_LOGIC;
        outRam  : out STD_LOGIC_VECTOR (15 downto 0)
    );
end RAM16K;

architecture Behavioral of RAM16K is

    component Dmux4way_gate
        Port (
            in_signal    : in  STD_LOGIC;
            sel        : in  STD_LOGIC_VECTOR (1 downto 0);
            a, b, c, d : out STD_LOGIC
        );
    end component;

    component mux4way16
        Port (
            a, b, c, d    : in  STD_LOGIC_VECTOR (15 downto 0);
            sel           : in  STD_LOGIC_VECTOR (1 downto 0);
            out_mux4way16 : out STD_LOGIC_VECTOR (15 downto 0)
        );
    end component;

    component RAM4K
        Port (
            inRam   : in  STD_LOGIC_VECTOR (15 downto 0);
            load    : in  STD_LOGIC;
            address : in  STD_LOGIC_VECTOR (11 downto 0);
            clk     : in  STD_LOGIC;
            outRam  : out STD_LOGIC_VECTOR (15 downto 0)
        );
    end component;

    signal load0, load1, load2, load3 : STD_LOGIC;
    signal out0, out1, out2, out3     : STD_LOGIC_VECTOR (15 downto 0);

begin


    U_DMUX: Dmux4way_gate port map (
        in_signal => load,
        sel     => address(13 downto 12),
        a => load0, b => load1, c => load2, d => load3
    );


    B0: RAM4K port map (
        inRam   => inRam,
        load    => load0,
        address => address(11 downto 0),
        clk     => clk,
        outRam  => out0
    );

    B1: RAM4K port map (
        inRam   => inRam,
        load    => load1,
        address => address(11 downto 0),
        clk     => clk,
        outRam  => out1
    );

    B2: RAM4K port map (
        inRam   => inRam,
        load    => load2,
        address => address(11 downto 0),
        clk     => clk,
        outRam  => out2
    );

    B3: RAM4K port map (
        inRam   => inRam,
        load    => load3,
        address => address(11 downto 0),
        clk     => clk,
        outRam  => out3
    );

    U_MUX: mux4way16 port map (
        a => out0, b => out1, c => out2, d => out3,
        sel           => address(13 downto 12),
        out_mux4way16 => outRam
    );

end Behavioral;
