Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712896;
	b=VAeGu8u1/N1gg/Yr3J1vNOlCvcNgXqwM5FihgWjlpyk/5p4P3ymen/RpNfFfGYYiWc/Y
	 nNtzGCRXGwl3VtttDCsBhudrftgvwgglSu7Ow5/LkEB7WNvxVkStB+T55M4FhMgj9uXa1
	 HHxwGPRbs6PUxauPJI1M/p+CJKSPXYuLywO49ruoMeeBCkAgdY0RJTDHd9CwvfNb/R0/z
	 wNFW9/69I8N/x20A3bpnNDTr2VqPskF3TdgN3g//g6L+zAhr3kyET8rRoODSsrz0wr9dv
	 qK1VwUbBs/lP+ByobL+iUa1rowUJythcGb0y5usb9XKZsFbacTsYFLiZ+IGKZkNZSFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712896;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=vOfvBDfVqIGeu4de4MXUuxqVBqckgB3clqQ9W/Imtsw=;
	b=j4t2el/0sfF8Vqpte6ibu1Zkw0tWmLyQioYZ7i3yHQCT2B1+qi2NlMGcnkwbMgRjv6rQ
	 U7PQaLH1mRkRydHuhCLM7FxlhDPONj1CJ+qK2ct95JvDGm/P27+CkscgfyARKIvRgEQhW
	 lPehL27WL4AHZlQ2PzJbCKbxoJ0n7BM9um33BDHlg6MiVZT0n6m3lYqOJ3VqJtINC46ii
	 QxrozVHAWqhIwCC/P7EdqRJqDt3L6YJlA7I3LSzSkA0/5q1zt1NCD725hNiQ4GF6cI6ow
	 T309CkviTPOTfZBbL2PhgoDCFn5VSZ645DkmacVTXcxr+nfHcme2f5C9ppf+m9hLM7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=QqRt4eVT;
	arc=none smtp.remote-ip=66.163.187.148
Received: from sonic316-22.consmr.mail.ne1.yahoo.com (sonic316-22.consmr.mail.ne1.yahoo.com [66.163.187.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12329606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12329606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=QqRt4eVT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796712893; bh=vOfvBDfVqIGeu4de4MXUuxqVBqckgB3clqQ9W/Imtsw=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=QqRt4eVTNnH9Y7kXGJa55/zwag2qcjQm9NElYiF8c8VC/ttNR/GExThMOa3X8ErzaBDXxwyNlaM
 N6XEkFbCOmonppJVypofR7y/vfnSmsPpwr1Q/I8k9/8mTZbxPozjV5rZKiOlB8yK92K/o3OgM/7JZ
 nvkXJXvPnw2oUoBez0tduF+hBckfqXtJtaeL5HPhoI6hB4qZomp1K9RcBn5fQKpYTr6PtzERgt6Lc
 uMhPl6aNkrOU5J4/lfUiK1bJug1Bz38dm8kgBJxDGNSf1SOiBI62uUyQUdai4/e/rtL1/DBz85zqZ
 URwlDma8mxKzmBJUbzrb6o9G/zOQ829cAKhQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796712894; bh=hEhBmkijQ9ir/cXT30n2lvxIx0gaHckzsGdzQXhSPCe=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=BBwJmrk7K8n6wsBCyIBHCpKCUpx
 uai0pMPzUavDZQ8YdltO8IfNVGPrTiE8sq5jKe9hfW84oBKHVMOolS2aijadYPYd1wwExDZn7KgNP
 boFvVa2IIaa9TnURMXZsH6KipPnCQsOBop8GcENVh7NnXywSMMC/hTDi4POc6WQYyWMOPMtLRBKXb
 i5+5arkObpeNSMKzWrT5LFjOtTWrTy6VeQvVH6hn4aacG4MHqrEL3erzQc3J1x1AHVCCxaTXNcznh
 b9774UFbhe4rW4eIaOxytQJ0JgQ5l1zYcPHlBLW4d90nDNXx6TWS8Orznd5teD2eDcAIaAJZ2lQb3
 ITVGgbQ==
X-YMail-OSG: vAUitYUVM1lrIwsrA_J8XomZOzYparlOnDE0f_oEKlx7PR2bHpYC6aVfwqwPC.O
 ps21O3zKpUdqDkCykRz._cl4lR0rjJyDlXPJTEMgjIl8YmJWf6.hYGVqClRPw6L0pQ_BWlQcs1YI
 p9YKMjZiri2kzgr_nfnzlBIvSrGgKTRl26zHnqm4Ct5f884lKJtw_32AFQ1V_3UEAxVH5ABm160Z
 1EBA1Ohk5Vnw.mLYqjjt6_MK.BrsjRkaIGafsI2VlGWXjHUNHh2dWyTCohpbhxPIVEOP7Wfu85jL
 9GFuwfiThgDfflLDMe7ADwJc9z2bZZC64UKXeWyq4RUcrU8eidomNFRFjUvClJTlOWGITYfojnPd
 g6pTDIOM7YT6O9Wg5KjpCHvCVp3We2In755X37ZvClndVOE6qWWUDLBk_pmF48dOeygGQ.GFFerQ
 fpO6c3_2O7z2GxRFXmHDsRJpVPluSR5bEsWQmB4JwSl2.CRTlCv7RFnBNPudnhXcfH4jFpIPNW.R
 uuIhFsP3Y8gSlyxcwjTYX7vlk4QRZwgwa.0EFfYGxAUytc.DRnqmt3CHg6WP2mnBaUD3aB4KvT7X
 GrnaUZ_PwcGj5YSa5UaJKsHJouGzzyf97QiXf9j47kA.ynyQaIh9wBg4wKrvCuAhs7nAPaIUTN4h
 mrZeOnqNUZP.h8vf4cXeBBIYig..Fx_Gxz.ziqcaDaOXI8kazk0g3X8i4YokxHYLuwD_21VN43jI
 rub7mHcZshePa6eUMvHEMEf.7bL.Sto32zP.f0z38mcbyfK9N5m3vwZ8ObpnWc4amFzPCljPlqpH
 8WsL9SRq2RRUIhHFjxGfWHpF4V8LguuIDbb4nOtO2cQrpZQwK.LkqBHwF5qRtDIt6KpRg0YYjtbg
 Ww42Yp7JJQEBedK69VrwyYLwsQs1lg1AxTu1zGq3WteWi63Y8Yv1c5RGXpGa.q_g5g1ugbwbN7Wk
 vVD..C6EYCnSrMTyhVgJl3wgKZr1DVBH9kiztVkEOWO7trWSbwumtJhLouQGTlAb1rehnhL0uoWk
 uXmuH7iZIEdDZGF826xuowkupv3sYUsHehHwevNh1iQdXY_bfx3xJnOLUDijnENm66NZCiVX9UbP
 HmirkrBzSkxzPB5rn6qefqqCWllL5b_tsthzmUxwQ4pkeWngudNzI_0qtBqYENiw_2dfGcOH5ilU
 48QejWIDD3EimbEFo14fi0seclQJ4eiaqaYQTgHfW6G9lxbSje03Bk3KCIPfnltUcoioQHbRngNs
 YP5zuvQVA0JEzXxQ_tPMZM276PRmdr42ZsIHbEV8iSglqWDaFyjx4klxFZVTHy9JFBm_OQOwl78O
 oAIBLYlqIMnQgQLvJ1I5OuePfTsB0gyj2ljolgvHsFCXcDPs6IW4qpGOsoGMzwNXrGgmCsT0Do6K
 5.NO2n7BE9E_YJGm_2p3Z8XFn8yLTQSsnI60YHgbNe6R7iA4XQ5h3uFwFM6y5ZTJRVroC9uKyids
 gBD2lUkHW7Yk11qBQODtTy4ELPSXZBw36jWihXQ7nK1D4hd7doJcGpRLIdFOmpB0pAosyX0XoX.H
 BC4Id9AR1syoUXSqNR3DTYLVGcniFTDYv9wJmO5DRq._9MeEPSMNypIHJmdrL.UcesKByoXRLMCi
 ENYSH095IvBg5..PPQ63gq1qgFda44QcDc7Qx2FgiHEer7Ayf_rjIrKVStNaIP1wDk8.vbWLxQev
 aG2sEF8blpqdj_bG8NV24umFC43qIZMZjx2MmKbT0bmTZHpmVBJEMxQ9pyXKJib92cadOnQxYP8l
 wv7vxoR8hDSI49q7EWcFXaOgfgrd3U0G9XvD7aWHQZNElIqy56wQbhnWpIM6zFQc8jq8bs0qMOhO
 QuGriz82h.KfXd_q3Drr28UEVBqFuWtYT0xEUzk.IRmA2HAnQASA_rSVqFAzxnmIhVBwcIwuR9gE
 D.x4rnhj7vVOeZNtV3iPUgI.aK3xrM3P4S2MGA2ctNewgQPloQfJLu08.G79BVIUIYQi5LmXqErQ
 0Tc8L6sPWxdrJfR1_2CcanCR6JhpCpYWdmAtVQlxocec02Qh4gojG.jD16gN3_xwt86cMUHOKqCB
 vD36OpyFPKQ2FWHQy2_Xa0CPrmvwIrePSxYj2GPPtzqR76i1w3lG.PQvy3ciVkg43UtdCTKEnf1L
 XGHrjCcGuOF6OHmEZa.DxYQpODF6TyDNxy3kfA191B.xlkf0qZatljgNYfjwlFNFjPYwK7aBfbQB
 kv3jBy6dF31pW3H.NwvZKNGneO1NMWzGgVuQE65jjk9RCxXB0uposO8a93qdDPmVv69sdZ33xqLd
 0hwOdLcSyFVKLEKoWtHDo5diAKw--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 05c7abce-8135-40fd-ba20-cf7c202f71af
Received: from sonic.gate.mail.ne1.yahoo.com by sonic316.consmr.mail.ne1.yahoo.com with HTTP; Tue, 8 Dec 2026 06:54:53 +0000
Received: by hermes--production-ir2-7c4859dc89-nqpvs (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 22f57962318e73260ade42fd9965e60c;
          Tue, 08 Dec 2026 06:54:51 +0000 (UTC)
Message-ID: <06f0d9fe-510f-4e8a-a417-da18d9860955@yahoo.com>
Date: Tue, 8 Dec 2026 07:54:47 +0100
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
Subject: [PATCH net-next v21 15/15] net: dsa: realtek: rtl8365mb: add support
 for RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <7e21a9eb-14f5-40b1-ab9b-c88434d294e9@yahoo.com>
Content-Language: pl
In-Reply-To: <7e21a9eb-14f5-40b1-ab9b-c88434d294e9@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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
index b880e34..7c084f1 100644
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
@@ -824,6 +836,10 @@ static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
 					    bool link, int speed, int duplex,
 					    bool tx_pause, bool rx_pause);
 
+static int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
+					    bool link, int speed, int duplex,
+					    bool tx_pause, bool rx_pause);
+
 static const struct rtl8365mb_family_info rtl8365mb_family_c = {
 	.family = RTL8365MB_FAMILY_C,
 	.jam_table = rtl8365mb_c_init_jam,
@@ -845,6 +861,24 @@ static const struct rtl8365mb_family_info rtl8365mb_family_c = {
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
@@ -935,6 +969,19 @@ static const struct rtl8365mb_chip_info rtl8365mb_chip_infos[] = {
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
@@ -2020,9 +2067,9 @@ static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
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

