Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677213;
	b=Ueh0CzlBWie9GQrScpMBEwLXBwxNY0adUGhj6sFfgZbwRop7yMR3xaqfvcIiQDYQMr2+
	 sAlrIPTJYvJROtYbjenOsTkhvctWQQDS9m8gBA0ikTXpQwsyu3bROlvhPKSzbfHSsbt7e
	 7XcZr5d0q+mZ4XVFOCgYO7AP3srRtGdgNXEvtBx0C56FKLrVcD/5vSP1Iq4I8nq1Q4s9I
	 1ARSx3L1bnKIgDxqkHcLE8Ru7d5eksfSHv0xSn5izqAEquVk7x6UNzdEsK2Uj5tPuBpFQ
	 G6/k6LrXvHMJOYF5rgM7CrHMIwcDhhLd6TVAPnoe2m+Fw3VNR2oWYFPZTuDAcaE8YbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677213;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=5DYBiOHoS8ywn8sWaub44sqv4ebjRp/LsKbLUfCRUD0=;
	b=3PrMkYur5IkuUlkYhQsLtBRxF6Z32m4REW3YF+4EQwYus6lG9xPD0WrJXYdRUjS4tEz5
	 CgroUo2WIKOpwMywOfDuUVpRIMOOrjUxzYcDYRELCJuY6pSrlW1IrozeBhDgLH209dJc3
	 qFNOF+yeNGJWtTo8/DGZepsHpw0AAb+F5DMJFAA3BXsjDQ6wSZac3xGgfTmNL6CSH12KH
	 9f5T5SEYC4oZg/20VteEpGSLW0x3O6gbpru1AQ4jOlajvWYmyv+SjOiiWvunHEWP920TS
	 zqKv9+dyrPT2N589nhRw+DsHv2DYV2JMaid9IOI8+BoQJZUoKsjTpmacFLBM5l+J3aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=oWRt0ycL;
	arc=none smtp.remote-ip=66.163.184.44
Received: from sonic317-33.consmr.mail.ne1.yahoo.com (sonic317-33.consmr.mail.ne1.yahoo.com [66.163.184.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC2A606A684
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC2A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=oWRt0ycL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796677168; bh=5DYBiOHoS8ywn8sWaub44sqv4ebjRp/LsKbLUfCRUD0=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=oWRt0ycLW2svk2mpKxB5w2PYQUwWYp+HpzWjKxi46G+sMgRkCR4dpsCwquOimXvte7qcPHtSHDk
 EqUmIOTqKOlYGvDMNMEuM8fzhZ3KEZ0JaUOiV8qPFxnAbQDMeO1UnOSQJ6W22P3Ms1RKeDynntw6N
 /v6srx3BIam3ksjl9MSqTUSASs6WR2VBQvSfVz+pUu2/zBgdeNA41WWa9tKqW9o0r+WZFaTP8y3xe
 eUKCJG7Ysd+A5SR/nxtJUGg1LOETjRDQ0zu1SBxzB2zUAHYeVF+lT2bhGMM81KXzHVehN2HWTT+4S
 vBmVJhYOu/wmmk99Hb7Hz6TL9UOTKVQx94Fw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796677168; bh=qJyKdQhJcFpR3QA3wdt3h0IzAyz8SuF68tudN1QtvN9=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=NAMGvTaRDSVEF3nBZi5vz2MIttn
 WX17+6IgekkNQ6K0B3WzEGRy0PcR2HXzolx0k235Ub7oVtx637tbtXwcbe5OuMud6D5xwYQ2cN4WO
 4is+PdPTnLKXWzcduxPjxwbaQptrWqBoDBGLnwDKwNE5tWhgrwiWpsMy0Z/LFxnHS+j1itQjld8qU
 FVo681mTmvZI140QDlDzoqve/5FORqKi5d10nUwbhxU6mC5H3Hzb3UAscXL4CShOF+6qbeizX/XRW
 ETNDSm/3Yobx3SiuaDllmwoIz/yO2f71XdzgIdIA498pkQTtyldKt4mt1RQ6nZ8XGhG9rT4X+HwH2
 tYD069A==
X-YMail-OSG: 95azs8sVM1m2bUklck4i43uNW1QK.9mEaaw7bP2ZCPwpuMzPOgIj.cu1Xdq2kSw
 bdh3e.8SiAkejIlaZ6GYm_ua4zcLG.1LBVfm76n58udLsoIW9CCZwyHOnKm2KkSmha8lO0D_5LiP
 p4.r3CLh4s3xm8VaKax5IuQv6tQ_JX1s5Rs9qtDLWY.pJMayjKhanCcUVjEs4YQb4Gcv.PWEZmEu
 fSoswbGjzUbSHPW8dRXYSFYUSF8pq9h9tBMRIv1OM42YoNa5N_YiXASo46GOKf5_.VDsBII8QauA
 SOkNniRC4pRH7tlmgMdRI7_jYqYgrlulRfyctvfm2bt6BxD0Z.VmcrEumzUoNW3UtRrPF1IvR9zH
 XaLp8nVjVswEDifNy1886He1QvT5K22IDBKeBlf4Of3NmBguJWrfqheZ57ZQWD4kJkHHmw.awoiv
 078qRexdCfR_2HYOsLsil0QjXpgLQbBl636A_O.uUfjD0LbetQtaxADzqx34ERY5OikkJgASj3SS
 D3hNPv3DtbbKUmVsKlbMtS_IJXFNZOYKm6XJLuTfy55HttLVGWHsaJ6sQ1PTshtbGl4Av9DQS98F
 qvfD9dDSh7An8txADY2sX70Qnnr5w8wczC0TgCLN6_ZVaA.krSnXx8tzR5NtWrTgpYhijVbuy1X2
 8tL9IrBWALgf1Rw.5wszFQ1iR5Xsz9Lfw.gXVvYhPoXFpwCRapS6xvSOkhuxNf6vhoWPSbOUEIjg
 NBRk0e.Y0KA1k.5XCCA12Grhl_Br4bXaBl3bxRIZI3URp0J2RLO3Bm2K18iofKENY9taThya95VH
 PmYqgMnDC_j7A2nnl8Ox5v9FzDlgbirrWocb4Ik7SwXQuAsPj5LOUZziSqWUwvm.KEUDUaCYtwrp
 ybQbv4K9exdkPe0.XRH5CAe_g6y74UfmMbUE.csGj1_PaWdu9kc0YFt5wwfy9uuTkRmSpLrUlKGa
 icVBVvIAw4PMPBqz5vf1Q6Gich7YTU1VavMdl_Lr.bHDqQNoJ.mnJpRfHjw7sp07gjLOUAXdkWdo
 Upa6m1pkE4ZC7icVpnDu5maWmQIjS3jthqvVAojbJUDsNDoOUmc.4_EFqpsgiHbFEaUY1MDm0hlf
 yg014KEGqlMbqHBVTP7Xojay8L_iXDmTnkH890iY8ajhrw5VvF4TEI3.1aGrmwA0mKNurPn3p0ci
 4QJSq01fX59nspvVBE3x6qKGLDSL.pKFSghkUv0XJSW_wLtBm_jIFSwcMCKOntHEfj3kNsf5ZgDS
 lkJJ8tn5OL2ftECCm7oAV4UtysOCQNZjU0CbBFjydWP9yIzZ19nOJ3W5zaE6kzM5gGChWYdKQ70a
 BSW6MlJ8o9t13QxwsUURe4F8Spam._Y6SxX3NmycH1aX5sfFmP76H1WkataI5Jn5oKD3WYf7xhKZ
 mqVDmczrBCarcDZHLIiKjF60IUsh7LXIZwUpwinwdBhT.7dZXTdGLb3QGVZX.kT8A6dOKbuRDa0u
 r7w3n.drT6LGxAZQeyki0VOn93xUswb_em6nteF_4P59q8Vl.hb0gFM8vVIkx2JerG6___vNm90e
 VdFJxhMp0JR76NAHFUj_lYmvtl2QaD8Ih3CpFFLrkllzw7p2FOD7_xTPxBcOav1NPstPa7kmpVuM
 a7VVKH0NH38TDKJ755VYCmxJczRwfeny84GNJsyI1SUfjcrjtC.sfwuKGUp3NeioFv5s7xbzjsrh
 X8ByUYdxvR1BiZul9P.TsDKbokYcutmoT.PSWoADYaCNBpAJYohDNmxnIAly2i4IcERxwas84VtP
 N6aeFPp6XwC3ds6TPABfEQ3kk8tf9tm8gh5UsY2H7GQDnxcJGniUBgWTFqqD8Fz2Jov6sFqOyPPY
 wIslf1kLgQ_VFVJn.Uma1rZRg_6Ej_OYlpED58OTwLx_DB9cwppVO7wKWVsWN6uIRzxsuWrYF582
 S2h661HSvMPe7.3_6DJOLIjgz3Exc7OSMOU_3Qixkuuh24M5WdBikr9EdNCiVFb.RzSFUbHphSnL
 3mZxkgV9hrAFP6dJcfvOVmP0VwV2M_ZTWBwfGjNQ5Prk2NYfdc3J_tYoMGN5a1wJ1MA9YMK.XBE9
 qVcEwgEpxbysOPMq5Uy_wBIEhriZXIbjknj3xChCpEEcvOdBiJu_.pNt2En_nqkng8ll6bX6HQ9R
 hxxKOMI5NmdtK_nKhCNQt4VrI7wuTLWw0chyZOHcxh1MYa5kPvFr9U_rxbgGjjqvJvohVvn6GH0M
 Vs_BUm164xKndbOf7Uhbn_IVHPSW8Hr9tx.hEJSQBFq3FYOTo2ZtyKVxOejPHe0osTIQmPHaC2Mb
 9mTCqP6lS49cKni8Q4o5LzrzSXVf98gzOBikhpz9NKsLfav3TtA--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 0f5f6564-1191-4126-ac3e-d02e20a058a3
Received: from sonic.gate.mail.ne1.yahoo.com by sonic317.consmr.mail.ne1.yahoo.com with HTTP; Mon, 7 Dec 2026 20:59:28 +0000
Received: by hermes--production-ir2-7c4859dc89-fxzr8 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 4dd4ee909ed786bbdbe9835e5cc2e372;
          Mon, 07 Dec 2026 20:59:21 +0000 (UTC)
Message-ID: <8fd95022-33be-42fc-94b8-65aa42ef8210@yahoo.com>
Date: Mon, 7 Dec 2026 21:59:19 +0100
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
Subject: [PATCH net-next v21 14/15] net: dsa: realtek: rtl8365mb: use PCP
 numbering on family D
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

