Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.185.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075482;
	b=u1IlEc/+D9XWDXhEN2qpCFypFAXFYNiq6HcH1CumoWQzarW5QOex0cXcPVMCJh0a+l8b
	 XMJ+oZzzhRuSFgj1iASmaWN9SG30ub5oyYt+nd+4bcfLDx5U32+ummKm22/M84gOA3ngl
	 MvqhdVDBq5aj2WH/4Qy0LboHDwsETAw6cNUYC4LlFyFaTHr5HGY0/KUIxcGCWFxx9DdjC
	 /sbQa6PWI2GsoC7MKxZFXc/HAW2ff0V4qacqMmoa0CBFgj0bTj2pTL8/iGzjtsEravOn1
	 eJgTw+5JGibyc3zl5OWGz02IccTvhJTdIoOEi8j+f5+23HyTl7Gmawv1hzECpidPpvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075482;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=OToGRbiafIHanuy3KVJxD81DggbdA+NOpiQCwQnwUHo=;
	b=cNso0O4E78NLQ4KinUGFBBOrStBQnir2GZ7uxrCEQxORn6gv8UVxaSz/NRnuIB0989NR
	 90H+GPvWMCsRoA4jUXQtLmZCcZVpOnSAQ3D2CxXtQ/sn/VmG1T0RRFF37aQ1/yDE0zpvQ
	 1w3Na3vJ/gruptritpNcohTlUiF/LqpVETmtdE3AJhwd/pD79HF9kFXNcw8y0aMnBw0jI
	 urN9gLIbVbvV0EByGarxa+MNjw9Z3Y69boR278JgJX1Ussm4A7AnloV/Voj69/i9SDp+T
	 v6OeGVZjXcq1HatsYLkgeEgZdqk66rsFkJ5S1y758m4RUfkO5qKFSmLjD9fBjtManuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="B3fQ/HpC";
	arc=none smtp.remote-ip=66.163.185.146
Received: from sonic305-20.consmr.mail.ne1.yahoo.com (sonic305-20.consmr.mail.ne1.yahoo.com [66.163.185.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73044606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73044606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=B3fQ/HpC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075480; bh=OToGRbiafIHanuy3KVJxD81DggbdA+NOpiQCwQnwUHo=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=B3fQ/HpCGLmiH0uDfoJIoX3C3l4azKtWozQRXb2BtuQL2DN4bM7T/DmMOWgGQ62CmGOXK09WZ0N
 tN5cLksOwBXYa8sbDtASkHKXuKHj/Fh4W3jm144xawbVgLWE7RcRHfvdLhUg9bM7r7HIXbiaoacVE
 kYzUFXK4Lb8cpSuPrAPNV48MzzXNQna9tpYe9LXlAINK40TNliPfz2zjfWCBuaWm7W9WuhYX6iGJ/
 XMqUrnfoL9v9pFegvXZFhHZPEJx0nnmllsbWrVKQEUtIt1yf9wRNqYmd4+kbvvHkLUIFq5sWJLppM
 aPfDYiKJfMiMSoOq9aLQY0g8dXseDIvyltdA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075480; bh=9iX9bZHbxIUJnLKti/z324N0SEhGuZaVAexTHOk+WYi=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=C/GMnuEiR1paZcrPC1IkS4b5TdJ
 RgyksQ57PVYSLevyjN9FY4TYtUef/5IhkW2u0efxAg4QIkweWcAXaYpy18VcQDdAGGDDNsciCMhrJ
 dg9anhgM7B222SLMxneEAmylM0Lpc9OxC7br2iVz5A+QBmICFj1yiZd6opozT/6hsdLhX25juYl3Q
 gAq8XgAfSqn0ewcN+F0w/6S31sk1B0td+0X8RgyqY1doytArT76uTvKQm9A26QDUXPm9sczTrt1gD
 h6gPzQnPuYhwrj9FOY5C6XX0EL0EK0f1wOy2D98ChC+p8c6RepZKOeGCWwbrWksE7yKxTA55Q1sGT
 B2uwYFg==
X-YMail-OSG: spoysiwVM1ljxm25GFRuI1f724LCXuFo_9UNdArtQ80z80QJda_UiZhxCK.SgK_
 LwmFTXHEgk4SbAJF2s7VIAiUsMhHzYf1uFb4GVKaBC1xpOzvP9jaNy5C0daF4x_W.UDA6NHqECvw
 sjWiAkkdOgZaSCgqZGZM9AW89ohEe0BvyYqtBdaM7d_Q6lRi7kFrx4UUiMPFHKGHVrDwnxa1pXw3
 nWR8xCARvRb2HBrq4_81qDNSZUKB27m7J4OHyAyWy2PvkQao47fod5XhRJyA_hqlJuumlBGlBkab
 tJEwkoaNsfGV1.h.nfjsNiYAbmMSHGXXlOz2mi9FcrGl0Pkvqj11T8Vsi.jYFCCXT4F9.E3y0Hpn
 yXorte3tpTk5ry7ssMgrERolkEtNwspMTDK7F16m7U66Ndq80JKNEs3f32Lha9yIRCsdpgKuP52a
 SJGO6VavjhUW0oNUScTkLlqdMxnwNjaLJrET6z6QCxXviHKkddlq_7DiloWl_Xq8KB_y1jb8cEgl
 X8339Kbj0FBZo7xMTWNlOnBgq1xpM45sNd63yI4K60PgksUD1LCoSaYxvRKK_7I.GU5z7ZWnx0I6
 XcRR5xmrMV9qanw9HeLZX62vteIS7n.vfDwUVMMmCBN_rwOC5vxw.G26AyWDDQU8iGchYd.0BBc7
 413BqvFPoYWRRaHHY_tiq9xK3JMzG4eqcdIGmviQzuy1.K1qLwwwPAue1cJlIRmiJ2nBYkX8pUdo
 R7xFVq2WJ2CMmOX..QDs6Y64gvJyZhk0j.xPSypoqKeAVQhm9NjNDCRhbNI5IR5Bzv80r7Cof3Lr
 gQQa1dlEti8_G5m1weQjoqEV1TCW6jHFZ9Qltd.bGIc9xPrjUQMa7WqCavarS0YPApUdOAyVxNuN
 1kUfKTDrVAvw68RoohTG7f05rhDAkRpsz0bd6FieO9mxmwa6sc3j76cRglqBUyTnsop4yZJr7iiP
 ToE3zXJFAU6nmj8RtLoLO_EbBB8KZRst_34cydE3JYwBJzlNi8qJohmqqp4mljg7AUDmdAXffxLS
 uV4tXJowM4gw80Nd6EUs0Vaz0Fu6q9SDzn5tUD1EeeJbEtGB2We9cLfCD5AH1ENKLgawN2a1Hi6K
 5FKL_e8zOkEgMg.fwiiRurbm9nd5MC0GS3lMAAFF8mvw.ZdjKzX2OPRdh7Ifedp_W3di6bkS521N
 ALTtUqns_G6zj9DZbjF3FGS3mVbPH9_NHLT_JjYYKf6d2MfLt1RbC7A1VhGJKlO2dproIwiZTQan
 WrTxEkKOgmuPspiZpncGS4l.CLXVgKO_kK.f3DUveBqGWP7CROloagdoe7fXef0XEX51bRT8_zR7
 BcW5u_yclf3y2B8EHAnNFX8Yt_bfHmMCAfslzz.buaFhbWK6Cq6PDiUtVMgyRlHPRil8ScLEM.mL
 _c2im7OTyJST1VTfnyjcP8vErRM9UA3JqWWmqF_i2w3YCypSjl77AlMRyAXoOxlrtlRTyrgXIUdU
 gC6eChHm6eqoU05KR6X0F2IMz81CimVb1gelUP2lp1wKgymC3ceJYDTJ.MUbpou5BiYsA3E_GfmV
 lvXc.MlH4sLjX7pj7GawHXKUlgpHSbD10Oz7gPX_wW1bl8q.fL4hjTtYre2bQQPoUKR3o7EjeRY1
 VyjJvTnzt9KGhGTxcdiG_ekCQgn8CD.hAzsNXQiIveK6I66wnG1RkG9wugv0rYSOOcjw5ZPpXujb
 oUun6RPgOJEvqPPuZHLNUcLHoaXmxiNV0Mobr4ZUg8U.ONFGA8gVTh1iHOANwCQAMnxbEpV5LY9x
 AV4HViXJqVK4V_6S2E0P_bM7kcd.K_BZM6WgSNXykA.XtOA4rUAvNGV2YMRm1l96SgVAXAveEbJ5
 YkB.2jn0fY16cg9l7sEf_LjJsxYL0mFNYr.aZBOLpmr4zgfwx6nvMZtbmwwUHEE0ATWDXgn_UE0K
 Pn9wWaourTBPpYHH48Xi.Lz6U6fdQftaBCFtahTkIDu8xsd6.yMw0RTbTaDBz7MEIWawHJsROKQc
 3NdvRYHYtMtXPT5bwlSUwp0LRpoDI4Ndr.FcgWqLMvmbyemRzTATako3iILwZXKo.Qm0ZjbO1kxV
 HaDYZ0E6kyZBAPMb8NP7JWZMB3e2_qXTILseMgiSKGswjQwVgaZm_ThoP0Y_dP6x623VDmyNkVAG
 XDa_Eb_8NnEpc._dSb45UffB.56C.UfLKzkE6sepv7bmhNCDTo94JqQXt3ehkOLGkuai8dREyu28
 pWFRMb2ttfZMufAZtvgKPgR6oDj3XUka9Cg93SAXcVNCcK_JoGT9HQTo85gNWwFA2lOEm5YTdgbr
 XeFtXzPdbm_05wY1RDMfqeiUifHGBaepZ4OCo4n_1_98b6ztEmi3f
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 08abe921-0c1d-4ea3-99cb-200594f36500
Received: from sonic.gate.mail.ne1.yahoo.com by sonic305.consmr.mail.ne1.yahoo.com with HTTP; Sat, 12 Dec 2026 11:38:00 +0000
Received: by hermes--production-ir2-7c4859dc89-4mhg8 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 1094cdfd205f22abe1b6d4c02af0dcdb;
          Sat, 12 Dec 2026 11:37:57 +0000 (UTC)
Message-ID: <f74b155e-cb0c-4dab-a8b0-57c6ebcbb82d@yahoo.com>
Date: Sat, 12 Dec 2026 12:37:54 +0100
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
Subject: [PATCH net-next v23 15/15] net: dsa: realtek: rtl8365mb: add support
 for RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com>
Content-Language: pl
In-Reply-To: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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
index 5425604..ddff052 100644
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

