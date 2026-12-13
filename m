Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.186.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177856;
	b=b732gRGAC/+/l2rijMJvxXqNzwkKAq/pibmrDEckeGzGbCMqFICC0UTAMvhs8vM2O6aB
	 nwuGZbX8Ew8iezxKFOAQv7NnOM1I9tXXsRPvXimhE4P+FcdorHwquRJZozYo3cNp1IOoV
	 mNeSyoLgJv5ryOo9IYzCF1h8TMHc4PZ0D8V3+u8tbAER9c7ZlA2Dp5h36WlDJK7ZkOS9L
	 Y9tDhq9omGNli/wNjFgVOQHh7M3zt7CL+AMuumCJWiJcWLAVnt5OWc+lWeLaR0YwjPQoe
	 3QYAMg6lcAErkdnn+En9jJWLYMHe1XCXaAN260j0DAe6t1OwOpWQZs+FosPutUUwr8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177856;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=2pfzrSpYXrsE1YY+fESAErQlkut+3YRsHnSzyo3r6pc=;
	b=G3ML+S1ByWFrcCz6TE9dNrSNunzfQ5UfwYEAbDnzuYbuXehX3s9E3ZeNnWDI2IPBBn3r
	 yfe175yGzVx+S8ReKloMgOOfD1xDX1iVAJpq3xuTjRtYi5jwJuxi3JFNVerVywcDAJNCN
	 Migo9IlwkCppq09tjRjtuSJTlRisw6VaPNqQXyX57l+a2iqardmysA0GCbXlLvrN2qaV+
	 6zuhr1BxNheAwynAWdem+ThXu5ddwuoxydZIrxnPMj3YxAxNB4fiPVMw74kudfPzV9cda
	 BzHR7jIVyMmEvxajUM4phszfHAqY5yyhbGIPCJIMSg+InpbBgFm47DJCjAkkjBQeKmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Fo9Ja1mE;
	arc=none smtp.remote-ip=66.163.186.147
Received: from sonic302-21.consmr.mail.ne1.yahoo.com (sonic302-21.consmr.mail.ne1.yahoo.com [66.163.186.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79921606A334
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79921606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Fo9Ja1mE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177854; bh=2pfzrSpYXrsE1YY+fESAErQlkut+3YRsHnSzyo3r6pc=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Fo9Ja1mEg6nKyuH1oFaE7zu3Wiof3MXdjRgC/ikT4qklLTgU35zhEqKOIlzg8IrEWohpEAaSgU/
 U02Rgpa7iU3IiOIYDYxKKPKpY+fKaTxiH5zCWpPzbMTJme8HsBsm0yIfp5u/bV4zXzYrtKQ0DPGm8
 UazeSbzJZGkDmddhdGQywheMGbN8pQwdgbTnkXlST8T02spqBqFBs4UAxB7nVAGOtAhgHTxWsOzIE
 IEEIJM2t1+k3XRcpCS8mB1mFRdMelHyIvF9bMP3ikyTdDVyVLzvEyS/T+XLdHXG0Ao9vIYv7hM69U
 zgNvSAK0IxW7DqUTshlnCMkRdw/vI2gm08BA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177854; bh=+eqxwpxoVwWgROxjrPYAnX6kvN/8Dj3GJVolwTFVgVU=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=unqCB4pPBqIrzoVRlJCdXe5Zd3R
 DWJIUvUn4yT/NfEUqJWVI8k8LO9+Ik9dAiODngs2TUm1ekIvJ4lXRw94Mw0fHgdnyAU9EwA2iw391
 aTHef/UxsGYIFX4jy2Ll7Copj8H+9G50fuqqesKtIEBp+Udjj/6MH6s5x5NcncS2OBL0Yf8yKW0h1
 5x7ZXYtTVqBw8En9cH4mA6D+LG4xfDWf35h9YgwEHo52UIBSxys7bRZRUV+dJoanMatzwKPmG3PpK
 qfKnIBwOGkY3aC8EdtCoxFgYsiKCKq0mDySCUjdwsaeBWcHyFwl8Dfv6GeOhWo6FDotomPEIq385P
 h/K9Bkg==
X-YMail-OSG: E_ZRor0VM1mTXhCBy3fVDXzi.g6veBJGnhhUBOaCpH0Z7I03yM2CggJlHiopKsf
 gJvHOzyW8T.KSUWY5p5802UdKhPJQA9uXw.KaJo9bpXTNH_v.gSwVi9qhEKvdXwadc9hTYNdodey
 xlEFfmR4UVgJZWn3jHoVRBnqBbvZLX6svrS7sNK6j9PcU5ZJZ5WVkDGMgDoqKUeW9PwAIgpXz122
 SXn8JZpZc0B.al2XPKfWVZXXF9rnqp5VMfkt7d_fDLg4PGV4gCVqUPgxujSskcpSDReCT0XBnK4Q
 gKHi0CZnCIilMm7KQj0fTNFKLyDjqYMl4zU.deaQABwZIyNzNcqFOkwOLfixR49bdC0.z8snII4H
 f8hQZ0fMwAFub4OrPCaaFbC95_H1WsIg3faoSxN6Ilu27qtPPChXCzud0Kk717vRQ_ulnB.mG5wp
 xLatyZfjMzAQT8xd83FFq6_ZQndrmoOaLvuhJxYJKqNilTh2N7avlkrQJDH59jcXs3uJm7xvlGTZ
 sOUkDnP_6A4QXlqQEy1g.rWllFAQcC7PvtoOfHlEohlCr9vviyCns4GBeYBqFSCNmz_mDU59cRRl
 nzwshU9cWckplY2BmfQZ_2c.KkiJZzQF6gWJ_SuyVHa_r7z1IS6FN9_yk0Ffj7MoizBhazGObzty
 eJ3kStUDoV58FslRs1bkIQxugJ3GqxblGMbOyltkaF3k8enVPAcRLWQvgvhZGDGvfTH2wYxCruif
 oEjV7QS20Jbx7sF1L3MOkT7EkZ0t0Z5roVnUjGtQW3rvkxVbpzGRBPy1r54a781DtULOLHVkhqXA
 ErMXWcpN55_MskyO190ZJYSk3KWnpNBzNGLf6tDjRC1Y_52gGYngODR8oLxWQPshEgXJt__tKMny
 IbYMKn0mZrFYNdgJny.NgJRKRZujVU34HoXpCTK5ERiEwPOO2uE9BALq43PjLk5kNgToqis6DmjI
 .IWwum.rQwvk29qQTT7Oql.E2.30B7n87A06vcCGWliEZwabjOooiOUd4jy2pM9E.abl_e96cjwV
 mpToAG5WrijeNJiiWveYbp6O5SHzeXsmt.uUnw5skU2ENMUgkB1QsxNoLRARH0bQ5fF7fb83Vo0T
 8wdP58.bkSNJYkDKISi_5NP51L9RlLeGeWXyfy2Xw7KX1H0zOUd2q1TxGgOTcxJBBVS27i7DOeTC
 JsLRLbpoRyVbv6X.JqTtF4hzwQvDD32KJ2H2fdNsnJhI.UoSBbRJ5Xx1RZMljZJ4i0ZZE8nuEznw
 _1psUsZwgIhMsMlxx7_CC839L22c955suAgUUTLLZ.EGUda8GSIL3WzMl3aw4uLovDc1sASXsR55
 cDBbP5RWWST9dkJGvxGb5rDGEfQJlkTUmR0nVBUDRCD4Ug6jfafeo1F_FoQcBw3PDrbM00PGhbaU
 SklF55erhZz6Hv.JO6OiG0yXh3CNFGKy1i9AinK8.Sn9jlz2vAJZglGT60vSB3g85vcOMjXErJiO
 Fejd.OjHbG.Pr75dX6U6GZ45RmDxCUokPjgZdBPVvYxOj1Fz0kyk_xbbMuRtTMBqg3yXvLQ9iBQH
 CcPg.IfVjt9Po50Ea5mhF5zI4c8NZ2WpjZcMZzTeK4vx32lg_JCtHVIO7f5nivgyVn_yKGovCiMZ
 6zc4Kr.y9F7ahHsS_mWtGxYtTw0JJ9Bc_Oi5Qz6UTTefk1JkKRPmewQyZOWJw9yw1sDtgPzNEyta
 Io3vqWFbn3HCNCZw1aKxbak6iqbEQNn6caVkoZmFwhaFATwINd2m7jdiexZUwmBVWXgwwfCxaHp0
 NmQsnJvpC1kOn.ag51vp41BR0X6UlBYXF.mkzal7T3gDOIL5c4eTmakY8lXKGJEAkMnGVf1io7u5
 s7JI2CTxoOPtK96laczE7U3X_o6p8FMQl0Hz6dbzE83jQzuw8tX65IYiZbNi12voXmd5KrwyvIDp
 jnCcSAWu_Vh7NbvqNDUZ7icRtsbH8TWDBgeOMt8F6kPyKx9U_mT1sYVz4Y3QwUK71mF5jOPqvc45
 IZiOeGFIQ4wCHXEsGDmmL8LAxA6NQvPcNAd5MYVCG0AGg0YPlkRdt.4HipUiAqmEyQh0SrdPRcza
 kn8FChDgtsv6C0qxEhmXcbEfX2YcIQ0wCZVDT1fmSWDg5u5pXqpe9B3t7PP8JFHfGkEtHWu0ythZ
 B_OStHrQCXypyHFyXoWFiNSL2gH1a9jENlB1v1jUYOnkLfJjahqxVvqVE.PtDbxsCeTsowiXdKuf
 xqjFhtV4tpfEZVkqvKqBEPd9cJB86vGb.y.MAs8F0l07ArejCSVDbmxQx.3Z8Qu2ODzmZpopPpCs
 VvVOZShMoe5uoMRSZ6ZD1qTRqsNhnSvOuIhT9ngMXIUGa5CKyPD_G
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 2f17cff0-8887-4c61-b253-3ff00ea2a68c
Received: from sonic.gate.mail.ne1.yahoo.com by sonic302.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:04:14 +0000
Received: by hermes--production-ir2-7c4859dc89-zw6f7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 802deb57d947008b26183832c99362eb;
          Sun, 13 Dec 2026 16:04:11 +0000 (UTC)
Message-ID: <24924a96-2d56-4225-98d2-334fe8a2af57@yahoo.com>
Date: Sun, 13 Dec 2026 17:04:07 +0100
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
Subject: [PATCH net-next v24 13/15] net: dsa: realtek: rtl8365mb: refactor QoS
 priority handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <23edaca7-ef50-498d-bb67-9636a867a578@yahoo.com>
Content-Language: pl
In-Reply-To: <23edaca7-ef50-498d-bb67-9636a867a578@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

The shared QoS layer hands the backend internal priorities that are
802.1Q traffic types, and the backend stores them in the chip as they
are, together with a separate per-port PCP for untagged frames. Family D
numbers its internal priorities differently and has no separate
untagged-PCP register, which the next patch adds.

Move the conversion between a traffic type and the chip's priority, and
the programming of the PCP of untagged frames, behind three new hooks in
struct rtl8365mb_family_info, as for the VLAN, PVID and L2 helpers:
qos_iprio_to_hw, qos_hw_to_iprio and qos_set_untag_pcp. The existing
behaviour becomes the family C implementation: the traffic type is
stored as it is and the untagged PCP register is written as before.
rtl8365mb_qos_qmap_init() now iterates over the chip's priorities and
converts each one back to its traffic type. Name the qmap index
hw_prio throughout, because it is already in the chip's numbering.

No functional change.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/rtl8365mb.h      |  26 +++++
 drivers/net/dsa/realtek/rtl8365mb_main.c |   3 +
 drivers/net/dsa/realtek/rtl8365mb_qos.c  | 119 ++++++++++++++++++-----
 drivers/net/dsa/realtek/rtl8365mb_qos.h  |   8 +-
 4 files changed, 130 insertions(+), 26 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index 9a69e85..b87b7bc 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -16,6 +16,28 @@ struct rtl8365mb_vlan4k;
 struct rtl8365mb_l2_uc;
 struct rtl8365mb_l2_mc;
 
+/**
+ * struct rtl8365mb_family_info - family-specific data and operations
+ * @family: silicon family identifier
+ * @jam_table: family-specific initialization jam table, or NULL if the
+ *	family needs none (family D)
+ * @jam_size: number of entries in @jam_table, 0 if @jam_table is NULL
+ * @ext_config_forcemode: program an external interface force-mode register
+ * @vlan_4k_read: read a 4K VLAN table entry
+ * @vlan_4k_write: write a 4K VLAN table entry
+ * @vlan_port_get_pvid: read a port PVID
+ * @vlan_port_reset_pvid: restore a port PVID to its default
+ * @vlan_pvid_port_set: add a port to a PVID
+ * @vlan_pvid_port_clear: remove a port from a PVID
+ * @l2_entry_size: number of words in an L2 table entry
+ * @l2_data_to_uc: unpack a unicast L2 table entry
+ * @l2_uc_to_data: pack a unicast L2 table entry
+ * @l2_data_to_mc: unpack a multicast L2 table entry
+ * @l2_mc_to_data: pack a multicast L2 table entry
+ * @qos_iprio_to_hw: convert a traffic type to a hardware priority
+ * @qos_hw_to_iprio: convert a hardware priority to a traffic type
+ * @qos_set_untag_pcp: program the per-port untagged PCP where supported
+ */
 struct rtl8365mb_family_info {
 	enum rtl8365mb_family family;
 	const struct rtl8365mb_jam_tbl_entry *jam_table;
@@ -38,6 +60,10 @@ struct rtl8365mb_family_info {
 	void (*l2_uc_to_data)(const struct rtl8365mb_l2_uc *uc, u16 *data);
 	void (*l2_data_to_mc)(const u16 *data, struct rtl8365mb_l2_mc *mc);
 	void (*l2_mc_to_data)(const struct rtl8365mb_l2_mc *mc, u16 *data);
+	int (*qos_iprio_to_hw)(u8 iprio);
+	int (*qos_hw_to_iprio)(u8 hw);
+	int (*qos_set_untag_pcp)(struct realtek_priv *priv, int port,
+				 u8 untag_pcp);
 };
 
 const struct rtl8365mb_family_info *
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 21e8880..5425604 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -843,6 +843,9 @@ static const struct rtl8365mb_family_info rtl8365mb_family_c = {
 	.l2_uc_to_data = rtl8365mb_c_l2_uc_to_data,
 	.l2_data_to_mc = rtl8365mb_c_l2_data_to_mc,
 	.l2_mc_to_data = rtl8365mb_c_l2_mc_to_data,
+	.qos_iprio_to_hw = rtl8365mb_c_qos_iprio_to_hw,
+	.qos_hw_to_iprio = rtl8365mb_c_qos_hw_to_iprio,
+	.qos_set_untag_pcp = rtl8365mb_c_qos_set_untag_pcp,
 };
 
 /**
diff --git a/drivers/net/dsa/realtek/rtl8365mb_qos.c b/drivers/net/dsa/realtek/rtl8365mb_qos.c
index 5b9e1ab..d422955 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_qos.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_qos.c
@@ -18,10 +18,12 @@
 #include <net/ieee8021q.h>
 
 #include "realtek.h"
+#include "rtl8365mb.h"
 #include "rtl8365mb_qos.h"
 
-/* The chip's eight internal priorities carry 802.1Q traffic types, one
- * internal priority per traffic type.
+/* The shared rtl83xx-qos.c layer hands this backend internal priorities
+ * that are 802.1Q traffic types. The chip's own priority is derived from
+ * them through the qos_* hooks of struct rtl8365mb_family_info.
  */
 static_assert(RTL8365MB_NUM_INTERNAL_PRIOS == IEEE8021Q_TT_MAX);
 
@@ -40,12 +42,12 @@ static_assert(RTL8365MB_QOS_SEL_BITS <= RTL8365MB_QOS_SEL_STRIDE);
 static_assert(RTL8365MB_QOS_SEL_STRIDE * RTL8365MB_QOS_SELS_PER_REG <=
 	      RTL8365MB_QOS_REG_BITS);
 
-/* qmaps: the queue id of each internal priority, one table per qmap */
+/* qmaps: the queue id of each hardware priority, one table per qmap */
 #define RTL8365MB_QOS_QMAP_TBL_REGS \
 	(RTL8365MB_NUM_INTERNAL_PRIOS / RTL8365MB_QOS_SELS_PER_REG)
-#define RTL8365MB_QOS_QMAP_TBL_REG(_m, _iprio) \
+#define RTL8365MB_QOS_QMAP_TBL_REG(_m, _hw_prio) \
 	(0x0904 + (_m) * RTL8365MB_QOS_QMAP_TBL_REGS + \
-	 (_iprio) / RTL8365MB_QOS_SELS_PER_REG)
+	 (_hw_prio) / RTL8365MB_QOS_SELS_PER_REG)
 
 /* The qmap each port reads, one select per port */
 #define RTL8365MB_QOS_PORT_QMAP_SEL_REG(_p) \
@@ -218,54 +220,113 @@ static int rtl8365mb_qos_check_port(struct realtek_priv *priv, int port)
 	return 0;
 }
 
+/* Family C stores the traffic type as the chip's priority */
+int rtl8365mb_c_qos_iprio_to_hw(u8 iprio)
+{
+	return iprio;
+}
+
+int rtl8365mb_c_qos_hw_to_iprio(u8 hw)
+{
+	return hw;
+}
+
+int rtl8365mb_c_qos_set_untag_pcp(struct realtek_priv *priv, int port,
+				  u8 untag_pcp)
+{
+	return rtl8365mb_qos_regmap_update_field(priv,
+						 RTL8365MB_QOS_PORT_UNTAG_PCP_REG(port),
+						 rtl8365mb_qos_sel_mask(port),
+						 untag_pcp);
+}
+
+/* Convert an internal priority (an 802.1Q traffic type) to the value the
+ * chip uses. Return the value or a negative errno.
+ */
+static int rtl8365mb_qos_iprio_to_hw(struct realtek_priv *priv, u8 iprio)
+{
+	return rtl8365mb_get_family_info(priv)->qos_iprio_to_hw(iprio);
+}
+
+/* Convert a chip priority back to an internal priority (a traffic type) */
+static int rtl8365mb_qos_hw_to_iprio(struct realtek_priv *priv, u8 hw)
+{
+	return rtl8365mb_get_family_info(priv)->qos_hw_to_iprio(hw);
+}
+
 int rtl8365mb_qos_get_port_prio(struct realtek_priv *priv, int port)
 {
-	return rtl8365mb_qos_regmap_read_field(priv,
-					       RTL8365MB_QOS_PORT_PRI_REG(port),
-					       rtl8365mb_qos_sel_mask(port));
+	int val;
+
+	val = rtl8365mb_qos_regmap_read_field(priv,
+					      RTL8365MB_QOS_PORT_PRI_REG(port),
+					      rtl8365mb_qos_sel_mask(port));
+	if (val < 0)
+		return val;
+
+	return rtl8365mb_qos_hw_to_iprio(priv, val);
 }
 
 int rtl8365mb_qos_set_port_prio(struct realtek_priv *priv, int port, u8 iprio,
 				u8 untag_pcp)
 {
-	u32 untag_reg = RTL8365MB_QOS_PORT_UNTAG_PCP_REG(port);
 	u32 reg = RTL8365MB_QOS_PORT_PRI_REG(port);
 	u32 mask = rtl8365mb_qos_sel_mask(port);
-	int ret;
+	int hw, ret;
 
 	ret = rtl8365mb_qos_check_port(priv, port);
 	if (ret)
 		return ret;
 
-	ret = rtl8365mb_qos_regmap_update_field(priv, untag_reg, mask,
-						untag_pcp);
+	hw = rtl8365mb_qos_iprio_to_hw(priv, iprio);
+	if (hw < 0)
+		return hw;
+
+	ret = rtl8365mb_get_family_info(priv)->qos_set_untag_pcp(priv, port,
+								 untag_pcp);
 	if (ret)
 		return ret;
 
-	return rtl8365mb_qos_regmap_update_field(priv, reg, mask, iprio);
+	return rtl8365mb_qos_regmap_update_field(priv, reg, mask, hw);
 }
 
 int rtl8365mb_qos_set_pcp_prio(struct realtek_priv *priv, u8 pcp, u8 iprio)
 {
 	u32 reg = RTL8365MB_QOS_1Q_REMAP_REG(pcp);
 	u32 mask = rtl8365mb_qos_sel_mask(pcp);
+	int hw;
 
-	return rtl8365mb_qos_regmap_update_field(priv, reg, mask, iprio);
+	hw = rtl8365mb_qos_iprio_to_hw(priv, iprio);
+	if (hw < 0)
+		return hw;
+
+	return rtl8365mb_qos_regmap_update_field(priv, reg, mask, hw);
 }
 
 int rtl8365mb_qos_get_dscp_prio(struct realtek_priv *priv, u8 dscp)
 {
-	return rtl8365mb_qos_regmap_read_field(priv,
-					       RTL8365MB_QOS_DSCP_PRI_REG(dscp),
-					       rtl8365mb_qos_sel_mask(dscp));
+	int val;
+
+	val = rtl8365mb_qos_regmap_read_field(priv,
+					      RTL8365MB_QOS_DSCP_PRI_REG(dscp),
+					      rtl8365mb_qos_sel_mask(dscp));
+	if (val < 0)
+		return val;
+
+	return rtl8365mb_qos_hw_to_iprio(priv, val);
 }
 
 int rtl8365mb_qos_set_dscp_prio(struct realtek_priv *priv, u8 dscp, u8 iprio)
 {
 	u32 reg = RTL8365MB_QOS_DSCP_PRI_REG(dscp);
 	u32 mask = rtl8365mb_qos_sel_mask(dscp);
+	int hw;
 
-	return rtl8365mb_qos_regmap_update_field(priv, reg, mask, iprio);
+	hw = rtl8365mb_qos_iprio_to_hw(priv, iprio);
+	if (hw < 0)
+		return hw;
+
+	return rtl8365mb_qos_regmap_update_field(priv, reg, mask, hw);
 }
 
 static int rtl8365mb_qos_set_port_qmap(struct realtek_priv *priv, int port,
@@ -280,10 +341,10 @@ static int rtl8365mb_qos_set_port_qmap(struct realtek_priv *priv, int port,
 }
 
 static int rtl8365mb_qos_set_qmap_qid(struct realtek_priv *priv, int qmap,
-				      u8 iprio, u8 qid)
+				      u8 hw_prio, u8 qid)
 {
-	u32 reg = RTL8365MB_QOS_QMAP_TBL_REG(qmap, iprio);
-	u32 mask = rtl8365mb_qos_sel_mask(iprio);
+	u32 reg = RTL8365MB_QOS_QMAP_TBL_REG(qmap, hw_prio);
+	u32 mask = rtl8365mb_qos_sel_mask(hw_prio);
 
 	return rtl8365mb_qos_regmap_update_field(priv, reg, mask, qid);
 }
@@ -306,19 +367,27 @@ int rtl8365mb_qos_qmap_init(struct realtek_priv *priv)
 {
 	unsigned int nq = priv->ds.num_tx_queues;
 	struct dsa_port *dp;
-	int iprio, ret;
+	int hw_prio, ret;
 
-	for (iprio = 0; iprio < RTL8365MB_NUM_INTERNAL_PRIOS; iprio++) {
-		int tc = ieee8021q_tt_to_tc(iprio, nq);
+	/* The table is indexed by the chip's priority, not by the traffic
+	 * type.
+	 */
+	for (hw_prio = 0; hw_prio < RTL8365MB_NUM_INTERNAL_PRIOS; hw_prio++) {
+		int tt = rtl8365mb_qos_hw_to_iprio(priv, hw_prio);
+		int tc;
 		u8 qid;
 
+		if (tt < 0)
+			return tt;
+
+		tc = ieee8021q_tt_to_tc(tt, nq);
 		if (tc < 0)
 			return tc;
 
 		qid = rtl8365mb_qos_tc_to_qid(nq, tc);
 		ret = rtl8365mb_qos_set_qmap_qid(priv,
 						 RTL8365MB_QOS_QMAP_DEFAULT,
-						 iprio, qid);
+						 hw_prio, qid);
 		if (ret)
 			return ret;
 	}
diff --git a/drivers/net/dsa/realtek/rtl8365mb_qos.h b/drivers/net/dsa/realtek/rtl8365mb_qos.h
index 9602807..70c50ab 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_qos.h
+++ b/drivers/net/dsa/realtek/rtl8365mb_qos.h
@@ -14,7 +14,7 @@ struct realtek_priv;
 /* Ports the QoS code handles */
 #define RTL8365MB_QOS_MAX_PORTS		8
 
-/* Internal priority -> queue id tables (qmaps) */
+/* Hardware priority -> queue id tables (qmaps) */
 #define RTL8365MB_QOS_NUM_QMAPS		8
 
 int rtl8365mb_qos_pridec_init(struct realtek_priv *priv);
@@ -30,4 +30,10 @@ int rtl8365mb_qos_set_apptrust(struct realtek_priv *priv, int port,
 int rtl8365mb_qos_get_apptrust(struct realtek_priv *priv, int port, bool *trust,
 			       unsigned int n);
 
+/* Hooks of struct rtl8365mb_family_info, one set per chip family */
+int rtl8365mb_c_qos_iprio_to_hw(u8 iprio);
+int rtl8365mb_c_qos_hw_to_iprio(u8 hw);
+int rtl8365mb_c_qos_set_untag_pcp(struct realtek_priv *priv, int port,
+				  u8 untag_pcp);
+
 #endif /* _REALTEK_RTL8365MB_QOS_H */
--
2.53.0

