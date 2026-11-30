Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069391;
	b=m01Rkzc+9BlhofKMqQ07xhsfnpYRNVhNAX3LNnFq9NWtbt7yt7xLNcyEzYhI3tVu0wvc
	 dLMh8PfTWE2xas3iAdS/P93afqmlKyGY2LoJOdcJM5Rmd815XScCpVZeItcuRR49hONXL
	 4mkFvhUWqwjjoxJJ2QwZL8l8bYhHvTwtue/I4NB/KdtKcE6zhdlqB8s7avG3moUX0UTo+
	 UuOPSmpG/SQ/zXITq9JFHe32Pi4/Jzgqm81WqI1gJpt8sI7N662nvt6pdSpxxVBM1mytW
	 k4+umV6g2u6Jw0hUGv3J6pCCJCOjQisKvEwwpcBikWdqKOPOSnwRvsHORYg0FZCsdww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069391;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=H3vPWCdmzXLao8mp2yXLoc6i4oAJCfIzVo83Lxj1uL4=;
	b=XALBIkZgwtJ/OUQnidaWKEUlItIPrm+DJ0Mvb5V7mL32zCPuWSKs07vR/Pf3uYXTfCSK
	 M8lNL/5lQjoxF5Nre/SalutlaU5DtvmUDPcKExZVAxs7U5bZpy2NCpZc+JYp+SDWU2M9o
	 +2RKkfyF+gTjHsoY9gfbJq68gTf/JeOdsL/zRsC7Qji7P3eR8KCUyZ0JZZXxoMdVn5RJD
	 7KpiV88dUxb8OtTCiOTipBjIIBDeL4pc+vWPhdRveXq8vyQZwmjeYF7GYV7NWn6H2OMXt
	 lKjWej7vVVgEhoetjyJ9mtYw0gAV1+3GywbKLGOV6GZydNmccLPvqaogb4y29m6YtbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=cXRdAVlL;
	arc=none smtp.remote-ip=66.163.184.201
Received: from sonic301-32.consmr.mail.ne1.yahoo.com (sonic301-32.consmr.mail.ne1.yahoo.com [66.163.184.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA2E606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA2E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=cXRdAVlL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069390; bh=H3vPWCdmzXLao8mp2yXLoc6i4oAJCfIzVo83Lxj1uL4=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=cXRdAVlLpAUcUZJd1bPT9E8ch2KMK7xP53NPgsvUdpAl1bvOmvaF79KF1T0wcipX1F5+NRCXMDHQ4CH1Jn8SUtOAxzIMIAOFiY8MTqE46rR+ft6TgUtdjooRjlIAnMpdjxo0hT3p9OD7h3QVdPWyl24cUmxubwA8bL3FTncWolPf/jBgEDa5CXyJuFd9WdutXavWJtfGoSsg1wqIje0DOEYFHDaBX3mW/CGCfW1/5U6j02qgZH3T7iwJ8wYQvTjwlNcNR/JkqXL5CovPOthEc4UM4SaYr/Ey+ZNAKXuUuGWdYH4xtenlzUh5ziw7ypEodzmKxMKXNZ4BRonsoMx1kw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069390; bh=pxMxuIooUheTt6zwFH/iap604itMB44FsqS+7NGclBE=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=OpeQjisigonfNis8xE7fd/SkgHveFoKd+NapNE+hwGPo0bQ70ZKjTur1Gf4Xb8P8Dsk0tFY20rItCSWqMe4HNCGRQgmnb73LlXwYUi3+cHY2mCOJKR9WyoTvKW0TxhRVLRxtQh9C8BdHJmvKbrFNvGsMONTfAAukBT+n72fuF3zNHrxni5P+/A0ISaixy4iHNQtkpFYCN5iwQq0+3imHPcGGSpdPawZyTzcYV0GDRd35Eq0xTLjux2XT9n6lIki9sVN3O3siTB9ZSv+O1zHf65V20RVOauDCD3LEi21UgmoPXajujmKOp87OHtZ41bRlkZ3KkIX4BIDZT41SOaR+bA==
X-YMail-OSG: CXzICRQVM1lQPfs81YRc64uecoO.mQjZxjgP2HlrbFngNQMahjKMadQHoj9ZNiN
 p8QAn7HxKZLoh0LR8YNQTiluPkgFCAhtVanb9CYtvvvFFM5VSc8sRBWLulp9aOs4DrboHxjSLchi
 S1Lxt207mpWeeJDjPg2NasNF1pj5Sf47kGYVjeHY3s8q2I4l.6uWswjFLujRPxEsRaNqmyqZKBTY
 RvfdxlL4oO3CswR7CKbyDr2cuMZRu55I7jJ94NCoY1mr4juT7etdDjCHO2.858w6Fr.NjQT7KUAP
 IjWjeR8zQq4Fbs5x0ZOk_ZQMm.4M8d0rnK7J351wpu6Wz17VtYZTmqmvHWT2RRGDsMYAAhKv3qtj
 DHB5M_eqdWNdEemT3.r_sxmCbZtPya9wMc45r8SqjnNGtEIc04j5vFUs7L.L6cbbHY_KL3sVR.2K
 Z9tQ4oRzmJkq6h6ZOwF3FEke6OM1NtCYkP3.6MnbYuXH9cnjV99zbALqQDr2hfNquldNlMJSph1n
 iZQ7cGQaZBM1wPKkQdJ9S_5MKkdWs48E5ScGESDM.ijcEAJKZt2m9znDZRyVQNTgS3KKI15jiRey
 sz2i0y3pJcSghQU6u1xWrNjIQ3xrRvZlKSyc5Khj0sMWiB8NHQ.xQ_9cD6wQ8JJSN0eo5ZSkFxHR
 gcaepj3M5K6myyRNi54zwpSkqYv9AK5gNFsfv6DVSpTIK5Le5zAOHH5EbNcOlpavzAR7swy6xvi1
 7LRsPdlsqCnFe3crmr_Z5.j9BPpTf0HE0XZiCpcrnYfMGXSplvSAxJQ4kdRZo9TUVzpFQ97k1ZeK
 cxMtu9W0ds3ZOq_jbq_lwczNk8rvAzrT7rN_IQ9alTPQgHuexVRL1n4_ilgcmc04SW_qH8SFzkMH
 KKhqwRb9Vo6E7wBVnCkEvasRR20fbNlzi1kynO4aK_9WJKlcGDaHarn4BvNVYkwMKa0NuL0vJ7Ex
 JMOFam0hxNBv8S1LxzgkohPNDIAYWN5qAKzR9zlRJ2wY.Td29hFsuVBe.dIioa.L8VkKmnhHrqkK
 PyEbmEAkBtKdQ9n2Q3JyBk8oHv89QGnWBlW.RgsT9I3YOn41VYgKxEhD.qgfhQuuWTpWeYbPZMOY
 3MY4xtCDefxyfyybVujeprnRMHQu0Ti7mMcL2qkSU9SuAmEEuA6P1e6Rr1BNy3D1kudAZmhATeZy
 tifTSmqO0Ypr17RJYdNWQvwS53iISrZ3VaO9v6Xiju98G32GABO4AjfyYhV9qPJKlxsG6mZQIXCR
 OeNzzi8_k_Fb9awBPhXQCBj1ZnrE8L7xQc5Ox8O4_fFYb5sJ5O82f_m_NNChbTtjq_kF3R5JyOwT
 zbsx_E8MB9VyDt.00rnMEcCfcnZvCWpNKHXpXPHf9845dz5YPplySSAR7ilMFytHg7khpk2p5hDl
 UahnocDCFWZHMrDrHxJ96cXkmRmQrHtUnY5Cjw_NXtO2eBkwB3NYKUPSs9k9dl01XaOA8qk6eqKn
 88l8o7CiZcT5PdDYYv_vF.xZhJcKMfNEMtNUiXnDXM2gslnE8VjSF.QvZaxp6F3V9dJrqbxjfp_d
 e815UXGphMbELHMNsb..9qRTUZIc.TKx820UFKivjwCluZum1bvsCotWWZZgMiEdKisSulccEaBy
 _X2MMnKjcfiGD9Tds9dqs38LYqwvkZ8EtJv8HY9EINd38hiL4L_1cEUJL4SaSKgsZLN84OKDUobU
 6FiuNiJGTYq3p7OdDcAFTTXgw2NGrWCM5P0CI7BZMlPgZMQmeYtdgiqJ_9KT2y3YwYur1oKWTqh0
 TJDG.W13xazhWy1vKzzrEZrrWQTh2DAJGvn5HUERb7Rfr.qEzM1EuszWO2e7rT2Z9yMvTs9lav6O
 PdWa0UoCYxNj0TeWV6M6wyHDxYK0MeIZDn9FHsQvwi_gBOJiiiDUX1jgo0vmb1OtJIo7diR_8EZr
 ozWgdHBdvV2AetUDt.dVm4yL1Iigfg05kwOaZwp1GPNrcWC4t_ZzmwW54tXzTP7Owb6BYiJP8hpu
 W2_FK8idmGGhc_mw3h_PB7iRsnF16i.TK9CHiMFIDjAp6YcmJEcDouK_MHl5Hv3O_N7bYiC9V.Wg
 GgodEamhy.YF84nPNAbulAKBU52VTrlGI1B7Zy3XdLCIzbfM4XFYPJLm_6E7MkpdARnQcUB5e7Tp
 rwTQl9G6rsJ5lcmybE2YTEUmBMde3Yi8II4HngSl3b1ijsR.MRgAWrs3uYTkYsRS9mQvPkXEPy6Q
 0xF1GkXHrq6k0SwV2XwUABzxRyacPNyxsdsQzhBuf5xDInojwmL9dkfs5FPqF67c1s1m8aTfSsoN
 aPfAZ_U6Y7GlIQU9JEI68EgvYnYRZL3JW.Zmeehk4ekL3LVE-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 770f6b80-e38b-4276-b8f3-6cb1de31d66d
Received: from sonic.gate.mail.ne1.yahoo.com by sonic301.consmr.mail.ne1.yahoo.com with HTTP; Mon, 30 Nov 2026 20:09:50 +0000
Received: by hermes--production-ir2-7c4859dc89-qhgqd (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 2c6e963a68179f75925983fb580aefd1;
          Mon, 30 Nov 2026 20:09:47 +0000 (UTC)
Message-ID: <c85cbfc7-8f6d-4cc9-a9b1-51bc23f29ec6@yahoo.com>
Date: Mon, 30 Nov 2026 21:09:43 +0100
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
Subject: [PATCH net-next v17 06/15] net: dsa: realtek: rtl8365mb: refactor
 VLAN 4k handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <236d002f-5ca5-4f12-bf5b-0ed6442e5c9a@yahoo.com>
Content-Language: pl
In-Reply-To: <236d002f-5ca5-4f12-bf5b-0ed6442e5c9a@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Move the family-specific VLAN 4k table accessors behind struct
rtl8365mb_family_info, so that family D can provide its own versions
without is_d() checks in the shared code. The existing code becomes the
family C implementation and is otherwise unchanged: rename the
functions to rtl8365mb_c_vlan_4k_read() and rtl8365mb_c_vlan_4k_write(),
export them and call them through the family info.

No functional change.

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Tested-by: Oleg Gavrilov <gabonpivovich@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/rtl8365mb.h      |  5 +++++
 drivers/net/dsa/realtek/rtl8365mb_main.c |  2 ++
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 21 ++++++++++++---------
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |  7 +++++++
 4 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index a9bf4f2..be0f49e 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -10,6 +10,7 @@ enum rtl8365mb_family {
 };
 
 struct rtl8365mb_jam_tbl_entry;
+struct rtl8365mb_vlan4k;
 
 struct rtl8365mb_family_info {
 	enum rtl8365mb_family family;
@@ -18,6 +19,10 @@ struct rtl8365mb_family_info {
 	int (*ext_config_forcemode)(struct realtek_priv *priv, int port,
 				    bool link, int speed, int duplex,
 				    bool tx_pause, bool rx_pause);
+	int (*vlan_4k_read)(struct realtek_priv *priv, u16 vid,
+			    struct rtl8365mb_vlan4k *vlan4k);
+	int (*vlan_4k_write)(struct realtek_priv *priv,
+			     const struct rtl8365mb_vlan4k *vlan4k);
 };
 
 const struct rtl8365mb_family_info *
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index e239894..c41b2d4 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -763,6 +763,8 @@ static const struct rtl8365mb_family_info rtl8365mb_family_c = {
 	.jam_table = rtl8365mb_c_init_jam,
 	.jam_size = ARRAY_SIZE(rtl8365mb_c_init_jam),
 	.ext_config_forcemode = rtl8365mb_c_ext_config_forcemode,
+	.vlan_4k_read = rtl8365mb_c_vlan_4k_read,
+	.vlan_4k_write = rtl8365mb_c_vlan_4k_write,
 };
 
 /**
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.c b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
index 8d49ffa..566c6bc 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
@@ -48,12 +48,13 @@
 
 #include "rtl8365mb_vlan.h"
 #include "rtl8365mb_table.h"
+#include "rtl8365mb.h"
 #include <linux/if_bridge.h>
 #include <linux/lockdep.h>
 #include <linux/regmap.h>
 
 /* CVLAN (i.e. VLAN4k) table entry layout, u16[3] */
-#define RTL8365MB_CVLAN_ENTRY_SIZE			3 /* 48-bits */
+#define RTL8365MB_C_CVLAN_ENTRY_SIZE			3 /* 48-bits */
 #define RTL8365MB_CVLAN_ENTRY_D0_MBR_MASK		GENMASK(7, 0)
 #define   RTL8365MB_CVLAN_MBR_LO_MASK			GENMASK(7, 0)
 #define RTL8365MB_CVLAN_ENTRY_D0_UNTAG_MASK		GENMASK(15, 8)
@@ -182,10 +183,10 @@ struct rtl8365mb_vlanmc {
 	u8 meteridx : 6;
 };
 
-static int rtl8365mb_vlan_4k_read(struct realtek_priv *priv, u16 vid,
-				  struct rtl8365mb_vlan4k *vlan4k)
+int rtl8365mb_c_vlan_4k_read(struct realtek_priv *priv, u16 vid,
+			     struct rtl8365mb_vlan4k *vlan4k)
 {
-	u16 data[RTL8365MB_CVLAN_ENTRY_SIZE];
+	u16 data[RTL8365MB_C_CVLAN_ENTRY_SIZE];
 	int val;
 	int ret;
 
@@ -230,10 +231,10 @@ static int rtl8365mb_vlan_4k_read(struct realtek_priv *priv, u16 vid,
 	return 0;
 }
 
-static int rtl8365mb_vlan_4k_write(struct realtek_priv *priv,
-				   const struct rtl8365mb_vlan4k *vlan4k)
+int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,
+			      const struct rtl8365mb_vlan4k *vlan4k)
 {
-	u16 data[RTL8365MB_CVLAN_ENTRY_SIZE] = { 0 };
+	u16 data[RTL8365MB_C_CVLAN_ENTRY_SIZE] = { 0 };
 	u16 vid;
 	int val;
 
@@ -282,6 +283,7 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 			   struct netlink_ext_ack *extack,
 			   bool include)
 {
+	const struct rtl8365mb_family_info *fi;
 	struct realtek_priv *priv = ds->priv;
 	struct rtl8365mb_vlan4k vlan4k = {0};
 	int ret;
@@ -296,7 +298,8 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 		return -EINVAL;
 	}
 
-	ret = rtl8365mb_vlan_4k_read(priv, vlan->vid, &vlan4k);
+	fi = rtl8365mb_get_family_info(priv);
+	ret = fi->vlan_4k_read(priv, vlan->vid, &vlan4k);
 	if (ret) {
 		dev_err(priv->dev, "Failed to read VLAN 4k table\n");
 		return ret;
@@ -313,7 +316,7 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 		vlan4k.untag &= ~BIT(port);
 	vlan4k.ivl_en = true; /* always use Independent VLAN Learning */
 
-	ret = rtl8365mb_vlan_4k_write(priv, &vlan4k);
+	ret = fi->vlan_4k_write(priv, &vlan4k);
 	if (ret) {
 		dev_err(priv->dev, "Failed to write VLAN 4k table\n");
 		return ret;
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.h b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
index 27a526b..009b127 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.h
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
@@ -18,6 +18,13 @@ enum rtl8365mb_frame_ingress {
 	RTL8365MB_FRAME_TYPE_UNTAGGED_ONLY,
 };
 
+struct rtl8365mb_vlan4k;
+
+int rtl8365mb_c_vlan_4k_read(struct realtek_priv *priv, u16 vid,
+			     struct rtl8365mb_vlan4k *vlan4k);
+int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,
+			      const struct rtl8365mb_vlan4k *vlan4k);
+
 int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port,
 				 u16 *pvid);
 int
--
2.53.0

