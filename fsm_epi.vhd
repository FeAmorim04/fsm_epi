library ieee;
use ieee.numeric_bit.all;

entity fsm_epi is
    port (
        sensor: in bit_vector (1 to 7); 
        led_verde, led_vermelho: out bit;
        clock, reset_n: in bit
    );
end fsm_epi;

architecture twproc7 of fsm_epi is
    type estados_fsm is (estado_0, estado_1, estado_2, estado_3, estado_4, estado_5, estado_6, estado_7);
    signal EA, PE: estados_fsm;

    signal debug_estado : integer range 0 to 7;  -- <--- AQUI (Sinal espião)
begin
    debug_estado <= estados_fsm'pos(EA);         -- <--- AQUI (Converte nome para número)
    -- Processo Sequencial (Clock)
    process(clock, reset_n)
    begin
        if reset_n = '0' then
            EA <= estado_0;
        elsif rising_edge(clock) then
            EA <= PE;
        end if;
    end process;

    -- Processo Combinacional (Lógica de estado)
    process(EA, sensor)
    begin
        -- 1. Valores padrão
        PE <= EA;           -- Se nada acontecer, fica no mesmo estado
        led_verde <= '0';   -- Padrão desligado
        led_vermelho <= '0'; -- Padrão desligado

        case EA is
            when estado_0 => -- Esperando a roupa
                if (sensor(1) = '1') then -- Sucesso
                    PE <= estado_1;
                    led_verde <= '1';
                elsif (sensor /= "0000000") then -- Erro
                    PE <= estado_0;
                    led_vermelho <= '1';
                else
                    PE <= estado_0;
                end if;

            when estado_1 =>
                if (sensor(2) = '1') then -- Sucesso
                    PE <= estado_2;
                    led_verde <= '1';
                elsif (sensor /= "0000000") then -- Erro
                    PE <= estado_0;
                    led_vermelho <= '1';
                else
                    PE <= estado_1;
                end if;
        
            when estado_2 => 
                if (sensor(3) = '1') then -- Sucesso
                    PE <= estado_3;
                    led_verde <= '1';
                elsif (sensor /= "0000000") then -- Erro
                    PE <= estado_0;
                    led_vermelho <= '1';
                else
                    PE <= estado_2;
                end if;

            when estado_3 => 
                if (sensor(4) = '1') then -- Sucesso
                    PE <= estado_4;
                    led_verde <= '1';
                elsif (sensor /= "0000000") then -- Erro
                    PE <= estado_0;
                    led_vermelho <= '1';
                else
                    PE <= estado_3;
                end if;    
            
            when estado_4 => 
                if (sensor(5) = '1') then -- Sucesso
                    PE <= estado_5;
                    led_verde <= '1';
                elsif (sensor /= "0000000") then -- Erro
                    PE <= estado_0;
                    led_vermelho <= '1';
                else
                    PE <= estado_4;
                end if;
            
            when estado_5 => 
                if (sensor(6) = '1') then -- Sucesso
                    PE <= estado_6;
                    led_verde <= '1';
                elsif (sensor /= "0000000") then -- Erro
                    PE <= estado_0;
                    led_vermelho <= '1';
                else
                    PE <= estado_5;
                end if;

            when estado_6 => 
                if (sensor(7) = '1') then -- Sucesso
                    PE <= estado_7;
                    led_verde <= '1';
                elsif (sensor /= "0000000") then -- Erro
                    PE <= estado_0;
                    led_vermelho <= '1';
                else
                    PE <= estado_6;
                end if;

            when estado_7 =>
                led_verde <= '1'; -- Mantém verde aceso
                
                if (sensor /= "0000000") then
                      PE <= estado_0; -- Se tentar algo novo, reseta
                else
                      PE <= estado_7; -- Mantém aqui
                end if;

            when others =>
                PE <= estado_0;
                
        end case;
    end process;
end twproc7;