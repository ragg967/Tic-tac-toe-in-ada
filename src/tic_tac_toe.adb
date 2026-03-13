with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Tic_Tac_Toe is
   type RandRange is new Integer range 1 .. 9;
   package Rand is new Ada.Numerics.Discrete_Random (RandRange);
   use Rand;
   Gen             : Generator;
   GameRunning     : Boolean := True;
   Board           : String := "123456789";
   PlayerSelection : Character := 'X';
   PlayerWin       : Boolean := False;
   PlayerMove      : Boolean := True;
   AiSelection     : Character := 'O';
   AiWin           : Boolean := False;
   AiMove          : Boolean := False;
   Input           : String (1 .. 10);
   Last            : Natural;
   procedure Print_Board (Board : String) is
   begin
      Put_Line
        (" "
         & Board (Board'First)
         & " | "
         & Board (Board'First + 1)
         & " | "
         & Board (Board'First + 2));
      Put_Line ("---+---+---");
      Put_Line
        (" "
         & Board (Board'First + 3)
         & " | "
         & Board (Board'First + 4)
         & " | "
         & Board (Board'First + 5));
      Put_Line ("---+---+---");
      Put_Line
        (" "
         & Board (Board'First + 6)
         & " | "
         & Board (Board'First + 7)
         & " | "
         & Board (Board'First + 8));
   end Print_Board;
begin
   Reset (Gen);

   Put ("What symbol do you want to be? (default X): ");
   Get_Line (Input, Last);
   if Last >= 1 and then Input (1) /= ' ' then
      PlayerSelection := Input (1);
   end if;

   Put ("What symbol do you want your enemy to be? (default O): ");
   Get_Line (Input, Last);
   if Last >= 1 and then Input (1) /= ' ' then
      AiSelection := Input (1);
   end if;

   while GameRunning loop
      Print_Board (Board);

      Put ("Where do you want to play? (1-9): ");
      Get_Line (Input, Last);
      declare
         Pos : Integer := Integer'Value (Input (1 .. Last));
      begin
         while PlayerMove loop
            if Board (Pos) /= AiSelection then
               PlayerMove := False;
               AiMove := True;
               Board (Pos) := PlayerSelection;
            else
               Put_Line ("Ai already played there!");
               Put ("Where do you want to play? (1-9): ");
               Get_Line (Input, Last);
               Pos := Integer'Value (Input (1 .. Last));
            end if;
         end loop;
      end;
      declare
         Pos : Integer := Integer'Val (Random (Gen));
      begin
         while AiMove loop
            if Board (Pos) /= PlayerSelection then
               PlayerMove := True;
               AiMove := False;
               Board (Pos) := AiSelection;
            else
               Pos := Integer'Val (Random (Gen));
            end if;
         end loop;
      end;

      --  Check Player win
      if Board (1) = PlayerSelection
        and then Board (2) = PlayerSelection
        and then Board (3) = PlayerSelection
      then
         PlayerWin := True;
      end if;
      if Board (1) = PlayerSelection
        and then Board (4) = PlayerSelection
        and then Board (7) = PlayerSelection
      then
         PlayerWin := True;
      end if;
      if Board (1) = PlayerSelection
        and then Board (5) = PlayerSelection
        and then Board (9) = PlayerSelection
      then
         PlayerWin := True;
      end if;
      if Board (2) = PlayerSelection
        and then Board (5) = PlayerSelection
        and then Board (8) = PlayerSelection
      then
         PlayerWin := True;
      end if;
      if Board (3) = PlayerSelection
        and then Board (5) = PlayerSelection
        and then Board (7) = PlayerSelection
      then
         PlayerWin := True;
      end if;
      if Board (3) = PlayerSelection
        and then Board (6) = PlayerSelection
        and then Board (9) = PlayerSelection
      then
         PlayerWin := True;
      end if;

      --  Check Ai win
      if Board (1) = AiSelection
        and then Board (2) = AiSelection
        and then Board (3) = AiSelection
      then
         AiWin := True;
      end if;
      if Board (1) = AiSelection
        and then Board (4) = AiSelection
        and then Board (7) = AiSelection
      then
         AiWin := True;
      end if;
      if Board (1) = AiSelection
        and then Board (5) = AiSelection
        and then Board (9) = AiSelection
      then
         AiWin := True;
      end if;
      if Board (2) = AiSelection
        and then Board (5) = AiSelection
        and then Board (8) = AiSelection
      then
         AiWin := True;
      end if;
      if Board (3) = AiSelection
        and then Board (5) = AiSelection
        and then Board (7) = AiSelection
      then
         AiWin := True;
      end if;
      if Board (3) = AiSelection
        and then Board (6) = AiSelection
        and then Board (9) = AiSelection
      then
         AiWin := True;
      end if;

      --  Check win/lose
      if PlayerWin then
         Print_Board (Board);
         Put_Line ("You've won this time human.");
         GameRunning := False;
      end if;
      if AiWin then
         Print_Board (Board);
         Put_Line ("You've lost to the computer.");
         GameRunning := False;
      end if;
   end loop;
end Tic_Tac_Toe;
