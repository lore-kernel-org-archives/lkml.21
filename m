Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.190.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422102;
	b=KHKHMEyeFWUSMo61tPdJQyuim6KklMaYik4QPwu+yNDGdNt6/IDQURvexq6AkT1Oag/H
	 amOMWIiHomdkljydY3caiAorIkuFUyJzXCpzFNvzbNiHMlniL49gYGlFHCw80Bz4c+JSV
	 Yj+OA13GaWZJb8C1wGzky3oFQRJdMLnz/TTXVHIAETsjkU1UF3D4+3Ij0HATMIE4Dsm+1
	 rvxoyOJDfRDaE+k2fsbnqT/YqIrBDDfCZbA9BbZnXG5xk+eKat7K83KtpLi+yPwnU63Yv
	 KHxsY7/zh1BNfT6miNu7IkShrpUGnZUUOkmIT1bPrsy9JXcD8xBDAE+6zr8VeUvGWCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422102;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=rbrlKGcK24Q0d0qNQ2tKnNcfQ+hdC5Is+HjcBeibLKk=;
	b=A3PyTBmt7m7eEMkQ4/n5E0gZvof9CMnROK4LeO2URCILStNg1J/Z+8Q7fvv0TDLBit8i
	 nEyVY1IQssxOBhWPycRY/Ba652zNgMvz7Qf2D8LGAj/syjynm65cD6fpuYILN46K3aoEJ
	 yoQwMVA6YW2Dq9AXdyQbefOfAD706yZZW6j3nxoBPezJgEyngYThx/BpF8a/mDwl+Acpd
	 fiRXrWGUhVXE4RLy1e5PrKicYVAUeNLxPblMkAygfIoOs2sDYFfZPHaViRgwH/39oMPUc
	 YxyDKwsiRfWllpzbvuPQ4mtMjiZfKJg6whnW8q+sD3vPBEvJfk/eqYT0RthGmWhNXtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=eZidspKE;
	arc=none smtp.remote-ip=66.163.190.147
Received: from sonic315-21.consmr.mail.ne1.yahoo.com (sonic315-21.consmr.mail.ne1.yahoo.com [66.163.190.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43531606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43531606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=eZidspKE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796422101; bh=rbrlKGcK24Q0d0qNQ2tKnNcfQ+hdC5Is+HjcBeibLKk=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=eZidspKECZeAKSjhHGHlBx2HjLoeqr0Lflkg0D+Ogx7IDa+C93pCcCgJOwmD2S5XUStb6GBiATq
 fcKl+zxvvjBMoAqoC2TQvSq6L603rkQe6lKHY/zsqfKuLNzptmxBdSigkzram0Jb0huz2pTTpNIXN
 ILLuoRS++rdN7mQvE0FElO5xOZJSjXNrqxAJlkEdBVHNWbuN8sP25mioFfyL5xCou/kGNocAoTI03
 RuflDhBSIURq8bH2NF0rjEmctr+BkYHufVuFJR6cty+ZP7T4g0WP7vjx5eY5jtagtknMS8dzT3hLe
 i6uBrWbiqp7Ct/cZ4M0w5y3VnV4Tx7bME5NQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796422101; bh=tVK1h6ybyEE0eKVQm8RBBXgkTeIR6p+eR6kE+3pp44l=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=b9EmHmIbWxxipuE1xqhDIVYUqqQ
 HtteOAD3NUUqeaz65S92d1kfl4fAlKylTwaD1OhEQg25+ifw3O6vLxqPOTqvf/ogOulTuwSRLs7Pv
 GENeLBxfyk7JtneWa+o6P+qINBwZskF0VqYQiFp8Mu0t5YWqJNYqa5Tl7Rv9MiFUQi4MBwpgUnkwK
 F8FoyO96BV2vPCjNpRZgIlEeP5eLM9E3IrV9b7C9f3yNYlX1XrTyFT1mKw7hhLv9S5geJgGZM91qt
 jE11LpSQyY/Dm0h6YXhNIdL0SJRL4IfJ4w/B0LNSHF/ukGk0BbpvIjWhUWD5WueZCHXcJM+QRvqXx
 XvYdTNA==
X-YMail-OSG: hAME51AVM1nFbHvlxSk9rJ4wQvnRSRm1IXoXRjbNcuYCNH8FwSEznYHYKC95jQl
 tp03Ldhcq5XxRucS6d7EWQhcYggD5IczXtE_nd1m.8RYwFg27xcYTnlkJO8nVnFb9p.6R7Z5yvR5
 YLjThrNToguNUibusd5Yf0KWyjfJIC7u0FdmMXVakmzx9FLqWdaCvwXtoMv.ovr3cXHXhMv2271d
 LGTsywS2_dEEWoTc5lPgIJRA2qPLuDMsYwcWvvkpUZRyYO.E79DsPe.6A.z7ouPcXHcpQWx5Yqc6
 t7gCENxEGqGI00AGhIgBw8yiIqMyRB4TLY53H3pqtmutCcA4wBkPNfiG_N9wkUAuJaYRoL7Y2wVh
 YDtOKGqpSSyULAnIBXE.8rvRBgdkNTII9cRySk_PPm.fSi7CCwFX8Nn1yX4RW1U3n7TEFf8ByjlT
 P99Iy35KNszSs.61KbDPWj_elkantCrhWwmr3ues6TTAk.Pj9hPaJmXiR.Vlamc9TZne9Cr_KHH.
 yGV.Vul6Y1pBsDMaQeoYbGpRS72UT2M2h9rrABuAjlR_vowHjYpPI3IeHrsqP6YrQCLv1DJNwbpz
 TbQWX1zx4ORJ5AvBehs02kRNCd2axUFUslc8HrfJCDhOPBtOUECm1ivrt7OX1ZaqgNzGLjMqvTOj
 FsQlB4Qj.rl0BOCThL8xG1HoHZb7f6_LjyIEqRb8ScC9661K5XnIWh_3.4575d6tvFZ2LYPXJpJ8
 Im.gPI_mRvqhlqI3_iWa1Mpah5.leiypJVqOF.Twt3hAMqoPARCs8x0CzdSQU6Q25BJsEXTFvi.0
 U1nWkyysNBv9hfUzHypIQMSwOfquginYT4ayMrX7VBxFuSIHAaeGGkFLpuWA7QJX9K6SD.PqGj.s
 7zBAWp6_Pj7zlfbkAcxe3XVgJjn7YlQix.yfYxiBCbT6.e7xF2DeqAsMBvN74YYYBdns9CY6RNdy
 87ko_r9hp3uhJXWLGnGjDV7xYMETDfvUS.vYnHmHiHyLL_S0BSXccNeMhsVlCZ3rVGOp6dFc5ksv
 p359qmfqxE4srE0GpUK_MLVcSgghyq4Ac7.wthlQpQCcSnMPhJokcdA5TkSJ63xv4bgdaH83G4jO
 YHaybX7Y6VsG10IPVe65oIW3xxpcbuF44375JTeJxscrzy6fPIsu_R3Vdjw7XEKWSy7R5WeGIasj
 7nmzSPkBYqwLsomuEW69ARMmJJBMDS13tVk73jgchq0wdqRDhdJVY.MKzsgAm7scnVIYU8spbVWB
 z0g1P0CoFJPpbVdAMbFNu2BQR4F9QIJUaeWLe4RsraP8Tunvxc7loDsXZKGTEDoV22XuI._LR29Q
 iXpaychU81EDJZHL.KnEE84qdeAx53nKHCtorGn2c6T82iE1KmHlYM8YwKahU5Z6GDXovfxafnZT
 uZiPGdqNd.Tm3h0cs6Kzjslylzksaor21zCppi7C2nW58V5jatrjHJ4gpXgu1T4s_4nvYBpfKxU_
 fcG9P35BmE0QCfBL0aLb8EWvA.rTdMUJen1WuiZtsVBZi4MjrRdllTdViC4JePgt_3yBR1WMLOkr
 7M2ynD2pShVxZbZROaegvPuI9Ak7szcfFcuLPHZlzWAj3NlgcPe7rpO.c73axurg_H9gsrSJhhjq
 qTzKtKd9wL7UeFsGMdgMJWm9s4P4TYH.d9t_2kwUpX0r9k8BjGgifw7uQO0xwF2JpI2R4V.Bhaqe
 j3GyNal8wKKqHoKHPuh4WLZHz2dFqXno0Zyp48PCaWkkk6CxuEMMrAyobn6ssJ1IrFPbT7P.y2dw
 OVA7yyF.oTLI1Re8NdLnPNiKE4K6Y158XcRxhXFKp_aHXKH57hhfkH_TshHUET6XU8o_N3Ymjlr1
 khfS_4fc9X7lg6hlWdgi5FLWOQuOabfYHpxTurNqOBluGGll_MFMpkUhn4K17dcPu8gA0IAxHLxD
 KBK_Cu8ZjQMWe.xVgAmF0V2YfN2.bt2IlqQHaPCBVbJFv6cZn58EnQTCNYFUy7eJvjn2rPFtMXHD
 csmcKjKV4di4AcXnzsYAiZ4v.2t9XrwCyzMGtLbKKFY.0_vT7Hf7K3hXLaAqZkfmKaMzk3.ZbyKz
 u2ZQxkg190NYcpYfTAtrjDiIwTFPcz2V.5TS8aC5z6SRBKH9tBGIMMAjlHQNrr4yreTAB2rogiIW
 FfnmwNou5oLbXaw6a3a7kZa1vwzBjD8_7GY705i1DVTYrX2pYDJ50hbCYnCRrKNmNG4OH1JuGOrY
 UIAG8TjYIi5_A4jh8aCmnSwFxh63KjukhIAnG1pRdq264e8FYFuQWH_eN_tUc8An9y8iDyB1FmxG
 QXGlmNlugdBgYUyFN_WJaRwlJGrtqp9ns113YSaoymiI_xsup
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 4b4de165-1510-43f6-a511-d6d5e80ff17f
Received: from sonic.gate.mail.ne1.yahoo.com by sonic315.consmr.mail.ne1.yahoo.com with HTTP; Fri, 4 Dec 2026 22:08:21 +0000
Received: by hermes--production-ir2-7c4859dc89-4b66q (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 39dfe3073a8d4483dd474fcafa79f247;
          Fri, 04 Dec 2026 22:08:15 +0000 (UTC)
Message-ID: <97daac4f-c9c4-40e5-a67a-bbb147504a95@yahoo.com>
Date: Fri, 4 Dec 2026 23:08:12 +0100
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
Subject: [PATCH net-next v20 14/15] net: dsa: realtek: rtl8365mb: use PCP
 numbering on family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9efcb80a-517c-4413-8261-4f9380e0eb83@yahoo.com>
Content-Language: pl
In-Reply-To: <9efcb80a-517c-4413-8261-4f9380e0eb83@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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
index cee8e65..3dadc47 100644
--- a/drivers/net/dsa/realtek/realtek.h
+++ b/drivers/net/dsa/realtek/realtek.h
@@ -185,9 +185,10 @@ struct realtek_ops {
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

