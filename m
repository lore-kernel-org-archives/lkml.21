Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177557;
	b=UVMwbkT9H8CGnGq4ojJXQihCsSC8lwe1C0QfH1nL9CZ+CGBat8dR68O6srV9eai6vRRX
	 fEKIWw0t5gcxJwqyWt7eZlLqP2zjlDW927QbGDIb0FC5uQcqDi+Ui2rpbvcbzKNuYlGmg
	 oSkG0s2vNiIUVpPOo779PnG/exr6r6z8aDCG/Ath71ENG35HgUj1I5F2q9P8IYGd2PY4F
	 HF63eV9woVYDYq2xs0t/rldX/q6Fa8gtYa2AT7loLrvoR9Ip7oe6az2XAv2T8sAZbtIZW
	 hs2rpPyUO6DtjK4EEk//sNj0ps4BMg7Rcx86uwJTOKW7LsBmCQjXLm9fh6ZE4y29vsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177557;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=PvWdZ0bWzYhrOnfKkzAi0PFwIgpwV3Bi24wN80yK7eY=;
	b=s8DrSrv3szdI/lHKTl41rfr5SQ3nccjt/BBhpH6MS/pIMRhxrdjZcwZwGMiM64QSMaNU
	 Edg56OMgeY0BzjwUE54weFZeS3sqmjcf/H0hDtjhdKPrcEgE35sKrOFAE0IMUWSDElNpO
	 tY0H5mejFu+JOw101hxPjF2MoW+qqxe7R8XQTzUBwDOWSYH1zaT26ymXMaIFMKMizF2i8
	 jFhRsTDC5xdYL5gmejm45KNnq1maiNd7Abu15hGNUrnltdxyvjrfNC8w7SxmutpOWEP7I
	 F7M2Jccux9o2GXiR4bBaUK7gP9cYQ6mBCtWSx2z58+5m7IfrqN+girvU6g5YoUTq7Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=XWvTbEkH;
	arc=none smtp.remote-ip=66.163.189.83
Received: from sonic306-21.consmr.mail.ne1.yahoo.com (sonic306-21.consmr.mail.ne1.yahoo.com [66.163.189.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839DB606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839DB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=XWvTbEkH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177555; bh=PvWdZ0bWzYhrOnfKkzAi0PFwIgpwV3Bi24wN80yK7eY=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=XWvTbEkHGhNClD0XTllQBDHGU7upGONNmlBrFChqXUkwDHylaoe4BY8k/7Me6ig5dMpCt+PRrL5
 fxBoNUX5nZC/GbHSrT07zN2y8ERkjuQelrNWdNq4eVI9eP/aw6CCcHS0nKlUF9V+e2uBeqVGbzs2H
 z1RsD74al8t2FATlxO5nw5skJ28AIp+zGq3WAL8hUNFr8eusb5OxrKLbd0tu0rxZuFiWIHppyj1td
 /UGV8XUV84cCqpr6+27oPbX5YLifC596oDH14uCyT9jpc7a1b9Fv6t6VLCwqMHTqhKhWltWJk/gJj
 mw3fHpcZhn2/mMiquL31cqiRArL/l0tLonlQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177555; bh=jcd97KRV/besMlNCZgKdCiujB6dDqfG/HLj2xYArlUT=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=migOiT1ZS6sJcuDa5BlQZHz0yo+
 oE+E39Um4vmy4oX+f7fPvAB4bJ3L4zpg22ubtd9HLbE8FjR79CnUwzjMB8lmAabiOk7LYArNWSdCe
 lduJnbQ8Fzi9aAwa7Zv8CWub7YSO3dZOdUUggCwHHmaMXhrBb/LYMiaupdnePRtn9EDqCV5TOLWMN
 90EAaiTDGrUzf+vfHG9HJpIBTBhKg3cEcOkIgmNkpG8qPRjN9SQzel/dWPBC/h5S8FK24/x0nE7dq
 XrYCVl6HOJy4FYTyKrTyFaRPoZ4zxZ+LtrXUvtPWG3ownCMwJNNthu5gtWi0Xhm7zuVHGSiiSYT+W
 7iMLd8w==
X-YMail-OSG: SdQpr88VM1keWniWgq4qIh33.p0foMrevUfnBo1IYM2TrAb_bPb21GYnKgHIzbL
 8TdB2a4qxVPG_klyQaNb1GRntc2sYZc2XV1q.2nePqC5EpvmyQ4kP.P2ZCdUuh3pM_bXqXGCfTlh
 FtFKeo8RvDV9rl.f33vC1pnAV62jhys9GpfAAlueCQiDFdexjO.kei5Dm_mQY8SpCM23nAVNXBz3
 WK2aW7twOVnW7XJYEbzOjyhuyw9TPSMaoWUDcwID_W3FOUJe0RJBRw2iuBJBKlFkwYSgWAAOgvtZ
 dXsw7Q42abLHxyUDU36f4i8.Fhf.0C2xNdCswDTQHvAijpMPOPEetEUkX480k6Abox7AGsF4EYSp
 Q1X7OTjecdGYMir8VabHxZp0THyZ93ZqkMQVKVYe.16eixvgN2PpDmAGi6pKT.ea4OJj.0zMtfdW
 mfa7_iAT52g2tc21MwE2c3HWwok7lpVcCPjX8F__rlCGNevPPW.m8icSZxhzAIuulIXrwPjh.SOU
 Y9bhkKGdb6_yxq48TELaviqPDt8NF09.gi_kljw_mC6umYZ_I9vdCEjfBAkaoZgMvKldHyO_Uqho
 JkI1tRXH.rUSvJ_8t0NXFExMyUopsWDNqUhZTHLe5QituQIUUpUEjdEbbenuiedgiD8A7JQBfwuC
 3NHVarh5H6pGAFOtiAKEkFP5.e97LwP7S6LlPmd7ZxPpt3j2M_bIBM4wYbWzygi153q0SkQzFXYG
 gqVepSRRfMgcDuKts.A5E7Aw3bUWQU0m2wgYt.KoosvjdN2UXkBwtLGP2b67LPfC9cNHQoYOYKAb
 b9P8CHybryTSFkXrwRAW96jazOXcLwNWoVAM4dwu7.r8OVOqUDi2CprvlRimAo5qj5t55E9J6sdK
 HD16OUY4JIfpO8y2_NST6fhkj8QYy2hqV_BtM9NACS_bfHkMREwkMzeINNR1Ki2ZjVV.cTN9OCgm
 1t_N_DPbxaziMXn0yev9LO01JQ_d2xZPzP0gyiyMhE05snoEmmEO88A1XkVPgwkcCjkdozhLfZs3
 BIgJgJ3wAOexSy3foixV1sMMOsR3jkF4ujAiIxVVveNUjPyosPNI5v91Rted2i9Sib43bYLzeyQq
 P2HgSLLBQZS2dJnu_r99T8O2kvoNkvL0lVMVsMzD8I3i8h.IvjmhwzqnoSGtIP42c33HjqarVoiQ
 tOIWvlsubhbIFOPJWi.P.1D9KoIoP4ZG7._Pfx7Jswv6RZbCSPFzOz6xtZyfYm3NJs5QE7ZvWZt4
 8EG6XReLSF2Ew9ZTAErkYd7GCx6SgNMN52BKrXcF8c3vEYYUul38FLkRoebsJEA96_eAzpZLHvyr
 GN_ST5hwsVl.K7MC.k6VVBCJYFZ.6Rdy5sOQVQHvu2NP8z_hIUm7kqyAagmL.DJw29aU5lE6ySiP
 H5j_VyDxlgztpi.POOZZespS7AmnS5YoMVjLp7D.6Yn0bFp7qFQTJA7yMppXKcclC_bOtihOHGym
 XZS6r4Ln3_y87C6DxGhxgFszJ.aIWUbN.fvLgXAfuidpAxnMFegciW9CLxwT0TRM7IojqM3DFiIv
 oUusBSKQa4JcZoT_6Rpd7wkJn4Fgky08aCK3zrsIJOVbpz106yo4xcYzZCvfwB74o7eK8e_aTl.R
 BXME8F5jBBRy5dWalRGEdTkEcp5IA.Rv5uCR0rZs8_sdCpTsfvhDXusS7eo_GwwuY76AF9oT.NC8
 khM98BkOD7tr19ycC27YUvt3R5gbG9d_gBCeKjUc2JHjH4o_ZP92w90lm6C3UtSaBWM1h77eFjuO
 d4__ySNCTlkc1TyWMBVBO3IjaJxnWi.6qjbaGVsoypUCrz2qsz1gADvmEC4l5PfjJJxswr3SIdiQ
 D30a7iSe3GuzREDSqyOkHBnk.rr6ksx5mfRKk5_P2zL_AFkItI80JUiWGY6jdJc5eR3I8aHk88Dh
 7lRoezyms76fLBZU7dUWKvMP.Fv0lq67WYXE03mBRavIczyJ8aFHdtCZRLivUXAEkMirAovIrMt_
 E.SiadkyrkrQ1XTM41r2ioR3KBCYEX0Z6vWf7y4HEAkM__nwis9DKQKcNf0roypqIHV3sLGjAY73
 S6IvGSzDr4NCN6FG3jdBEQ47xC0_GIDjHsVpVvuIjJWnM5YlpOX2MiuLVMpLXP701fImXjEeS037
 lJEy1JAWSP84WPWw_iJa0Hdi_TuBvjSMhjK0F6ZCHMCbZbqj1KDX6yJ0HUiGJ8O_F4StZ8qXL7F8
 av7yOr8N9iwGyFBHba8wNzRN5m3qmag_SpP7TzJEx62I34MTguqVIxPluZWlFOng9RX1XvK03lzU
 gLUCaEg3rxdx9O95fJSKPmxVI3C05qE2NGKMFTmPUZ1vjVA--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 9911aa65-b1b3-4abc-8035-9924467cd90e
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 15:59:15 +0000
Received: by hermes--production-ir2-7c4859dc89-zw6f7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0e81fbf3fbce7cd2834250d9f6059893;
          Sun, 13 Dec 2026 15:59:09 +0000 (UTC)
Message-ID: <f94adfe2-d6fa-4f13-8758-45e670638657@yahoo.com>
Date: Sun, 13 Dec 2026 16:59:06 +0100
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
Subject: [PATCH net-next v24 06/15] net: dsa: realtek: rtl8365mb: refactor
 VLAN 4k handling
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

Move the family-specific VLAN 4k table accessors behind struct
rtl8365mb_family_info, so that family D can provide its own versions
without is_d() checks in the shared code. The existing code becomes the
family C implementation and is otherwise unchanged: rename the
functions to rtl8365mb_c_vlan_4k_read() and rtl8365mb_c_vlan_4k_write(),
export them and call them through the family info.

No functional change.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Tested-by: Oleg Gavrilov <gabonpivovich@gmail.com>
Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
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
index f3f3af8..1a164d4 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -766,6 +766,8 @@ static const struct rtl8365mb_family_info rtl8365mb_family_c = {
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

