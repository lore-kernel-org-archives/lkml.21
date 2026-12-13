Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181156;
	b=XKGus2GSd8UMhhxdumGVFCpFq1BvS8nxkBoq8pMSWK6wx7h1o4uHkkGNHO0O/39k65hI
	 i7LpaQQpGvo7mAQnZgDdWiPn7qAtan6qluCcHyOOrNAnUKk0BQQkX7BbyRgrlL6S8PDfj
	 64vLCf0Xb64ADQk8/nT9E4RvtnMiECqE5FVgMxlkIBAiaa4cDDbCIbp6l6FFyPCRqEE3j
	 i/F4hcUMvMLJ/m9M1HHNz/Wxc4YDL8AN9KyIx4+PUtrk4yWWaGkvGZp6bvAj1IJZrrxVd
	 rjZhCoM/vr+buvtcnV8t7TZQ+B+tN6NQFwSUB+Scu2/KQY8nIRcXgsb7O7wV7iSAk+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181156;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=2pfzrSpYXrsE1YY+fESAErQlkut+3YRsHnSzyo3r6pc=;
	b=zKcSihPTTka9u8eQIwu+wCql1BvkMAVVbnv4YUzMlFzjXHETBchCAyivutHIwmr0LVBn
	 kHz98t/PV9Ni7L7rmWq6T0r5MkiVbBA6syZrapr0lhhtiZlD+sF3o8mCMxlLxDF9WN8Yf
	 ZgJYE6za8+7F5HmPK3CozJomaL5oEnII1+ova6aOkZnNHGuoBnGOVmphg1mG/zhFPuWyG
	 snJpTJzaE4fLE+9prhGYITYsrCR/u+dJNniA9F0nyjhMNe0XTYb09iwC/rLqCmzCGR0cB
	 3lkaXpBS2HWIK7xtebbghFUmfYngQ+kjhyrLE9/v3NbBOu+kzFQZ/SZiRE5Kr/KHsUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=eH0dJY1R;
	arc=none smtp.remote-ip=66.163.189.146
Received: from sonic314-20.consmr.mail.ne1.yahoo.com (sonic314-20.consmr.mail.ne1.yahoo.com [66.163.189.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0BD0606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0BD0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=eH0dJY1R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797181155; bh=2pfzrSpYXrsE1YY+fESAErQlkut+3YRsHnSzyo3r6pc=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=eH0dJY1RX+7k+aHdFIiqT2QFsZIYzV54/JbjC/kxclbnuurr5hP4ypX67aYJA9m9yt/IhcpSt4F
 IpF4nIvPRrj/v6UMIULa/RFEOeObkVy/NLt777RAJnA97gx90vQoxjPo2XS/yoGpeQbmrwUtmGf1B
 EHubKtWTRN9D+4GmURtw80VsnvZiM5HvxHYk2l3t7xj3lsh7xvyZ7K4q0gPqnKaQGDVWlBvst8bB+
 L/jA25fVWzwp9VaI+TaDjZ5uaBT1UcUkTg/AIt2jKmOL/oA6ij9UUW/mUyoL6mJNBaaV6aZAIlPNS
 MTXiQKOYbL/w+XajTWWZ64akRdWaI7sUesqw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797181155; bh=dk7VPoG9dM6e3jikrfdhQ4AXQkx0u5/1isiyM/naqPx=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=pYi+3BlkTr82nGuvmWD4VBueSza
 rO3EiBklluX55UG6OVnFJX3o3B9/Dz/NvywrnfUr7KXHi1TSk2hkcadeb8uZIv57vw3XQoCvtApX3
 zKVQCKOiIaFEueTxI2DtdwRbA5Qpr5rBljYvneb5uTWI251Ef+g6yPfxH91PM+KOxvgFXxHb81kbN
 K/+Z7tlfEPeCSnztDMRasK8AXWAcWQm+GRttomh9EQKInLiXKUKMfIE45s+LOaURM4b1XwrExht1X
 B1rG4gm0SIZEpuVVRRI3Cp3j/rrKfLHmsXOP9VBvj/82YVSIxGecWsuX5DQwLXm1mxyAj2cee1Oor
 bwp8qyQ==
X-YMail-OSG: wBwXpukVM1knN7ie_t_XA5Jvy6hEy8vFdnWFuwamR3worqN4AZ5SFHljEEUWqAW
 6Jd9Zwm3lnBtQIQK1svSdMYpARSAiYOlzGVKfbNRTHLHWK3S_cBqt66CYLTN2MdHXPKtiszmoOxY
 5BaZoSMMsIjgoHnlNHmnnXneWAyAOZw0g5RoceQ0n4_0ulIHs8b3qJHYvdI2aiB1wA_G72xFcvqE
 7oW78549U4gOfsYrFWsZB22OMLeS4mEaOMnoACO_XtaHjS1oEevtLHdC1JVsxINTAeXilGfpnX_7
 jXaGv3cDulZsXWAh.MATg.id1KFAvSb7OK3ArvTLIFJb7ZcgrvrpT0yOletDLwJU45nSTrQSdXmQ
 JlOEPFaVlOUCjfUL0tLAkc6dNkF.ZwnFSPIz95jFFzPsFIK5uzMFqxTvw.81DB8zPMtP5yL3F4em
 524aex11_KKkg7EN_fCBD1k8hYVGJwnLrsHs6vC7x7XTl5rdnuU0tOtQJKy5PxrwBT2mqCrvBAsJ
 6UUPXCGuAB8FeNsg5aOs6tgAzyNb6VqGAl8JbbRQJVrXgZLFzLRb9.N_7C59zErNdRC.JpmEaQn5
 KOf4FTUMMVsFpiNbuO1A4BMV9vOJtly5KaZKd9vxj5D5.glfxNauQ0K5ohjFLtm2qhmwcS3o2oRj
 QY1bqi4WkovC397yNt1Rk3glX_U2Ii9Yg27_y3yDItPnVjD6ppOWHLUp9WIpph11NtGlX05DLM3C
 t0mbddZAJWpTB5a.QIIPDtOIDHyeB7W9mpkbM9vcGKc3SQ.49XD1rZpfEvuoVeD.9c6hWr47N7Be
 naoO.Ze8vnLFZ1KMGUjmcqi5nn8x1WFrVfSHfEj8TW.jN8IA3fakoZYngzBrqKnY0JKpQwoPUMTX
 PHhXGi_fAqnP49zp3Dju.J7JPeDgJHL22_.nwzG.U3Gefcr9H.5HL9hsWQtlt__CvvXVqioLI3Xd
 TuL6jZCVVaaK9jmPpuft0gzl4DlAcD_tupltBWum0f.M3iYUxI3i8Oj7H.mmPO.GBmelS2RbB1Jy
 NMcHIUaiEOQq1vbzK_4k.R8dEuOSeeUXMQYyDfeSBHMjD4uYdvJuH73FmjylMRZYyNVX_Q9C84hU
 cy1nTTSpvTebvb0jwjfYL7aW1ZlShyZz2OJFdeV9rAWqroDLQ4ou7Kmf3rD5zU_K8lq6xx_6l3KM
 xShJsyJhMvsd8jsOIBShc_SIzx1yw1U5_FqtMot8jULZPtMFCi0d.AGHJCkXJJ2Vq1jf0qFsvtim
 FgUv1ebhs5FMmffCIX5YM.1lPbv8nEw0WfK31m5tmqGWVGdZAJ1lmhBCBxDwZGZIywbp0HcmPhY2
 wI0VYrecB.h1sLzTk78QezxLgvdyzfYX1G9kCBK7Tat8_t8OzkNIfL_S8auK6uaJ6gVDD9rrsSgQ
 6NXSlnX.bjZJTyQpCzKdZkJKnSW4OEftChnVj946iXgttn5D_u5h018TyRmJd7LvVQ8URwNTQSvB
 LPPAHPUWdFWfVydWY6HiykS7c82ULr9Bh1l6otIOTNqeHTOvXVSjsNX1jZvQfOpvsVA8cGNhKm99
 g9BNh1HPKG7uVP_NRTNNA2qVxrWXU0HrkyitRAu1GByl8C_QIsQrmgVTt9gTTxferv5gUFm4nNIh
 2lMpMMVmiG.xYNrC.mOPynpyzCIk3CBM2p5CZGBknY.Fy15KyWYdOEj7hxcxofd0KoVXaXujGC_H
 2wmmn1_pBcHkMbUi6Pq4oKXgKX5KSfvx5HuYtlLxx77bBkCRhYvHQsIMHWVvefvbaKdA7AsMH5F1
 wdnA1dptcnh0HIbnFCsouT0O3UU3zBOlxSc6l9_Gi.T0RI0sXl3u6Nn9XbSx8t1ZKp6DSE83kjcC
 9xfiAcjFav5_r.I_AhtTSVxPqXS5ZUB8KAoPa6VaX2s2xTTZ0hbXSrK5.0wsORcHkTnC4H1_pVcS
 _rAgUnpHofmmNwkK.ZwIYd6zMyFM6GC9iY36G0gwULBi.0Se4Rp6oCGLIeSK0x1h3gfk9ssWHfDy
 CJpjYNEtQxpRtFJtDoX2PtOE5PBnvzbZFUOBeZs6OA06qNj6StJ3WrlpN8UdgphnAfkCJe.01EQ8
 2HAesXD0pzCc89WiwnSKoHCDhPm5VvFYfWRNkc4xT2qE_2A.vRHUnbiUWRMQ8TN80.vl6cPG2xgq
 4JInFqvZ5k3vLDTdiZ4tv_Bzta3240mP44oJXN4xz4WK5jyW32W7NYdUL3eimdsDXGsygH1FKuXQ
 wyQskTV9qKBzn_9RvRoS0wTjW1pUqaEt8jb.z3hnW3RlNgaQijR0L87tvf9DCKm.mZWNAnCBMmUy
 b8icF3AEW879kmYCtOY4MDjq3E1q3xe4XPhOLTVFJS9wExA--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 197c5214-1c6a-4b6f-aab4-d1b801aa5d12
Received: from sonic.gate.mail.ne1.yahoo.com by sonic314.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:59:15 +0000
Received: by hermes--production-ir2-7c4859dc89-55s69 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 9966893878b08eaa43071d3c6e8b130d;
          Sun, 13 Dec 2026 16:59:09 +0000 (UTC)
Message-ID: <03a94190-47c1-44a9-9f56-9e2082d181a0@yahoo.com>
Date: Sun, 13 Dec 2026 17:59:06 +0100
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
Subject: [PATCH net-next v25 13/15] net: dsa: realtek: rtl8365mb: refactor QoS
 priority handling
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

