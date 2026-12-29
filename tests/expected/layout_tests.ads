package Layout_Tests is

   type Short_Kind is (A, B, C);

   type Capability_Type is
     (Null_Cap,
      Page_Object_Cap,
      Meta_Cap,
      Process_Cap,
      Endpoint_Cap,
      Receive_Cap,
      Interrupt_Cap,
      Kernel_Cap);

   Greeting      : constant String := "Say ""hello""";

   Mask          : constant := 2#1111_0000_1111_0000#;

   Offset        : constant Integer := -42;

   Counter       : Natural;

   --  Raw text is written as it is,
   --  on as many lines as it has.

   Short_Message : constant String := "Short." & "Message";

   Long_Message  : constant String :=
     "Rose.Interfaces.Files.Transactional_Writable_File."
       & "Transactional_Rewritable_Cap";

   type Empty is null record;

   procedure Reset;

   function Count return Natural;

   procedure Configure
     (Device_Name : String;
      Block_Size  : Positive := 512;
      Device      : in out Device_Type);

   function Home_Directory
      return
        Rose.Interfaces.Writable_Directory.Client.Writable_Directory_Client;

   Home          : Rose.Interfaces.Writable_Directory.Client
     .Writable_Directory_Client;

   function New_Version
      return
        Rose.Interfaces.Transactional_Writable_File
          .Transactional_Writable_File_Object'Class;

end Layout_Tests;
