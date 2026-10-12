--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2024.1 (win64) Build 5076996 Wed May 22 18:37:14 MDT 2024
--Date        : Fri Oct  9 12:36:43 2026
--Host        : GalaxyBook4 running 64-bit major release  (build 9200)
--Command     : generate_target system.bd
--Design      : system
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity s00_couplers_imp_WZLZH6 is
  port (
    M_ACLK : in STD_LOGIC;
    M_ARESETN : in STD_LOGIC;
    M_AXI_araddr : out STD_LOGIC_VECTOR ( 15 downto 0 );
    M_AXI_arready : in STD_LOGIC;
    M_AXI_arvalid : out STD_LOGIC;
    M_AXI_awaddr : out STD_LOGIC_VECTOR ( 15 downto 0 );
    M_AXI_awready : in STD_LOGIC;
    M_AXI_awvalid : out STD_LOGIC;
    M_AXI_bready : out STD_LOGIC;
    M_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_bvalid : in STD_LOGIC;
    M_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_rready : out STD_LOGIC;
    M_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_rvalid : in STD_LOGIC;
    M_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_wready : in STD_LOGIC;
    M_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_wvalid : out STD_LOGIC;
    S_ACLK : in STD_LOGIC;
    S_ARESETN : in STD_LOGIC;
    S_AXI_araddr : in STD_LOGIC_VECTOR ( 39 downto 0 );
    S_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_arlock : in STD_LOGIC;
    S_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arready : out STD_LOGIC;
    S_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_aruser : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S_AXI_arvalid : in STD_LOGIC;
    S_AXI_awaddr : in STD_LOGIC_VECTOR ( 39 downto 0 );
    S_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_awlock : in STD_LOGIC;
    S_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awready : out STD_LOGIC;
    S_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awuser : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S_AXI_awvalid : in STD_LOGIC;
    S_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S_AXI_bready : in STD_LOGIC;
    S_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_bvalid : out STD_LOGIC;
    S_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S_AXI_rlast : out STD_LOGIC;
    S_AXI_rready : in STD_LOGIC;
    S_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_rvalid : out STD_LOGIC;
    S_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S_AXI_wlast : in STD_LOGIC;
    S_AXI_wready : out STD_LOGIC;
    S_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S_AXI_wvalid : in STD_LOGIC
  );
end s00_couplers_imp_WZLZH6;

architecture STRUCTURE of s00_couplers_imp_WZLZH6 is
  component system_s00_regslice_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 39 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awuser : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 39 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_aruser : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 39 downto 0 );
    m_axi_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awuser : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_wlast : out STD_LOGIC;
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_arid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_araddr : out STD_LOGIC_VECTOR ( 39 downto 0 );
    m_axi_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_aruser : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_rdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rlast : in STD_LOGIC;
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component system_s00_regslice_0;
  component system_auto_cc_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 39 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awuser : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 39 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_aruser : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_aclk : in STD_LOGIC;
    m_axi_aresetn : in STD_LOGIC;
    m_axi_awid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 39 downto 0 );
    m_axi_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awuser : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_wlast : out STD_LOGIC;
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_arid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_araddr : out STD_LOGIC_VECTOR ( 39 downto 0 );
    m_axi_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_aruser : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_rdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rlast : in STD_LOGIC;
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component system_auto_cc_0;
  component system_auto_ds_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 39 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 39 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 39 downto 0 );
    m_axi_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wlast : out STD_LOGIC;
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 39 downto 0 );
    m_axi_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rlast : in STD_LOGIC;
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component system_auto_ds_0;
  component system_auto_pc_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component system_auto_pc_0;
  component system_auto_rs_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wlast : out STD_LOGIC;
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rlast : in STD_LOGIC;
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component system_auto_rs_0;
  signal M_ACLK_1 : STD_LOGIC;
  signal M_ARESETN_1 : STD_LOGIC;
  signal S_ACLK_1 : STD_LOGIC;
  signal S_ARESETN_1 : STD_LOGIC;
  signal auto_cc_to_auto_ds_ARADDR : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal auto_cc_to_auto_ds_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_cc_to_auto_ds_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_cc_to_auto_ds_ARID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal auto_cc_to_auto_ds_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal auto_cc_to_auto_ds_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal auto_cc_to_auto_ds_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_cc_to_auto_ds_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_cc_to_auto_ds_ARREADY : STD_LOGIC;
  signal auto_cc_to_auto_ds_ARREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_cc_to_auto_ds_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_cc_to_auto_ds_ARVALID : STD_LOGIC;
  signal auto_cc_to_auto_ds_AWADDR : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal auto_cc_to_auto_ds_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_cc_to_auto_ds_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_cc_to_auto_ds_AWID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal auto_cc_to_auto_ds_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal auto_cc_to_auto_ds_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal auto_cc_to_auto_ds_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_cc_to_auto_ds_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_cc_to_auto_ds_AWREADY : STD_LOGIC;
  signal auto_cc_to_auto_ds_AWREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_cc_to_auto_ds_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_cc_to_auto_ds_AWVALID : STD_LOGIC;
  signal auto_cc_to_auto_ds_BID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal auto_cc_to_auto_ds_BREADY : STD_LOGIC;
  signal auto_cc_to_auto_ds_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_cc_to_auto_ds_BVALID : STD_LOGIC;
  signal auto_cc_to_auto_ds_RDATA : STD_LOGIC_VECTOR ( 127 downto 0 );
  signal auto_cc_to_auto_ds_RID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal auto_cc_to_auto_ds_RLAST : STD_LOGIC;
  signal auto_cc_to_auto_ds_RREADY : STD_LOGIC;
  signal auto_cc_to_auto_ds_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_cc_to_auto_ds_RVALID : STD_LOGIC;
  signal auto_cc_to_auto_ds_WDATA : STD_LOGIC_VECTOR ( 127 downto 0 );
  signal auto_cc_to_auto_ds_WLAST : STD_LOGIC;
  signal auto_cc_to_auto_ds_WREADY : STD_LOGIC;
  signal auto_cc_to_auto_ds_WSTRB : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal auto_cc_to_auto_ds_WVALID : STD_LOGIC;
  signal auto_ds_to_auto_rs_ARADDR : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal auto_ds_to_auto_rs_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_ds_to_auto_rs_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_ds_to_auto_rs_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal auto_ds_to_auto_rs_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal auto_ds_to_auto_rs_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_ds_to_auto_rs_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_ds_to_auto_rs_ARREADY : STD_LOGIC;
  signal auto_ds_to_auto_rs_ARREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_ds_to_auto_rs_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_ds_to_auto_rs_ARVALID : STD_LOGIC;
  signal auto_ds_to_auto_rs_AWADDR : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal auto_ds_to_auto_rs_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_ds_to_auto_rs_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_ds_to_auto_rs_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal auto_ds_to_auto_rs_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal auto_ds_to_auto_rs_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_ds_to_auto_rs_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_ds_to_auto_rs_AWREADY : STD_LOGIC;
  signal auto_ds_to_auto_rs_AWREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_ds_to_auto_rs_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_ds_to_auto_rs_AWVALID : STD_LOGIC;
  signal auto_ds_to_auto_rs_BREADY : STD_LOGIC;
  signal auto_ds_to_auto_rs_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_ds_to_auto_rs_BVALID : STD_LOGIC;
  signal auto_ds_to_auto_rs_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_ds_to_auto_rs_RLAST : STD_LOGIC;
  signal auto_ds_to_auto_rs_RREADY : STD_LOGIC;
  signal auto_ds_to_auto_rs_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_ds_to_auto_rs_RVALID : STD_LOGIC;
  signal auto_ds_to_auto_rs_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_ds_to_auto_rs_WLAST : STD_LOGIC;
  signal auto_ds_to_auto_rs_WREADY : STD_LOGIC;
  signal auto_ds_to_auto_rs_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_ds_to_auto_rs_WVALID : STD_LOGIC;
  signal auto_pc_to_s00_couplers_ARADDR : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal auto_pc_to_s00_couplers_ARREADY : STD_LOGIC;
  signal auto_pc_to_s00_couplers_ARVALID : STD_LOGIC;
  signal auto_pc_to_s00_couplers_AWADDR : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal auto_pc_to_s00_couplers_AWREADY : STD_LOGIC;
  signal auto_pc_to_s00_couplers_AWVALID : STD_LOGIC;
  signal auto_pc_to_s00_couplers_BREADY : STD_LOGIC;
  signal auto_pc_to_s00_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_s00_couplers_BVALID : STD_LOGIC;
  signal auto_pc_to_s00_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_s00_couplers_RREADY : STD_LOGIC;
  signal auto_pc_to_s00_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_s00_couplers_RVALID : STD_LOGIC;
  signal auto_pc_to_s00_couplers_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_s00_couplers_WREADY : STD_LOGIC;
  signal auto_pc_to_s00_couplers_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_pc_to_s00_couplers_WVALID : STD_LOGIC;
  signal auto_rs_to_auto_pc_ARADDR : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal auto_rs_to_auto_pc_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_rs_to_auto_pc_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_rs_to_auto_pc_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal auto_rs_to_auto_pc_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal auto_rs_to_auto_pc_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_rs_to_auto_pc_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_rs_to_auto_pc_ARREADY : STD_LOGIC;
  signal auto_rs_to_auto_pc_ARREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_rs_to_auto_pc_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_rs_to_auto_pc_ARVALID : STD_LOGIC;
  signal auto_rs_to_auto_pc_AWADDR : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal auto_rs_to_auto_pc_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_rs_to_auto_pc_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_rs_to_auto_pc_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal auto_rs_to_auto_pc_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal auto_rs_to_auto_pc_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_rs_to_auto_pc_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_rs_to_auto_pc_AWREADY : STD_LOGIC;
  signal auto_rs_to_auto_pc_AWREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_rs_to_auto_pc_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_rs_to_auto_pc_AWVALID : STD_LOGIC;
  signal auto_rs_to_auto_pc_BREADY : STD_LOGIC;
  signal auto_rs_to_auto_pc_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_rs_to_auto_pc_BVALID : STD_LOGIC;
  signal auto_rs_to_auto_pc_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_rs_to_auto_pc_RLAST : STD_LOGIC;
  signal auto_rs_to_auto_pc_RREADY : STD_LOGIC;
  signal auto_rs_to_auto_pc_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_rs_to_auto_pc_RVALID : STD_LOGIC;
  signal auto_rs_to_auto_pc_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_rs_to_auto_pc_WLAST : STD_LOGIC;
  signal auto_rs_to_auto_pc_WREADY : STD_LOGIC;
  signal auto_rs_to_auto_pc_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_rs_to_auto_pc_WVALID : STD_LOGIC;
  signal s00_couplers_to_s00_regslice_ARADDR : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal s00_couplers_to_s00_regslice_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_s00_regslice_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_s00_regslice_ARID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_couplers_to_s00_regslice_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal s00_couplers_to_s00_regslice_ARLOCK : STD_LOGIC;
  signal s00_couplers_to_s00_regslice_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_couplers_to_s00_regslice_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_s00_regslice_ARREADY : STD_LOGIC;
  signal s00_couplers_to_s00_regslice_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_couplers_to_s00_regslice_ARUSER : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_couplers_to_s00_regslice_ARVALID : STD_LOGIC;
  signal s00_couplers_to_s00_regslice_AWADDR : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal s00_couplers_to_s00_regslice_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_s00_regslice_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_s00_regslice_AWID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_couplers_to_s00_regslice_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal s00_couplers_to_s00_regslice_AWLOCK : STD_LOGIC;
  signal s00_couplers_to_s00_regslice_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_couplers_to_s00_regslice_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_s00_regslice_AWREADY : STD_LOGIC;
  signal s00_couplers_to_s00_regslice_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_couplers_to_s00_regslice_AWUSER : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_couplers_to_s00_regslice_AWVALID : STD_LOGIC;
  signal s00_couplers_to_s00_regslice_BID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_couplers_to_s00_regslice_BREADY : STD_LOGIC;
  signal s00_couplers_to_s00_regslice_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_s00_regslice_BVALID : STD_LOGIC;
  signal s00_couplers_to_s00_regslice_RDATA : STD_LOGIC_VECTOR ( 127 downto 0 );
  signal s00_couplers_to_s00_regslice_RID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_couplers_to_s00_regslice_RLAST : STD_LOGIC;
  signal s00_couplers_to_s00_regslice_RREADY : STD_LOGIC;
  signal s00_couplers_to_s00_regslice_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_s00_regslice_RVALID : STD_LOGIC;
  signal s00_couplers_to_s00_regslice_WDATA : STD_LOGIC_VECTOR ( 127 downto 0 );
  signal s00_couplers_to_s00_regslice_WLAST : STD_LOGIC;
  signal s00_couplers_to_s00_regslice_WREADY : STD_LOGIC;
  signal s00_couplers_to_s00_regslice_WSTRB : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_couplers_to_s00_regslice_WVALID : STD_LOGIC;
  signal s00_regslice_to_auto_cc_ARADDR : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal s00_regslice_to_auto_cc_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_regslice_to_auto_cc_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_regslice_to_auto_cc_ARID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_regslice_to_auto_cc_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal s00_regslice_to_auto_cc_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal s00_regslice_to_auto_cc_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_regslice_to_auto_cc_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_regslice_to_auto_cc_ARREADY : STD_LOGIC;
  signal s00_regslice_to_auto_cc_ARREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_regslice_to_auto_cc_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_regslice_to_auto_cc_ARUSER : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_regslice_to_auto_cc_ARVALID : STD_LOGIC;
  signal s00_regslice_to_auto_cc_AWADDR : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal s00_regslice_to_auto_cc_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_regslice_to_auto_cc_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_regslice_to_auto_cc_AWID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_regslice_to_auto_cc_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal s00_regslice_to_auto_cc_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal s00_regslice_to_auto_cc_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_regslice_to_auto_cc_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_regslice_to_auto_cc_AWREADY : STD_LOGIC;
  signal s00_regslice_to_auto_cc_AWREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_regslice_to_auto_cc_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_regslice_to_auto_cc_AWUSER : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_regslice_to_auto_cc_AWVALID : STD_LOGIC;
  signal s00_regslice_to_auto_cc_BID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_regslice_to_auto_cc_BREADY : STD_LOGIC;
  signal s00_regslice_to_auto_cc_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_regslice_to_auto_cc_BVALID : STD_LOGIC;
  signal s00_regslice_to_auto_cc_RDATA : STD_LOGIC_VECTOR ( 127 downto 0 );
  signal s00_regslice_to_auto_cc_RID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_regslice_to_auto_cc_RLAST : STD_LOGIC;
  signal s00_regslice_to_auto_cc_RREADY : STD_LOGIC;
  signal s00_regslice_to_auto_cc_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_regslice_to_auto_cc_RVALID : STD_LOGIC;
  signal s00_regslice_to_auto_cc_WDATA : STD_LOGIC_VECTOR ( 127 downto 0 );
  signal s00_regslice_to_auto_cc_WLAST : STD_LOGIC;
  signal s00_regslice_to_auto_cc_WREADY : STD_LOGIC;
  signal s00_regslice_to_auto_cc_WSTRB : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_regslice_to_auto_cc_WVALID : STD_LOGIC;
  signal NLW_auto_cc_m_axi_aruser_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_auto_cc_m_axi_awuser_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_auto_pc_m_axi_arprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_auto_pc_m_axi_awprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
begin
  M_ACLK_1 <= M_ACLK;
  M_ARESETN_1 <= M_ARESETN;
  M_AXI_araddr(15 downto 0) <= auto_pc_to_s00_couplers_ARADDR(15 downto 0);
  M_AXI_arvalid <= auto_pc_to_s00_couplers_ARVALID;
  M_AXI_awaddr(15 downto 0) <= auto_pc_to_s00_couplers_AWADDR(15 downto 0);
  M_AXI_awvalid <= auto_pc_to_s00_couplers_AWVALID;
  M_AXI_bready <= auto_pc_to_s00_couplers_BREADY;
  M_AXI_rready <= auto_pc_to_s00_couplers_RREADY;
  M_AXI_wdata(31 downto 0) <= auto_pc_to_s00_couplers_WDATA(31 downto 0);
  M_AXI_wstrb(3 downto 0) <= auto_pc_to_s00_couplers_WSTRB(3 downto 0);
  M_AXI_wvalid <= auto_pc_to_s00_couplers_WVALID;
  S_ACLK_1 <= S_ACLK;
  S_ARESETN_1 <= S_ARESETN;
  S_AXI_arready <= s00_couplers_to_s00_regslice_ARREADY;
  S_AXI_awready <= s00_couplers_to_s00_regslice_AWREADY;
  S_AXI_bid(15 downto 0) <= s00_couplers_to_s00_regslice_BID(15 downto 0);
  S_AXI_bresp(1 downto 0) <= s00_couplers_to_s00_regslice_BRESP(1 downto 0);
  S_AXI_bvalid <= s00_couplers_to_s00_regslice_BVALID;
  S_AXI_rdata(127 downto 0) <= s00_couplers_to_s00_regslice_RDATA(127 downto 0);
  S_AXI_rid(15 downto 0) <= s00_couplers_to_s00_regslice_RID(15 downto 0);
  S_AXI_rlast <= s00_couplers_to_s00_regslice_RLAST;
  S_AXI_rresp(1 downto 0) <= s00_couplers_to_s00_regslice_RRESP(1 downto 0);
  S_AXI_rvalid <= s00_couplers_to_s00_regslice_RVALID;
  S_AXI_wready <= s00_couplers_to_s00_regslice_WREADY;
  auto_pc_to_s00_couplers_ARREADY <= M_AXI_arready;
  auto_pc_to_s00_couplers_AWREADY <= M_AXI_awready;
  auto_pc_to_s00_couplers_BRESP(1 downto 0) <= M_AXI_bresp(1 downto 0);
  auto_pc_to_s00_couplers_BVALID <= M_AXI_bvalid;
  auto_pc_to_s00_couplers_RDATA(31 downto 0) <= M_AXI_rdata(31 downto 0);
  auto_pc_to_s00_couplers_RRESP(1 downto 0) <= M_AXI_rresp(1 downto 0);
  auto_pc_to_s00_couplers_RVALID <= M_AXI_rvalid;
  auto_pc_to_s00_couplers_WREADY <= M_AXI_wready;
  s00_couplers_to_s00_regslice_ARADDR(39 downto 0) <= S_AXI_araddr(39 downto 0);
  s00_couplers_to_s00_regslice_ARBURST(1 downto 0) <= S_AXI_arburst(1 downto 0);
  s00_couplers_to_s00_regslice_ARCACHE(3 downto 0) <= S_AXI_arcache(3 downto 0);
  s00_couplers_to_s00_regslice_ARID(15 downto 0) <= S_AXI_arid(15 downto 0);
  s00_couplers_to_s00_regslice_ARLEN(7 downto 0) <= S_AXI_arlen(7 downto 0);
  s00_couplers_to_s00_regslice_ARLOCK <= S_AXI_arlock;
  s00_couplers_to_s00_regslice_ARPROT(2 downto 0) <= S_AXI_arprot(2 downto 0);
  s00_couplers_to_s00_regslice_ARQOS(3 downto 0) <= S_AXI_arqos(3 downto 0);
  s00_couplers_to_s00_regslice_ARSIZE(2 downto 0) <= S_AXI_arsize(2 downto 0);
  s00_couplers_to_s00_regslice_ARUSER(15 downto 0) <= S_AXI_aruser(15 downto 0);
  s00_couplers_to_s00_regslice_ARVALID <= S_AXI_arvalid;
  s00_couplers_to_s00_regslice_AWADDR(39 downto 0) <= S_AXI_awaddr(39 downto 0);
  s00_couplers_to_s00_regslice_AWBURST(1 downto 0) <= S_AXI_awburst(1 downto 0);
  s00_couplers_to_s00_regslice_AWCACHE(3 downto 0) <= S_AXI_awcache(3 downto 0);
  s00_couplers_to_s00_regslice_AWID(15 downto 0) <= S_AXI_awid(15 downto 0);
  s00_couplers_to_s00_regslice_AWLEN(7 downto 0) <= S_AXI_awlen(7 downto 0);
  s00_couplers_to_s00_regslice_AWLOCK <= S_AXI_awlock;
  s00_couplers_to_s00_regslice_AWPROT(2 downto 0) <= S_AXI_awprot(2 downto 0);
  s00_couplers_to_s00_regslice_AWQOS(3 downto 0) <= S_AXI_awqos(3 downto 0);
  s00_couplers_to_s00_regslice_AWSIZE(2 downto 0) <= S_AXI_awsize(2 downto 0);
  s00_couplers_to_s00_regslice_AWUSER(15 downto 0) <= S_AXI_awuser(15 downto 0);
  s00_couplers_to_s00_regslice_AWVALID <= S_AXI_awvalid;
  s00_couplers_to_s00_regslice_BREADY <= S_AXI_bready;
  s00_couplers_to_s00_regslice_RREADY <= S_AXI_rready;
  s00_couplers_to_s00_regslice_WDATA(127 downto 0) <= S_AXI_wdata(127 downto 0);
  s00_couplers_to_s00_regslice_WLAST <= S_AXI_wlast;
  s00_couplers_to_s00_regslice_WSTRB(15 downto 0) <= S_AXI_wstrb(15 downto 0);
  s00_couplers_to_s00_regslice_WVALID <= S_AXI_wvalid;
auto_cc: component system_auto_cc_0
     port map (
      m_axi_aclk => M_ACLK_1,
      m_axi_araddr(39 downto 0) => auto_cc_to_auto_ds_ARADDR(39 downto 0),
      m_axi_arburst(1 downto 0) => auto_cc_to_auto_ds_ARBURST(1 downto 0),
      m_axi_arcache(3 downto 0) => auto_cc_to_auto_ds_ARCACHE(3 downto 0),
      m_axi_aresetn => M_ARESETN_1,
      m_axi_arid(15 downto 0) => auto_cc_to_auto_ds_ARID(15 downto 0),
      m_axi_arlen(7 downto 0) => auto_cc_to_auto_ds_ARLEN(7 downto 0),
      m_axi_arlock(0) => auto_cc_to_auto_ds_ARLOCK(0),
      m_axi_arprot(2 downto 0) => auto_cc_to_auto_ds_ARPROT(2 downto 0),
      m_axi_arqos(3 downto 0) => auto_cc_to_auto_ds_ARQOS(3 downto 0),
      m_axi_arready => auto_cc_to_auto_ds_ARREADY,
      m_axi_arregion(3 downto 0) => auto_cc_to_auto_ds_ARREGION(3 downto 0),
      m_axi_arsize(2 downto 0) => auto_cc_to_auto_ds_ARSIZE(2 downto 0),
      m_axi_aruser(15 downto 0) => NLW_auto_cc_m_axi_aruser_UNCONNECTED(15 downto 0),
      m_axi_arvalid => auto_cc_to_auto_ds_ARVALID,
      m_axi_awaddr(39 downto 0) => auto_cc_to_auto_ds_AWADDR(39 downto 0),
      m_axi_awburst(1 downto 0) => auto_cc_to_auto_ds_AWBURST(1 downto 0),
      m_axi_awcache(3 downto 0) => auto_cc_to_auto_ds_AWCACHE(3 downto 0),
      m_axi_awid(15 downto 0) => auto_cc_to_auto_ds_AWID(15 downto 0),
      m_axi_awlen(7 downto 0) => auto_cc_to_auto_ds_AWLEN(7 downto 0),
      m_axi_awlock(0) => auto_cc_to_auto_ds_AWLOCK(0),
      m_axi_awprot(2 downto 0) => auto_cc_to_auto_ds_AWPROT(2 downto 0),
      m_axi_awqos(3 downto 0) => auto_cc_to_auto_ds_AWQOS(3 downto 0),
      m_axi_awready => auto_cc_to_auto_ds_AWREADY,
      m_axi_awregion(3 downto 0) => auto_cc_to_auto_ds_AWREGION(3 downto 0),
      m_axi_awsize(2 downto 0) => auto_cc_to_auto_ds_AWSIZE(2 downto 0),
      m_axi_awuser(15 downto 0) => NLW_auto_cc_m_axi_awuser_UNCONNECTED(15 downto 0),
      m_axi_awvalid => auto_cc_to_auto_ds_AWVALID,
      m_axi_bid(15 downto 0) => auto_cc_to_auto_ds_BID(15 downto 0),
      m_axi_bready => auto_cc_to_auto_ds_BREADY,
      m_axi_bresp(1 downto 0) => auto_cc_to_auto_ds_BRESP(1 downto 0),
      m_axi_bvalid => auto_cc_to_auto_ds_BVALID,
      m_axi_rdata(127 downto 0) => auto_cc_to_auto_ds_RDATA(127 downto 0),
      m_axi_rid(15 downto 0) => auto_cc_to_auto_ds_RID(15 downto 0),
      m_axi_rlast => auto_cc_to_auto_ds_RLAST,
      m_axi_rready => auto_cc_to_auto_ds_RREADY,
      m_axi_rresp(1 downto 0) => auto_cc_to_auto_ds_RRESP(1 downto 0),
      m_axi_rvalid => auto_cc_to_auto_ds_RVALID,
      m_axi_wdata(127 downto 0) => auto_cc_to_auto_ds_WDATA(127 downto 0),
      m_axi_wlast => auto_cc_to_auto_ds_WLAST,
      m_axi_wready => auto_cc_to_auto_ds_WREADY,
      m_axi_wstrb(15 downto 0) => auto_cc_to_auto_ds_WSTRB(15 downto 0),
      m_axi_wvalid => auto_cc_to_auto_ds_WVALID,
      s_axi_aclk => S_ACLK_1,
      s_axi_araddr(39 downto 0) => s00_regslice_to_auto_cc_ARADDR(39 downto 0),
      s_axi_arburst(1 downto 0) => s00_regslice_to_auto_cc_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => s00_regslice_to_auto_cc_ARCACHE(3 downto 0),
      s_axi_aresetn => S_ARESETN_1,
      s_axi_arid(15 downto 0) => s00_regslice_to_auto_cc_ARID(15 downto 0),
      s_axi_arlen(7 downto 0) => s00_regslice_to_auto_cc_ARLEN(7 downto 0),
      s_axi_arlock(0) => s00_regslice_to_auto_cc_ARLOCK(0),
      s_axi_arprot(2 downto 0) => s00_regslice_to_auto_cc_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => s00_regslice_to_auto_cc_ARQOS(3 downto 0),
      s_axi_arready => s00_regslice_to_auto_cc_ARREADY,
      s_axi_arregion(3 downto 0) => s00_regslice_to_auto_cc_ARREGION(3 downto 0),
      s_axi_arsize(2 downto 0) => s00_regslice_to_auto_cc_ARSIZE(2 downto 0),
      s_axi_aruser(15 downto 0) => s00_regslice_to_auto_cc_ARUSER(15 downto 0),
      s_axi_arvalid => s00_regslice_to_auto_cc_ARVALID,
      s_axi_awaddr(39 downto 0) => s00_regslice_to_auto_cc_AWADDR(39 downto 0),
      s_axi_awburst(1 downto 0) => s00_regslice_to_auto_cc_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => s00_regslice_to_auto_cc_AWCACHE(3 downto 0),
      s_axi_awid(15 downto 0) => s00_regslice_to_auto_cc_AWID(15 downto 0),
      s_axi_awlen(7 downto 0) => s00_regslice_to_auto_cc_AWLEN(7 downto 0),
      s_axi_awlock(0) => s00_regslice_to_auto_cc_AWLOCK(0),
      s_axi_awprot(2 downto 0) => s00_regslice_to_auto_cc_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => s00_regslice_to_auto_cc_AWQOS(3 downto 0),
      s_axi_awready => s00_regslice_to_auto_cc_AWREADY,
      s_axi_awregion(3 downto 0) => s00_regslice_to_auto_cc_AWREGION(3 downto 0),
      s_axi_awsize(2 downto 0) => s00_regslice_to_auto_cc_AWSIZE(2 downto 0),
      s_axi_awuser(15 downto 0) => s00_regslice_to_auto_cc_AWUSER(15 downto 0),
      s_axi_awvalid => s00_regslice_to_auto_cc_AWVALID,
      s_axi_bid(15 downto 0) => s00_regslice_to_auto_cc_BID(15 downto 0),
      s_axi_bready => s00_regslice_to_auto_cc_BREADY,
      s_axi_bresp(1 downto 0) => s00_regslice_to_auto_cc_BRESP(1 downto 0),
      s_axi_bvalid => s00_regslice_to_auto_cc_BVALID,
      s_axi_rdata(127 downto 0) => s00_regslice_to_auto_cc_RDATA(127 downto 0),
      s_axi_rid(15 downto 0) => s00_regslice_to_auto_cc_RID(15 downto 0),
      s_axi_rlast => s00_regslice_to_auto_cc_RLAST,
      s_axi_rready => s00_regslice_to_auto_cc_RREADY,
      s_axi_rresp(1 downto 0) => s00_regslice_to_auto_cc_RRESP(1 downto 0),
      s_axi_rvalid => s00_regslice_to_auto_cc_RVALID,
      s_axi_wdata(127 downto 0) => s00_regslice_to_auto_cc_WDATA(127 downto 0),
      s_axi_wlast => s00_regslice_to_auto_cc_WLAST,
      s_axi_wready => s00_regslice_to_auto_cc_WREADY,
      s_axi_wstrb(15 downto 0) => s00_regslice_to_auto_cc_WSTRB(15 downto 0),
      s_axi_wvalid => s00_regslice_to_auto_cc_WVALID
    );
auto_ds: component system_auto_ds_0
     port map (
      m_axi_araddr(39 downto 0) => auto_ds_to_auto_rs_ARADDR(39 downto 0),
      m_axi_arburst(1 downto 0) => auto_ds_to_auto_rs_ARBURST(1 downto 0),
      m_axi_arcache(3 downto 0) => auto_ds_to_auto_rs_ARCACHE(3 downto 0),
      m_axi_arlen(7 downto 0) => auto_ds_to_auto_rs_ARLEN(7 downto 0),
      m_axi_arlock(0) => auto_ds_to_auto_rs_ARLOCK(0),
      m_axi_arprot(2 downto 0) => auto_ds_to_auto_rs_ARPROT(2 downto 0),
      m_axi_arqos(3 downto 0) => auto_ds_to_auto_rs_ARQOS(3 downto 0),
      m_axi_arready => auto_ds_to_auto_rs_ARREADY,
      m_axi_arregion(3 downto 0) => auto_ds_to_auto_rs_ARREGION(3 downto 0),
      m_axi_arsize(2 downto 0) => auto_ds_to_auto_rs_ARSIZE(2 downto 0),
      m_axi_arvalid => auto_ds_to_auto_rs_ARVALID,
      m_axi_awaddr(39 downto 0) => auto_ds_to_auto_rs_AWADDR(39 downto 0),
      m_axi_awburst(1 downto 0) => auto_ds_to_auto_rs_AWBURST(1 downto 0),
      m_axi_awcache(3 downto 0) => auto_ds_to_auto_rs_AWCACHE(3 downto 0),
      m_axi_awlen(7 downto 0) => auto_ds_to_auto_rs_AWLEN(7 downto 0),
      m_axi_awlock(0) => auto_ds_to_auto_rs_AWLOCK(0),
      m_axi_awprot(2 downto 0) => auto_ds_to_auto_rs_AWPROT(2 downto 0),
      m_axi_awqos(3 downto 0) => auto_ds_to_auto_rs_AWQOS(3 downto 0),
      m_axi_awready => auto_ds_to_auto_rs_AWREADY,
      m_axi_awregion(3 downto 0) => auto_ds_to_auto_rs_AWREGION(3 downto 0),
      m_axi_awsize(2 downto 0) => auto_ds_to_auto_rs_AWSIZE(2 downto 0),
      m_axi_awvalid => auto_ds_to_auto_rs_AWVALID,
      m_axi_bready => auto_ds_to_auto_rs_BREADY,
      m_axi_bresp(1 downto 0) => auto_ds_to_auto_rs_BRESP(1 downto 0),
      m_axi_bvalid => auto_ds_to_auto_rs_BVALID,
      m_axi_rdata(31 downto 0) => auto_ds_to_auto_rs_RDATA(31 downto 0),
      m_axi_rlast => auto_ds_to_auto_rs_RLAST,
      m_axi_rready => auto_ds_to_auto_rs_RREADY,
      m_axi_rresp(1 downto 0) => auto_ds_to_auto_rs_RRESP(1 downto 0),
      m_axi_rvalid => auto_ds_to_auto_rs_RVALID,
      m_axi_wdata(31 downto 0) => auto_ds_to_auto_rs_WDATA(31 downto 0),
      m_axi_wlast => auto_ds_to_auto_rs_WLAST,
      m_axi_wready => auto_ds_to_auto_rs_WREADY,
      m_axi_wstrb(3 downto 0) => auto_ds_to_auto_rs_WSTRB(3 downto 0),
      m_axi_wvalid => auto_ds_to_auto_rs_WVALID,
      s_axi_aclk => M_ACLK_1,
      s_axi_araddr(39 downto 0) => auto_cc_to_auto_ds_ARADDR(39 downto 0),
      s_axi_arburst(1 downto 0) => auto_cc_to_auto_ds_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => auto_cc_to_auto_ds_ARCACHE(3 downto 0),
      s_axi_aresetn => M_ARESETN_1,
      s_axi_arid(15 downto 0) => auto_cc_to_auto_ds_ARID(15 downto 0),
      s_axi_arlen(7 downto 0) => auto_cc_to_auto_ds_ARLEN(7 downto 0),
      s_axi_arlock(0) => auto_cc_to_auto_ds_ARLOCK(0),
      s_axi_arprot(2 downto 0) => auto_cc_to_auto_ds_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => auto_cc_to_auto_ds_ARQOS(3 downto 0),
      s_axi_arready => auto_cc_to_auto_ds_ARREADY,
      s_axi_arregion(3 downto 0) => auto_cc_to_auto_ds_ARREGION(3 downto 0),
      s_axi_arsize(2 downto 0) => auto_cc_to_auto_ds_ARSIZE(2 downto 0),
      s_axi_arvalid => auto_cc_to_auto_ds_ARVALID,
      s_axi_awaddr(39 downto 0) => auto_cc_to_auto_ds_AWADDR(39 downto 0),
      s_axi_awburst(1 downto 0) => auto_cc_to_auto_ds_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => auto_cc_to_auto_ds_AWCACHE(3 downto 0),
      s_axi_awid(15 downto 0) => auto_cc_to_auto_ds_AWID(15 downto 0),
      s_axi_awlen(7 downto 0) => auto_cc_to_auto_ds_AWLEN(7 downto 0),
      s_axi_awlock(0) => auto_cc_to_auto_ds_AWLOCK(0),
      s_axi_awprot(2 downto 0) => auto_cc_to_auto_ds_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => auto_cc_to_auto_ds_AWQOS(3 downto 0),
      s_axi_awready => auto_cc_to_auto_ds_AWREADY,
      s_axi_awregion(3 downto 0) => auto_cc_to_auto_ds_AWREGION(3 downto 0),
      s_axi_awsize(2 downto 0) => auto_cc_to_auto_ds_AWSIZE(2 downto 0),
      s_axi_awvalid => auto_cc_to_auto_ds_AWVALID,
      s_axi_bid(15 downto 0) => auto_cc_to_auto_ds_BID(15 downto 0),
      s_axi_bready => auto_cc_to_auto_ds_BREADY,
      s_axi_bresp(1 downto 0) => auto_cc_to_auto_ds_BRESP(1 downto 0),
      s_axi_bvalid => auto_cc_to_auto_ds_BVALID,
      s_axi_rdata(127 downto 0) => auto_cc_to_auto_ds_RDATA(127 downto 0),
      s_axi_rid(15 downto 0) => auto_cc_to_auto_ds_RID(15 downto 0),
      s_axi_rlast => auto_cc_to_auto_ds_RLAST,
      s_axi_rready => auto_cc_to_auto_ds_RREADY,
      s_axi_rresp(1 downto 0) => auto_cc_to_auto_ds_RRESP(1 downto 0),
      s_axi_rvalid => auto_cc_to_auto_ds_RVALID,
      s_axi_wdata(127 downto 0) => auto_cc_to_auto_ds_WDATA(127 downto 0),
      s_axi_wlast => auto_cc_to_auto_ds_WLAST,
      s_axi_wready => auto_cc_to_auto_ds_WREADY,
      s_axi_wstrb(15 downto 0) => auto_cc_to_auto_ds_WSTRB(15 downto 0),
      s_axi_wvalid => auto_cc_to_auto_ds_WVALID
    );
auto_pc: component system_auto_pc_0
     port map (
      aclk => M_ACLK_1,
      aresetn => M_ARESETN_1,
      m_axi_araddr(15 downto 0) => auto_pc_to_s00_couplers_ARADDR(15 downto 0),
      m_axi_arprot(2 downto 0) => NLW_auto_pc_m_axi_arprot_UNCONNECTED(2 downto 0),
      m_axi_arready => auto_pc_to_s00_couplers_ARREADY,
      m_axi_arvalid => auto_pc_to_s00_couplers_ARVALID,
      m_axi_awaddr(15 downto 0) => auto_pc_to_s00_couplers_AWADDR(15 downto 0),
      m_axi_awprot(2 downto 0) => NLW_auto_pc_m_axi_awprot_UNCONNECTED(2 downto 0),
      m_axi_awready => auto_pc_to_s00_couplers_AWREADY,
      m_axi_awvalid => auto_pc_to_s00_couplers_AWVALID,
      m_axi_bready => auto_pc_to_s00_couplers_BREADY,
      m_axi_bresp(1 downto 0) => auto_pc_to_s00_couplers_BRESP(1 downto 0),
      m_axi_bvalid => auto_pc_to_s00_couplers_BVALID,
      m_axi_rdata(31 downto 0) => auto_pc_to_s00_couplers_RDATA(31 downto 0),
      m_axi_rready => auto_pc_to_s00_couplers_RREADY,
      m_axi_rresp(1 downto 0) => auto_pc_to_s00_couplers_RRESP(1 downto 0),
      m_axi_rvalid => auto_pc_to_s00_couplers_RVALID,
      m_axi_wdata(31 downto 0) => auto_pc_to_s00_couplers_WDATA(31 downto 0),
      m_axi_wready => auto_pc_to_s00_couplers_WREADY,
      m_axi_wstrb(3 downto 0) => auto_pc_to_s00_couplers_WSTRB(3 downto 0),
      m_axi_wvalid => auto_pc_to_s00_couplers_WVALID,
      s_axi_araddr(15 downto 0) => auto_rs_to_auto_pc_ARADDR(15 downto 0),
      s_axi_arburst(1 downto 0) => auto_rs_to_auto_pc_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => auto_rs_to_auto_pc_ARCACHE(3 downto 0),
      s_axi_arlen(7 downto 0) => auto_rs_to_auto_pc_ARLEN(7 downto 0),
      s_axi_arlock(0) => auto_rs_to_auto_pc_ARLOCK(0),
      s_axi_arprot(2 downto 0) => auto_rs_to_auto_pc_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => auto_rs_to_auto_pc_ARQOS(3 downto 0),
      s_axi_arready => auto_rs_to_auto_pc_ARREADY,
      s_axi_arregion(3 downto 0) => auto_rs_to_auto_pc_ARREGION(3 downto 0),
      s_axi_arsize(2 downto 0) => auto_rs_to_auto_pc_ARSIZE(2 downto 0),
      s_axi_arvalid => auto_rs_to_auto_pc_ARVALID,
      s_axi_awaddr(15 downto 0) => auto_rs_to_auto_pc_AWADDR(15 downto 0),
      s_axi_awburst(1 downto 0) => auto_rs_to_auto_pc_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => auto_rs_to_auto_pc_AWCACHE(3 downto 0),
      s_axi_awlen(7 downto 0) => auto_rs_to_auto_pc_AWLEN(7 downto 0),
      s_axi_awlock(0) => auto_rs_to_auto_pc_AWLOCK(0),
      s_axi_awprot(2 downto 0) => auto_rs_to_auto_pc_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => auto_rs_to_auto_pc_AWQOS(3 downto 0),
      s_axi_awready => auto_rs_to_auto_pc_AWREADY,
      s_axi_awregion(3 downto 0) => auto_rs_to_auto_pc_AWREGION(3 downto 0),
      s_axi_awsize(2 downto 0) => auto_rs_to_auto_pc_AWSIZE(2 downto 0),
      s_axi_awvalid => auto_rs_to_auto_pc_AWVALID,
      s_axi_bready => auto_rs_to_auto_pc_BREADY,
      s_axi_bresp(1 downto 0) => auto_rs_to_auto_pc_BRESP(1 downto 0),
      s_axi_bvalid => auto_rs_to_auto_pc_BVALID,
      s_axi_rdata(31 downto 0) => auto_rs_to_auto_pc_RDATA(31 downto 0),
      s_axi_rlast => auto_rs_to_auto_pc_RLAST,
      s_axi_rready => auto_rs_to_auto_pc_RREADY,
      s_axi_rresp(1 downto 0) => auto_rs_to_auto_pc_RRESP(1 downto 0),
      s_axi_rvalid => auto_rs_to_auto_pc_RVALID,
      s_axi_wdata(31 downto 0) => auto_rs_to_auto_pc_WDATA(31 downto 0),
      s_axi_wlast => auto_rs_to_auto_pc_WLAST,
      s_axi_wready => auto_rs_to_auto_pc_WREADY,
      s_axi_wstrb(3 downto 0) => auto_rs_to_auto_pc_WSTRB(3 downto 0),
      s_axi_wvalid => auto_rs_to_auto_pc_WVALID
    );
auto_rs: component system_auto_rs_0
     port map (
      aclk => M_ACLK_1,
      aresetn => M_ARESETN_1,
      m_axi_araddr(15 downto 0) => auto_rs_to_auto_pc_ARADDR(15 downto 0),
      m_axi_arburst(1 downto 0) => auto_rs_to_auto_pc_ARBURST(1 downto 0),
      m_axi_arcache(3 downto 0) => auto_rs_to_auto_pc_ARCACHE(3 downto 0),
      m_axi_arlen(7 downto 0) => auto_rs_to_auto_pc_ARLEN(7 downto 0),
      m_axi_arlock(0) => auto_rs_to_auto_pc_ARLOCK(0),
      m_axi_arprot(2 downto 0) => auto_rs_to_auto_pc_ARPROT(2 downto 0),
      m_axi_arqos(3 downto 0) => auto_rs_to_auto_pc_ARQOS(3 downto 0),
      m_axi_arready => auto_rs_to_auto_pc_ARREADY,
      m_axi_arregion(3 downto 0) => auto_rs_to_auto_pc_ARREGION(3 downto 0),
      m_axi_arsize(2 downto 0) => auto_rs_to_auto_pc_ARSIZE(2 downto 0),
      m_axi_arvalid => auto_rs_to_auto_pc_ARVALID,
      m_axi_awaddr(15 downto 0) => auto_rs_to_auto_pc_AWADDR(15 downto 0),
      m_axi_awburst(1 downto 0) => auto_rs_to_auto_pc_AWBURST(1 downto 0),
      m_axi_awcache(3 downto 0) => auto_rs_to_auto_pc_AWCACHE(3 downto 0),
      m_axi_awlen(7 downto 0) => auto_rs_to_auto_pc_AWLEN(7 downto 0),
      m_axi_awlock(0) => auto_rs_to_auto_pc_AWLOCK(0),
      m_axi_awprot(2 downto 0) => auto_rs_to_auto_pc_AWPROT(2 downto 0),
      m_axi_awqos(3 downto 0) => auto_rs_to_auto_pc_AWQOS(3 downto 0),
      m_axi_awready => auto_rs_to_auto_pc_AWREADY,
      m_axi_awregion(3 downto 0) => auto_rs_to_auto_pc_AWREGION(3 downto 0),
      m_axi_awsize(2 downto 0) => auto_rs_to_auto_pc_AWSIZE(2 downto 0),
      m_axi_awvalid => auto_rs_to_auto_pc_AWVALID,
      m_axi_bready => auto_rs_to_auto_pc_BREADY,
      m_axi_bresp(1 downto 0) => auto_rs_to_auto_pc_BRESP(1 downto 0),
      m_axi_bvalid => auto_rs_to_auto_pc_BVALID,
      m_axi_rdata(31 downto 0) => auto_rs_to_auto_pc_RDATA(31 downto 0),
      m_axi_rlast => auto_rs_to_auto_pc_RLAST,
      m_axi_rready => auto_rs_to_auto_pc_RREADY,
      m_axi_rresp(1 downto 0) => auto_rs_to_auto_pc_RRESP(1 downto 0),
      m_axi_rvalid => auto_rs_to_auto_pc_RVALID,
      m_axi_wdata(31 downto 0) => auto_rs_to_auto_pc_WDATA(31 downto 0),
      m_axi_wlast => auto_rs_to_auto_pc_WLAST,
      m_axi_wready => auto_rs_to_auto_pc_WREADY,
      m_axi_wstrb(3 downto 0) => auto_rs_to_auto_pc_WSTRB(3 downto 0),
      m_axi_wvalid => auto_rs_to_auto_pc_WVALID,
      s_axi_araddr(15 downto 0) => auto_ds_to_auto_rs_ARADDR(15 downto 0),
      s_axi_arburst(1 downto 0) => auto_ds_to_auto_rs_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => auto_ds_to_auto_rs_ARCACHE(3 downto 0),
      s_axi_arlen(7 downto 0) => auto_ds_to_auto_rs_ARLEN(7 downto 0),
      s_axi_arlock(0) => auto_ds_to_auto_rs_ARLOCK(0),
      s_axi_arprot(2 downto 0) => auto_ds_to_auto_rs_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => auto_ds_to_auto_rs_ARQOS(3 downto 0),
      s_axi_arready => auto_ds_to_auto_rs_ARREADY,
      s_axi_arregion(3 downto 0) => auto_ds_to_auto_rs_ARREGION(3 downto 0),
      s_axi_arsize(2 downto 0) => auto_ds_to_auto_rs_ARSIZE(2 downto 0),
      s_axi_arvalid => auto_ds_to_auto_rs_ARVALID,
      s_axi_awaddr(15 downto 0) => auto_ds_to_auto_rs_AWADDR(15 downto 0),
      s_axi_awburst(1 downto 0) => auto_ds_to_auto_rs_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => auto_ds_to_auto_rs_AWCACHE(3 downto 0),
      s_axi_awlen(7 downto 0) => auto_ds_to_auto_rs_AWLEN(7 downto 0),
      s_axi_awlock(0) => auto_ds_to_auto_rs_AWLOCK(0),
      s_axi_awprot(2 downto 0) => auto_ds_to_auto_rs_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => auto_ds_to_auto_rs_AWQOS(3 downto 0),
      s_axi_awready => auto_ds_to_auto_rs_AWREADY,
      s_axi_awregion(3 downto 0) => auto_ds_to_auto_rs_AWREGION(3 downto 0),
      s_axi_awsize(2 downto 0) => auto_ds_to_auto_rs_AWSIZE(2 downto 0),
      s_axi_awvalid => auto_ds_to_auto_rs_AWVALID,
      s_axi_bready => auto_ds_to_auto_rs_BREADY,
      s_axi_bresp(1 downto 0) => auto_ds_to_auto_rs_BRESP(1 downto 0),
      s_axi_bvalid => auto_ds_to_auto_rs_BVALID,
      s_axi_rdata(31 downto 0) => auto_ds_to_auto_rs_RDATA(31 downto 0),
      s_axi_rlast => auto_ds_to_auto_rs_RLAST,
      s_axi_rready => auto_ds_to_auto_rs_RREADY,
      s_axi_rresp(1 downto 0) => auto_ds_to_auto_rs_RRESP(1 downto 0),
      s_axi_rvalid => auto_ds_to_auto_rs_RVALID,
      s_axi_wdata(31 downto 0) => auto_ds_to_auto_rs_WDATA(31 downto 0),
      s_axi_wlast => auto_ds_to_auto_rs_WLAST,
      s_axi_wready => auto_ds_to_auto_rs_WREADY,
      s_axi_wstrb(3 downto 0) => auto_ds_to_auto_rs_WSTRB(3 downto 0),
      s_axi_wvalid => auto_ds_to_auto_rs_WVALID
    );
s00_regslice: component system_s00_regslice_0
     port map (
      aclk => S_ACLK_1,
      aresetn => S_ARESETN_1,
      m_axi_araddr(39 downto 0) => s00_regslice_to_auto_cc_ARADDR(39 downto 0),
      m_axi_arburst(1 downto 0) => s00_regslice_to_auto_cc_ARBURST(1 downto 0),
      m_axi_arcache(3 downto 0) => s00_regslice_to_auto_cc_ARCACHE(3 downto 0),
      m_axi_arid(15 downto 0) => s00_regslice_to_auto_cc_ARID(15 downto 0),
      m_axi_arlen(7 downto 0) => s00_regslice_to_auto_cc_ARLEN(7 downto 0),
      m_axi_arlock(0) => s00_regslice_to_auto_cc_ARLOCK(0),
      m_axi_arprot(2 downto 0) => s00_regslice_to_auto_cc_ARPROT(2 downto 0),
      m_axi_arqos(3 downto 0) => s00_regslice_to_auto_cc_ARQOS(3 downto 0),
      m_axi_arready => s00_regslice_to_auto_cc_ARREADY,
      m_axi_arregion(3 downto 0) => s00_regslice_to_auto_cc_ARREGION(3 downto 0),
      m_axi_arsize(2 downto 0) => s00_regslice_to_auto_cc_ARSIZE(2 downto 0),
      m_axi_aruser(15 downto 0) => s00_regslice_to_auto_cc_ARUSER(15 downto 0),
      m_axi_arvalid => s00_regslice_to_auto_cc_ARVALID,
      m_axi_awaddr(39 downto 0) => s00_regslice_to_auto_cc_AWADDR(39 downto 0),
      m_axi_awburst(1 downto 0) => s00_regslice_to_auto_cc_AWBURST(1 downto 0),
      m_axi_awcache(3 downto 0) => s00_regslice_to_auto_cc_AWCACHE(3 downto 0),
      m_axi_awid(15 downto 0) => s00_regslice_to_auto_cc_AWID(15 downto 0),
      m_axi_awlen(7 downto 0) => s00_regslice_to_auto_cc_AWLEN(7 downto 0),
      m_axi_awlock(0) => s00_regslice_to_auto_cc_AWLOCK(0),
      m_axi_awprot(2 downto 0) => s00_regslice_to_auto_cc_AWPROT(2 downto 0),
      m_axi_awqos(3 downto 0) => s00_regslice_to_auto_cc_AWQOS(3 downto 0),
      m_axi_awready => s00_regslice_to_auto_cc_AWREADY,
      m_axi_awregion(3 downto 0) => s00_regslice_to_auto_cc_AWREGION(3 downto 0),
      m_axi_awsize(2 downto 0) => s00_regslice_to_auto_cc_AWSIZE(2 downto 0),
      m_axi_awuser(15 downto 0) => s00_regslice_to_auto_cc_AWUSER(15 downto 0),
      m_axi_awvalid => s00_regslice_to_auto_cc_AWVALID,
      m_axi_bid(15 downto 0) => s00_regslice_to_auto_cc_BID(15 downto 0),
      m_axi_bready => s00_regslice_to_auto_cc_BREADY,
      m_axi_bresp(1 downto 0) => s00_regslice_to_auto_cc_BRESP(1 downto 0),
      m_axi_bvalid => s00_regslice_to_auto_cc_BVALID,
      m_axi_rdata(127 downto 0) => s00_regslice_to_auto_cc_RDATA(127 downto 0),
      m_axi_rid(15 downto 0) => s00_regslice_to_auto_cc_RID(15 downto 0),
      m_axi_rlast => s00_regslice_to_auto_cc_RLAST,
      m_axi_rready => s00_regslice_to_auto_cc_RREADY,
      m_axi_rresp(1 downto 0) => s00_regslice_to_auto_cc_RRESP(1 downto 0),
      m_axi_rvalid => s00_regslice_to_auto_cc_RVALID,
      m_axi_wdata(127 downto 0) => s00_regslice_to_auto_cc_WDATA(127 downto 0),
      m_axi_wlast => s00_regslice_to_auto_cc_WLAST,
      m_axi_wready => s00_regslice_to_auto_cc_WREADY,
      m_axi_wstrb(15 downto 0) => s00_regslice_to_auto_cc_WSTRB(15 downto 0),
      m_axi_wvalid => s00_regslice_to_auto_cc_WVALID,
      s_axi_araddr(39 downto 0) => s00_couplers_to_s00_regslice_ARADDR(39 downto 0),
      s_axi_arburst(1 downto 0) => s00_couplers_to_s00_regslice_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => s00_couplers_to_s00_regslice_ARCACHE(3 downto 0),
      s_axi_arid(15 downto 0) => s00_couplers_to_s00_regslice_ARID(15 downto 0),
      s_axi_arlen(7 downto 0) => s00_couplers_to_s00_regslice_ARLEN(7 downto 0),
      s_axi_arlock(0) => s00_couplers_to_s00_regslice_ARLOCK,
      s_axi_arprot(2 downto 0) => s00_couplers_to_s00_regslice_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => s00_couplers_to_s00_regslice_ARQOS(3 downto 0),
      s_axi_arready => s00_couplers_to_s00_regslice_ARREADY,
      s_axi_arregion(3 downto 0) => B"0000",
      s_axi_arsize(2 downto 0) => s00_couplers_to_s00_regslice_ARSIZE(2 downto 0),
      s_axi_aruser(15 downto 0) => s00_couplers_to_s00_regslice_ARUSER(15 downto 0),
      s_axi_arvalid => s00_couplers_to_s00_regslice_ARVALID,
      s_axi_awaddr(39 downto 0) => s00_couplers_to_s00_regslice_AWADDR(39 downto 0),
      s_axi_awburst(1 downto 0) => s00_couplers_to_s00_regslice_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => s00_couplers_to_s00_regslice_AWCACHE(3 downto 0),
      s_axi_awid(15 downto 0) => s00_couplers_to_s00_regslice_AWID(15 downto 0),
      s_axi_awlen(7 downto 0) => s00_couplers_to_s00_regslice_AWLEN(7 downto 0),
      s_axi_awlock(0) => s00_couplers_to_s00_regslice_AWLOCK,
      s_axi_awprot(2 downto 0) => s00_couplers_to_s00_regslice_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => s00_couplers_to_s00_regslice_AWQOS(3 downto 0),
      s_axi_awready => s00_couplers_to_s00_regslice_AWREADY,
      s_axi_awregion(3 downto 0) => B"0000",
      s_axi_awsize(2 downto 0) => s00_couplers_to_s00_regslice_AWSIZE(2 downto 0),
      s_axi_awuser(15 downto 0) => s00_couplers_to_s00_regslice_AWUSER(15 downto 0),
      s_axi_awvalid => s00_couplers_to_s00_regslice_AWVALID,
      s_axi_bid(15 downto 0) => s00_couplers_to_s00_regslice_BID(15 downto 0),
      s_axi_bready => s00_couplers_to_s00_regslice_BREADY,
      s_axi_bresp(1 downto 0) => s00_couplers_to_s00_regslice_BRESP(1 downto 0),
      s_axi_bvalid => s00_couplers_to_s00_regslice_BVALID,
      s_axi_rdata(127 downto 0) => s00_couplers_to_s00_regslice_RDATA(127 downto 0),
      s_axi_rid(15 downto 0) => s00_couplers_to_s00_regslice_RID(15 downto 0),
      s_axi_rlast => s00_couplers_to_s00_regslice_RLAST,
      s_axi_rready => s00_couplers_to_s00_regslice_RREADY,
      s_axi_rresp(1 downto 0) => s00_couplers_to_s00_regslice_RRESP(1 downto 0),
      s_axi_rvalid => s00_couplers_to_s00_regslice_RVALID,
      s_axi_wdata(127 downto 0) => s00_couplers_to_s00_regslice_WDATA(127 downto 0),
      s_axi_wlast => s00_couplers_to_s00_regslice_WLAST,
      s_axi_wready => s00_couplers_to_s00_regslice_WREADY,
      s_axi_wstrb(15 downto 0) => s00_couplers_to_s00_regslice_WSTRB(15 downto 0),
      s_axi_wvalid => s00_couplers_to_s00_regslice_WVALID
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_axi_cpu_interconnect_0 is
  port (
    ACLK : in STD_LOGIC;
    ARESETN : in STD_LOGIC;
    M00_ACLK : in STD_LOGIC;
    M00_ARESETN : in STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 15 downto 0 );
    M00_AXI_arready : in STD_LOGIC;
    M00_AXI_arvalid : out STD_LOGIC;
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 15 downto 0 );
    M00_AXI_awready : in STD_LOGIC;
    M00_AXI_awvalid : out STD_LOGIC;
    M00_AXI_bready : out STD_LOGIC;
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC;
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rready : out STD_LOGIC;
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rvalid : in STD_LOGIC;
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wready : in STD_LOGIC;
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wvalid : out STD_LOGIC;
    S00_ACLK : in STD_LOGIC;
    S00_ARESETN : in STD_LOGIC;
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 39 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_arlock : in STD_LOGIC;
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arready : out STD_LOGIC;
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_aruser : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC;
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 39 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awlock : in STD_LOGIC;
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awready : out STD_LOGIC;
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awuser : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC;
    S00_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_bready : in STD_LOGIC;
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC;
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S00_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_rlast : out STD_LOGIC;
    S00_AXI_rready : in STD_LOGIC;
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rvalid : out STD_LOGIC;
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S00_AXI_wlast : in STD_LOGIC;
    S00_AXI_wready : out STD_LOGIC;
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_wvalid : in STD_LOGIC
  );
end system_axi_cpu_interconnect_0;

architecture STRUCTURE of system_axi_cpu_interconnect_0 is
  signal S00_ACLK_1 : STD_LOGIC;
  signal S00_ARESETN_1 : STD_LOGIC;
  signal axi_cpu_interconnect_ACLK_net : STD_LOGIC;
  signal axi_cpu_interconnect_ARESETN_net : STD_LOGIC;
  signal axi_cpu_interconnect_to_s00_couplers_ARADDR : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_ARID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_ARLOCK : STD_LOGIC;
  signal axi_cpu_interconnect_to_s00_couplers_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_ARREADY : STD_LOGIC;
  signal axi_cpu_interconnect_to_s00_couplers_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_ARUSER : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_ARVALID : STD_LOGIC;
  signal axi_cpu_interconnect_to_s00_couplers_AWADDR : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_AWID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_AWLOCK : STD_LOGIC;
  signal axi_cpu_interconnect_to_s00_couplers_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_AWREADY : STD_LOGIC;
  signal axi_cpu_interconnect_to_s00_couplers_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_AWUSER : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_AWVALID : STD_LOGIC;
  signal axi_cpu_interconnect_to_s00_couplers_BID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_BREADY : STD_LOGIC;
  signal axi_cpu_interconnect_to_s00_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_BVALID : STD_LOGIC;
  signal axi_cpu_interconnect_to_s00_couplers_RDATA : STD_LOGIC_VECTOR ( 127 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_RID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_RLAST : STD_LOGIC;
  signal axi_cpu_interconnect_to_s00_couplers_RREADY : STD_LOGIC;
  signal axi_cpu_interconnect_to_s00_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_RVALID : STD_LOGIC;
  signal axi_cpu_interconnect_to_s00_couplers_WDATA : STD_LOGIC_VECTOR ( 127 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_WLAST : STD_LOGIC;
  signal axi_cpu_interconnect_to_s00_couplers_WREADY : STD_LOGIC;
  signal axi_cpu_interconnect_to_s00_couplers_WSTRB : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_to_s00_couplers_WVALID : STD_LOGIC;
  signal s00_couplers_to_axi_cpu_interconnect_ARADDR : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_couplers_to_axi_cpu_interconnect_ARREADY : STD_LOGIC;
  signal s00_couplers_to_axi_cpu_interconnect_ARVALID : STD_LOGIC;
  signal s00_couplers_to_axi_cpu_interconnect_AWADDR : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal s00_couplers_to_axi_cpu_interconnect_AWREADY : STD_LOGIC;
  signal s00_couplers_to_axi_cpu_interconnect_AWVALID : STD_LOGIC;
  signal s00_couplers_to_axi_cpu_interconnect_BREADY : STD_LOGIC;
  signal s00_couplers_to_axi_cpu_interconnect_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_axi_cpu_interconnect_BVALID : STD_LOGIC;
  signal s00_couplers_to_axi_cpu_interconnect_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal s00_couplers_to_axi_cpu_interconnect_RREADY : STD_LOGIC;
  signal s00_couplers_to_axi_cpu_interconnect_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_axi_cpu_interconnect_RVALID : STD_LOGIC;
  signal s00_couplers_to_axi_cpu_interconnect_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal s00_couplers_to_axi_cpu_interconnect_WREADY : STD_LOGIC;
  signal s00_couplers_to_axi_cpu_interconnect_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_axi_cpu_interconnect_WVALID : STD_LOGIC;
begin
  M00_AXI_araddr(15 downto 0) <= s00_couplers_to_axi_cpu_interconnect_ARADDR(15 downto 0);
  M00_AXI_arvalid <= s00_couplers_to_axi_cpu_interconnect_ARVALID;
  M00_AXI_awaddr(15 downto 0) <= s00_couplers_to_axi_cpu_interconnect_AWADDR(15 downto 0);
  M00_AXI_awvalid <= s00_couplers_to_axi_cpu_interconnect_AWVALID;
  M00_AXI_bready <= s00_couplers_to_axi_cpu_interconnect_BREADY;
  M00_AXI_rready <= s00_couplers_to_axi_cpu_interconnect_RREADY;
  M00_AXI_wdata(31 downto 0) <= s00_couplers_to_axi_cpu_interconnect_WDATA(31 downto 0);
  M00_AXI_wstrb(3 downto 0) <= s00_couplers_to_axi_cpu_interconnect_WSTRB(3 downto 0);
  M00_AXI_wvalid <= s00_couplers_to_axi_cpu_interconnect_WVALID;
  S00_ACLK_1 <= S00_ACLK;
  S00_ARESETN_1 <= S00_ARESETN;
  S00_AXI_arready <= axi_cpu_interconnect_to_s00_couplers_ARREADY;
  S00_AXI_awready <= axi_cpu_interconnect_to_s00_couplers_AWREADY;
  S00_AXI_bid(15 downto 0) <= axi_cpu_interconnect_to_s00_couplers_BID(15 downto 0);
  S00_AXI_bresp(1 downto 0) <= axi_cpu_interconnect_to_s00_couplers_BRESP(1 downto 0);
  S00_AXI_bvalid <= axi_cpu_interconnect_to_s00_couplers_BVALID;
  S00_AXI_rdata(127 downto 0) <= axi_cpu_interconnect_to_s00_couplers_RDATA(127 downto 0);
  S00_AXI_rid(15 downto 0) <= axi_cpu_interconnect_to_s00_couplers_RID(15 downto 0);
  S00_AXI_rlast <= axi_cpu_interconnect_to_s00_couplers_RLAST;
  S00_AXI_rresp(1 downto 0) <= axi_cpu_interconnect_to_s00_couplers_RRESP(1 downto 0);
  S00_AXI_rvalid <= axi_cpu_interconnect_to_s00_couplers_RVALID;
  S00_AXI_wready <= axi_cpu_interconnect_to_s00_couplers_WREADY;
  axi_cpu_interconnect_ACLK_net <= M00_ACLK;
  axi_cpu_interconnect_ARESETN_net <= M00_ARESETN;
  axi_cpu_interconnect_to_s00_couplers_ARADDR(39 downto 0) <= S00_AXI_araddr(39 downto 0);
  axi_cpu_interconnect_to_s00_couplers_ARBURST(1 downto 0) <= S00_AXI_arburst(1 downto 0);
  axi_cpu_interconnect_to_s00_couplers_ARCACHE(3 downto 0) <= S00_AXI_arcache(3 downto 0);
  axi_cpu_interconnect_to_s00_couplers_ARID(15 downto 0) <= S00_AXI_arid(15 downto 0);
  axi_cpu_interconnect_to_s00_couplers_ARLEN(7 downto 0) <= S00_AXI_arlen(7 downto 0);
  axi_cpu_interconnect_to_s00_couplers_ARLOCK <= S00_AXI_arlock;
  axi_cpu_interconnect_to_s00_couplers_ARPROT(2 downto 0) <= S00_AXI_arprot(2 downto 0);
  axi_cpu_interconnect_to_s00_couplers_ARQOS(3 downto 0) <= S00_AXI_arqos(3 downto 0);
  axi_cpu_interconnect_to_s00_couplers_ARSIZE(2 downto 0) <= S00_AXI_arsize(2 downto 0);
  axi_cpu_interconnect_to_s00_couplers_ARUSER(15 downto 0) <= S00_AXI_aruser(15 downto 0);
  axi_cpu_interconnect_to_s00_couplers_ARVALID <= S00_AXI_arvalid;
  axi_cpu_interconnect_to_s00_couplers_AWADDR(39 downto 0) <= S00_AXI_awaddr(39 downto 0);
  axi_cpu_interconnect_to_s00_couplers_AWBURST(1 downto 0) <= S00_AXI_awburst(1 downto 0);
  axi_cpu_interconnect_to_s00_couplers_AWCACHE(3 downto 0) <= S00_AXI_awcache(3 downto 0);
  axi_cpu_interconnect_to_s00_couplers_AWID(15 downto 0) <= S00_AXI_awid(15 downto 0);
  axi_cpu_interconnect_to_s00_couplers_AWLEN(7 downto 0) <= S00_AXI_awlen(7 downto 0);
  axi_cpu_interconnect_to_s00_couplers_AWLOCK <= S00_AXI_awlock;
  axi_cpu_interconnect_to_s00_couplers_AWPROT(2 downto 0) <= S00_AXI_awprot(2 downto 0);
  axi_cpu_interconnect_to_s00_couplers_AWQOS(3 downto 0) <= S00_AXI_awqos(3 downto 0);
  axi_cpu_interconnect_to_s00_couplers_AWSIZE(2 downto 0) <= S00_AXI_awsize(2 downto 0);
  axi_cpu_interconnect_to_s00_couplers_AWUSER(15 downto 0) <= S00_AXI_awuser(15 downto 0);
  axi_cpu_interconnect_to_s00_couplers_AWVALID <= S00_AXI_awvalid;
  axi_cpu_interconnect_to_s00_couplers_BREADY <= S00_AXI_bready;
  axi_cpu_interconnect_to_s00_couplers_RREADY <= S00_AXI_rready;
  axi_cpu_interconnect_to_s00_couplers_WDATA(127 downto 0) <= S00_AXI_wdata(127 downto 0);
  axi_cpu_interconnect_to_s00_couplers_WLAST <= S00_AXI_wlast;
  axi_cpu_interconnect_to_s00_couplers_WSTRB(15 downto 0) <= S00_AXI_wstrb(15 downto 0);
  axi_cpu_interconnect_to_s00_couplers_WVALID <= S00_AXI_wvalid;
  s00_couplers_to_axi_cpu_interconnect_ARREADY <= M00_AXI_arready;
  s00_couplers_to_axi_cpu_interconnect_AWREADY <= M00_AXI_awready;
  s00_couplers_to_axi_cpu_interconnect_BRESP(1 downto 0) <= M00_AXI_bresp(1 downto 0);
  s00_couplers_to_axi_cpu_interconnect_BVALID <= M00_AXI_bvalid;
  s00_couplers_to_axi_cpu_interconnect_RDATA(31 downto 0) <= M00_AXI_rdata(31 downto 0);
  s00_couplers_to_axi_cpu_interconnect_RRESP(1 downto 0) <= M00_AXI_rresp(1 downto 0);
  s00_couplers_to_axi_cpu_interconnect_RVALID <= M00_AXI_rvalid;
  s00_couplers_to_axi_cpu_interconnect_WREADY <= M00_AXI_wready;
s00_couplers: entity work.s00_couplers_imp_WZLZH6
     port map (
      M_ACLK => axi_cpu_interconnect_ACLK_net,
      M_ARESETN => axi_cpu_interconnect_ARESETN_net,
      M_AXI_araddr(15 downto 0) => s00_couplers_to_axi_cpu_interconnect_ARADDR(15 downto 0),
      M_AXI_arready => s00_couplers_to_axi_cpu_interconnect_ARREADY,
      M_AXI_arvalid => s00_couplers_to_axi_cpu_interconnect_ARVALID,
      M_AXI_awaddr(15 downto 0) => s00_couplers_to_axi_cpu_interconnect_AWADDR(15 downto 0),
      M_AXI_awready => s00_couplers_to_axi_cpu_interconnect_AWREADY,
      M_AXI_awvalid => s00_couplers_to_axi_cpu_interconnect_AWVALID,
      M_AXI_bready => s00_couplers_to_axi_cpu_interconnect_BREADY,
      M_AXI_bresp(1 downto 0) => s00_couplers_to_axi_cpu_interconnect_BRESP(1 downto 0),
      M_AXI_bvalid => s00_couplers_to_axi_cpu_interconnect_BVALID,
      M_AXI_rdata(31 downto 0) => s00_couplers_to_axi_cpu_interconnect_RDATA(31 downto 0),
      M_AXI_rready => s00_couplers_to_axi_cpu_interconnect_RREADY,
      M_AXI_rresp(1 downto 0) => s00_couplers_to_axi_cpu_interconnect_RRESP(1 downto 0),
      M_AXI_rvalid => s00_couplers_to_axi_cpu_interconnect_RVALID,
      M_AXI_wdata(31 downto 0) => s00_couplers_to_axi_cpu_interconnect_WDATA(31 downto 0),
      M_AXI_wready => s00_couplers_to_axi_cpu_interconnect_WREADY,
      M_AXI_wstrb(3 downto 0) => s00_couplers_to_axi_cpu_interconnect_WSTRB(3 downto 0),
      M_AXI_wvalid => s00_couplers_to_axi_cpu_interconnect_WVALID,
      S_ACLK => S00_ACLK_1,
      S_ARESETN => S00_ARESETN_1,
      S_AXI_araddr(39 downto 0) => axi_cpu_interconnect_to_s00_couplers_ARADDR(39 downto 0),
      S_AXI_arburst(1 downto 0) => axi_cpu_interconnect_to_s00_couplers_ARBURST(1 downto 0),
      S_AXI_arcache(3 downto 0) => axi_cpu_interconnect_to_s00_couplers_ARCACHE(3 downto 0),
      S_AXI_arid(15 downto 0) => axi_cpu_interconnect_to_s00_couplers_ARID(15 downto 0),
      S_AXI_arlen(7 downto 0) => axi_cpu_interconnect_to_s00_couplers_ARLEN(7 downto 0),
      S_AXI_arlock => axi_cpu_interconnect_to_s00_couplers_ARLOCK,
      S_AXI_arprot(2 downto 0) => axi_cpu_interconnect_to_s00_couplers_ARPROT(2 downto 0),
      S_AXI_arqos(3 downto 0) => axi_cpu_interconnect_to_s00_couplers_ARQOS(3 downto 0),
      S_AXI_arready => axi_cpu_interconnect_to_s00_couplers_ARREADY,
      S_AXI_arsize(2 downto 0) => axi_cpu_interconnect_to_s00_couplers_ARSIZE(2 downto 0),
      S_AXI_aruser(15 downto 0) => axi_cpu_interconnect_to_s00_couplers_ARUSER(15 downto 0),
      S_AXI_arvalid => axi_cpu_interconnect_to_s00_couplers_ARVALID,
      S_AXI_awaddr(39 downto 0) => axi_cpu_interconnect_to_s00_couplers_AWADDR(39 downto 0),
      S_AXI_awburst(1 downto 0) => axi_cpu_interconnect_to_s00_couplers_AWBURST(1 downto 0),
      S_AXI_awcache(3 downto 0) => axi_cpu_interconnect_to_s00_couplers_AWCACHE(3 downto 0),
      S_AXI_awid(15 downto 0) => axi_cpu_interconnect_to_s00_couplers_AWID(15 downto 0),
      S_AXI_awlen(7 downto 0) => axi_cpu_interconnect_to_s00_couplers_AWLEN(7 downto 0),
      S_AXI_awlock => axi_cpu_interconnect_to_s00_couplers_AWLOCK,
      S_AXI_awprot(2 downto 0) => axi_cpu_interconnect_to_s00_couplers_AWPROT(2 downto 0),
      S_AXI_awqos(3 downto 0) => axi_cpu_interconnect_to_s00_couplers_AWQOS(3 downto 0),
      S_AXI_awready => axi_cpu_interconnect_to_s00_couplers_AWREADY,
      S_AXI_awsize(2 downto 0) => axi_cpu_interconnect_to_s00_couplers_AWSIZE(2 downto 0),
      S_AXI_awuser(15 downto 0) => axi_cpu_interconnect_to_s00_couplers_AWUSER(15 downto 0),
      S_AXI_awvalid => axi_cpu_interconnect_to_s00_couplers_AWVALID,
      S_AXI_bid(15 downto 0) => axi_cpu_interconnect_to_s00_couplers_BID(15 downto 0),
      S_AXI_bready => axi_cpu_interconnect_to_s00_couplers_BREADY,
      S_AXI_bresp(1 downto 0) => axi_cpu_interconnect_to_s00_couplers_BRESP(1 downto 0),
      S_AXI_bvalid => axi_cpu_interconnect_to_s00_couplers_BVALID,
      S_AXI_rdata(127 downto 0) => axi_cpu_interconnect_to_s00_couplers_RDATA(127 downto 0),
      S_AXI_rid(15 downto 0) => axi_cpu_interconnect_to_s00_couplers_RID(15 downto 0),
      S_AXI_rlast => axi_cpu_interconnect_to_s00_couplers_RLAST,
      S_AXI_rready => axi_cpu_interconnect_to_s00_couplers_RREADY,
      S_AXI_rresp(1 downto 0) => axi_cpu_interconnect_to_s00_couplers_RRESP(1 downto 0),
      S_AXI_rvalid => axi_cpu_interconnect_to_s00_couplers_RVALID,
      S_AXI_wdata(127 downto 0) => axi_cpu_interconnect_to_s00_couplers_WDATA(127 downto 0),
      S_AXI_wlast => axi_cpu_interconnect_to_s00_couplers_WLAST,
      S_AXI_wready => axi_cpu_interconnect_to_s00_couplers_WREADY,
      S_AXI_wstrb(15 downto 0) => axi_cpu_interconnect_to_s00_couplers_WSTRB(15 downto 0),
      S_AXI_wvalid => axi_cpu_interconnect_to_s00_couplers_WVALID
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system is
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of system : entity is "system,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=system,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=14,numReposBlks=12,numNonXlnxBlks=0,numHierBlks=2,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=None}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of system : entity is "system.hwdef";
end system;

architecture STRUCTURE of system is
  component system_const_intr_concat_gnd_0 is
  port (
    dout : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component system_const_intr_concat_gnd_0;
  component system_core_clkwiz_0 is
  port (
    resetn : in STD_LOGIC;
    clk_in1 : in STD_LOGIC;
    clk_out1 : out STD_LOGIC;
    locked : out STD_LOGIC
  );
  end component system_core_clkwiz_0;
  component system_intr_concat_0 is
  port (
    In0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In1 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In2 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In3 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In4 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In5 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In6 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In7 : in STD_LOGIC_VECTOR ( 0 to 0 );
    dout : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  end component system_intr_concat_0;
  component system_sys_100m_rstgen_0 is
  port (
    slowest_sync_clk : in STD_LOGIC;
    ext_reset_in : in STD_LOGIC;
    aux_reset_in : in STD_LOGIC;
    mb_debug_sys_rst : in STD_LOGIC;
    dcm_locked : in STD_LOGIC;
    mb_reset : out STD_LOGIC;
    bus_struct_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    interconnect_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component system_sys_100m_rstgen_0;
  component system_sys_core_rstgen_0 is
  port (
    slowest_sync_clk : in STD_LOGIC;
    ext_reset_in : in STD_LOGIC;
    aux_reset_in : in STD_LOGIC;
    mb_debug_sys_rst : in STD_LOGIC;
    dcm_locked : in STD_LOGIC;
    mb_reset : out STD_LOGIC;
    bus_struct_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    interconnect_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component system_sys_core_rstgen_0;
  component system_sys_cpu_0 is
  port (
    maxihpm0_fpd_aclk : in STD_LOGIC;
    maxigp0_awid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    maxigp0_awaddr : out STD_LOGIC_VECTOR ( 39 downto 0 );
    maxigp0_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    maxigp0_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    maxigp0_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    maxigp0_awlock : out STD_LOGIC;
    maxigp0_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    maxigp0_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    maxigp0_awvalid : out STD_LOGIC;
    maxigp0_awuser : out STD_LOGIC_VECTOR ( 15 downto 0 );
    maxigp0_awready : in STD_LOGIC;
    maxigp0_wdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    maxigp0_wstrb : out STD_LOGIC_VECTOR ( 15 downto 0 );
    maxigp0_wlast : out STD_LOGIC;
    maxigp0_wvalid : out STD_LOGIC;
    maxigp0_wready : in STD_LOGIC;
    maxigp0_bid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    maxigp0_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    maxigp0_bvalid : in STD_LOGIC;
    maxigp0_bready : out STD_LOGIC;
    maxigp0_arid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    maxigp0_araddr : out STD_LOGIC_VECTOR ( 39 downto 0 );
    maxigp0_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    maxigp0_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    maxigp0_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    maxigp0_arlock : out STD_LOGIC;
    maxigp0_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    maxigp0_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    maxigp0_arvalid : out STD_LOGIC;
    maxigp0_aruser : out STD_LOGIC_VECTOR ( 15 downto 0 );
    maxigp0_arready : in STD_LOGIC;
    maxigp0_rid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    maxigp0_rdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    maxigp0_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    maxigp0_rlast : in STD_LOGIC;
    maxigp0_rvalid : in STD_LOGIC;
    maxigp0_rready : out STD_LOGIC;
    maxigp0_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    maxigp0_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    pl_ps_irq0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    pl_resetn0 : out STD_LOGIC;
    pl_clk0 : out STD_LOGIC
  );
  end component system_sys_cpu_0;
  component system_Controlle_ip_0_0 is
  port (
    IPCORE_CLK : in STD_LOGIC;
    IPCORE_RESETN : in STD_LOGIC;
    AXI4_Lite_ACLK : in STD_LOGIC;
    AXI4_Lite_ARESETN : in STD_LOGIC;
    AXI4_Lite_AWADDR : in STD_LOGIC_VECTOR ( 15 downto 0 );
    AXI4_Lite_AWVALID : in STD_LOGIC;
    AXI4_Lite_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    AXI4_Lite_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    AXI4_Lite_WVALID : in STD_LOGIC;
    AXI4_Lite_BREADY : in STD_LOGIC;
    AXI4_Lite_ARADDR : in STD_LOGIC_VECTOR ( 15 downto 0 );
    AXI4_Lite_ARVALID : in STD_LOGIC;
    AXI4_Lite_RREADY : in STD_LOGIC;
    AXI4_Lite_AWREADY : out STD_LOGIC;
    AXI4_Lite_WREADY : out STD_LOGIC;
    AXI4_Lite_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    AXI4_Lite_BVALID : out STD_LOGIC;
    AXI4_Lite_ARREADY : out STD_LOGIC;
    AXI4_Lite_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    AXI4_Lite_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    AXI4_Lite_RVALID : out STD_LOGIC
  );
  end component system_Controlle_ip_0_0;
  signal axi_cpu_interconnect_M00_AXI_ARADDR : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_M00_AXI_ARREADY : STD_LOGIC;
  signal axi_cpu_interconnect_M00_AXI_ARVALID : STD_LOGIC;
  signal axi_cpu_interconnect_M00_AXI_AWADDR : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_M00_AXI_AWREADY : STD_LOGIC;
  signal axi_cpu_interconnect_M00_AXI_AWVALID : STD_LOGIC;
  signal axi_cpu_interconnect_M00_AXI_BREADY : STD_LOGIC;
  signal axi_cpu_interconnect_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_cpu_interconnect_M00_AXI_BVALID : STD_LOGIC;
  signal axi_cpu_interconnect_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_cpu_interconnect_M00_AXI_RREADY : STD_LOGIC;
  signal axi_cpu_interconnect_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_cpu_interconnect_M00_AXI_RVALID : STD_LOGIC;
  signal axi_cpu_interconnect_M00_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_cpu_interconnect_M00_AXI_WREADY : STD_LOGIC;
  signal axi_cpu_interconnect_M00_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_cpu_interconnect_M00_AXI_WVALID : STD_LOGIC;
  signal axi_cpu_interconnect_s00_axi_ARADDR : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal axi_cpu_interconnect_s00_axi_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_cpu_interconnect_s00_axi_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_cpu_interconnect_s00_axi_ARID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_s00_axi_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal axi_cpu_interconnect_s00_axi_ARLOCK : STD_LOGIC;
  signal axi_cpu_interconnect_s00_axi_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_cpu_interconnect_s00_axi_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_cpu_interconnect_s00_axi_ARREADY : STD_LOGIC;
  signal axi_cpu_interconnect_s00_axi_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_cpu_interconnect_s00_axi_ARUSER : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_s00_axi_ARVALID : STD_LOGIC;
  signal axi_cpu_interconnect_s00_axi_AWADDR : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal axi_cpu_interconnect_s00_axi_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_cpu_interconnect_s00_axi_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_cpu_interconnect_s00_axi_AWID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_s00_axi_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal axi_cpu_interconnect_s00_axi_AWLOCK : STD_LOGIC;
  signal axi_cpu_interconnect_s00_axi_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_cpu_interconnect_s00_axi_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_cpu_interconnect_s00_axi_AWREADY : STD_LOGIC;
  signal axi_cpu_interconnect_s00_axi_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_cpu_interconnect_s00_axi_AWUSER : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_s00_axi_AWVALID : STD_LOGIC;
  signal axi_cpu_interconnect_s00_axi_BID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_s00_axi_BREADY : STD_LOGIC;
  signal axi_cpu_interconnect_s00_axi_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_cpu_interconnect_s00_axi_BVALID : STD_LOGIC;
  signal axi_cpu_interconnect_s00_axi_RDATA : STD_LOGIC_VECTOR ( 127 downto 0 );
  signal axi_cpu_interconnect_s00_axi_RID : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_s00_axi_RLAST : STD_LOGIC;
  signal axi_cpu_interconnect_s00_axi_RREADY : STD_LOGIC;
  signal axi_cpu_interconnect_s00_axi_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_cpu_interconnect_s00_axi_RVALID : STD_LOGIC;
  signal axi_cpu_interconnect_s00_axi_WDATA : STD_LOGIC_VECTOR ( 127 downto 0 );
  signal axi_cpu_interconnect_s00_axi_WLAST : STD_LOGIC;
  signal axi_cpu_interconnect_s00_axi_WREADY : STD_LOGIC;
  signal axi_cpu_interconnect_s00_axi_WSTRB : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal axi_cpu_interconnect_s00_axi_WVALID : STD_LOGIC;
  signal \^const_intr_concat_gnd\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal core_clkwiz_locked_net : STD_LOGIC;
  signal intr_concat_dout : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal proc_100m_resetn : STD_LOGIC;
  signal sys_100m_clk : STD_LOGIC;
  signal sys_100m_resetn : STD_LOGIC_VECTOR ( 0 to 0 );
  signal sys_core_clk : STD_LOGIC;
  signal sys_core_resetn : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_sys_100m_rstgen_mb_reset_UNCONNECTED : STD_LOGIC;
  signal NLW_sys_100m_rstgen_bus_struct_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_sys_100m_rstgen_interconnect_aresetn_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_sys_100m_rstgen_peripheral_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_sys_core_rstgen_mb_reset_UNCONNECTED : STD_LOGIC;
  signal NLW_sys_core_rstgen_bus_struct_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_sys_core_rstgen_interconnect_aresetn_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_sys_core_rstgen_peripheral_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
begin
Controlle_ip_0: component system_Controlle_ip_0_0
     port map (
      AXI4_Lite_ACLK => sys_core_clk,
      AXI4_Lite_ARADDR(15 downto 0) => axi_cpu_interconnect_M00_AXI_ARADDR(15 downto 0),
      AXI4_Lite_ARESETN => sys_core_resetn(0),
      AXI4_Lite_ARREADY => axi_cpu_interconnect_M00_AXI_ARREADY,
      AXI4_Lite_ARVALID => axi_cpu_interconnect_M00_AXI_ARVALID,
      AXI4_Lite_AWADDR(15 downto 0) => axi_cpu_interconnect_M00_AXI_AWADDR(15 downto 0),
      AXI4_Lite_AWREADY => axi_cpu_interconnect_M00_AXI_AWREADY,
      AXI4_Lite_AWVALID => axi_cpu_interconnect_M00_AXI_AWVALID,
      AXI4_Lite_BREADY => axi_cpu_interconnect_M00_AXI_BREADY,
      AXI4_Lite_BRESP(1 downto 0) => axi_cpu_interconnect_M00_AXI_BRESP(1 downto 0),
      AXI4_Lite_BVALID => axi_cpu_interconnect_M00_AXI_BVALID,
      AXI4_Lite_RDATA(31 downto 0) => axi_cpu_interconnect_M00_AXI_RDATA(31 downto 0),
      AXI4_Lite_RREADY => axi_cpu_interconnect_M00_AXI_RREADY,
      AXI4_Lite_RRESP(1 downto 0) => axi_cpu_interconnect_M00_AXI_RRESP(1 downto 0),
      AXI4_Lite_RVALID => axi_cpu_interconnect_M00_AXI_RVALID,
      AXI4_Lite_WDATA(31 downto 0) => axi_cpu_interconnect_M00_AXI_WDATA(31 downto 0),
      AXI4_Lite_WREADY => axi_cpu_interconnect_M00_AXI_WREADY,
      AXI4_Lite_WSTRB(3 downto 0) => axi_cpu_interconnect_M00_AXI_WSTRB(3 downto 0),
      AXI4_Lite_WVALID => axi_cpu_interconnect_M00_AXI_WVALID,
      IPCORE_CLK => sys_core_clk,
      IPCORE_RESETN => sys_core_resetn(0)
    );
axi_cpu_interconnect: entity work.system_axi_cpu_interconnect_0
     port map (
      ACLK => sys_100m_clk,
      ARESETN => sys_100m_resetn(0),
      M00_ACLK => sys_core_clk,
      M00_ARESETN => sys_core_resetn(0),
      M00_AXI_araddr(15 downto 0) => axi_cpu_interconnect_M00_AXI_ARADDR(15 downto 0),
      M00_AXI_arready => axi_cpu_interconnect_M00_AXI_ARREADY,
      M00_AXI_arvalid => axi_cpu_interconnect_M00_AXI_ARVALID,
      M00_AXI_awaddr(15 downto 0) => axi_cpu_interconnect_M00_AXI_AWADDR(15 downto 0),
      M00_AXI_awready => axi_cpu_interconnect_M00_AXI_AWREADY,
      M00_AXI_awvalid => axi_cpu_interconnect_M00_AXI_AWVALID,
      M00_AXI_bready => axi_cpu_interconnect_M00_AXI_BREADY,
      M00_AXI_bresp(1 downto 0) => axi_cpu_interconnect_M00_AXI_BRESP(1 downto 0),
      M00_AXI_bvalid => axi_cpu_interconnect_M00_AXI_BVALID,
      M00_AXI_rdata(31 downto 0) => axi_cpu_interconnect_M00_AXI_RDATA(31 downto 0),
      M00_AXI_rready => axi_cpu_interconnect_M00_AXI_RREADY,
      M00_AXI_rresp(1 downto 0) => axi_cpu_interconnect_M00_AXI_RRESP(1 downto 0),
      M00_AXI_rvalid => axi_cpu_interconnect_M00_AXI_RVALID,
      M00_AXI_wdata(31 downto 0) => axi_cpu_interconnect_M00_AXI_WDATA(31 downto 0),
      M00_AXI_wready => axi_cpu_interconnect_M00_AXI_WREADY,
      M00_AXI_wstrb(3 downto 0) => axi_cpu_interconnect_M00_AXI_WSTRB(3 downto 0),
      M00_AXI_wvalid => axi_cpu_interconnect_M00_AXI_WVALID,
      S00_ACLK => sys_100m_clk,
      S00_ARESETN => sys_100m_resetn(0),
      S00_AXI_araddr(39 downto 0) => axi_cpu_interconnect_s00_axi_ARADDR(39 downto 0),
      S00_AXI_arburst(1 downto 0) => axi_cpu_interconnect_s00_axi_ARBURST(1 downto 0),
      S00_AXI_arcache(3 downto 0) => axi_cpu_interconnect_s00_axi_ARCACHE(3 downto 0),
      S00_AXI_arid(15 downto 0) => axi_cpu_interconnect_s00_axi_ARID(15 downto 0),
      S00_AXI_arlen(7 downto 0) => axi_cpu_interconnect_s00_axi_ARLEN(7 downto 0),
      S00_AXI_arlock => axi_cpu_interconnect_s00_axi_ARLOCK,
      S00_AXI_arprot(2 downto 0) => axi_cpu_interconnect_s00_axi_ARPROT(2 downto 0),
      S00_AXI_arqos(3 downto 0) => axi_cpu_interconnect_s00_axi_ARQOS(3 downto 0),
      S00_AXI_arready => axi_cpu_interconnect_s00_axi_ARREADY,
      S00_AXI_arsize(2 downto 0) => axi_cpu_interconnect_s00_axi_ARSIZE(2 downto 0),
      S00_AXI_aruser(15 downto 0) => axi_cpu_interconnect_s00_axi_ARUSER(15 downto 0),
      S00_AXI_arvalid => axi_cpu_interconnect_s00_axi_ARVALID,
      S00_AXI_awaddr(39 downto 0) => axi_cpu_interconnect_s00_axi_AWADDR(39 downto 0),
      S00_AXI_awburst(1 downto 0) => axi_cpu_interconnect_s00_axi_AWBURST(1 downto 0),
      S00_AXI_awcache(3 downto 0) => axi_cpu_interconnect_s00_axi_AWCACHE(3 downto 0),
      S00_AXI_awid(15 downto 0) => axi_cpu_interconnect_s00_axi_AWID(15 downto 0),
      S00_AXI_awlen(7 downto 0) => axi_cpu_interconnect_s00_axi_AWLEN(7 downto 0),
      S00_AXI_awlock => axi_cpu_interconnect_s00_axi_AWLOCK,
      S00_AXI_awprot(2 downto 0) => axi_cpu_interconnect_s00_axi_AWPROT(2 downto 0),
      S00_AXI_awqos(3 downto 0) => axi_cpu_interconnect_s00_axi_AWQOS(3 downto 0),
      S00_AXI_awready => axi_cpu_interconnect_s00_axi_AWREADY,
      S00_AXI_awsize(2 downto 0) => axi_cpu_interconnect_s00_axi_AWSIZE(2 downto 0),
      S00_AXI_awuser(15 downto 0) => axi_cpu_interconnect_s00_axi_AWUSER(15 downto 0),
      S00_AXI_awvalid => axi_cpu_interconnect_s00_axi_AWVALID,
      S00_AXI_bid(15 downto 0) => axi_cpu_interconnect_s00_axi_BID(15 downto 0),
      S00_AXI_bready => axi_cpu_interconnect_s00_axi_BREADY,
      S00_AXI_bresp(1 downto 0) => axi_cpu_interconnect_s00_axi_BRESP(1 downto 0),
      S00_AXI_bvalid => axi_cpu_interconnect_s00_axi_BVALID,
      S00_AXI_rdata(127 downto 0) => axi_cpu_interconnect_s00_axi_RDATA(127 downto 0),
      S00_AXI_rid(15 downto 0) => axi_cpu_interconnect_s00_axi_RID(15 downto 0),
      S00_AXI_rlast => axi_cpu_interconnect_s00_axi_RLAST,
      S00_AXI_rready => axi_cpu_interconnect_s00_axi_RREADY,
      S00_AXI_rresp(1 downto 0) => axi_cpu_interconnect_s00_axi_RRESP(1 downto 0),
      S00_AXI_rvalid => axi_cpu_interconnect_s00_axi_RVALID,
      S00_AXI_wdata(127 downto 0) => axi_cpu_interconnect_s00_axi_WDATA(127 downto 0),
      S00_AXI_wlast => axi_cpu_interconnect_s00_axi_WLAST,
      S00_AXI_wready => axi_cpu_interconnect_s00_axi_WREADY,
      S00_AXI_wstrb(15 downto 0) => axi_cpu_interconnect_s00_axi_WSTRB(15 downto 0),
      S00_AXI_wvalid => axi_cpu_interconnect_s00_axi_WVALID
    );
const_intr_concat_gnd: component system_const_intr_concat_gnd_0
     port map (
      dout(0) => \^const_intr_concat_gnd\(0)
    );
core_clkwiz: component system_core_clkwiz_0
     port map (
      clk_in1 => sys_100m_clk,
      clk_out1 => sys_core_clk,
      locked => core_clkwiz_locked_net,
      resetn => proc_100m_resetn
    );
intr_concat: component system_intr_concat_0
     port map (
      In0(0) => \^const_intr_concat_gnd\(0),
      In1(0) => \^const_intr_concat_gnd\(0),
      In2(0) => \^const_intr_concat_gnd\(0),
      In3(0) => \^const_intr_concat_gnd\(0),
      In4(0) => \^const_intr_concat_gnd\(0),
      In5(0) => \^const_intr_concat_gnd\(0),
      In6(0) => \^const_intr_concat_gnd\(0),
      In7(0) => \^const_intr_concat_gnd\(0),
      dout(7 downto 0) => intr_concat_dout(7 downto 0)
    );
sys_100m_rstgen: component system_sys_100m_rstgen_0
     port map (
      aux_reset_in => '1',
      bus_struct_reset(0) => NLW_sys_100m_rstgen_bus_struct_reset_UNCONNECTED(0),
      dcm_locked => '1',
      ext_reset_in => proc_100m_resetn,
      interconnect_aresetn(0) => NLW_sys_100m_rstgen_interconnect_aresetn_UNCONNECTED(0),
      mb_debug_sys_rst => '0',
      mb_reset => NLW_sys_100m_rstgen_mb_reset_UNCONNECTED,
      peripheral_aresetn(0) => sys_100m_resetn(0),
      peripheral_reset(0) => NLW_sys_100m_rstgen_peripheral_reset_UNCONNECTED(0),
      slowest_sync_clk => sys_100m_clk
    );
sys_core_rstgen: component system_sys_core_rstgen_0
     port map (
      aux_reset_in => '1',
      bus_struct_reset(0) => NLW_sys_core_rstgen_bus_struct_reset_UNCONNECTED(0),
      dcm_locked => core_clkwiz_locked_net,
      ext_reset_in => proc_100m_resetn,
      interconnect_aresetn(0) => NLW_sys_core_rstgen_interconnect_aresetn_UNCONNECTED(0),
      mb_debug_sys_rst => '0',
      mb_reset => NLW_sys_core_rstgen_mb_reset_UNCONNECTED,
      peripheral_aresetn(0) => sys_core_resetn(0),
      peripheral_reset(0) => NLW_sys_core_rstgen_peripheral_reset_UNCONNECTED(0),
      slowest_sync_clk => sys_core_clk
    );
sys_cpu: component system_sys_cpu_0
     port map (
      maxigp0_araddr(39 downto 0) => axi_cpu_interconnect_s00_axi_ARADDR(39 downto 0),
      maxigp0_arburst(1 downto 0) => axi_cpu_interconnect_s00_axi_ARBURST(1 downto 0),
      maxigp0_arcache(3 downto 0) => axi_cpu_interconnect_s00_axi_ARCACHE(3 downto 0),
      maxigp0_arid(15 downto 0) => axi_cpu_interconnect_s00_axi_ARID(15 downto 0),
      maxigp0_arlen(7 downto 0) => axi_cpu_interconnect_s00_axi_ARLEN(7 downto 0),
      maxigp0_arlock => axi_cpu_interconnect_s00_axi_ARLOCK,
      maxigp0_arprot(2 downto 0) => axi_cpu_interconnect_s00_axi_ARPROT(2 downto 0),
      maxigp0_arqos(3 downto 0) => axi_cpu_interconnect_s00_axi_ARQOS(3 downto 0),
      maxigp0_arready => axi_cpu_interconnect_s00_axi_ARREADY,
      maxigp0_arsize(2 downto 0) => axi_cpu_interconnect_s00_axi_ARSIZE(2 downto 0),
      maxigp0_aruser(15 downto 0) => axi_cpu_interconnect_s00_axi_ARUSER(15 downto 0),
      maxigp0_arvalid => axi_cpu_interconnect_s00_axi_ARVALID,
      maxigp0_awaddr(39 downto 0) => axi_cpu_interconnect_s00_axi_AWADDR(39 downto 0),
      maxigp0_awburst(1 downto 0) => axi_cpu_interconnect_s00_axi_AWBURST(1 downto 0),
      maxigp0_awcache(3 downto 0) => axi_cpu_interconnect_s00_axi_AWCACHE(3 downto 0),
      maxigp0_awid(15 downto 0) => axi_cpu_interconnect_s00_axi_AWID(15 downto 0),
      maxigp0_awlen(7 downto 0) => axi_cpu_interconnect_s00_axi_AWLEN(7 downto 0),
      maxigp0_awlock => axi_cpu_interconnect_s00_axi_AWLOCK,
      maxigp0_awprot(2 downto 0) => axi_cpu_interconnect_s00_axi_AWPROT(2 downto 0),
      maxigp0_awqos(3 downto 0) => axi_cpu_interconnect_s00_axi_AWQOS(3 downto 0),
      maxigp0_awready => axi_cpu_interconnect_s00_axi_AWREADY,
      maxigp0_awsize(2 downto 0) => axi_cpu_interconnect_s00_axi_AWSIZE(2 downto 0),
      maxigp0_awuser(15 downto 0) => axi_cpu_interconnect_s00_axi_AWUSER(15 downto 0),
      maxigp0_awvalid => axi_cpu_interconnect_s00_axi_AWVALID,
      maxigp0_bid(15 downto 0) => axi_cpu_interconnect_s00_axi_BID(15 downto 0),
      maxigp0_bready => axi_cpu_interconnect_s00_axi_BREADY,
      maxigp0_bresp(1 downto 0) => axi_cpu_interconnect_s00_axi_BRESP(1 downto 0),
      maxigp0_bvalid => axi_cpu_interconnect_s00_axi_BVALID,
      maxigp0_rdata(127 downto 0) => axi_cpu_interconnect_s00_axi_RDATA(127 downto 0),
      maxigp0_rid(15 downto 0) => axi_cpu_interconnect_s00_axi_RID(15 downto 0),
      maxigp0_rlast => axi_cpu_interconnect_s00_axi_RLAST,
      maxigp0_rready => axi_cpu_interconnect_s00_axi_RREADY,
      maxigp0_rresp(1 downto 0) => axi_cpu_interconnect_s00_axi_RRESP(1 downto 0),
      maxigp0_rvalid => axi_cpu_interconnect_s00_axi_RVALID,
      maxigp0_wdata(127 downto 0) => axi_cpu_interconnect_s00_axi_WDATA(127 downto 0),
      maxigp0_wlast => axi_cpu_interconnect_s00_axi_WLAST,
      maxigp0_wready => axi_cpu_interconnect_s00_axi_WREADY,
      maxigp0_wstrb(15 downto 0) => axi_cpu_interconnect_s00_axi_WSTRB(15 downto 0),
      maxigp0_wvalid => axi_cpu_interconnect_s00_axi_WVALID,
      maxihpm0_fpd_aclk => sys_100m_clk,
      pl_clk0 => sys_100m_clk,
      pl_ps_irq0(7 downto 0) => intr_concat_dout(7 downto 0),
      pl_resetn0 => proc_100m_resetn
    );
end STRUCTURE;
