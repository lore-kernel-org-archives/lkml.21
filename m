Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950779;
	b=QJS96oKK5IfpNupsNcBU+5/PdE9sa7ELBaR1gZJTGXDVg/bW26O2uvKJD4KpKSZy9XOR
	 xWIymUAOtO7S0DTFMilnRogf9w3fvY1s7+wtppyd5px4RW75IgpJMgPN8T2MY0JpKOISQ
	 gVxuQa2q3ZKCn8XA8AjcYgVh0AIbbjfdaQEUb6lstL0VQlqxHTJ++yt5AlO930s/8ydPo
	 dNGEjYYl42G95PwHtLwL6uM+DQ08yDLTi2xKUbGukPNrtlmD9NoKRn2xAV8GEAPg7LnrY
	 77pDj7+f2OHXsWwTsB6NmQiwDTVUvu5boHI1sIO+X36gOCjXKAjmjoUjKG5RaW9CRKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950779;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=5DYBiOHoS8ywn8sWaub44sqv4ebjRp/LsKbLUfCRUD0=;
	b=R9Ufk4fPlHG+PpllLY5oj5iBTrQQCEr5TWs2hLTbrxOxtBzCFtspk8f+ZLy+cPKQCay9
	 ZuFmGq9chq3vo8Nb6/QwGHCuSX47gqwd8kWQXaaO6qNqP5P7AkcaV6R5TX4ko8S8RQq5w
	 Cnl4OPBYQSmGQSrQGMZOwaKSrayLAGhjSSp+psPNKnVovDJX1vnij2QVSBozEcND07jyJ
	 9wS12qv8XeXBD4XEt2Th7NO+Zw3TfIx6UEWOYl3aVnWY37gBrwviivwCzDkv3PRABUDH+
	 XY31tCNwTQ/oYsPJtY1sVsb10VUMpmN0y6DIqrsaRKKz7L7eZ/GY/KO7cCjR8Xb0s7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=UNvZYrux;
	arc=none smtp.remote-ip=66.163.191.206
Received: from sonic312-25.consmr.mail.ne1.yahoo.com (sonic312-25.consmr.mail.ne1.yahoo.com [66.163.191.206])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF48606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF48606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=UNvZYrux
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950778; bh=5DYBiOHoS8ywn8sWaub44sqv4ebjRp/LsKbLUfCRUD0=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=UNvZYruxWSCfBIibc3QznEgySvHWDTld+d59LmuO+x8hT6QOZ4+Vix7frATMBwT3SvtrG1CXlgE
 FmVOv0IkaE4t3sZMshjelkINzkeG0lh7bceOgrguJsOAnzJoV/+lOs+DjjtSwOIRTMi2Tcm1DtI9n
 5A2sbVonRniAX74naKH9ckGtw5Y3FhhKq0eVZ3znZ9wuYL1fk0k7hGlVakxYOKkg06OrhCdb8xP2U
 oEDXMw+9cjbevAdEr4A8u258tixOIeJpmW3M7xdN8kP68BSAN4r55CJW8KH5/Fkl/H2hpS4Pl2pD7
 kHwu5BctIldEtU8+sRjdx5xIDaOA8EcTO5Aw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950778; bh=+DnMqQjLEz5TSvN22JHkz3fHOm4EpOfK2IoO9Xf/T2u=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=SGONPAwhA2A6otSRihhyELksESi
 sOUcZ32+AalZ8dYYHcUopmrnTPVP1OwXjfOb8kxYJUQFLwTqww52eGqi3VPo65X3JFZGX4h1B+7tk
 yScLyCHhFzjXtOYiRyk0pdvXLTm3g7SOOKjbALWAYiaMfTbiaCa3nIl2L00GdPeanflW1ZsrIzRpL
 AM6rLP6D+Cg+Wb3PyaY7zfDsbyYOcCIqciT+phpkhlgypLjPEgD1XCtMhqYz6C3ag34Y2GqZRw1LF
 NlOjNKZDLznb0wu73HWzuNK+f/8Q7RCwCFBf3PQKwoRD/ZulcArDwN4o7CkMSKKDHnDZOfZRxVCRw
 BvclJwQ==
X-YMail-OSG: gXTYNQ0VM1kuL2vXuNIy9Eyg6ELuV3TBM2dfCyhVBOklM4E8nWxAtl9xQiGkU_L
 xgAFIIUpEXugxae.8cTU9tWjNIfkqw7vGhxROnmbccf9qql9D_JT29X.s19UmahJHTzIAbrkQlYH
 ZgEG8L4iMJ9M0zmJjoBH5Krgk4JOtH_uxcKJuyKy.tALjVA6gzSHQgDraRcct7ntUA8ufHDdJluJ
 1Hup6TwpCWL5Fjyvz.PX4mlPKbzTSQMjtwPNf2VJJJUhB0zY7RJmw3hXnZP_izMxVmJop.KSOLxp
 RG8xYqrhdEqqqK4LOqBPv3RyaUEhR1wAJfSal_5KMg59nKL1Z1noRyG1a8gj1QmVwW39j4Itr9a0
 Si1XPWJyQjJD3_cYzvxDI0Dg3k92bC3Q4xrlQxKaFM.97A45ILRO8exvGcqfDt1m0Zx3AFo380.O
 BFKBQnS3UeCTQpQf12QZLreWyQFxn3X5G1MJlFxoK3d9GnUoaRSpvF2J05KwGrFzOcTNnPzA6W9N
 UukCftm6rlXWpByZExbjjkXnE8mg0Njf6f_E9sm8HBdCwc9BSjVOIUef23fHwi7U092q_efmmMLL
 sk9aBSQK2lGdr2861E.0U9Sq2Imkr8S4_2dH.zIaqFbBD2v9UMFuFcM4npi85EPu7pD9dn.oRudX
 D4zWmvtjqyELo3.pG89Q5DZiSJb5xsVcacJE52UeBSFLbKIPCelGlS.lKafkVcL6MYysOU0d43z_
 M_954HKrYtAZ.bLPgmITozzILHfgjvoA7BlJ730.hxWDOQ9D3JBw5fItq7GXGoVSiWcj_GO0WZIj
 jZF.xl_FFKluBD4lExJfDQP7PrPLaHiazuuD3lF88WPG2BHSxIKHtmf8.v1Pdk1KlwVHhl421D70
 ClXiymiasdVh6K.EmzhlyDnn5BjYIJ7lckALKkdefo0y1RMbLvMjUn_rNmqZ.WMS5bo1hrm11vG2
 hBSYwuHYnmgXEbTnI0RQDkeowm8XM1_1E2Qc.1ksPGbDse3PeC.z8QUSbUOSpuCNvE0ykA2yMmyn
 _01J6v_uM7u01gzHCye4GWJwaWVoEgYCT8TBhgnKU86P8Gq5k6goNC6oPw8TRVHhYvDtXazgHE0b
 j8dZCBaSqnh4wbR5zmOymitFyVmWm6MoFTGhC10b__mlG3yAkBurjcT5bQcxbTxGEXM_vpDpr5NP
 s7Gs6EYYdoWJcIaJTUDn.uE.1Np8k_Ln8ZVtyfqmDDz3l.leAgrrpRoFW04zbgdQLLl0fW3w6Gif
 23S7N7P8BMqSoR.rmsuwuRFCSIHxJD8Rpj24jDSsqV6BujnckQk0JVjYUS.DdtM9_Asi_L46q6hk
 TPFsEA1Xf79SXolEpaXpAJQ1t_E2RGUZTbTQ0prjYw4_Zgh0EZXOpPA2EdF9_UUWA1Utfr1IJ6uj
 GsR7CwbVrn0Hma5Y8GobcEzNCu.RMzYs6Q9mVJfczXYPOlKNLGR2gemiDS_27AEQhQxCumq2F1yh
 GgRm5W0X1syQCeoG2paeNEjE4pOY5P9iauC6w0NPoB08I7wKW0hEyoev3dfuqH4a2ExWwFqcyUL9
 vZf8eGK_ZP5Qc9PI9THte7G88netOHiFs6ecLbsdp_cmAjJQ0lacIDQI.1HguS4gjYgtlsXQ6lnI
 Pj5o897jhW8.YT4b.Xjab1V0wJeZbK1V3Mp2obVrIIz2zRcsmAxWtpf_0ld4TN7yM8wy3Vy2bUOx
 0hAhl3.EfNUmpDp0hrrSYeWgOx5D0016OKMHqXo3FNfUqdNFeW19UlOf6l_twSZfc0k2hQ_zzr_m
 ZWbWW7qSF_MxialFsclOp8rADelfbxc05Od7hQv8vHnJb7_88rL2lzqPkeVm6qePM7hirBGWjUxM
 poyuugES1E8oXH.PsyX8wft_RnT.2jlyGC6L3mLtt9WDOkqsyo9J7RXrIEja5j7bnQlRqaY1aft1
 ZjQNYTk1l3wzwEMgiUWioZPoUUzT0c90HVn30JlTLUK.qg1s2J6VrRV.9EfvveIcexe5oUDuT0C5
 L8f70P6ZVyOh9TWo9DT7PQ_tXZrMCKVQuJzrkVCI71aY06xd.WKbz0BD194kYXoHPjd8GfG9eDWH
 XlJQq1UJouDb.h2t9PRYIyXYUsSmKJDrXkAyyoNIex5I1DT3sXt_hNohX.X0LO9Lta8u9IHoKT1d
 u11MA3QnnpUtnMvNxjUXCNP1QwjsV44EsmqhYehnOm3Q1JI7E_Bd60ZRIJfo0UOhLUQQYM3ZulcI
 shALnH_rjQi_CkT1_4j6.z9RBMLSnfZTJdKliTz32gJYDC5n.0WiUf1Noc_zSHXMtwGBmaIuMEIL
 c30Y2rPogoUMFIY5sXon2_Tz9T40fUzspPWtVBQXqK2nmnaqe8A--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 118313d1-c2c6-4f3b-8fe8-dc5b13d0487d
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.ne1.yahoo.com with HTTP; Fri, 11 Dec 2026 00:59:38 +0000
Received: by hermes--production-ir2-7c4859dc89-5jcb7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0ddee165e0ce243c2e36ab361bef111e;
          Fri, 11 Dec 2026 00:59:32 +0000 (UTC)
Message-ID: <94d1849e-1cf0-4fa9-b3fc-ec2bbfa16f23@yahoo.com>
Date: Fri, 11 Dec 2026 01:59:31 +0100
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
Subject: [PATCH net-next v22 14/15] net: dsa: realtek: rtl8365mb: use PCP
 numbering on family D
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

Family C has separate per-port registers for the 802.1p PCP given to
untagged frames (0x0851-0x0852) and for the port's default internal
priority (0x0877-0x0878). The shared QoS layer hands the backend internal
priorities that are 802.1Q traffic types (Best Effort is 1, Background is
0) and writes the untagged PCP separately.

Family D has no 0x0851-0x0852 registers: its per-port PVID register at
0x0700 + port holds only the 12-bit VID, and
dal_rtl8367d_vlan_portPvid_set() rejects any priority != 0. On an
RTL8367S-VB the PCP of a newly inserted 802.1Q tag follows the frame's
internal priority, so writing the traffic type as is made untagged
frames leave an egress-tagged port with PCP 1 (Background) instead of
PCP 0 (Best Effort).

The vendor API numbers family D internal priorities like PCP values:
dal_rtl8367d_qos_init() maps each PCP to the same internal priority, sets
the port priority to 0 and leaves 1p remarking disabled at reset. Do the
same for the PCP mapping and port priority, relying on the hardware
default for remarking. On family D, convert between traffic types and the
chip's numbering at the register boundary: for the port priority, the
PCP-to-priority and DSCP-to-priority tables, and the priority-to-queue
table. The PCP of a newly inserted tag then matches the traffic type
whichever source classified the frame, and each traffic type still lands
in the same queue as before.

Add the family D implementations of the qos_iprio_to_hw and
qos_hw_to_iprio hooks introduced by the previous patch. Make the
qos_set_untag_pcp hook optional and leave it unset on family D, which
cannot assign a configurable PCP to untagged ingress frames. Use the
absence of that capability to reject PCP trust, while keeping port-based
default priority and DSCP trust supported. The family D hooks are wired
up by the patch that adds the first family D chip, so this patch changes
no behaviour yet.

Also reword the apptrust error message in rtl83xx-qos.c to
"unsupported apptrust selector or order; dscp must precede pcp": the
error is also returned for a selector other than dscp or pcp and for a
repeated one, not only for a wrong order. This changes only the message
text.

Gustavo Foletto Mora, who reported the issue, confirmed on a TP-Link
EX511 v2 with the baseline QoS configuration (no CONFIG_DCB) that
untagged frames leave tagged with PCP 0, tagged frames keep their PCP,
and the QoS registers read back in PCP numbering. Neither the rejection
of PCP trust nor DSCP trust was exercised on hardware, as both need
CONFIG_DCB.

Reported-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Closes: https://github.com/openwrt/openwrt/pull/19644#issuecomment-7067296792
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/realtek.h       |  7 ++--
 drivers/net/dsa/realtek/rtl8365mb.h     |  3 +-
 drivers/net/dsa/realtek/rtl8365mb_qos.c | 56 +++++++++++++++++++------
 drivers/net/dsa/realtek/rtl8365mb_qos.h |  2 +
 drivers/net/dsa/realtek/rtl83xx-qos.c   |  2 +-
 5 files changed, 52 insertions(+), 18 deletions(-)

diff --git a/drivers/net/dsa/realtek/realtek.h b/drivers/net/dsa/realtek/realtek.h
index ffaf901..3f8e2d8 100644
--- a/drivers/net/dsa/realtek/realtek.h
+++ b/drivers/net/dsa/realtek/realtek.h
@@ -190,9 +190,10 @@ struct realtek_ops {
 	 * priority. A *_prio getter returns an iprio or a negative errno.
 	 */
 	int	(*qos_get_port_prio)(struct realtek_priv *priv, int port);
-	/* Set the priority of @port to @iprio, and make @untag_pcp the PCP
-	 * given to untagged frames on @port. @untag_pcp is an 802.1p
-	 * priority, not an iprio.
+	/* Set the priority of @port to @iprio. Where supported, also make
+	 * @untag_pcp the PCP given to untagged frames on @port. Hardware without
+	 * a separately configurable untagged PCP must reject PCP trust.
+	 * @untag_pcp is an 802.1p priority, not an iprio.
 	 */
 	int	(*qos_set_port_prio)(struct realtek_priv *priv, int port,
 				     u8 iprio, u8 untag_pcp);
diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index b87b7bc..0ada87b 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -36,7 +36,8 @@ struct rtl8365mb_l2_mc;
  * @l2_mc_to_data: pack a multicast L2 table entry
  * @qos_iprio_to_hw: convert a traffic type to a hardware priority
  * @qos_hw_to_iprio: convert a hardware priority to a traffic type
- * @qos_set_untag_pcp: program the per-port untagged PCP where supported
+ * @qos_set_untag_pcp: program the per-port untagged PCP, or NULL if the
+ *	family has no configurable untagged PCP (family D)
  */
 struct rtl8365mb_family_info {
 	enum rtl8365mb_family family;
diff --git a/drivers/net/dsa/realtek/rtl8365mb_qos.c b/drivers/net/dsa/realtek/rtl8365mb_qos.c
index d422955..a525fab 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_qos.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_qos.c
@@ -22,8 +22,11 @@
 #include "rtl8365mb_qos.h"
 
 /* The shared rtl83xx-qos.c layer hands this backend internal priorities
- * that are 802.1Q traffic types. The chip's own priority is derived from
- * them through the qos_* hooks of struct rtl8365mb_family_info.
+ * that are 802.1Q traffic types, one per traffic type. Family C stores them
+ * as they are. Family D numbers its internal priorities like PCP values, as
+ * its vendor API does, and takes the PCP of a newly inserted 802.1Q tag from
+ * the internal priority, so it converts them at the register boundary
+ * through the qos_* hooks of struct rtl8365mb_family_info.
  */
 static_assert(RTL8365MB_NUM_INTERNAL_PRIOS == IEEE8021Q_TT_MAX);
 
@@ -63,11 +66,11 @@ static_assert(RTL8365MB_QOS_PORT_QMAP_SEL_REG(RTL8365MB_QOS_MAX_PORTS - 1) <=
 
 static_assert(RTL8365MB_QOS_QMAP_DEFAULT < RTL8365MB_QOS_NUM_QMAPS);
 
-/* 802.1p (PCP) -> internal priority remap */
+/* 802.1p (PCP) -> hardware priority remap */
 #define RTL8365MB_QOS_1Q_REMAP_REG(_pcp) \
 	(0x0865 + (_pcp) / RTL8365MB_QOS_SELS_PER_REG)
 
-/* PCP given to untagged frames, one 3-bit field per port */
+/* PCP given to untagged frames, one 3-bit field per port (family C only) */
 #define RTL8365MB_QOS_PORT_UNTAG_PCP_REG(_p) \
 	(0x0851 + (_p) / RTL8365MB_QOS_SELS_PER_REG)
 
@@ -83,7 +86,7 @@ static_assert(RTL8365MB_QOS_PORT_UNTAG_PCP_REG(RTL8365MB_QOS_MAX_PORTS - 1) <=
 static_assert(RTL8365MB_QOS_PORT_PRI_REG(RTL8365MB_QOS_MAX_PORTS - 1) <=
 	      0x0878);
 
-/* DSCP -> internal priority, one table for the whole chip */
+/* DSCP -> hardware priority, one table for the whole chip */
 #define RTL8365MB_QOS_DSCP_PRI_REG(_d) \
 	(0x0867 + (_d) / RTL8365MB_QOS_SELS_PER_REG)
 
@@ -152,8 +155,9 @@ static const u8 rtl8365mb_qos_apptrust_src[] = {
 	[RTL83XX_APPTRUST_PCP]	= RTL8365MB_QOS_PRIDEC_1Q,
 };
 
-/* The 1Q source also classifies untagged frames, by the PCP given to untagged
- * frames. Ranked above DSCP, it would hide DSCP from untagged IP frames.
+/* On family C the 1Q source also classifies untagged frames by their configured
+ * PCP. Ranked above DSCP, it would hide DSCP from untagged IP frames. Family D
+ * has no configurable untagged PCP and rejects PCP trust.
  */
 static_assert(RTL83XX_APPTRUST_DSCP < RTL83XX_APPTRUST_PCP);
 
@@ -240,6 +244,17 @@ int rtl8365mb_c_qos_set_untag_pcp(struct realtek_priv *priv, int port,
 						 untag_pcp);
 }
 
+/* Family D numbers its internal priorities like PCP values */
+int rtl8365mb_d_qos_iprio_to_hw(u8 iprio)
+{
+	return ieee8021q_tt_to_pcp(iprio);
+}
+
+int rtl8365mb_d_qos_hw_to_iprio(u8 hw)
+{
+	return ieee8021q_pcp_to_tt(hw);
+}
+
 /* Convert an internal priority (an 802.1Q traffic type) to the value the
  * chip uses. Return the value or a negative errno.
  */
@@ -270,10 +285,13 @@ int rtl8365mb_qos_get_port_prio(struct realtek_priv *priv, int port)
 int rtl8365mb_qos_set_port_prio(struct realtek_priv *priv, int port, u8 iprio,
 				u8 untag_pcp)
 {
+	const struct rtl8365mb_family_info *fi;
 	u32 reg = RTL8365MB_QOS_PORT_PRI_REG(port);
 	u32 mask = rtl8365mb_qos_sel_mask(port);
 	int hw, ret;
 
+	fi = rtl8365mb_get_family_info(priv);
+
 	ret = rtl8365mb_qos_check_port(priv, port);
 	if (ret)
 		return ret;
@@ -282,10 +300,11 @@ int rtl8365mb_qos_set_port_prio(struct realtek_priv *priv, int port, u8 iprio,
 	if (hw < 0)
 		return hw;
 
-	ret = rtl8365mb_get_family_info(priv)->qos_set_untag_pcp(priv, port,
-								 untag_pcp);
-	if (ret)
-		return ret;
+	if (fi->qos_set_untag_pcp) {
+		ret = fi->qos_set_untag_pcp(priv, port, untag_pcp);
+		if (ret)
+			return ret;
+	}
 
 	return rtl8365mb_qos_regmap_update_field(priv, reg, mask, hw);
 }
@@ -369,8 +388,8 @@ int rtl8365mb_qos_qmap_init(struct realtek_priv *priv)
 	struct dsa_port *dp;
 	int hw_prio, ret;
 
-	/* The table is indexed by the chip's priority, not by the traffic
-	 * type.
+	/* The table is indexed by the chip's priority, which is the traffic
+	 * type on family C and the PCP on family D.
 	 */
 	for (hw_prio = 0; hw_prio < RTL8365MB_NUM_INTERNAL_PRIOS; hw_prio++) {
 		int tt = rtl8365mb_qos_hw_to_iprio(priv, hw_prio);
@@ -523,6 +542,7 @@ static int rtl8365mb_qos_apptrust_check_shared(struct realtek_priv *priv,
 int rtl8365mb_qos_set_apptrust(struct realtek_priv *priv, int port,
 			       const bool *trust, unsigned int n)
 {
+	const struct rtl8365mb_family_info *fi;
 	u32 reg = RTL8365MB_QOS_APPTRUST_REG(rtl8365mb_qos_apptrust_src[0]);
 	u32 mask = 0, val = 0;
 	bool any = false;
@@ -531,10 +551,20 @@ int rtl8365mb_qos_set_apptrust(struct realtek_priv *priv, int port,
 	if (n != ARRAY_SIZE(rtl8365mb_qos_apptrust_src))
 		return -EINVAL;
 
+	fi = rtl8365mb_get_family_info(priv);
+
 	ret = rtl8365mb_qos_check_port(priv, port);
 	if (ret)
 		return ret;
 
+	/* Without a configurable PCP for untagged frames, the switch cannot
+	 * assign the requested PCP before 802.1Q priority classification.
+	 */
+	if (!fi->qos_set_untag_pcp && trust[RTL83XX_APPTRUST_PCP]) {
+		dev_err(priv->dev, "PCP apptrust is not supported on this chip\n");
+		return -EOPNOTSUPP;
+	}
+
 	for (i = 0; i < n; i++)
 		any |= trust[i];
 
diff --git a/drivers/net/dsa/realtek/rtl8365mb_qos.h b/drivers/net/dsa/realtek/rtl8365mb_qos.h
index 70c50ab..70608fa 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_qos.h
+++ b/drivers/net/dsa/realtek/rtl8365mb_qos.h
@@ -35,5 +35,7 @@ int rtl8365mb_c_qos_iprio_to_hw(u8 iprio);
 int rtl8365mb_c_qos_hw_to_iprio(u8 hw);
 int rtl8365mb_c_qos_set_untag_pcp(struct realtek_priv *priv, int port,
 				  u8 untag_pcp);
+int rtl8365mb_d_qos_iprio_to_hw(u8 iprio);
+int rtl8365mb_d_qos_hw_to_iprio(u8 hw);
 
 #endif /* _REALTEK_RTL8365MB_QOS_H */
diff --git a/drivers/net/dsa/realtek/rtl83xx-qos.c b/drivers/net/dsa/realtek/rtl83xx-qos.c
index f294222..37b8450 100644
--- a/drivers/net/dsa/realtek/rtl83xx-qos.c
+++ b/drivers/net/dsa/realtek/rtl83xx-qos.c
@@ -196,7 +196,7 @@ int rtl83xx_port_set_apptrust(struct dsa_switch *ds, int port, const u8 *sel,
 
 		if (slot < 0 || slot <= prev) {
 			dev_err(priv->dev,
-				"unsupported apptrust order; supported: dscp, pcp, dscp pcp\n");
+				"unsupported apptrust selector or order; dscp must precede pcp\n");
 			return -EOPNOTSUPP;
 		}
 
--
2.53.0

