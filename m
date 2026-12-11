Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950922;
	b=sYc9E+XjjInwYdklTCr3/3LQWyePq1newhhQtutkaxEbUFp3nl1Whu4ezeLIcvwUcLHy
	 R3jGtMwG7TF+86zklspuyLhbc/h1on/mcltJEYyyYSGPdPWP7tquikzeqQ+M+XYgOzjQx
	 J5xvbVilRn183S7fCArHehqymlFvk/54yUZ2GkQlwRyNcYu14ev6Dk6sh6Ee0M61cTY02
	 Hx79A3YBsbxEq1pcFY7ws6z2DP/FUX0iJeO8ufrGF5n8yod5+cfSWF2nCyE0SGykO+oHS
	 x5JuJh1loEG2ThAnQ52xcsA4b5L9R1rNUNR8Iyie3mGo5WMYlblVRsgS8nY70QGh6Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950922;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=FTlWR6sMC+VavTmy+iOrU2DlEDW22Nb2x5ynDm+lYlw=;
	b=ftOVjTWpFM78ar7wZF7bepnZuou81vLf/I3YWjfdFR+374USFRN7AYXileBxSEq1BrE4
	 WpLlNw7hZ8c7zIsR236ceYqAlAW1Md34NsxTk4UoY7sXO5vLHo5/xrrbNDcWF+r+GO9lC
	 N7/hn0s/dL3cYTecFkCnfRS+bG28Kt4PY0yCKuxd8OtPpaLvmb+BHy0UwOCeaHlzZibQ9
	 oJK1s7gPzTMdYeEdWjz72R9aL8poZQQMwwTBgNLZRu5kcdOrrK50IE2SJJ/Pzkw8UmB0S
	 v/WZy7ucOm1bcx+sbJIfN8F+tSsNMa+C4OFE6fx7xF69ssr/QWpIQ8K8WHRq0gEFxyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=mqI7ogFr;
	arc=none smtp.remote-ip=66.163.184.44
Received: from sonic317-33.consmr.mail.ne1.yahoo.com (sonic317-33.consmr.mail.ne1.yahoo.com [66.163.184.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B08606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=mqI7ogFr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950921; bh=FTlWR6sMC+VavTmy+iOrU2DlEDW22Nb2x5ynDm+lYlw=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=mqI7ogFrDtmytHEuibHs28ZDNLcAQ4FpWMXngcMWUs+JE0X5kgxPLVpebdgLvmhg5sv7g9ypm4L
 K2tP3M7lX2Sl+5dn+imQX3meNVgmptGfE7O+wCiFigVV7JH/UWMVlWWmpZZZtCl+ZbYqJa7VXz9Nh
 tIxUiY19PX7ZpTTdw4azWX+JugSlNuoRfovU4WCoERCFcz3/GNQfJdjrK3YWrFBSTMs1oxh7FVASD
 WUwKnYCjyIa96qSbnx9WC/cODKnjP6lgxbrQpAa2b7e9nwXqFv+mxnu09uUb22gD48cLb4q1mL3oq
 OzcyrtcXtj72PaE1CR9TGpOsPtvZRrI2cvMw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950921; bh=Ej3mGZDEfQuTDiK47sUw6cJgc5DiKvO1G5EWC0Z3vRl=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=CbhHvKlM7INgXtwRKZtYIUCgSM+
 12lRM9E+epvGEXxkKHXdNhxp+o2zoOwxY1B6FazBJHgUFjZKta1a9m6gnOT84H4rFirGJryBAUwjh
 01RJTWOb1gVkSivHi5O1rWKo6BrOZdXFQqZGEuoPJAzyCTWF5HUhFT3zgBU7KsxB1ROFRG3fzwb98
 izbO2c7uJX2ryhN0oAuotzJgTpNIyOJpYh8Y2CHLI9D7tjLGLH58hOql+PULJoQM/h++PKhOfRyu6
 hfKk5p2WzN975gunnKl4xhZF1JF7PH8ziwWKGYSoLoV69jSkFm7pACoYwhL7cWYhoKn0c27xaOn3q
 uaI1J+A==
X-YMail-OSG: nGEzpyYVM1k.DQmvnptzYW.eT2_t7ALhpgtuiprFdHQuHBOadXSI5.62ac5rRxH
 hTZVTU1Gu4z29H4tyJVSDg_kqGtbuU2rDHHUs5Jepw9BRlhq1azS.UiVe_FkvFCJus60s8rf5K0K
 iO9nzLhp75wOCseQvRmZ7uDSqo_mgWpvQ3PVvBn3X.FxfO8PrBDH_6DsOl7bHzyTQepcuCSMHEzw
 5eNQMoiHpvlpIW_cxfgJDEtEAh6eWGHuzI1g7wYSLSFwwwRcF9pyWpsYe2uRANTFYcMLhbWhcykc
 N8HXDmRwAq17p1x8YLaJPfcUJOopJelNgOa7UVzGoYjW5lYByGt97bCeP3OnUUMbDE7PmVSHusyS
 wbMXI5Pwc4wz23k82Ce5GvsogSa._nkMlt._D4N51RH7VuR.muEb5JSiZzioPRIhdq8SAd3EUcFL
 mpbqMbPyNBUrfLczNrkKiHraYKss.MfjWGVjlWcchiVRcK_qpw18aAZueoSTHitoZoNqVn6gfuX3
 fIvim4Kfm2acSuQUli6Ntg.uV_QY24nwrUvEEfMvxOnH.7Sr8gzYYKenA2EBTxLV355cAXYaRHxv
 oA2Gj03NDsyAsG.QSIE3Eg72D3B4FpcfdsB1QzROWWA9zBN3VOZYtywMZIPpuB4m7ZEFeu.UlMrx
 MhjPC_gbG_hHhUJ4.OSU9tPIdmkEFQTzbi_DPPQrTjjndeC3Gkr19iV4DYbpnvZ8NPczx8SfRoYM
 qKXPnwxLA2llZiaCqVjitsWdFYPCXwlltIzc2Vx6.yWF73Ft36JQUC956ktZpChn8haVoEU35k4j
 cE3KnyPOlQy3ryjfTcW7JWFNJyNfSowQ2nTL_cBoilaGxX5xbV.3QJpPcc95xcDi0_tnwEZdz9Rs
 mfufkdhfpSxZmM3K03lM0twWDWiLF_ZpHWzhcBjjZOXtaOrVqR8bTiOJOR1CiEfHaLSmN7edKrwe
 TJG7KmnRdryJr_eYUEdsux0..rj40vYE3BNj874bDFoNTwuiHIAOg4QmiSCwytz_UszHcRxbRzcs
 jdM4_ERolv1mTyvHzh9VNoy3UiVOnM8DqUeK8Osyz9Kf2BOLPKp9TBzNqTcLBMWSziQhEHQwpLhP
 dAf8c7QSQ6niICa0F2YG2jzq0nFFJO8eESwJfdTWMtAtBIb8AetC5W4I8kWQw9Ek4AeAB0qQ0_Mp
 JqQ9iP2uAdGGjPwT4R83fCgcjfrNqc60ki0PrM0Tgwg2gxgn1c2FWCmXxDsnDpaG_DNvxNwr8cS.
 W.7sjzABE49rs6MvVLwS48XQ5o9S.g1A3GJg8BzT3sZ96TWVvUvEySiwaPzY9wIW4mimFuo0vmR_
 gvf6y_xtgwAGUU30cHLSTsArX2gGClhQ.0GhuKeWoySOnwH5Nx__nJN_uj6s9m66YppVK8MHnuFg
 XzV9kW7ESfoclsqExIxfMdscDDptRwsKOXYdvcYtMG22wN9Gd_TEhneNrF7BUysQ7MkLN6XTjPko
 TDEBoshWHoQvWyVn.SrEqVf7wdtacRdmdmBjeV64TJZRyBEPV8nvyMwO3AxDowulBb7v8d.L_82P
 dc4opuQwdk_rV_6p_hXFgwiYVzOgH2lUHeYq0Sa5iBnmVrB6pfqZ_8YwGd0vO1T3YZerY0dd6jqP
 HAvQO8A4bukrej_TrJZEO02nkoimK9o0W60UCfx5aWxeQGn0DeOcYGtE1Bz3lilxLab6q2PFyUgH
 4YhBzyqW62qUY9stCufS_sDuWMgHBRjGp.3cHaAEGwtTSf6JPL0RjbpXmVglDnifYq7VoE601HVk
 bG6XYw_FrOPauaELkSciLoKa33Qp.9DHZbeaGxpLkMCMW9a3Fe3wnaS0ZO7wBeN.092eLIftTNC.
 nb08CACXz3B4E3u73szecOCtBb4MYk4OVuQUtFtjoFCOPeqpXMd.2DzUApBzllRuDzWAgtmTfFPo
 e7ffNx0xvjoD7BJkMFUg0hJuxNFcEd0BqOf5m03N.gSKJtPF9OqeQVb.I0zNegA7GVPbf9cfGlb9
 Cc8fUiWqor89nNc4j.veCAoE_cURk0M816XQ_QE7Xlkyh71VCwOYyJVIUrlP.CW.955DojQBnQ8l
 kUrZy63euAZmma3S4NpjiSH34rG4aLMNhCZd4874wQ_VihGY8.ckzZDNI547QlXknN8m4erpc5uD
 wiR7CTrGeRkaVDtw5Df_7EF7lDBohp3nLpJi1e9Rh12D61zGCOF9RJFZDDrNX_028V7Vbloiv9Z7
 RwaXenq7Z6j2FqhPh4bL7_Hv86Hg0dvYKFCWP3tuEJ5PT5.L62AkvGeJlfP47klFvbkewPcMMF6I
 dh1_A4zfOUIiUELikcbV8DjEgSKinxrX8eyzaB6.Pd4QJKHyr
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 7c935529-a6ad-4002-bce2-e45a59f8599b
Received: from sonic.gate.mail.ne1.yahoo.com by sonic317.consmr.mail.ne1.yahoo.com with HTTP; Fri, 11 Dec 2026 01:02:01 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID a6138e1116a1d2ee72ccf704a3a72f45;
          Fri, 11 Dec 2026 01:01:57 +0000 (UTC)
Message-ID: <4871a938-de6b-4209-a600-007957856ff5@yahoo.com>
Date: Fri, 11 Dec 2026 02:01:55 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH net-next v22 15/15] net: dsa: realtek: rtl8365mb: add support
 for RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <4ed49960-855f-4c31-b009-3ecb9ac7fb5e@yahoo.com>
Content-Language: pl
In-Reply-To: <4ed49960-855f-4c31-b009-3ecb9ac7fb5e@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27199 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Add the RTL8367S-VB (chip ID 0x6642, version 0x0010) to the chip table.
It is the first chip of family D, whose handling was added in the
preceding patches, so this is the patch that makes it reachable.

The chip exposes seven ports, numbered 0-4, 6 and 7, which port_mask in
its chip info describes, as for the other chips. The SGMII/HSGMII
SerDes sits on port 6 and the MII/TMII/RMII/RGMII interface on port 7,
as on family C, but the external interface indices are one lower (EXT0
and EXT1 instead of EXT1 and EXT2). rtl8365mb_family_d selects the
family D implementations added in the preceding patches: the force-mode
configuration, the VLAN 4k accessors, the PVID handling, the L2 entry
(de)serializers and the QoS priority numbering.

Unlike family C, rtl8365mb_family_d leaves jam_table unset (NULL), so no
family C initialization jam sequence is run during switch setup; the
subsystems touched by family D program their required registers
explicitly. This matches the vendor RTL8367D API, where
dal_rtl8367d_switch_init() returns without writing anything. Several
addresses of the family C jam table are other registers on family D
(0x1303-0x1305 and 0x13F9 port_macForceLinkExt, 0x13EB combo port
media, 0x09DA mirror leaky/keep, 0x18E0 RLDP). Tests on an EX511 v2
pass the same without the jam, although 20 of the 26 jam registers then
read differently than on an image that still writes it.

0x1200 and 0x0884, which the family C jam table sets, do not control
the maximum frame length on family D (0x1200 is the egress threshold
and IPG register there; 0x0884 does not exist in the vendor RTL8367D
register map). The frame length limit is taken from 0x088C.

The L2 learning limit is the same as on family C (2112 entries), as
given by the Realtek rtl8367 common API (rtl8367_common V1.4.2), so
RTL8365MB_LEARN_LIMIT_MAX needs no per-family handling; only its
comment is updated.

Tested on a TP-Link Archer AX55 v1 (RTL8367S-VB, CPU port over HSGMII
(2500base-x) to an IPQ5018) with bridge VLAN filtering and per-port
PVIDs, and on a TP-Link EX511 v2 (RTL8367S-VB, CPU port over 1G SGMII
to an IPQ5018). On the EX511 v2, jumbo frames up to MTU 8992 pass at 1G
with only 0x088C written (0x0883 = 0, 0x03FA = 0x0007 after reset). RGMII
mode and throughput above 1 Gbps on the SerDes port have not been tested.
See the cover letter for details.

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
---
 drivers/net/dsa/realtek/Kconfig          |  3 +-
 drivers/net/dsa/realtek/rtl8365mb.h      |  4 --
 drivers/net/dsa/realtek/rtl8365mb_main.c | 59 +++++++++++++++++++++---
 3 files changed, 55 insertions(+), 11 deletions(-)

diff --git a/drivers/net/dsa/realtek/Kconfig b/drivers/net/dsa/realtek/Kconfig
index f1530ba..e366632 100644
--- a/drivers/net/dsa/realtek/Kconfig
+++ b/drivers/net/dsa/realtek/Kconfig
@@ -35,7 +35,8 @@ config NET_DSA_REALTEK_RTL8365MB
 	depends on NET_DSA_REALTEK_SMI || NET_DSA_REALTEK_MDIO
 	select NET_DSA_TAG_RTL8_4
 	help
-	  Select to enable support for Realtek RTL8365MB-VC and RTL8367S.
+	  Select to enable support for Realtek RTL8365MB-VC, RTL8367S and
+	  RTL8367S-VB.
 
 config NET_DSA_REALTEK_RTL8366RB
 	tristate "Realtek RTL8366RB switch driver"
diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index 0ada87b..bdcd6c2 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -70,10 +70,6 @@ struct rtl8365mb_family_info {
 const struct rtl8365mb_family_info *
 rtl8365mb_get_family_info(struct realtek_priv *priv);
 
-int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
-				     bool link, int speed, int duplex,
-				     bool tx_pause, bool rx_pause);
-
 static inline bool rtl8365mb_is_d(struct realtek_priv *priv)
 {
 	return rtl8365mb_get_family_info(priv)->family == RTL8365MB_FAMILY_D;
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 7f74677..fd5b8d7 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -89,6 +89,18 @@
  * things will work out-of-the-box for other chips, and a careful review of the
  * vendor driver may be needed to expand support. The RTL8365MB-VC seems to be
  * one of the simpler chips.
+ *
+ * The RTL8367S-VB (chip ID 0x6642) is not part of the family listed above. It
+ * belongs to a newer generation, which this driver calls family D. Its
+ * registers differ in the VLAN table, the external interface speed and RGMII
+ * configuration, the SerDes, the L2 lookup table (FDB/MDB entry layout, no
+ * EFID, LUT configuration registers) and the table access control register,
+ * so the code paths specific to it are selected with rtl8365mb_is_d() or
+ * through struct rtl8365mb_family_info. Unlike family C, it does not use an
+ * initialization jam table: the vendor RTL8367D driver leaves switch_init()
+ * empty, the max packet length is taken from 0x088C (selected by default
+ * through 0x0883; the alternate config at 0x088D is not used), and 0x03FA
+ * is left at its reset default.
  */
 
 #include <linux/bitfield.h>
@@ -119,9 +131,9 @@
 #define RTL8365MB_NUM_PHYREGS		32
 #define RTL8365MB_PHYREGMAX		(RTL8365MB_NUM_PHYREGS - 1)
 #define RTL8365MB_MAX_NUM_PORTS		11
-/* Valid for the whole family except RTL8370B, which has 4160 entries.
- * RTL8370B is mentioned in vendor code but it might not even belong
- * to the same RTL8367C family.
+/* Valid for the whole RTL8367C family (and for family D, RTL8367S-VB)
+ * except RTL8370B, which has 4160 entries. RTL8370B is mentioned in
+ * vendor code but it might not even belong to the same RTL8367C family.
  */
 #define RTL8365MB_LEARN_LIMIT_MAX	2112
 #define RTL8365MB_MAX_NUM_EXTINTS	3
@@ -827,6 +839,10 @@ static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
 					    bool link, int speed, int duplex,
 					    bool tx_pause, bool rx_pause);
 
+static int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
+					    bool link, int speed, int duplex,
+					    bool tx_pause, bool rx_pause);
+
 static const struct rtl8365mb_family_info rtl8365mb_family_c = {
 	.family = RTL8365MB_FAMILY_C,
 	.jam_table = rtl8365mb_c_init_jam,
@@ -848,6 +864,24 @@ static const struct rtl8365mb_family_info rtl8365mb_family_c = {
 	.qos_set_untag_pcp = rtl8365mb_c_qos_set_untag_pcp,
 };
 
+static const struct rtl8365mb_family_info rtl8365mb_family_d = {
+	.family = RTL8365MB_FAMILY_D,
+	.ext_config_forcemode = rtl8365mb_d_ext_config_forcemode,
+	.vlan_4k_read = rtl8365mb_d_vlan_4k_read,
+	.vlan_4k_write = rtl8365mb_d_vlan_4k_write,
+	.vlan_port_get_pvid = rtl8365mb_d_vlan_port_get_pvid,
+	.vlan_port_reset_pvid = rtl8365mb_d_vlan_port_reset_pvid,
+	.vlan_pvid_port_set = rtl8365mb_d_vlan_pvid_port_set,
+	.vlan_pvid_port_clear = rtl8365mb_d_vlan_pvid_port_clear,
+	.l2_entry_size = RTL8365MB_D_L2_ENTRY_SIZE,
+	.l2_data_to_uc = rtl8365mb_d_l2_data_to_uc,
+	.l2_uc_to_data = rtl8365mb_d_l2_uc_to_data,
+	.l2_data_to_mc = rtl8365mb_d_l2_data_to_mc,
+	.l2_mc_to_data = rtl8365mb_d_l2_mc_to_data,
+	.qos_iprio_to_hw = rtl8365mb_d_qos_iprio_to_hw,
+	.qos_hw_to_iprio = rtl8365mb_d_qos_hw_to_iprio,
+};
+
 /**
  * struct rtl8365mb_chip_info - static chip-specific info
  * @name: human-readable chip name
@@ -938,6 +972,19 @@ static const struct rtl8365mb_chip_info rtl8365mb_chip_infos[] = {
 		},
 		.num_tx_queues = 8,
 	},
+	{
+		.name = "RTL8367S-VB",
+		.chip_id = 0x6642,
+		.chip_ver = 0x0010,
+		.family_info = &rtl8365mb_family_d,
+		.port_mask = PORT_MASK(GENMASK(4, 0) | BIT(6) | BIT(7)),
+		.extints = {
+			{ 6, 0, PHY_INTF(SGMII) | PHY_INTF(HSGMII) },
+			{ 7, 1, PHY_INTF(MII) | PHY_INTF(TMII) |
+				PHY_INTF(RMII) | PHY_INTF(RGMII) },
+		},
+		.num_tx_queues = 8,
+	},
 };
 
 enum rtl8365mb_stp_state {
@@ -2043,9 +2090,9 @@ static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
 	return 0;
 }
 
-int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
-				     bool link, int speed, int duplex,
-				     bool tx_pause, bool rx_pause)
+static int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
+					    bool link, int speed, int duplex,
+					    bool tx_pause, bool rx_pause)
 {
 	u32 r_tx_pause;
 	u32 r_rx_pause;
--
2.53.0

