Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.190.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677160;
	b=VvH8XbN1VXrQ21cNf0/MzI5Y3MASGSBnhJa5q1C1STfHmm36wypg8EKLtsEtVJ8+2DTg
	 C3tGHhzoEyUXiJlc0TpcYw8lXRWV85oCHGqTXlL1giOFuZKIRxlqbtMM32jAyX2cEF+nj
	 9AIOsFlbFk4/yIIL3G+PTJZRRmBqfjJiHcg2t8M8Q2HZljK4BqnmyXzilGGDFjAEwGNJ2
	 HwhHj1uxGiDoV8HujXSwWkec9yxJVFuch+vdU8NrEmzOauKtrv/bxWuhpdh5atKFaL6vt
	 KEZLMthf1q4xCO1Kw+qLW1TXapIZeFY7epIGP9J+0nOsD3Ni96e0J0I95iaw/RM8yBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677160;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=UfPhyxE0GQY7kWafk5axcRgO5eW8pyZwwcj0kZxqqDI=;
	b=hM8N7+r+NRv/gheRLAxiWzQ9brhk6D265h+/yFKueJxJqKUFSBRhnca5gwrlO83F91VX
	 6KtGxBF6Z+igb4rQCtFFaD8uu7foX5ntvb7BIzfYRwJ1/1SNO3tDYqBj270LEhGg6JZBc
	 +5dQekl7dF6Tk5iK4poFZxEfkqVinlECWKlnQ6itHPKW5sY+DbZJkADsef6Btxy+NAPDt
	 DE+uGS5/pb13fHoX1RW3RCb2VHGfNX7i02Jt0H82XQNCOwOw3nqrRuvuG/iGe7ArOeobZ
	 A04nls0fH6Fc9z3mcxaVHxVmlarAzENDWwO63ytefvRMA2M4ql8v6jGsglsoOV6AmRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=t4YQZeqr;
	arc=none smtp.remote-ip=66.163.190.32
Received: from sonic307-9.consmr.mail.ne1.yahoo.com (sonic307-9.consmr.mail.ne1.yahoo.com [66.163.190.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13930606A684
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13930606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=t4YQZeqr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796677158; bh=UfPhyxE0GQY7kWafk5axcRgO5eW8pyZwwcj0kZxqqDI=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=t4YQZeqrQA2VSCbOOJWVT52BAqvWueyXMdxtF+fQq2YuUBXuJq5znyFbkA1zcVu/vRbHoxIkdOi
 kMkLhSlw7rxw+GJVf46jMBjISywR0TC6SBDIrOMjECwqt+UmiHT4FhdrnVPXni967TqAaP3y9Ya0E
 GouKec3MoCFWNFvP5dK8+Iv6RpFUt7SHod1L90/o8qgN3U9nhggTfXgYN5SV6oIw27EHrIamj+pNg
 pwI1J+CsqvXvAX0MnQMZbXkoTL0HNqBrxddp1Xjg8bs/CdsDmat2EBPwwYlK3odL8ZiJ5N0NJedEi
 oGGnAcrra9EZw95BJUnZHFCLw1+lO8cJLgJQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796677158; bh=m6vYQdYNA/1sacA8dclGBzopHAbM8ua+m/UUKOfYYey=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=AX6tyPKpQmIVvLJX/vZeNVorNvm
 aFfUW0SqarWJv3A+C2PkHIGE/2olNNHUNFyWR3jgEo2FS5o6VfytnID48/SJdX/cGMIIREgZCzNaJ
 V+XHKZuGqORLPK2Eme5saGZwcNFeIpEiBS/PLFDq1ZcHGOz6xA9RMz/iz6Arec+4E8lNYs1LNAX6P
 mzpcW7NqJUldQGaT0s1PG6USf/sfhhUb70pAUXHiujnoDyh00Zn+4xrKqWk7nhBRmhssQ2GutLsAZ
 IwdxNtiJZZ/GCuK7TyNczH5ygm7lyU9LGXrY4NuVNHwvRo+OKmeBCyuHVrG/t8z8svMlakk2EjUJl
 Mo8mp1A==
X-YMail-OSG: 3SAMt_wVM1liIwegYuyeS1HG9iAhtHmjXbMPs8puSxmYsKHifanQDuhaCBLMW70
 YSXPbQny6Vt8G8tfp8azQh6eU5iFO.0FfVCuMNG6FsOXgEJzizcoWeRl4aNlTm8LLh5E_UfXyM6i
 p1I9.T.IHNDott8g_6uQXqIpq5jk41KVu.DKcri6v8Sn_s9jzgixpzGSYk9z3B8DFQXBH8fAiRxS
 4d6t.RcixtRuafLg.UUxQYvrTsoF77zov6QJfoGCUh3VIId6v3ijLwZ6xwJ.8j1HByesRSQqHp0a
 GT0kSJTfiL41JuYAVNB2qIAvyTVnmgsQX4anhLBaVxwsWCtU6DqAn2b85cI0qjA76gH511Up0451
 nd41bKVt_IpjbahWBgGx8LyrlmdIw8VK2IKfShdKbu0vObf2We7y7vYYyFJIARU2kUc6qPFZp18k
 C34AFsqzzzEEj1BzSHdURZB1dL_XvNhljr4miSX3C2gD8A_4MndYXiOSCGDKOly.AXI91HIZkjfe
 DYIkcrfUT4fczhDBnDeu_nN1KFq_SqOaeNZ_sBMs42QGcGuHRDirNA8BwvR1Vp17xdlMfr.T33Ki
 T7PyGyeSjBv8zCJbYPqPqoyPgExpugLiTvC5IDdvDDefytJe1VqlgdNRgPy632km6rVm9t8GaSZh
 6PDBPicRHqXNCgBTwBn2K.5izugKue0D5Drqgriq4H.NbYO2hKqxiFA1s8oJ20SjWroZ9nCMayn4
 ZpvrBVrw.7W0J7VLusmQ7n8IuiFIzuHwNXzYAAPLX9URb9PgMSe.hoxI7nppKDsNY9C5DMG64U9c
 HRZJVT9SCjs08ngMKkMK00aptVNQETVNM5zs8CMJPne2o_MWUmKM9Repfa0.nE4y75rYKZxZIDVY
 j7aD4_3PmLi5QP3EXREU7y.0dAfeMxwXOJ8.pluRXTf1dqDzznEFXj5MXrmtRl54mKTXOezSK8yr
 bEnzmX2s3L32TF_1t0wKdjUMVUwlEk_Wt96qfQMaK58T7fM52ojCN9Nf0.aEvsvJ0MfXpd9Kf5uv
 zYpZG0QvubCi0iNkDvLiVHucxvx1s0xckYlO4_YVwDOGPrCZXVldhpDVeKAM2taCRwusZCYPqSIw
 lSk3FgcYVE7.iw_lc3LMvjerCEOBVNpZAppPN5FyE63eQ3vr1wQPnUMysspZufsGnq4CMV8MSuP6
 UuC7Af.8_yiatgerdrEFlfeZnCcjZOrrH6ADb3tHD5cGDb1OxmYvm92.1udS5VDKdx80YpADChSI
 KIcJ2mBDuo_Jv4ScKcxLNYENGlLqomYFprQJxiz37KqZ1Rcg0S7jpeM3PogloLju8YVf_UnOkmK1
 hW_QcE4.1Kgu0c0Xxf9xuBhfwkt3qsAuHTk3QhwZ0QQ5ofGoek.KiTBFZthJvBCt9aiWsEKSFsit
 PTzF.8OVzVwUAq34zsMNxcK54U77Dr7jVDKlHQ5HPqS04wasJjn8FerAvAo8vmLTXI9mvGaaGZ3q
 Je9jKyFOIJBRZ1wLI07vn424A1A6aBxqsLMuu1v4J8f2FdbNo4N.p7cvUtB.CxGWyj66Hq.lA0DY
 yJL9i5LhlH_Yo9zPqQM64_4q3PYRd.VOjkgHP6BtIqQqqE2H1Hza_8A1lON0V.PjZ6kEs8vSKEij
 0_t_UWfqpvtR50cf2W2yTt7s3o2fNoE3eV_MhqnHLUc8aITwPlQsDG.4xLWm7fCNI_fm10IfFXo.
 qcuNZ_nUMvnHvQf_DMvTjCtumBTBgCqeeONYcUvv9yZ4fdWac4pBHhJDxnV8Yeezuj8FFj7.pJyd
 8HWwhem.1s09sk2pul9PPCquNVte5Hx9kwiL7rP9Af9dfP3bYHXo2JLJra6SixrEdiDB0w0x1tL2
 .mYaZof5neg4fI5iVD96Q.c8MSkjQQowdgi2WhMubO17vNymcuoLqE1Bb9z9.qRru_hd_vDKgmbM
 zUhLJxxvX4CMiWwPbc52FRB9CWQ6Gr2OtGzifWv0PpdVjHYrFTdKPrC2Arb6dV.cylL9Tkh4pmGx
 Ch64BE7Rj6zk9SoJyMfwtF108_cvHScONBeUUebeO8rJgscI_lmFo5G8qKzQbtV7yjivdfaY9fpX
 0byirHZpaCS5mTAzInMaes2XiWTHtHWDZ3yktmY0y4kdP_KrnAa5uEeaPTqJYimKYcvwkaIFT8sO
 uBiof6AiySXqo1_1bzuVQIG8pIwq1cGyB.BSjrTDNq8hYDqFL2frshEC91DVHq1JsEACJehNPEVf
 wEwmu1I9RquadOJsqywOR66eEDpHHbsrooMH6KlJT96XUNWkA8GsxakY6NAX2ZzkYJGdTEnFVN3G
 KDuGzT5AkfUAP8w_p2MUuFQWmo5bBWjn.qcsNduFI6mvz1mXNBxo-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 212e2ae1-22bd-4759-85bf-2b567d508d7b
Received: from sonic.gate.mail.ne1.yahoo.com by sonic307.consmr.mail.ne1.yahoo.com with HTTP; Mon, 7 Dec 2026 20:59:18 +0000
Received: by hermes--production-ir2-7c4859dc89-fxzr8 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 4dd4ee909ed786bbdbe9835e5cc2e372;
          Mon, 07 Dec 2026 20:59:13 +0000 (UTC)
Message-ID: <b732ffd8-5aef-4265-b7cd-f1e158aa0e4f@yahoo.com>
Date: Mon, 7 Dec 2026 21:46:21 +0100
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
Subject: [PATCH net-next v21 13/15] net: dsa: realtek: rtl8365mb: refactor QoS
 priority handling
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
index e79b77b..b880e34 100644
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

