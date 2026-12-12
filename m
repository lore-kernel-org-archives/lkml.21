Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.185.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075472;
	b=vQUGLMldoWXWh1Oaa0YQeXxTUWTVY1NubFAxp4b3p9qIjTbEHFZRrzfhQgZwM8tmhxob
	 a/l0aNXTO6Iech9QIG+lmcOCUqgNsrOZUJZPMC67pBB3QMzB05+pSG0BmsddICafiiRBr
	 BapMmE5Bs0b7EYe1Bol3XjjPoPZ7AfNL007v3HiA6CDu2C19o3oBmPQ6eGZmrhRTteB+G
	 kZ7739m8KGRJygddDP6iu+pqRelEPHFZUFp2GyMc8P8m0Us2ymGRNNYbAQ5DgiuK/JJTy
	 1H0hdXFni/SfTXDRh+yzhgZuQu8dM24rZ6TFez85Asii9/Har6e0uPsY34kNRbVgAiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075472;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=5DYBiOHoS8ywn8sWaub44sqv4ebjRp/LsKbLUfCRUD0=;
	b=W+2+RFztMj6B7hZ8SrsmWPm6mDwgkK7kcGNWsdvMJDchIiSonCULpPcQrNc8SwBsxG2A
	 7Fh11Zqo+Is2LPB435biMN4bfjJOzWQXJhKiXMT/99roapoKYfk8vUgacuccoZVhsjmVZ
	 +DTv9qrzAuBUrfP8NVRCuIlNxc4mNBkBGgIgqB3GAO7rRbNJIemplWHOXn9IddxJGM/4B
	 IqrtgcvFEJaNc16oXm9qfu3Uysaf9WXpgNv3EZ7Vw+jWJZe3sDYQMwmEBAyLWXIrMVm7x
	 GSsxuVeqh7UhcA6zqDJZ5hBU+jIYrSFfCkkgi4BS/Qpa7ohm47d4LLj37Wzfiq3Kjtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=K+iFTN4R;
	arc=none smtp.remote-ip=66.163.185.146
Received: from sonic305-20.consmr.mail.ne1.yahoo.com (sonic305-20.consmr.mail.ne1.yahoo.com [66.163.185.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0E8606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=K+iFTN4R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075470; bh=5DYBiOHoS8ywn8sWaub44sqv4ebjRp/LsKbLUfCRUD0=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=K+iFTN4RvjPoTSQdr3jPdoURPsvxpAKp0w/1a+gbzh2Sj7VIn2JdrqZSBniyPtqvK2+r480MHOT
 p60Vy1QEe6HuvSoyo3tIy4Jhr1kkFGYD3ZT+NZ5nJ23fvkTcJm43DwgOzvEPAAE/punjwT95KzKt/
 ZD9khbkjiRbTIZ+QaoIp8aJgduRZnwi76SwnPC2VbDJVfYVyfjuDIfF7g3OxE/ptxNr0Gheq0+eNG
 YAmgDXMDIpcoMjR7tZmIZfPMqhuWBZJfATCB4NJyr/9h95GQDBV8NJVfXBtAZ8vjJpeMu7ogK/Jrz
 5UaJcUfh0W+wVme8BzOlQU5m8zbwB9oT/BKg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075470; bh=h0hmLK4MpOXC0EbKBHefRxR8hUMOvpGAxh34lO1Aw1d=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=B1tNZmcbml0DR2BPOraXgQr8red
 Vm/ZhPPl6NQSwSDcRokphzdFEGsaBeKWXcgqf2PORlJZcl08kqQ4DyiMivYSIGUPDYaYe8BVR9CIt
 eeSSXOU6kWU6p+EHnnuuBQH4eRuZXn2c+LHL4sauHTTVTeR1mqua2vy4qMcQQJ8qMK/iGnbTZB36Y
 7n+mJFBgLZ4ASI920JXi9PVH51zO8ablefkEqMvULhgjL9TRd6OMt1HvaAMKbSiLdatj1pUX1mZYi
 MZJXYUN+RkXQqTXak2i21DU5KE5QYiGnz8bxGycPBEVn6lVBgx77HOBKQ0ArjBaRYT2APOlm221mx
 QMzL8tg==
X-YMail-OSG: la46zfgVM1mysEENRXKtklC6KOxRw734e4O06AwoOX8jPDRkeb9Bzl2j6xc4Xc3
 NB6Y1GCRNg6g6x7Sv.wRL8OiQENxym1uDVG3aakYytL9_DK54YEq.t_JY2OXwt22uQx2_7wnxLxo
 h891TBzt_WjjxeMPeEkA7b78GDWLIuReY9fX8gyaOd386u9BGw2OKSB60nu63KPzcpDiQNG1l1Xu
 lv96DvWN608FfFtbzA_f4sBZETAaS11jHowr0YGXjAxzQ_sB.LmtPiFLc9Web5sk32kx.3ynIvkF
 6n0qFCRQMvAvLFbA17TouqBvQuF_A9JPMQ8b5KiGDoXIhDLBvVv70FyuMG4L8u0fbip1672X0w7z
 vFrwhMx_tjGSFdceXMR3Wo_YTwDBTZP0dKX8Oa_hTlDqYqvnHYFeCKoccyKLc_nEvdjNH0PZk_fY
 1kw7SwjywjJlJNxTWiMCPyI5Js9tIdHfQ02OOg1o0yCSUruDF0fnxlttl6buG9OJNgeBV.kcF4Ak
 XMpTCCGdB9PlRc3HmJ6FdvMInYBY4kXSI3etkzWLsk3v4sXq_eT2lrgc7gpKKidb7yhZKPsCz4QQ
 jEYn3WDdt3oBt.jYvHdIwAN9f1srQn.a5ngVdzjWP_fQz2vpZlDLk2mbqgFTCFRVclW6IxyAOrri
 gmh7Ajrqj4CXEvDfjPQNCkWVB43MjlRHLnLyjRpoJVTDsi3KCzDqeXOQ1LXnaz3Eik2m0fv7ow7l
 p82Dbj8WWAikpa8q658daxvCPJfja0wsjqyGWli_NUCTnNzyGMCzBpYMy2DKg4zIWUa1F.__REjm
 vkiQk3J.HkTvtPshwv.JuGXOFVoj9ffwem0Q2k9mX0d5OAf6SN18s57m4mgWZC_yQaIR4h20aACA
 lEEI1p_NREOeSuWHp50FdaWZSGbxp7HDkXIUMdq2Z6OxpY2pg3Bpi.ln8vGe6KGumyqnr6pkPDnI
 cCYg7KkIqXN8P68HDVsCdeB.0ejR1hmtk5fiVw0dxA41_kc21x15ijYLNROxyXj0AXMZFHBNL3e5
 7SajnVrPxReCigd8_q2wsbKe8KjjhixJW0eZo0FcKv6Mw_lDYLzAHsXEelwQgkdzYKQeMBo5Kgi0
 8x9sy7hjOVVOVs6wsb8BhXdH8vh0kq10Cpbggj6w4MS9kYqvqmZqefmZkv1apUvANX4EWyqhiFg.
 7rClVpFNkMGgTbOg3VIxQfvZdY_LqRhqc_LfwkrjhjEjfK8U9FaqNWvm6jJniBwYhfOXiK1Coc1k
 EA6Vl2kuWOL9pELzUZjUo.ZWLE6Wd4lyGmAqL89OA0hoF4Gtf3GjkZCwFBYxSvRQA9xPtF.23bQO
 9rfgJ9QOdOBdskBllJ3kj9Joghf08qdi2BlWMOB3AshoxYQNPZOv9FFkRsFhHl4P__WP_gnqryxf
 CPsasUXXVlOI7EcTrTgt2_ogglV0sqtrstTc2vDG2Lwvbkh0sm_zfhrcZBq25DwS.VhIgfrAEq8b
 eXRW7zS0REZqfb_sTQNkNJjkvtu7tZVohk7S.YbFUlq7iU_xNT3hYi.DAGmFXGKav5oQrzhDISNd
 s8mnQJcjMD2f5TMk8miN97YBnzSyF0zctP2MKh6B_z7npFldfkZqvCDtPjPR9j52m_8VgIYO3p_h
 IJ3qlDpevzQ_Td1ImcDM0URfvaZ3gsCB9Upk6RO0SzduiPQeuYHMUgCUIA5rvBsf4QeKIxIW2S03
 qOM92XSAhUgzbTrxoIrAX9QtpWgPN9OeJ_faBZW9KOyLAtryiOEmotzMTmJOs4Mb4xq4oqa8fnx9
 lclIxHkTOvOdnGm0ObtClWZaw2S_F.tyAKxA0f8fqaNqwajZ4K6.pYrjEvk0cSZw2g6tqm95dwqF
 13jsRM.gh0knEeUCQST66HEvirADX_23.ZYFSE3SRGDBXuz975RFrwpiZxtkMD6BabHkbGEjy4lv
 vIrDcCKX.UxLOqurwan_kC1c_IWBmVugY._gZAVXMPVYU5uz9py2hWHCUjnW_tZ0fuWOq_xPg74v
 jYTOLkj4T5GAH3Lek.4FICl0.o0xDCvtOpZEWjKRmld4VOpAYqrxGytIiwqnY5KQ2nJeOVhKkBV1
 Qy1_Xlpl5rS1e2IHPC4CxEqsS0gctJl04nzn4_wioC7R7Set0RBKcQagX1IwQJTOFSArrNiHg8tU
 g_ZkYolYMnACY9KW6ktKpQYVfzYdMYRdVEJU4jTwYjYgmlQaZIpt5RtCJptIjSBwsGrbZV52KJFH
 T9aeHrkEyuD7LYrAMVUgpJsun.yNVdmJceEEgbC0kmRZPiHkr2r0nV71VKTc9M0N3HwfcoP.xkG7
 rzYAJmz9bEnH9o44VYP4XkMBZQz3.xNNx64zpLLv0qJbI.V7f6dji
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: c69727a1-62d6-4eb3-94a9-c56ad06019b7
Received: from sonic.gate.mail.ne1.yahoo.com by sonic305.consmr.mail.ne1.yahoo.com with HTTP; Sat, 12 Dec 2026 11:37:50 +0000
Received: by hermes--production-ir2-7c4859dc89-622bg (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID aa6883de6687af4d0f34b79ed9162e14;
          Sat, 12 Dec 2026 11:37:46 +0000 (UTC)
Message-ID: <1ae4d085-fcca-4ee5-894b-011bae593221@yahoo.com>
Date: Sat, 12 Dec 2026 12:37:43 +0100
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
Subject: [PATCH net-next v23 14/15] net: dsa: realtek: rtl8365mb: use PCP
 numbering on family D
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

