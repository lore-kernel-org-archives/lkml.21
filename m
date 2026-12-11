Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950774;
	b=0iItATImGDVA0AaD/WcXaEcq7eflUm9XH6DL//eYRI9/Nlr2jhsHfSOXaPxVqnOvxn3u
	 rXXYVIYMBcSDojQsc2VUD2b3Ol61tBO3wDzZW+8ivITuMT7BqfujTJD0pVyvJLK6bjfbi
	 q7WeNU5TIF0n3rrpVLk8JGHAvYyxef4FeU9OT/lmFc8pswavTULALhx8nfU+EMiBXoxQV
	 a0k3YztSRdYwb/OCszH/nL0DyVgTFEsGyH8OwCcu5BWeBiGALjEJQVjNidlHXTt09J2pT
	 70HZRhLyrZ5mb+BJejNYVu4qEE7TjuVc2oSoI3QQxFwxnweYF8bKvk0sr1L+mDzrDqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950774;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=B6KurfHB7j4vKlztXHD+i/m6lvrMsL9zEermk523Xe0=;
	b=xjuckXmwKjUMKoXo5GSb/D+k2SC9TF45WOZm38l9geTF1xxezIrksmwOr/KM48Fj/I2M
	 ZAvoqsU6KwHzOTyQxk3nGxejeoZDgchvJt/MSCn8YgfHz9SCP/2WQuLSaUwsK2jPfG0jB
	 R+nwVRvHSpnCPRDojjoChcWgM0raUS/unX9e3UvE3kUSqWWwNTESSlDZ5hEMjhmwMHKai
	 EU3VRhqRrbV/EGoUYF441GK5C5RQWf39lPxOZ6uvMc0+sl2Tfw24k0ALo/3itPHCeJHTi
	 fN1zVzEkMzenvqBmkMmi95pvNYQ12CotLT7EPi9/mMEngjZnb9E6/+t4c5p4vzqwcjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=AEueM32q;
	arc=none smtp.remote-ip=66.163.187.33
Received: from sonic308-10.consmr.mail.ne1.yahoo.com (sonic308-10.consmr.mail.ne1.yahoo.com [66.163.187.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536EA606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 536EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=AEueM32q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950773; bh=B6KurfHB7j4vKlztXHD+i/m6lvrMsL9zEermk523Xe0=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=AEueM32qtwxsM7I3QTWxa3T4kIu/U01XeoYFUNWy/fbeE69tOCCq93MmXkVIVakNSycMWCl9x8q
 ri9WjLFWJDDgCMfvmxzobfczV2R9ojX5zBclEMrAAwc783WZlHvk7aHcx30daW4tFruaT8i6oVJKe
 itK+qxukqBapf9bbohvWgSKWVYeoaneJj+3Y0plg3gdEVF0ilCi7xDOFkN+tQA6ZwM1xrTUJkiKwo
 MYHJbaphyJv/Q8oKkS0/4n0G+gUhhuX50T2Am7+WMRzcQpflNk+ki366IMVbKUeXeCLJfNNf74l7b
 dfgAXnEQmnKlCbKYbXxLdld2CCu8Rt4kKM2w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950773; bh=0Z+pOPj8s204j6FF3etD0sRWX3tf4KqUBgCxQll6TSy=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=DgLgabga5z03n+8mOddY/QOxFZj
 u7wS8dpO62np05nFi4Zp8TUdZ7BuoUSwtWIdxghDOn5qJ4Bcu1w2pefHhVfN86ZpnxGskSBUqQv1A
 PpmiUAUwzbCBp36vEGvcKwPJtaaM5QpygqZcrQIw2imX9fvbpyfWijXVwgp0kJMIrDUpVQ7nbB8yh
 veFAtFD5nFXZ6Gjxg6ClHKY9tyCW9k64LS/H32F0P3sal8OJ1m3KiGa3FvJ+lXZOymoppUJjHH1BG
 glJSb7Mjg/Wc83sTdO+NtR+PJc2KvQrrwuj55LhDlhUEoSAueDtfxYbLtUYPrSNxA5ACJ/ABqkoAp
 rEwai+A==
X-YMail-OSG: LbmhOy4VM1lxhw2re2NZBXPj4vgzocot785wzWiAqW8zOJDdTfo9425iTLfYgo2
 SRPLHw0a6G.QY6qvPgemiSVQ5j83JlXbyWIGg3RS6hWy1Tt_HBnm3HV4eEEfExGmmgwEYqJ62xL7
 YP2PbsEyQUHSIKk8qmOO_iAZh0aJDGuFYcQh_JFLeSHBrHEpl6x5ZBNc821tuk_q.5pxlneN4oUo
 FlKNHZ4iqO0PlLtMw7xQY9WC442ZejeZJdRHrX9Q0ppzpS_ae7CLYnsk2r5FxQlw42mCxJjJJMoI
 zicM.aIYLAfyEDI5KQXvjVAeM3mMeL7ZiRypIKBBTRDAFKJyiLp81ihhUALb6AirF3ed3PegopPZ
 OBUM05T6gNQACBPj0F_XkelopLwXALuSTbdxhjAH8zFmeNupxMz_KuucYcZUwOGFSbPDBb5wN8hW
 xzVSMClmyuJr47PRQSHY1Jm3aLwIrFiOw_w5vmulzZ7H0TGwf5d8pa1hpDv7vFZM5nmvwO0QDieR
 dueJBwxv5Z0Zb41zcLnqridUweWCrGOquEikS8ceJhvzvrOGAnte2hY6dowgcWWTLO0ptfRjFK8L
 wtZO3x3hn6FkgKsZnm.tbN1NhaoHiPFAE5Q7P6S4aOOqtTLWNpaPkDOivWrp4sk4SdPIecqx22E1
 .diEzQdG1V3eNy.TPR81XJUPKjTiYVDfkKGIqGm5iXS4FQWQz7B0PnTwKLIitD_ZXS1_oeOKkhvR
 7pHTNV06n3e80pC3h4HolVHnL6woBK8ETXB0pSdiQIS3B6.DdfEP3a3M9yOw0nD39mdZqKEa36Om
 VwwQ7yPO1U5qLXiZSpgfzAkvPqJTF7qpWgdAghVuVv2Jzoild7Y8k1EZIRyG0cwRbiCyHxIQCpvx
 yCVL5ajbB_bfqX7NT23TUueX88C3TZWwCsfcSSkoJpH_bgZX_SaJ.7v_E_aaCtenNZPl8lYWxtZk
 L_wJqbAwLxoY29rDr5yF8P9.PxK.lvhY24kNlTuSQRY144z.cH23o_bSHfLj9ZXKx2stV4N3qcPz
 lXXThpg3axzY99SZH6Zq10fr9XPXEzJhA0U2_BkAQ9TO7ixMVb7CUQx.0uFrUGOOZrCmpzxskgw3
 pqM6MX7d97nHcShjUsQg5Uqj8LM9A7ZElrylDAJjW14KTXetQjNMlxagFjEe5sCDdX6gt_UKvMqL
 yT6XjYAGACejqenhA2bKVNs1TE1Eg6867Izhvt.ro.EKDjd2Vof1dcRmYNv1IzOgPDOK9QtR_1Cc
 5hTwKnctpBTb.rRVlB04JB1TbrFA5jw6O4Aj_3GBPwyrPGnREXNRvrUroUYGiVh2pJdLiGocDS9P
 DC6p41_ET0zQTJDSAU.r_5MosMlpFtZ.GonkLYZFc5LKV_n3Vu2A.dS2tP7l.goxYZdM5Rel6No0
 heD6hlj.7sypS3bOPDs8r5XjWo1WaCpRmR_0097Htxn9Lt71lTBk5Ghhuhnec1P0hJTCD71r39nG
 0V4nV1HxPgqDAknlByCE.Kva_RfJ6y7DP26f_h3wIiuH4kqPlToWV7eEu5x3YWqrH7.MOfRdkc6s
 wSkneLn5i7_1bkEYSAffg0nyg4yThCjC0sGZEW9aV_hrWf7WNRvgNIwAxiBtWiGAIjDQuVwSQROz
 N3NEtwrdk.4G8Uddy1R1_hkS7ehYppu8Q6K_gR1W43LRw9zuiIZrx8wXFi9jAajcOnyqncim1gUi
 Kwott2EtkULVGum.ASg1SgHBOOKzQV2z.ny1LhLD0ZJJAH3ufbGdKoN_NuFZKqpNtrbtiiyXFaFX
 xVw6Nevnr1u4XcqVtRp3Qfw45yMCba6k9Woo1IXMbAldtinrtHVTGKTHAhjQ7Z2PBqzJKGnv8TrB
 s914Gmxyl8Hwsf6P_.5jau9JeovRNHdv9UE4_T2qZb2DBkebYSxP9A_BqYRX0f2c3vqL9SULwkxB
 m2MVM6uVPpeY7_Yvenf7Et8rtGJWRR2ZXTp3ZkohkG.LlZSOAmoJZzuuV011TvcC59tCf0jwKyIh
 OVr4v_TkmZwrZAUwTvbfAFEhI1JLuaKReJv3AvEkF.a6Ohn6Z2TLvUe4QSjwvBtbxQ3upBsn68Sy
 1kel5TDPmuTEFOZr07SAl5LU7QAJeg.cXH1IUL9Bmt6m78koMcC9FjszPLgSj3fd0Krc2nje91cK
 NDJQLYt9WUYOGN7TCVTYa9ZrDQhPoCaEZabkUwgGBcA1tUNnNI4fCghgc4VC5VLz9hNHNS95C_6L
 pJ4eQVOy1YayGpxAErHCX.9qgIm06Rvck2ZvBbIQfMuACkZOmuG4YIDeIrCei8ldLUnvWi6.9VK_
 _UqjH8wzkkTE1ecrB_YJIyfGczkAiM7sO4aVJB3hPOzY6jR8K
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 152980d3-5397-4b1a-9601-f24339534553
Received: from sonic.gate.mail.ne1.yahoo.com by sonic308.consmr.mail.ne1.yahoo.com with HTTP; Fri, 11 Dec 2026 00:59:33 +0000
Received: by hermes--production-ir2-7c4859dc89-5jcb7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0ddee165e0ce243c2e36ab361bef111e;
          Fri, 11 Dec 2026 00:59:27 +0000 (UTC)
Message-ID: <2e514c81-a835-41b3-b1d6-330f1b20f2eb@yahoo.com>
Date: Fri, 11 Dec 2026 01:59:25 +0100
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
Subject: [PATCH net-next v22 13/15] net: dsa: realtek: rtl8365mb: refactor QoS
 priority handling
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

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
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
index eac0c16..7f74677 100644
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

