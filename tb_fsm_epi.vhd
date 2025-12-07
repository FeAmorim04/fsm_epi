library ieee;
use ieee.numeric_bit.all;

entity tb_fsm_epi is

end tb_fsm_epi;

architecture sim of tb_fsm_epi is
    component fsm_epi
        port (
            sensor: in bit_vector (1 to 7); 
            led_verde, led_vermelho: out bit;
            clock, reset_n: in bit
        );
    end component;

    signal sensor   : bit_vector (1 to 7) := (others => '0');
    signal led_verde, led_vermelho : bit;
    signal clock    : bit := '0';
    signal reset_n  : bit := '0';
    constant CLK_PERIOD : time := 10 ns;

begin
    UUT: fsm_epi port map (
        sensor => sensor, led_verde => led_verde, led_vermelho => led_vermelho,
        clock => clock, reset_n => reset_n
    );

    p_clk: process
    begin
        clock <= '0'; wait for CLK_PERIOD/2;
        clock <= '1'; wait for CLK_PERIOD/2;
    end process;

    p_stim: process
    begin
        reset_n <= '0'; wait for CLK_PERIOD * 2;
        reset_n <= '1'; wait for CLK_PERIOD;

        sensor <= "1000000"; wait for CLK_PERIOD; sensor <= "0000000"; wait for CLK_PERIOD;
        sensor <= "0100000"; wait for CLK_PERIOD; sensor <= "0000000"; wait for CLK_PERIOD;
        sensor <= "0010000"; wait for CLK_PERIOD; sensor <= "0000000"; wait for CLK_PERIOD;
        sensor <= "0001000"; wait for CLK_PERIOD; sensor <= "0000000"; wait for CLK_PERIOD;
        sensor <= "0000100"; wait for CLK_PERIOD; sensor <= "0000000"; wait for CLK_PERIOD;
        sensor <= "0000010"; wait for CLK_PERIOD; sensor <= "0000000"; wait for CLK_PERIOD;
        sensor <= "0000001"; wait for CLK_PERIOD; sensor <= "0000000"; wait for CLK_PERIOD * 2;

        sensor <= "0010000"; wait for CLK_PERIOD; 
        sensor <= "0000000"; wait for CLK_PERIOD * 2;

        assert false report "FIM DA SIMULACAO" severity failure;
        wait;
    end process;
end sim;