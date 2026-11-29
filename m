Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.186.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795965139;
	b=mWluXhpnmXleAPIzG8q4Dsbk9WHCVXHTkns+t5S763RqfNYXdm1iAFB0uxxeFtIiD1Bz
	 w4HPmlPJJ/pYafkoYm4VZBb3Q8DoVWRhkUmBYuF0aVKpn77A7Q85DmWcNvDMjJ8iRAAU1
	 3/93X0xqmorif39/zw9vl8TOYyp1xp2x2lai4W0S7wOY0+40cL9cbDm+y5xqf4vhOyRwr
	 SMBc2X6iliwIQQcTpzKC1+wxTswrIX8c4rHmJNqkfBGxKfPPYMDXwmCZKvfgZ8YBY0ccQ
	 HluEsYq6SHVI6rGIkISfYa5VCzlR7VsKIxNe+emCSb0H91ysTpiBa6vUUN08TXeieBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965139;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=XYjaQSMMfdvYF2Jur8plFkV/lm/IBZXmZe+9Z/yQbU0=;
	b=uhO7O5jXXXEEhUXgXwZK41LYSB4pP3PWRZPdhvAPNRIbNnhyOB8ZU8BWHPRYGvutg204
	 JbHqJ5U7/CYUhtcAtmqrypA90wDkupgJzIu3EhPVVlBjkHWBEFjJDesMQbdxnIoWqlzek
	 YVLZMBxslxaV1if3jaAs+6yNFPwd+OO1kA/MTnMeZ6EJbBxnhEezDhiMoca1eUjLCUn3L
	 J+ao9U3l3/vYhkwqWkb9g6FW679qVwWpjRJAolVDGToikkk6loD7j6iq+EeH3IZTWpVCj
	 Xm5prjjiA+85friA/rcprptnNGG7cQoBbspWphCkXw0Hib10WwWvfBUh4/QTZNoewnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=uIcSnZ68;
	arc=none smtp.remote-ip=66.163.186.147
Received: from sonic302-21.consmr.mail.ne1.yahoo.com (sonic302-21.consmr.mail.ne1.yahoo.com [66.163.186.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC521606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC521606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=uIcSnZ68
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795965138; bh=XYjaQSMMfdvYF2Jur8plFkV/lm/IBZXmZe+9Z/yQbU0=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=uIcSnZ68hJRjn5wX8PciH4C6aWMBiyBFN2AmRR/sN5mNDJqK21K3vxU2eSbir8F1I1FdRlGexRP2RTcBRX7wjeiM9mZoXlqLp2RKS2xukKXDr++1Ah4DBoBr4FTkABcFUfR489LJJTrYTAmE/3cnPGTc2JPZo4vayNKC2WGtwNcLso6e7vZflEK5OwDkSBi0DFaaMlD4I58DatAt/TSQT9osq/eL37xxohjQWBfzI93jeiJyI3ZZicJMMq5KJ1Kan1hDJ9g1TECVICREfAwcl1kSGjXs/h3c1Sr3Xs+XtGDgVhn25dQQF0sujXJJuh+bVXLOJwwqQFZV5W1UgJxYIg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795965138; bh=fWs8eKP2bSzFItLLLIPKO8d54VK6/1eeXYUQLi8Jvwm=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=aD9QQRBeJtI/Opu4Hn5lw6tJwc+P20wZSvgUtkdGxrChyx9+vyaBDpYhFLH5uoSllxvndJR/7vr0GWWzBbK8FBa+la7JTWqqgAUpyyXj4BBtXAs8sHBmLwjSOOw92lNW1RJASuPch2u7iZV5dzJzneC9pgFJpPx6MbQ4NQm0GbBty8aNpyD8kxyG2G2SXEgFAbCHJr1GcqyoqJ6B3tgk43AQFmxRWO/bA2lhaufyw0o4cSJUh0sshMIJHlN8BpoG1pa2YR+lG9ZZznEWWS0isKa4g8stGuQkpmg9GfhlusQHfKXD0Hui+Wpv3NLG4hDZBUqzjckUW+6jRKxFSqqTgQ==
X-YMail-OSG: XWAHaMUVM1nx8Rr68M7Otj8C9SBnMgbPxRJPcDa5PURELOZc3u7kNDuQePthlG1
 a.vybru2sSaYpkPzLHAXNLkdPZhEYr0lSWM90XujlBKe1cvLzHQ2ZFTsHugkAk2EAqI.lLUHB7u7
 oyi4LmJLDfM_RsZaN6tbhVlq9U5NVFmon.c3fFIFw6nB4qI_NzituH5ApOZpXX9XkcsCLSzar9TJ
 o_XaZHRVBUZ_MxrOC2S14b6yJRd9tb1mM0sLielJw130c2KgeeHmw4Y0coB29DKI8klTO6V9bpI.
 qFpCmuWBrNee2e6FKfS5G9EKhj0luZcvJiwIDBLeEgCJAzGkrWvIqmThb4LingW68HW5wj7XyQMV
 UuO12RmYhA9wH2qo0MMvOz2DA67fWd2k3JV1wdqYG_ZJwzP0KVgCITpBK8LIsAhwNFR3w5sU6_Xj
 QVbVHh.cCE2OX2NnMMJX5CSKmTU0H6wdWPEOnhjO0573hFVgUAe7HSLdE9FVsYN9lJvZMsifnRdM
 x_lu2RZjhIiNgDp9xghlec8fraE6w_SHCe.EhjN6fjz4UIIOplJwdwuOJyMzQU1fd_Z75CdEo_c8
 hYJyhttQ_SAIiEerrCTUscuDZPbGAF8bNHcfDuIa6TLJm_IjBOngqh3OX2SznfJwjVg8lq8WcOGB
 tl2ts8q.8vP7xJ0UsLHfCrq2IFOzEFbJIvgbKvNIexcJOtkTNj.8mkyPXmbu8x2C07QthlF9vSfJ
 56H5uf0YB7LJK.FaeW8Z5g2w28sSyCG.KuASPrrFy0K8s8hDvo_bYezhkWmTHLOVY0Zf3Sr6a5HU
 MXesOAp7cQz8Sew_8favd2XUjXoughM2.s_X2owTsEfPd8L4BtO58Ynv9FVISEMkzKMIfdsu.Xvv
 oTezXjvIgxACuDgMcCKZwp.o0lL.H_EtBnKvz3ItqVyqYC_TzcaOjqUfZM5s0rzaqJSwVKGPgA2W
 2GW3DXNX.zx8PR7rDH9.1K_joPRENU1yF4dolZyK05q8BP1uv_eVxpCmSt6EQEbY3D.AMtJqnEG6
 ARErQEpScro2Vf1fF2RVSgj0hwg0Y3SyaDWOhAuZJy7yrU_hjio2nL8QvF0GKwSjdJUTlTyq5MiW
 BibYwxTlOYTEufOg6Ork7eMx6zXyAbIZY_iS5Sf7nLgEQ8s8g_LnGZYFV6oLk.voo3h9ODMZI25Y
 i7gPHSnMvmnPBXQ6i60N9bJxQHzxHMBHqOnnUPI7wblSCDX0aFb_yGLeRUea4RbwQqZbxy0O2ns6
 X34hBZs8NHjh.lreboJ7oVOLHcD7lsP6RUiefPHS0_6DdlPkfmGBQX3c6shxwGrASWCw6aCsseMf
 k8oTOIuxzoJftihiaUS1YEvsGkZ2WBOSpVQsTIv7bkzXOkPM3uwXPjIMqymsXMJhojV0obK6u_G0
 sZetE9uLx7.wtG2ZBn.2etHYS7boVW2gF3jkCWTx.2tupACQH524yogh3_rhSH0oGYR7gERo.JsV
 xLJm9OSSuYccw7062OxdZA.xIFmlcjXpjgTZ0VOqMYlrQwavX0aVcs8oQoStF5jGBPsIr1Wixeg3
 oI2wUWOx9CiSWaIQzlqjgyZN1b58s1DPfozcQKu0iCVc78aylNo06IDIrNecqQanwNLCNMUkffCX
 t3cUqD4f2Z8AihdbSmSCM_jwvImmYWYIybplaLn5WglXK1zplqpmadYHK.mLeQ7amQE5__bGZ1Xj
 tGUyl9E2O21WYKWinXHsf4.vA6G6zOusGGG9m6IzLjvZjoXwgRJmo_jnbPLQXB7CBisTus514AfE
 KJlvZkKNvMX82hHKQbLNh.Wmjrx6KsTKeLYoetwhBtoz5grvaEyqkO0nEUwvm9XmT5Pr5RNJ2EmG
 Xnz78Zl3dhCOjEdpERTsI3F6wAjoflkcvJMxls7in_ewog62QC050To6qLDKn8jxW_MVcFsjTXP9
 xzq9fPa24TeaFeCB5iZXucEPnwIGWTld6qf9eFAGGMoZZ2aB6ecWKkm4u8fc3PvzL6S5V9oFZbPZ
 3J7ARYHIX.YTYMaAH7MAuCKJG0Z1cYrKgQ_7qStgQ1Tu0s9Hj44xt5znZUlDUGRt79EJ0ZNj0M9A
 s81M1ehX7FUCCjR..JLmWpFIANOTAhWLH0StHC4H7VZ9_SU68_SmRL3XZpxhQ6VWD4whLk63Nd4U
 ohB4jxDUmDZaX0LTyg1ho9ed6ZlhjZyDdJrUqDl0zkPuUPtB4CBbZiUkXb..OMatuxJLyzwWsvo.
 X1I7692V2GU2Xveg.CwC4pW_vN.I1w9lvIfoZMcrw0CEb_nTAzIcV8sv_opLTNAudXcMGM.iyLdI
 QNkAJ1ObCKxPlL2KEfXw9EwsQD5JPBYSUyt0bUaGdZkn107Oi
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 2a364c2d-9907-48b3-8e57-54d40b2c8762
Received: from sonic.gate.mail.ne1.yahoo.com by sonic302.consmr.mail.ne1.yahoo.com with HTTP; Sun, 29 Nov 2026 15:12:18 +0000
Received: by hermes--production-ir2-7c4859dc89-fxzr8 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID be973dccb1ed6cb6f0e541ec11aef82a;
          Sun, 29 Nov 2026 15:12:13 +0000 (UTC)
Message-ID: <f8403d48-39c9-45c8-977f-f029c04b3f02@yahoo.com>
Date: Sun, 29 Nov 2026 16:12:11 +0100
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
Subject: [PATCH net-next v16 14/15] net: dsa: realtek: rtl8365mb: use PCP
 numbering on family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com>
Content-Language: pl
In-Reply-To: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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
the port priority to 0 and keeps 1p remarking disabled. Do the same.
On family D, convert between traffic types and the chip's numbering at
the register boundary: for the port priority, the PCP-to-priority and
DSCP-to-priority tables, and the priority-to-queue table. The PCP of a
newly inserted tag then matches the traffic type whichever source
classified the frame, and each traffic type still lands in the same
queue as before.

Add the family D implementations of the qos_iprio_to_hw and
qos_hw_to_iprio hooks introduced by the previous patch. Make the
qos_set_untag_pcp hook optional and leave it unset on family D, which
cannot assign a configurable PCP to untagged ingress frames. Use the
absence of that capability to reject PCP trust, while keeping port-based
default priority and DSCP trust supported. The family D hooks are wired
up by the patch that adds the first family D chip, so this patch changes
no behaviour yet.

Gustavo Foletto Mora, who reported the issue, confirmed on a TP-Link
EX511 v2 with the baseline QoS configuration (no CONFIG_DCB) that
untagged frames leave tagged with PCP 0, tagged frames keep their PCP,
and the QoS registers read back in PCP numbering. Neither the rejection
of PCP trust nor DSCP trust was exercised on hardware, as both need
CONFIG_DCB.

Reported-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Closes: https://github.com/openwrt/openwrt/pull/19644#issuecomment-7067296792
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
---
 drivers/net/dsa/realtek/realtek.h       |  7 ++--
 drivers/net/dsa/realtek/rtl8365mb.h     |  3 ++
 drivers/net/dsa/realtek/rtl8365mb_qos.c | 56 +++++++++++++++++++------
 drivers/net/dsa/realtek/rtl8365mb_qos.h |  2 +
 4 files changed, 52 insertions(+), 16 deletions(-)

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
index 7fb1a46..4ebc46d 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -61,6 +61,9 @@ struct rtl8365mb_family_info {
 	void (*l2_mc_to_data)(const struct rtl8365mb_l2_mc *mc, u16 *data);
 	int (*qos_iprio_to_hw)(u8 iprio);
 	int (*qos_hw_to_iprio)(u8 hw);
+	/* Optional. A NULL callback means that the family cannot assign a
+	 * configurable PCP to untagged ingress frames.
+	 */
 	int (*qos_set_untag_pcp)(struct realtek_priv *priv, int port,
 				 u8 untag_pcp);
 };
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
--
2.53.0

