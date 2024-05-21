<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan3e" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="Clk_50MHz" />
        <signal name="PS2_Clk" />
        <signal name="PS2_Data" />
        <signal name="BTN_SOUTH" />
        <signal name="RS232_RxD" />
        <signal name="RS232_TxD" />
        <signal name="XLXN_75" />
        <signal name="XLXN_76(7:0)" />
        <signal name="XLXN_83" />
        <signal name="XLXN_84" />
        <signal name="XLXN_85(7:0)" />
        <signal name="XLXN_86" />
        <signal name="XLXN_87" />
        <signal name="XLXN_88(7:0)" />
        <port polarity="Input" name="Clk_50MHz" />
        <port polarity="Input" name="PS2_Clk" />
        <port polarity="Input" name="PS2_Data" />
        <port polarity="Input" name="BTN_SOUTH" />
        <port polarity="Input" name="RS232_RxD" />
        <port polarity="Output" name="RS232_TxD" />
        <blockdef name="RS232">
            <timestamp>2008-9-23T11:16:18</timestamp>
            <line x2="0" y1="32" y2="32" x1="64" />
            <line x2="320" y1="-288" y2="-288" x1="384" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="256" x="64" y="-320" height="384" />
        </blockdef>
        <blockdef name="PS2_Rx_Module">
            <timestamp>2024-5-21T8:56:28</timestamp>
            <rect width="304" x="64" y="-256" height="256" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="432" y1="-224" y2="-224" x1="368" />
            <rect width="64" x="368" y="-44" height="24" />
            <line x2="432" y1="-32" y2="-32" x1="368" />
        </blockdef>
        <blockdef name="PS2_FILTER">
            <timestamp>2024-5-21T8:26:1</timestamp>
            <line x2="0" y1="32" y2="32" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="496" y1="-160" y2="-160" x1="432" />
            <line x2="496" y1="-96" y2="-96" x1="432" />
            <rect width="64" x="432" y="-44" height="24" />
            <line x2="496" y1="-32" y2="-32" x1="432" />
            <rect width="368" x="64" y="-192" height="256" />
        </blockdef>
        <blockdef name="PS2_F0_DISPLAY">
            <timestamp>2024-5-21T9:11:17</timestamp>
            <line x2="0" y1="32" y2="32" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="464" y1="-288" y2="-288" x1="400" />
            <rect width="64" x="400" y="-44" height="24" />
            <line x2="464" y1="-32" y2="-32" x1="400" />
            <rect width="336" x="64" y="-320" height="384" />
        </blockdef>
        <block symbolname="PS2_Rx_Module" name="XLXI_2">
            <blockpin signalname="Clk_50MHz" name="CLK" />
            <blockpin signalname="BTN_SOUTH" name="RESET" />
            <blockpin signalname="PS2_Clk" name="PS2_CLK" />
            <blockpin signalname="PS2_Data" name="PS2_DATA" />
            <blockpin signalname="XLXN_75" name="DATA_READY" />
            <blockpin signalname="XLXN_76(7:0)" name="DATA_OUT(7:0)" />
        </block>
        <block symbolname="RS232" name="XLXI_1">
            <blockpin signalname="Clk_50MHz" name="Clk_50MHz" />
            <blockpin signalname="BTN_SOUTH" name="Reset" />
            <blockpin signalname="RS232_RxD" name="RS232_RxD" />
            <blockpin signalname="XLXN_87" name="TxStart" />
            <blockpin signalname="XLXN_88(7:0)" name="TxDI(7:0)" />
            <blockpin signalname="XLXN_86" name="TxBusy" />
            <blockpin name="RxRdy" />
            <blockpin signalname="RS232_TxD" name="RS232_TxD" />
            <blockpin name="RxDO(7:0)" />
            <blockpin signalname="Clk_50MHz" name="Clk_Sys" />
        </block>
        <block symbolname="PS2_FILTER" name="XLXI_7">
            <blockpin signalname="XLXN_75" name="DATA_READY" />
            <blockpin signalname="Clk_50MHz" name="CLK" />
            <blockpin signalname="XLXN_76(7:0)" name="DATA_IN(7:0)" />
            <blockpin signalname="XLXN_83" name="F0" />
            <blockpin signalname="XLXN_84" name="DATA_READY_OUT" />
            <blockpin signalname="XLXN_85(7:0)" name="DATA_OUT(7:0)" />
        </block>
        <block symbolname="PS2_F0_DISPLAY" name="XLXI_8">
            <blockpin signalname="Clk_50MHz" name="CLK" />
            <blockpin signalname="XLXN_84" name="DATA_RDY" />
            <blockpin signalname="XLXN_83" name="F0_IN" />
            <blockpin signalname="XLXN_86" name="BUSY_IN" />
            <blockpin signalname="XLXN_85(7:0)" name="DATA_IN(7:0)" />
            <blockpin signalname="XLXN_87" name="DATA_RDY_OUT" />
            <blockpin signalname="XLXN_88(7:0)" name="DATA_OUT(7:0)" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="3520" height="2720">
        <iomarker fontsize="28" x="320" y="1344" name="PS2_Clk" orien="R180" />
        <iomarker fontsize="28" x="336" y="1408" name="PS2_Data" orien="R180" />
        <iomarker fontsize="28" x="384" y="1472" name="BTN_SOUTH" orien="R180" />
        <branch name="PS2_Data">
            <wire x2="464" y1="1408" y2="1408" x1="336" />
            <wire x2="464" y1="832" y2="1408" x1="464" />
            <wire x2="576" y1="832" y2="832" x1="464" />
        </branch>
        <iomarker fontsize="28" x="240" y="1264" name="Clk_50MHz" orien="R180" />
        <branch name="PS2_Clk">
            <wire x2="448" y1="1344" y2="1344" x1="320" />
            <wire x2="448" y1="768" y2="1344" x1="448" />
            <wire x2="576" y1="768" y2="768" x1="448" />
        </branch>
        <instance x="576" y="864" name="XLXI_2" orien="R0">
        </instance>
        <instance x="2736" y="1552" name="XLXI_1" orien="R0">
        </instance>
        <branch name="RS232_RxD">
            <wire x2="3136" y1="1264" y2="1264" x1="3120" />
            <wire x2="3200" y1="1248" y2="1248" x1="3136" />
            <wire x2="3136" y1="1248" y2="1264" x1="3136" />
        </branch>
        <branch name="RS232_TxD">
            <wire x2="3152" y1="1328" y2="1328" x1="3120" />
        </branch>
        <iomarker fontsize="28" x="3152" y="1328" name="RS232_TxD" orien="R0" />
        <iomarker fontsize="28" x="3200" y="1248" name="RS232_RxD" orien="R0" />
        <branch name="Clk_50MHz">
            <wire x2="304" y1="1264" y2="1264" x1="240" />
            <wire x2="1632" y1="1264" y2="1264" x1="304" />
            <wire x2="1632" y1="1264" y2="1376" x1="1632" />
            <wire x2="1632" y1="1376" y2="1520" x1="1632" />
            <wire x2="2736" y1="1520" y2="1520" x1="1632" />
            <wire x2="2176" y1="1376" y2="1376" x1="1632" />
            <wire x2="2176" y1="1376" y2="1584" x1="2176" />
            <wire x2="2736" y1="1584" y2="1584" x1="2176" />
            <wire x2="576" y1="640" y2="640" x1="304" />
            <wire x2="304" y1="640" y2="1040" x1="304" />
            <wire x2="304" y1="1040" y2="1264" x1="304" />
            <wire x2="752" y1="1040" y2="1040" x1="304" />
            <wire x2="1744" y1="1040" y2="1040" x1="752" />
            <wire x2="752" y1="880" y2="1040" x1="752" />
            <wire x2="1200" y1="880" y2="880" x1="752" />
            <wire x2="1744" y1="656" y2="1040" x1="1744" />
            <wire x2="1872" y1="656" y2="656" x1="1744" />
        </branch>
        <branch name="XLXN_76(7:0)">
            <wire x2="1024" y1="832" y2="832" x1="1008" />
            <wire x2="1200" y1="816" y2="816" x1="1024" />
            <wire x2="1024" y1="816" y2="832" x1="1024" />
        </branch>
        <instance x="1200" y="848" name="XLXI_7" orien="R0">
        </instance>
        <branch name="XLXN_75">
            <wire x2="1024" y1="640" y2="640" x1="1008" />
            <wire x2="1024" y1="640" y2="688" x1="1024" />
            <wire x2="1200" y1="688" y2="688" x1="1024" />
        </branch>
        <instance x="1872" y="944" name="XLXI_8" orien="R0">
        </instance>
        <branch name="XLXN_83">
            <wire x2="1776" y1="688" y2="688" x1="1696" />
            <wire x2="1776" y1="688" y2="848" x1="1776" />
            <wire x2="1872" y1="848" y2="848" x1="1776" />
        </branch>
        <branch name="XLXN_84">
            <wire x2="1760" y1="752" y2="752" x1="1696" />
            <wire x2="1760" y1="752" y2="784" x1="1760" />
            <wire x2="1872" y1="784" y2="784" x1="1760" />
        </branch>
        <branch name="XLXN_85(7:0)">
            <wire x2="1760" y1="816" y2="816" x1="1696" />
            <wire x2="1760" y1="816" y2="912" x1="1760" />
            <wire x2="1872" y1="912" y2="912" x1="1760" />
        </branch>
        <branch name="XLXN_86">
            <wire x2="1872" y1="976" y2="976" x1="1808" />
            <wire x2="1808" y1="976" y2="1088" x1="1808" />
            <wire x2="3472" y1="1088" y2="1088" x1="1808" />
            <wire x2="3472" y1="1088" y2="1520" x1="3472" />
            <wire x2="3472" y1="1520" y2="1520" x1="3120" />
        </branch>
        <branch name="XLXN_87">
            <wire x2="2528" y1="656" y2="656" x1="2336" />
            <wire x2="2528" y1="656" y2="1392" x1="2528" />
            <wire x2="2736" y1="1392" y2="1392" x1="2528" />
        </branch>
        <branch name="XLXN_88(7:0)">
            <wire x2="2512" y1="912" y2="912" x1="2336" />
            <wire x2="2512" y1="912" y2="1328" x1="2512" />
            <wire x2="2736" y1="1328" y2="1328" x1="2512" />
        </branch>
        <branch name="BTN_SOUTH">
            <wire x2="528" y1="1472" y2="1472" x1="384" />
            <wire x2="576" y1="704" y2="704" x1="528" />
            <wire x2="528" y1="704" y2="1456" x1="528" />
            <wire x2="528" y1="1456" y2="1472" x1="528" />
            <wire x2="1824" y1="1456" y2="1456" x1="528" />
            <wire x2="2736" y1="1456" y2="1456" x1="1824" />
        </branch>
    </sheet>
</drawing>