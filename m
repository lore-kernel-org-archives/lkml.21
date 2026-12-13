Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.186.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181158;
	b=uxuugMlWcIUWLamtigFKPIifsy95nlWbXC6F49yzTQ3xoRU72pKOi+zGhlZuPqAhP5w0
	 iM3cXoO/6N6mociGZrxEVp/kB9mL6Oia7qvPpifquvQ/5v0EflaROFLwQJO4c5nxKpOoZ
	 EaO7h6268v1VyNCPcqdqf2CGxxxUnmvvsXlZovxW8vygfUjerNZ9umXKMHbKftFKgVoIG
	 Bb+pjVOkbA0w19MOqUHu7tbEfRMVm2ayiKIl64ZFCavVwPdJ31bD6f2UoH90PbMwmV/HO
	 IlIdY7fNecoMcj8f6n6PYT3nRqqOsxN2bCPwxFQW4k7D4DiQ7bSiD9hhS5OLRDQXskg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181158;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=5DYBiOHoS8ywn8sWaub44sqv4ebjRp/LsKbLUfCRUD0=;
	b=GBQmNYjtd1gcB8PjSLEcgMWojUnaWIGmXitmB63GvM95TwvKoBAqK3/vX8a3RxutfS2l
	 R/oaXplwq+R1B+2PFWKpPRjI21kASNO8UPy98gzP8MaFUQag60yjJD3PqWASDxO/w5ZcJ
	 1wRaFaJwTzUgodGsUPWf9x706sQAb4CxZwDUUY0aYqxsJF07tBbC6zMznV+ft3VpmpZJl
	 EmEnEMbNHNAg6tXdvgGlBymVDMmtzPOfilguPHNuo5P+4anDxaorHBiB1yhBEHBnhFlAy
	 wRFneJC4KqTjv+zY0gYFtR24DwuHIA/8oG58iCrTWrymyvaTL28yhspAMPq4OR4oYJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Th5mv8QJ;
	arc=none smtp.remote-ip=66.163.186.147
Received: from sonic302-21.consmr.mail.ne1.yahoo.com (sonic302-21.consmr.mail.ne1.yahoo.com [66.163.186.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CBD606A33F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21CBD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Th5mv8QJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797181157; bh=5DYBiOHoS8ywn8sWaub44sqv4ebjRp/LsKbLUfCRUD0=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Th5mv8QJBDtcFtdNP/tnZGHDNAD5YiHxSadpBQroksAFpm4NZ1Pmo0CxI4vQoLYjujBeFH45s71
 NNjW4TdTGvymDZudB4IzXZl41mgKWW8Lhuiy7f7uLAzSA5AgiVYFA+iwocaCj6B9Neu0BXIqe+1Ah
 gjPIemggc2tG1MoklWVgwmSauplzmWJj093VSw/afE5LOFF7kRXvozWzYYrYbLJO1FRJGeR25LUhi
 +NnHYKsOAuFt095jVT6XZukWqa4jjp73om7uWwdIEVgdE4HBOyQhQojWP9dIvaN1ycgkMbeFtQpTA
 P5lnrxZ4qrN+LN1ngZojBD9sJXCnyKObHT/A==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797181157; bh=wNwr1DN5/Igh4O2sLKhPhi6scy6wasSRmq3hdXtEmtG=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=TiPn9jTh6mY6qYsueU2kjMdInKZ
 Eby3J0pEBDeSTLBAjYWRisoQS9EP9HXXALx4prs2ng6qxbtbUQ37NpH5AGtqUIBJXaeE/m9/L4j18
 gWkkDhwmEpUqPzSfFt1qEFL1/jfflHva3at7iUbK8s+A8DKXXZQfBZBk46skbfWQql3aeRtP2Da0j
 /W2SL74b/w8HNO1PQHJRwItWIS1zLMwaiCRts8iAhDsCIXJEQXf2xMldwhUfHC0wuXlgtw0gLhXFU
 ppJz4Up5Y8Jl1qyK4nErWjY35X18qfLGUXOv6tN0HoBOXMhgm59jTKMkRBc4EzE+TGaOaj+CrbGUT
 BAYJ0TQ==
X-YMail-OSG: BdP.WasVM1nu0IDLaLS0dpevL680Y7JDP4IPSPQv60DyqKH.sUofJe9LxLBALv2
 V2BVaCeJRqZ1_K3vvkcDSNKObT7soR7ayEO6xIao1nSRhVhUuqSZNPoFtlF0Bf3Sp8_qpbDWMnz2
 ThwOmdSbQrUna3uEl_Lf4MjzQZaxmo.f5SShlEgmzn59Coxfa3wnrEmHmvL6dbABdHzHOFCpn9qr
 tZwg1fX7jBQmcHKojEcbNPMs.4vBTSOEjlUw6o1n3xOAt8p7EO1udtgmu4qYnElrkSlnPJdw0n.n
 NZ6li5BOLSgP8c8W7AF1_yymH2V.ynEnEcAPuk4wWhlzlvakZE4hOle7IiACGj7NSYNJiVrDy428
 1zUQRVW4g49.UhHT8DfvHg0rL6gOhQuDO4Cff6Ra9Fp3FkzkdOeWiZsk2hR5ehnutWLzqfApU14L
 898dOgV73kWkV5UPCh5xlUlcpnMS4skeGVVXENoQ7ise_iw3dPNeya7R9DYsF.nmDEkbUBJ7XfJw
 uhmzWtiCOeNfGBLDw5HZ4X4DVvKreKsNMZD1hfLCx2jrT2XAxfqi2HfLHFUiAOlvpjHhi7fzUnsq
 Tj9WDd0vLEOMCc_M5eoy.uGqvDU2l3IagA.eMEqIFklF6KxnrCXKCq4aYUWzB7gadTDTXO5JdJys
 z_DTeE65IY.h7cNUG9ByFNUpieOyFD7tEAs4dr6CNT5UsaNkJxcRYkgdAOUSX52SVo.IEXTqG9An
 6tOg_7KsBjZ5ylqZ9dZWrTij0rJn5H73HmGz0ex3kZujBIlpkjvCb3vXbPRPvMhjpLNeV.knYSIx
 J9ziXFKZ8eG4fIRocVyF24EKLBuQ_mMmCsVfRuhoa33SPxGB8NcsaeA4BBg4_bTjWyeNXKzfczb3
 xWuA4NORrz1PgEIFVTCbWEICf7ZbvSDDWWoAejXTx92PeoFdA8kv_R_F9.xgAP8LJYS7IVT9Z5Y3
 sIahWFwBSXRlu_LO3d5SEzf30er_24Vipz0qKPQi7AHEQcKbhHrk57imDxls13AF6.QcGwZdgJNo
 VG1OYHaPlHfhUFOzAELlsbqb37M6XdX.dS3Ul083uTtJzuaEEsAgcV1pEXlK_t.enmoZMXSFpeTr
 GA6krBRrQa.T1.Ms8Tx5GCvUsfL_IzBs.xpqIlQgokGyYsuqwEEv4lDmAsg10TOPFkVhA16g2d.s
 3krx_EK5q_YyW9iNKkHT.ewq8s6bdaw8Rnmyu7Yf6mt5WIeC30hGoLDgpfbtD5qbZQ5XehhEI_4u
 BJJCSOoNRyBHvl39dJNHzY2vg.RMMMlXSztSbH1dpyfTT1OhLha.Qn5rAo51qZhJUvvjQ574gbgu
 t3BFWJEF8VJMlf3qCCa3hNoocN6gdcDWqksobC3UjeymrLWMzWsf3PfT1i_7yNrMdeOv_wXgu.88
 daBm4c9pQ685sQ_yAB1TDehkw1mFpXfIhbE3ER4jdw4Yzzz7gHHthev2Oa3m5ks9yD6rzch9TXWi
 VMqwk2OoNTARK9sxg3YibVSAezEH36wuHNPvqN0glxtmtJJxknY3VzPXxEXOsCuHVkfo.fXDTN.y
 lk40NNzhgFQfAOat7lCbcvW6AfIZTJhGV0O7FTqrZJccZpB6A73AmH.pY7qPsJcOrOeVyhm.ho4_
 LwO5xfwR297.rRTIj2Im9GuLzrnS0Ti15xIezSuMBlvr6cVvYQoJ37vUS5O1HzQwPG8KZZ8eepwG
 u5k4RYL6VotixNEGM4t6DlqlAbAl9apfsEnKpIT38S3iRZg71P5zN4o9X_liNBBkHzIY5Qy.Xxqs
 OE5P_hWTghVXi6ZWknjSBrH.zvjNionfCGBGtRozTvTET7Gx_x8dxpOU1xHFkjPsKDHUiE1m92wc
 js8VlTM1OUNr7sIxf2UspNL.COSIdA5r_m1cpDJWagGW1rxjazxBsMkIf9q96fVnnWyHuoJ9ugoa
 DOO8YfyixHftRzHj14Rq3ozF7VVIymnQGDJh9GTuGCBjbe9xYsGUmqGh0FZph26RwK6aIpXXZM3A
 rQLzBEgJ5dsXnwoVICzZKYGa7Yoq9LSTm_z3b3tmFhhQqENZJkjDtFXgbTrOe2Mc94_L7wshbkde
 8xonFWWOUc.KPKDN_RPyVj3vxVQMHOhX6LZK8vNy7goaDzXMdq.KCRuGbF_RKUh6BTbkz7S2Ntb2
 5QxBBUv1XEYIe142SZcaGaVaHHyYHuTp8c5cXEQz5EyTI_nXApltd5rhyevP.xlsajOPEttjFIyB
 b3JGOx.xKHYo.n_KKlMFTipkk8zx4hEwwOYpO4v0f8qp6kNLICzyQAal_8elwpaiZpnVZDr80DJa
 GJ8TPaZhPLfnFPHUSZJXTsxdpLwpd4rrdGMbb3FZJh4Qfa3s-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 4bd26c69-4770-47a1-81ec-cb34206d95d3
Received: from sonic.gate.mail.ne1.yahoo.com by sonic302.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:59:17 +0000
Received: by hermes--production-ir2-7c4859dc89-55s69 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 9966893878b08eaa43071d3c6e8b130d;
          Sun, 13 Dec 2026 16:59:14 +0000 (UTC)
Message-ID: <56864ec2-9fd4-4175-a290-52621d163116@yahoo.com>
Date: Sun, 13 Dec 2026 17:59:12 +0100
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
Subject: [PATCH net-next v25 14/15] net: dsa: realtek: rtl8365mb: use PCP
 numbering on family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
Content-Language: pl
In-Reply-To: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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

