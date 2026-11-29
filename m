Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795965131;
	b=tYHe3IkOlOBM9TnPCbF4NdPUQY1D6mhWmr/uZUo1bd54lWma9wzICv/lRJ6VqZArWQvv
	 XTpRQ6eosZHcT0LX3Op99ZQNc+knohdrPL6ZnyI+9XvshluNF82bGAjo7C4Q7Sx6h5pEr
	 nnH5d4KZ9nwHQTzGxzWUnc9ebDb/umcQQLlDFLIAQIrJ8e9wjgJrPqQiO7WeoJP8p8nhd
	 L72xAIkUDdtGPq9E20ELdClTIdfctltMOFwT70Sig6MfnrElMf5wL2jyRSk6X2fEIFWOv
	 7K/4ES17N0+ZqfBpdaOIU9TOv9aVuaF19Eszc5I/mt9zFpIQY0/veY7sgqxvLjlbPJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965131;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=NFLMM7woZEQ/rPpJEUaWyF2jO4vbzlyuEqu1SK8ucMA=;
	b=gD+WpPIUC7IUE0XJbQ94ImB4HHtBQrNS/jNVUJJSDk+YwE6loJRL8vdeytZ3jR5Pw4m8
	 kBIvyGVOODpD0fJliyJLbIY8TBd7PQ3+sRRKtsgqg83tdaDTDHFlZpBJc7SAk18RUdUiL
	 BRKdae/alfD3oboDeiwcfgm1VvTjCG9hcKpRBV86am19pdrh0sn4CzMirDGe+nmNmvtUN
	 c/aOLYTRa+BGADYOZfcuuHrjcvKHhmJRYJUZC+0g9scItpiTMhJVJaKD6qEO/dlWknPzm
	 CrIJADf2Zl5m310/qwIJT0u8BHqgOX9gVJFRFAVBNa3bJH6wQ3nv5ASVEONasKWAZww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=monXXzzy;
	arc=none smtp.remote-ip=66.163.189.83
Received: from sonic306-21.consmr.mail.ne1.yahoo.com (sonic306-21.consmr.mail.ne1.yahoo.com [66.163.189.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FB9606A69B
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FB9606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=monXXzzy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795965126; bh=NFLMM7woZEQ/rPpJEUaWyF2jO4vbzlyuEqu1SK8ucMA=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=monXXzzyctdAah+vAswweFcCV3R8cfmh039MCNrXeszaUrgmyaQpvwSXH/5FlODw3GM1Y5MEZSXT0JMuDTYcTgw4hdP2PMlZCwiRWiKJBLpLJAW1TY4E1S1IWTIBjcD0ifiv52Y/5K3Q7E9hQ94Y4muVTeNV5ZnDF5nJyrh+s36f4I37PfyHegd1ZXP9NX4E7wjGbPHYEytNxmNt9FWWYDGCRFohgoagh12v3qUdPY3BqW7qrVPJIWzuq6xB7eUEqhRNuI9lPuCfL6H/mLaMjkrz0UVqwhczDauyURTiyTCCRjX+4WVUeKdg0t2xDxGDQ/KOvivvu6jiZLOZ/sTJDg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795965126; bh=qRqZmVXRXTtOXlrwlEqWUpomrwNYA7Ij6qnbznBxXsb=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=smly80HSoGCAuYI3lSGbxPBeESxYK7C6slIzm0KbeZ3thZo2r6aAc2E8jABYuxLgKr2wu2t4ju0iGG85BEzUOz0tAPY5COh0yeUkjqM5omd/2BkvyjuoeFUGwidYVo2H76gJEuQgLMgtWVb/UeH7Uf4V5mAiRickI3ZmiSvLBZv1oM7ESKJpzMPi71hKGFdu2AzAQNgMF481fiPkeHEYKvjZ2NrlpKXLiVxjeeZX7KEH1ugYpxCaazUVsQKqkqC79yYKqnlTeu/VXXVhJcsyX669GXQ978YNIIQ4hlG5kvhRAn9vKDhfPQ0kP/mQztsynGeS5ksvmsctXA51UzUz4w==
X-YMail-OSG: QqRb4pwVM1mFRON8VV0Mn_y_MDVrBppS5FZ58DcJuTUZH6BDEWnv1RRArPRoEKT
 U_sT9dfAwPt50igMGtZDdCY8hb8gPG9AFbHfZepMZB2PsuvLhZM03zuAx4RJd_UaHHqxQxWK4bKw
 Th4euZsf7AUdEr7._vwtWjQKbFGFXDfnnkZhuHq18Gn5p4Uut4u8SxRNefcYmRQ0ADecBAedmFVP
 jkYYokNt8NUnI90HLXt.c1yLDBMNDR8WpuwyWmzO9yNjLyzhLyioLXyddRHkt5gCgZ4kse7hNKmL
 HZMUgKZR_gF_62slDsAmqx1fZc6AXDffHUXlpWJHJ9jYAHcCFxHIoBW56EdK30ik314HmramgTM7
 R3Q7x957yZPh0BXXp.ISIMfozmqWt_7IxxeBE6y4Rhk8ngi5oFM3rveF8xiNK1ekrsGPTxoF4iiY
 EDRVCvVndIb_TEFZD8U6ZTLDjM66SgKv5ILNXyoyr.g16xBqiykYoIj9nG15.z0sXX_08U5bHVBX
 Ttg7dZQnKPG80eUDHrbeOdP.ZVH5qrw1K.xr0Az.DDomc8wFpS0xh5YXyBHmb0cv6g9MGSc1gMC9
 pSlfmTjEeHmDjIVK0USZtT5FsRpIVBTZneFKa5AgcjaLGfYuQGzl3K4OM3cY4hgB0qcM43_vhW9n
 baLDN14yfBZexA7odfQQFm4f95hTHSY1jBP0oao4oBUFGstF7R4HM8AJ6E3.j9jHyA.sNPMhh80.
 9F4Wth2ciqWFZ6Pesc454_QCA5XVLH20JdepkJnkKwO_6FD_8mHHT_iotiiyvzzg_tM2c8be0UWf
 e.52_6O.vfA48fhIIn5FWveQjbZ97Hm3K6EJFcyXQbif_Rw.dyigtwcpyEaoRhl5pvJ2NfEB.dpS
 Ih2k068wDOsrN8l4oRjhnSa_K3EumdIlA7HRHSf5dmS5Qxn_gZQ3Ti7mpUFlEdtDJxSUJ6HKrOy8
 v1mYA98vm2U7I.G8ARjhWQXg5M4UrgzDpiOPl9wewG35NeMAqXJC9J.zJ2C8mhKP29p8Sg9iHSw6
 xmAnH.4oo9z.y.Re_gepKXWbgawW6MsPNdE66otYhOoJwioET07lHW3Akw2IiUazNLTeHzelcs4H
 sDIT0noVyWW09AUii6MUujE5_vl0QYQiPpXR6_AY1aMFpvXLEfKp7LVffN.iZ9Tzba5NJBLCq_VX
 9a9NTCSBFUhVj0FZyWcHab610SvQ2P9oMQ1.nYDgwgDTGMdzAB_yqkT6oxtf18NFbYNxbBdqaqEF
 z._XZR6ydJO88REZ8rwmecWJdx1.Pmx.EuK_ZHmp7OEmvHyN9GVH0amiynY0TYAhiO8ubFAX_.Xi
 _EUwYHNoNO5sXv.O94rcEprNVTrZk.xpiy1hsdXGZE7kKSZAFVXJ6dM6BDQHpcavKyUx37PPYvER
 fCYXEpT9DLVCKBdJ0Vj.py_yPLlD7Cn4FyegyhCvZEOuBEcdUJR5ubHF.3tLPd38GI2NdCP77uk2
 4eoku_Ga5SVsuzp1muNxmcg7sR70fWWmWBNPDkKmo4MEqZJfqh5J3qdeqz4Pok2noAbTeLSxLkqM
 O7Hk9vB3VXSXFtmsQ_BoJbMGTk_SjmHh1_9TMc481oxXH6Fz2_d27NdMrRjym.UcFHC_ZmZ1Cw6i
 L5GfTW8t2fvS_drkGhHW9SemHsp1M88RgnIiCUmkqvcmnGpyD1fCCjxEqaKOLubkOPnBODpvXyA9
 he45qmSnSkXUb1P6u6_iv.D22CPxdKP1v29j8acQWoti80vRMkY_Ml0CGqk1lxSVakhMu1pTM8yu
 3l7EC4NsXrarj9ehStztP4etMzXcV8E5mFhaWd0BckRs5Hz5fwdAAZJq1NocOg8lBxqZcwtUlVqY
 zrzO5hU6d2XXS9TEmDXl_fzmu.yhTcQA0wLxY3.LgDGhGS4XpSoCdW0ASgToTKE5d3fhmX7iSLlY
 dYUvJdEpujxZP2zlys5Ya4vUkjgbl_.PZDKKisQ8QV21RPmWQkgdG8cjky_EiiwlvbxeHJczl16O
 Eu1fSg.rjse_uxyN23P6PEjjmVlTq_9kbUP.NJSBpJ0X47AjsDOhwVPFnhB6UsD4WdB.kuASkXyH
 kqmM8zvP3j1AI_QA_4aJaZaaVmsG9ewvsg41XPVrB9IOfPA0FJ1fJep0he2L9XodAyao9Y9UaDEh
 prnR3IC53dkir76BYGHdKIRdiK.LMp_GQDMUwMcD0O7Z2GjJUvMHkpGAh4dHqnM77sGwSieTksfy
 isv9EjxxymlkYyfzIGv6bJsGEWJ_fiXKk7dx.1RcBXr8AE0LY5yzoP8zT8hM8PERj.mbH8Rfg.9G
 svkympBlCb4wa1ZjpvP49Qs23F.IqR4qpvNJ397W0CTjR3Nej.A--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: d67c4765-5ada-4a1a-957d-9c34dfaa5117
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.ne1.yahoo.com with HTTP; Sun, 29 Nov 2026 15:12:06 +0000
Received: by hermes--production-ir2-7c4859dc89-fxzr8 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID be973dccb1ed6cb6f0e541ec11aef82a;
          Sun, 29 Nov 2026 15:12:05 +0000 (UTC)
Message-ID: <bcf290e8-dbd7-408a-bf89-df7b47e6ad92@yahoo.com>
Date: Sun, 29 Nov 2026 16:12:01 +0100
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
Subject: [PATCH net-next v16 13/15] net: dsa: realtek: rtl8365mb: refactor QoS
 priority handling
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
---
 drivers/net/dsa/realtek/rtl8365mb.h      |  25 +++++
 drivers/net/dsa/realtek/rtl8365mb_main.c |   3 +
 drivers/net/dsa/realtek/rtl8365mb_qos.c  | 119 ++++++++++++++++++-----
 drivers/net/dsa/realtek/rtl8365mb_qos.h  |   8 +-
 4 files changed, 129 insertions(+), 26 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index 9a69e85..7fb1a46 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -16,6 +16,27 @@ struct rtl8365mb_vlan4k;
 struct rtl8365mb_l2_uc;
 struct rtl8365mb_l2_mc;
 
+/**
+ * struct rtl8365mb_family_info - family-specific data and operations
+ * @family: silicon family identifier
+ * @jam_table: family-specific initialization jam table
+ * @jam_size: number of entries in @jam_table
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
@@ -38,6 +59,10 @@ struct rtl8365mb_family_info {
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
index fc38bd1..32e9dd8 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -840,6 +840,9 @@ static const struct rtl8365mb_family_info rtl8365mb_family_c = {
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

