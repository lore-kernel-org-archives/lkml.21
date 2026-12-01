Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169098;
	b=Ez8OFrG17y3rgQ2LjF475L/qHriYLtcLrKodZac6H0l+mK7SGabFQlHtuiy/vrneoa/P
	 B/Z2a0D4RIn8WpZNae37pTTo/3i2dSfyl4Dkg7s6vG44u4m6xP84SpWhXqjPJXLvttDhR
	 tTVuuyt7q7AdZ0flTASp26zyHSHp2zd0qBvoy31YktMqUxNfq31UUS1vAjAxfIeBVeff/
	 tDy5peOzBiirRs/5biNnDJuhbeZlB2XRp/h9V9jBrIzDWy3TpdOD08XTs8S0lm1BhsfOS
	 gW8+Iingo9339pcT12tVU52S+W6c4MT/iUl38bWkoM4adiYbTqn6dwwkq/DQJB2nykQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169098;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=H3vPWCdmzXLao8mp2yXLoc6i4oAJCfIzVo83Lxj1uL4=;
	b=nD6inz34RcB5cdItkY3+EIW5EQ27KTuTD6awvpgcQDoQ6685RN/dKha2ojndmzk6wT96
	 jD5PZQIxYZFefusgiOkAQMJXaj0mjtV2fp1NYqbmxyrCAFXR6xoPrI5UFXxyxVqsuiL3z
	 CryI9Bd86t5RjPlLd2UZqFHzdDiWBgL0IFxnjqAtGyHkvfPitOMHH467pAo3NptSVP04j
	 7fjMDebl3zlXqQpeBS/VUGenfZHuFTRODnjn5r+18j/+dPyOVArG15r/4CSqjGXqYqpfz
	 Ei8ekqhrElLv23aCthMosz9WnOX7mV3kdTZiOM9b86oWs9xTJHar1xCYireszAz7yfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=EXRKnTLK;
	arc=none smtp.remote-ip=66.163.191.148
Received: from sonic304-22.consmr.mail.ne1.yahoo.com (sonic304-22.consmr.mail.ne1.yahoo.com [66.163.191.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DA3606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21DA3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=EXRKnTLK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796169097; bh=H3vPWCdmzXLao8mp2yXLoc6i4oAJCfIzVo83Lxj1uL4=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=EXRKnTLKxZCcnYgXDJyvhPGROQhiNWUtHy88c0D7Wpt/Kovmz6AyZmchaYFGgPQYJDwfE3gS+sri+zMTb/PdflXYtPIOB0nSnZLir/Q2Zny+zT/CJ5Gaylkq5IRD4UgXHrkXq/lxQyoi4qpnNXiyKYnGl1NWrpzcBL3DtkRFEEDMIQPE9L/xPQOwj61e4Bsrqvh5v8nLpZm+qi4bzIkiie1LVXdJ6+dNzjkkkDYx9e7jF7aJWCEIs2ZDdALKiqQpc+eUqrvgeNJ2jo6N0bn9wIrOvH5EAl1OIM5qvj2YyHqIBHpk+1m5pW1qA+WGxpupWH2dQk/a+KyKC/KoE1mxiA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796169097; bh=kj0XsySnw8r/R1EBWgiDgct76JlLoXdycqTxHIUO67/=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Gk3fzvV6jytdef9j2+89FP9Iuzmhoi2zawhgLh6AVKi3v3kVUN7m735Z5L0pytUYgkiFjLguWSNSVaML952IUdX4Bz40WerFVYCEDV9zWTv8IXCM5OvZUzYYIl49GTmXYSCf9KiwY6Ri/nWgs5Urk19da3Y1bIMZukIgiWZF/t3T9P4hCzgYmiiKuJyWc9bmnad86rOHHR0pDlpZIFqy4TJRdefWJMm9aFlDzt4z7mfp2g1N9d84wYPf1vk6J+MK7PrNqdZQkKDPwsGjPvPRqcHNCwmLQ52B1fCwj+npFJNYDvH4IRxy3GGN+kDCXAvq39mLLL9nbv0XSJfXvUPGbw==
X-YMail-OSG: Nm156PoVM1nFmDxT9ScVOV6gcUB45PaGmqWfygUfGIgLTG4n2cQhE8ozHFDht7r
 WVBRlv95KZtMMC2MvwicLFp4vr0UkJ4c1GKfrf5TvKa0H9lTRn82SVUQddQzhghXXQYjf5jZ80Eh
 _5TKVnh3uKIbQiKdFgckxhlxWIYCNJLraVBI2CNoqVR.S4sAPykLNASM.fKnVM7xvrpja66zVpz5
 yUms9.NOXZMHYkI8aOoy5C0kR81o8nDbkszm_gVYNVXnmZ3yw_cDT0WJcIFPANy9BHqqb9rsWzoJ
 BmJnQy4tUJhNGjyz69c8Edyt7RlLpr4RRxKKb5tzt.iOKbcMTMVDmQjc04l60c2jZpJCTTsiJvet
 ztQMiGh4.u1Yqn1ALBBhLbOc1jZiI5jEcfMDPLUAiqh_v3ErvW8Ku.XI6uAqLMy6g6w24OvW8Djr
 bU9KtWZEVu26xrabvpoUFRViaOf9UtCES8lkusmlKPFlPG56zFYPZ7a_2fxfgxGCc1iclj59QZEP
 tQqD4HwcCBZaVHYgCgpKgbhNBigdsTL8K2s5Bqz8_G1raGGmd56iMl09NOz37owmExx.MTUhFDsH
 uxlawEAPP2djIcpW9TuoJCNTd2b6Yme6NiIPeC0INCyEeP_YNlgdrfXi8t5kqaR7YF6egP_Jw_JG
 ja9SRjxp7Sw_cG0WTcxtdR8soVrUj_9ROGJiNL3p6BO1K1pw5.qUZm_RaCTvesQZkorYX2KXxvzq
 gHCSZlr7H4SecDRgA1ABCbEr7t3tPBXWlzFbQeU1N_3BMXBNNhX2n2RpeuiqsAa1.AMSorg7Pml6
 vlNFEymXlOcqWmmA8y7jwPJvKDYPNv_5.7L9SseIY_50EkEmghsujMeLcB96FhemgUcWB9agcH2C
 sbc1D7bpgMHPelWQMrdrt06Mi_S_lekswOADvPEEPZKQB9xFH5D4T3zgVwzQQ82UV6U2DYf6jF7S
 ZVPkWw2TjuUMttYiAEsWQOSF7sr39OFL8Aoaq7teyVcIWdpiIDihCft5unhkZHet9W6x0FLI4AsY
 MXFcjhJkfFyUQPz9FKpOLBuAHMhGWDzcnm6gzqpB6H_u.1Ubk2pbxbYgFn2nMbsC2JKoKwIsWjCP
 TeFGoYf8zLaQhakrpUWrfP2CXRCV8xyNDd3QlQLs9GqRopF0cgCHD9Xn__QRt5MBca1Fz_61GVSD
 pwsHENrCRrdml54x1ikg87i3eTgmfUxczXLsQJ3f00qw1IXbyNLWtgpoYacyKf8dJKM6FM9601SH
 Kr.2f3yMLKLuX0kOrfW0rWKwfC7qRolFCnCOQNd4kWgVCcxwf0e_BIKUUK1sqRPyYZ03cff2YwjE
 8n0gtWhu7_Y.4EHaKwQKYn1bBH67MT4P9V0RttaZWUMIcaMIh0yiJlVz0Q9NawamtjtzaU0Enyxd
 1eb3LSe3TfoAqoI2L.KUCYm1GmNqkTtFqiE6OypC6hfdpoAZxnjm.m3j88fEZbvuqTF6DtHIKvXJ
 KkkE0ZN35ZaZf52DIcHAo7XH15HMj5Btz5xpe4QjzZx2RuFQRRk_dvP6lOM.oPyQRmXsT.N3zIDy
 z1rPtZ1Wgg9kN6adZ33gDXSmQHZk7y5vUZkFIrnT6vaV1NoSW7kn4Hpz36KQvY5pzO0zZgh7qj7F
 Yrywh0EQHPnqqx4KPvzol1F0MiKsJkdXH.T7w_GCGVBiSV51EgNrx0oUTI5Du24XVkoUjqJpR5QD
 E2um7gaxkA7E7WHC_pI9HkWxC9zjYnPJw07HlHFEGLTNT2RjYUhEtULS6ZVRqd82INY60cde8SkE
 2HwSJ.9MhkVAljegmDh0HvBFMSAqxzjZAS7q9hWOw5J2VkokrzGLSxpNGml1Brwegq5Ix3QG9vdq
 mIp85vtY.2Aclz52GwIPGJgjxP_aKb_v1OiwxqgK1HnWe6RnF1JEQePIDoKgcxzO16A7R0YhDSfQ
 0f1EASMM5J4I5Mk7KTmtQN6MXMIFk7ScyfvfPlzsF4dpLqStkwGJpziGsGoeKEtU5Wbe85VM6xph
 08MEskGwffuoL_e9OItxZ6hUmbLGpKw1mG420cSeBSL6tskoj6D8cutK7Ts4zO0aiUqeJGQpeC_8
 Ekxa9LID9BtcQ8gqqtSDpyHxpVLytShoKImOQH4oFRtMj_UJ4v_32fsaBYXCCJz0JCt4r0LuZ8Rc
 FWyioIFnKlI5ZwuzeCaKrD2eBR2SqCGrJvirvg.6zwdEvFOvY.yRJ_.JfxnolkRYZ3dhZhZfWtLc
 pZZ7P69P_FaHFz8LkwN_luSA1_.Q982g0rSnfVT7sj1DOJZaloduDN8AeJmlpCpOwfzSZU_HHX5Q
 qceQdqMeSQaQhi81ly_vFVWYY8EdEoomwf6Ik_B0sRO3ihMM-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: afa0e1ce-1277-49d2-b6ed-d8f081abf4b5
Received: from sonic.gate.mail.ne1.yahoo.com by sonic304.consmr.mail.ne1.yahoo.com with HTTP; Tue, 1 Dec 2026 23:51:37 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID ba7191a6b730f2b38f5e0f0cf5c10cc6;
          Tue, 01 Dec 2026 23:51:32 +0000 (UTC)
Message-ID: <c4009b2e-1a1c-404a-942a-50d548e1a1cc@yahoo.com>
Date: Wed, 2 Dec 2026 00:51:29 +0100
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
Subject: [PATCH net-next v18 06/15] net: dsa: realtek: rtl8365mb: refactor
 VLAN 4k handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <1383a67b-15e4-4c76-8bbf-65d3cbfa1fc1@yahoo.com>
Content-Language: pl
In-Reply-To: <1383a67b-15e4-4c76-8bbf-65d3cbfa1fc1@yahoo.com>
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

