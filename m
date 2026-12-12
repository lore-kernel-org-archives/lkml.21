Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075159;
	b=MeWNd8CF9HWH0IygmA+49eiY1arh9S2KJ07IQ2nB7bBss7+GY+lyjRcLXvHcyClsg+la
	 i5Ok+V+m6AVNilY4BpLHWwMcAaf/Sw3qJlCbugZWQazCbio5YxeTpYbBqg7//4ELq4SoB
	 PW9nOL/Z3boIPkO3JcMlDOGrDF+Y2v2JCD95pxmFD+j8zvDkL0r5FzzVQeSGReYosTtxx
	 z66MpgkER690aA72V+SJi1aSCr+hZ6SrmuqFQIyvBGVH4I+YUyNyk8yiFubLQvKcHn1P7
	 sO9FCXOINdjoEDRQ+Rn2SmIunN1M/vvOYL+xG/ZSm9Apa5iqBEUPFQo4wSO8mesU9FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075159;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=w8SBpSEvB4D7lt8yxDuZDj4Pzhs3jZlKWjOki3D0vcA=;
	b=Wq+wFCqekpt0zF6PeSWim5BHC4cUQjqpmLWBPDrxw3SDnCbY50XCVQPXy/DgT4V8tTOT
	 ldhWU2R4p/AQZzdJkse8NHk9TtVkjfisI9HjeRE+d7I/zThPacEMnccpi/16t8C9p8n+j
	 hdai0YQxNxVJkRS3NHgr5JBla6f89QOcVQ+I4iFtlk5EFD5YiNuRhAObk5FEZG9soAZwL
	 692xx9Mu9RpdUto/e6fTYe9YSx9jj1hixYPdQn2+pQff0c0upG0T16tJ4A8cv2SEBd9uS
	 so4a7Rexjo3cd2uKS5EYSwJh0F+PIOnFq75SVjn/Bpx60ypJbXeKBGjtQEulhYubvIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Br6a29i8;
	arc=none smtp.remote-ip=66.163.188.204
Received: from sonic311-23.consmr.mail.ne1.yahoo.com (sonic311-23.consmr.mail.ne1.yahoo.com [66.163.188.204])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9DB606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Br6a29i8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075158; bh=w8SBpSEvB4D7lt8yxDuZDj4Pzhs3jZlKWjOki3D0vcA=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Br6a29i8tjrQ6h11nqnflnj/G07Aq6P6/tX0vu6NxQ3pKKeg/hVHUdN3rEHd36lGDq0rMd62EPc
 dizwu7YGhCKorEv8YgyLT0BdR9NFrJWuBzZ+c/N9LIcWZf8DBPxu+NuShF2sB4TQ46bNhAQle3L+/
 RFH6uPo6xConqk/5AnvAOVMBfLQDEO/28iYKVCHEVcJP5+gHZ+0gOHdVNudHT+EkParUSH8Pc66Ut
 CamNzNpl7Sxuft4HUb05QHiAzAu1jl0IHiYJUdOq25FGlGzvpYhc5RS9sI5/aLAnaAgClblCc091g
 nabjxMFTj57ibODeHrxOn8Wb9W46NJ93ndpQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075158; bh=2zoHSiatYvBYg/Isktdfce6XdylqS2DHuMGqFWYQVt8=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=T1u3+td5udUbGqiLee9HN2BS0pv
 otYwVPGyM+8yVmLx+2+p9reA1WP9gUUKS4Gn7TyCWF1Bu+ck4p1TgbMoRlXTg2XB52nUt1KtaoCqq
 v05R/1pL6viHaLUC1HaynHP1rvDPx7eOzKVpkxzKhRwAq2foALFld9PhK41vu+gFSlqsHx79r6r8v
 w7cdd8n9+eLxOZ75zXLh6tQZ11+oz9gj0pDolDicp54GAwYDmYKxr9Mu3bv80C0u5mrP8iMc/U8qZ
 KD3G+G2mvGOkH7a/RTpYJ//uB7F85XYYAse0JAqJ9eJ4VNUk3QevS/bFV8IXS94JvRFkI8r5ZxE5R
 1kUEjRQ==
X-YMail-OSG: wzlmaQkVM1kZwic_KfdoWLacIoVP0pcN.htOTpuBvJ09grK4ISG7NP.DtA88KG3
 X64zG_Zh2ZaZ_e4bT9cMENRzIJrC2ZbYX61Ph6hklkeiBVb8Tyzw4SkwwRSoSvQemLZIc2OSxVZi
 IzoFK.VK20CGMdNVuksM.WXeDQcofP0pnnv_E89xPyTZSOuvEsAZUC06VzVGDVsfZPfaJ3nQxP8K
 mWHPVMGSwP.Dvlwp6rNk86HVzPOrXkV4AQ9Ni0f2FAssJ__ujCO6zIungeW7grC8kDNEWn3J1ubj
 TrjuIpGO4KaLs3fq0Oo.ev9r.2z.n18HX4ih8pQWrFp9zQcJxMBoITv0lgJvoUZGnlWRxdwhIwmL
 Mit_SNmdEM2NDSpGoBVzrE6a0fK3_r3Uxi52zJwb5M0Pc18QkNJd.cMcNks8OVaxJfb3RVQXbUtj
 Zf9MinwCaie49Tis_pBnwS3eL06K3sy6U7ZY7U4gdiLG0QwMaS0SV5jr25HvQyPApluitKrdWszG
 BLZ98F1vvT87Xtmlll8bi3vqqwVbtLlWzY_lKqKM9ThQRsacIO6XyM9DMcj073CDZE256s2Lb1Y7
 rciT0VqyLrMS.ZYnPtbJBky94VchsI0nQcpFRHPum43qDZHL24Gm0JzQ5dfQPGT4BdE3DprmiIMA
 6EjhvgH4bb5V93LhuKXcJR_iAMkoORDG2.yGZTkE8DgIBuBAfPttfdgYwP0JY0Bl6ZHyzTru00cZ
 GkrZayFXla5a_eLeQbWv2_mESCXJTM8eqhYMwIM_OjMVWVZZPloiTPnKmIkYW.AvzVx7tnBdXq87
 uzBD455BLf.arPOCLVdh7OPau.EnLQ4hQY0lbSG_Y8dlbDEoqGsAtNTV5ofYcveKuXK0fIKKc9_p
 dumiQu.wWhMssRGAoxV2WT2A1qR70zOhMyvY.A2KdUxiyRH3cmFEIa5trVpAs9bVPOVLQbiU.1uu
 KEgJxc2IpwWp6pbDri7yO7iNhDF28jA8v44RQjY4HRFOXMaQOlqzHzdGGwgqK8tZWLdVVoRD7b8L
 hZvpYrnZ9CitIvEYUkIGkUqEvMNz2lf7g3Drlx6B5lGrqDv8jFQl.4QXdVcuDGtWrMzcdNZie2v7
 Cz36vFtqn4Z3A3vL1ZXJyMNBHHHtqfAejkg.6Bu578mxK1aU46e4BLq6ybMB75EFPwGmbEF6Jn6G
 UjFv3YRV0FFiJ1BCgICgJG3UNRxOAntM0HhuPtinixR9oe1VSA70rTWIlMst2LlrjbWan9lSIX4Q
 AP.GEAX9TShx_FxdgfwQU1K527af5AnY1_E2KPsiHLCHpE6g2tLGiFgROmZUjiuY2fs_hmrY7OnO
 NuLLPaEgCbD9wocbRpuhO0InMF1X1uZLimkfw97tjyk.cQqLTz18disu3nB8Mj0I8Xv075QQRnIL
 b9hxOsWCDla_EQE68YiFwUIU73iix0VSrBoqr4NE2LLth7F69JEB7MAMkP4E6aoUbhX.kBn_KBD6
 3OA3WjBNqqr8rdCa8dHdZ3yy6F4c7vjp0SZ0LwwP4v07AZhdKPSkQ4DBXap3y7NHijlVR8L2obs7
 5TbwtNJ4zOAXIaCHOkguCRgWc4h_kelrhKDFRb0jM55QYx37AMVFNarnTKXKZ.syyiuHaZw2mQol
 dPIgQWIXMqEGEAeowfBQEAoHB0cUC3mmA__OHzMa3S_ilSiHQqoG0XZ9OjJgjuLt7sSxrlOqlYuX
 vLTlA5Y4eIcjO7QODHuKL7Fgec7LdPvA5pfjsX5OboWCaWICI0rQPe9TVZIV.2bWjdLc_X_6I.DJ
 5D8f59CgR4ntzaF9GM_5grLCKHjka6oz3h38iqwxysQxc5ebJGlIaYzQ2olnwnpTq4z5oIYj_cCF
 7MPVnfXWXmt2zFrzXKv3OQJakiMQ8Z9OT139m6JGGQFzlUDN8n8YiWY0v7aTvMcKDG5.S8PWZbZB
 mmlb9Vl44sIzT5Y7veO3C_G.rQ8V71jw_qTHDXBqKtd6zGvaAFNtt03NTNYStDpbEL.X2f_NcJsd
 FS3Uf_tBpEmcYU_RHmXf5oouQq1bnIX4oyhORyKb2HbGgMV1ByDiNiVyUhL5oXeRkJsj0.1dARKh
 oyiEE2NplOUkMeGXln1_esD0FjRw5nlMVoO947cX9bXpkmrGgE2VmKmu.D_Pa4pvFhJGOF94V8DK
 S3XOrWwPgAlyosvrU64d05z0il4sxMQ88sc11I_d2vniy4bdOVpW77.2PYFxi35LDb87_OVtiFpN
 wMFFl0gsqxkRYi.Z.4g9vCgrICtir0qIV6P7C_eEWRSy2nb2Y41GjRhHsZOj.Lm8HsHdYjyHF0CX
 A98Lf94VflyC.O5Au8vDQ.PR1wI6uVlmP_BewwCp8QKx0TvUr820-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: f55da41c-74e0-4b2c-9042-df0860cfa801
Received: from sonic.gate.mail.ne1.yahoo.com by sonic311.consmr.mail.ne1.yahoo.com with HTTP; Sat, 12 Dec 2026 11:32:38 +0000
Received: by hermes--production-ir2-7c4859dc89-55s69 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID f6ee5d339e5047043ac8e082affd15fb;
          Sat, 12 Dec 2026 11:32:33 +0000 (UTC)
Message-ID: <bcdd92dc-dd44-4ebb-b164-18d211564a5c@yahoo.com>
Date: Sat, 12 Dec 2026 12:32:30 +0100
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
Subject: [PATCH net-next v23 13/15] net: dsa: realtek: rtl8365mb: refactor QoS
 priority handling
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

