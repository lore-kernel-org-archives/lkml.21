Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950474;
	b=uTkDKt0zcHG+SPeM7db2Cd0XJFT4j1IHt28Ji9kLlICxHidP6/W7EheX+HuFlK85SJTo
	 6YbPhKI6NDbVLcIWZwchCDPfCCV0XtX1xaPfcClRx6I1XusUnqVjdxl9jtHte426PqT+h
	 hv5zv+fnhKORCeL9ub3i1nTq+nN3aaHyROG6LdiCPKSghkr9yyjRNm7AYPA84XsfAxTtV
	 EKjTSX/LU3fWH6jip3luYNDJ2IKlNI90oqB2gIS6Nwmm1vsc5iFhXlTfZB+YhOKgfmqvt
	 DJqKsyvFEBFkwvcwK5ZHIX4AiJ03iizKdZm2qC0V1Gt2GygJjQ7q1o2DtnWCX/pyCQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950474;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=L/aut/b8A4dR3qN3QPguA8eXivz1JT/LQiUHkjiZqX8=;
	b=temuYhw4wzJG8fOWXrcHusMSNc+p1cB7wm1aIEOTIAX6OuA1iHOUZ9Kjs0XoY+awpGxt
	 OUKdHFlSlykW/8TH4TBwP63mDTYiSsW5dcN7aeZMGniIHHm/ybQ99dI6E4jkrlcMGjxUF
	 HbybrJ2POu4bJoiKnlaG5NAuSfGUm6eFZxK0aA/UZp5x6MgZnzAgDavC5mEpVCw8d2Iea
	 bxBYA1WLy5Lgv6t1hkGnDKMEEw1i5HvOOfrNCCe8YH8ZC6tkFV3XCDK62Y3MAIu1+BSpU
	 PcJbgfWT6ECa4pvNgpSmL6L60jCmMMOmIoQpvs/aqKGSwOyTxIR5oBWe48BVG86W5sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=ltdV9wCb;
	arc=none smtp.remote-ip=66.163.187.33
Received: from sonic308-10.consmr.mail.ne1.yahoo.com (sonic308-10.consmr.mail.ne1.yahoo.com [66.163.187.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B5B606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B5B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=ltdV9wCb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950473; bh=L/aut/b8A4dR3qN3QPguA8eXivz1JT/LQiUHkjiZqX8=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=ltdV9wCbe2EI6moaPAAMvm3ghsGXACX/5Gg3dWzcnurjaFlUzSReGj5H8yYuq4gtxq7YjDTnrL8
 yonwl+HsEM76AIkTlMvl+iHS51QzrIwNa0aGdVMvOgIPJibKI+3KskBn5Qkv1Z5fIAhj30plnWo6K
 NOTi0AIu9U2K16KWKISo2L30V0EaXowT9AFrO+DFkCs5NkyKrYXYYl4uiEMTi5W9uViBufOD2fzA6
 pM3dL6hBMLzlDSVtkLkQT8c5U2rBS5OaFYoMwgKj7XaqnMM2U2DifxY4NURzbWeJ+yXs9WG6YMAqE
 v8jvooR6y75QyumurjwHpnr+mDydsKMwiiEA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950473; bh=mxIDXLyuInKdmDc1TPEaZSGqpe9ZNO0j0Bt/SAEnL0B=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=c53GJDqwlkURh+Tbgm7EYbjgfYo
 SLOzUhe9rVnlwx4vIuin0HOUb8SGpJy/3DNh6k4ez3vo9YChYzJAWGXy4fiJsSU2qyLYPh0iOr+3f
 roiuipDpGgciPqQtcAkxSMwaKVG+hkoaYqT7485LNk6WlpAcvHPoY9of4amADQxcyj9TRhMf3LD87
 msGBrqGN/MPaCvoGKloMvCczlG6ohZ2P573rf8MwJfhfk9WcffJan4wYv4Kxpjuxukm5qdwEqdzp6
 HuxAlgttS5rSm9qaIhK1ANiLBlboGJtGmHBbHPtT9Df+3O6zttFNiP8S+SvgPENwTLBJOhtZb1lKx
 x44QWVA==
X-YMail-OSG: YTGoWdAVM1nYB6wBRISz_rwykjcwrwMgvE_hfD6sLrglORkgdaZfMy3l6scgrMi
 MtUfkLErl0XBcXc6hd8pnqstRCLjfYZxWl.RN9mB3KSRicGXD0oC8zKCLP7fv7mWBElUPUhgS3iO
 eAz3z8uMrLxI_u1MSkc7meDymYkT3of4dZU.A9QknpnzisR14wDz3FUVOE4oEF5y8ESW8nd3BvYX
 ZxorOlZljZ_XGsbTYtNeB5D0iNgra3NswA_XipadlDmGIcw30XVUKnyz1lW794AXIC8R0RZcZrlR
 tzOvVIff98xkGKE1V0UlAcD7E8UbbmkLTbpkqivnjc9LqWaxhOHT0cFgTnGaYUqzZm7qnOv6zzhz
 GKJgG3k6ZE3bW7y2cLqrFfZuT6kV8jgskQHzVBrEQN5yKcZzBLeg8bKhu_KKmA3RzRZEwGrMU.U6
 fz3rFP7jgdfwZgRBiLk1uPDegYjDCN4_pLEjyu3g7GAUJ2sobzmjLzUqVnrDZZv66QMrqOyNKR80
 jjeZ1LLxTqUcjRn1.y3YiionsbHeGd2fjEu_89IBpvWss745kbJV0LfVkR9_7N4laXfrRWxCLaiS
 4u6EAHrh5SHexIGu6PESn19jGTzp8frfMwoRZhSB7jlvPv82VAd5TXWHtNIvckQ17TCtVrJBhl5V
 KZ6yGJ7yuvumY5BuGsFruL5ACGyACqE6zkTGgh_I0GeS5nlm1cjNNvBeULpPCTNpeUcPD._y9b0Z
 iX.ylwoVfhWZdsX.bc7uAEuA9TLvJqrzj7KpxV8oHqwFyVl9D9DMBxHCCzBd6VRYAbqjt31lpCBr
 FeO7wpRbKnLyLzjP_NO0B7r63QQhBiURlFoX3PYWQrADvvFnpNNfZLb9ZdnfufqKeHIARRWSmYar
 BN26sOqr1aNyMalL6dulN6EagR1Ixh7ij8u2J0k7ABaCfegCQU0UByOOYMgduq1hmmZdHdJZp0E8
 Sn4Ma0v17KWNj2wmQqsXVlw1BX5e4a.Ctl6I8tnyam1WJY78g2zF6cwCsS5U9uvZtbOqVjyCjmp3
 HLTueBOP9aD2.e.whtx7AuuMMlsOjf.AECsWpEyaKaHGWobQkUMCYDAXu8TIs40R7EKNDhUDdvs3
 ubXvVYPs48BkHxUmSH04qLhXZ1SGVhadcifGrJ.NHoZqWItIC3swCY3zbMgT_iwKGsE4G8LyUrXD
 MjZ4e.qZ4KcuY2ybs5TrVM_UL8DOQi6yUrpAldOhNKa1sAmZpkrSTZ02R4DGV8.phdZwqs5Ci6dg
 R1DTPZdzBRyxBm0XDUvfsxh9wUA6ts2dWbTsbQGYv7S9MacRefrBkUnJPX3PD0.anw538xcaDPxP
 Y8m8Bwdm0D0EIT75qzfltSTg2G43o9qJwFpdDTBspqsYB5nUuzBhNkUt1K2PZCUGq3h9Z5esw6k3
 7h_tb8pVs2ruZTlL9CGps_CgbnFe_YEgGftWaGhg_uupotu9Vdw2zbmeFE30GBLR5_3Fk0D63wK_
 dXRi5ymVyzHg_6jwC1rNoHmNHKvs95yrEI2Lsy0VUukhytcjOzVvi6MW2oqYh7e6fF9vxQQD44Nu
 ZE6_GGNEEqwsZyNbzu9U4PEggQD3Hzphlw9u89zLTAJ7phhnT5IJxZG3OnBgoWKyKg_oPMEZdFxP
 ohBdBc7vkXXrR3d4i.e3I8iY6sFbWPkKbOGP8u724AHr3_0FltC_7haJoDhV_rKX8JRsi73qqgP2
 8e4F6Zd6E2cnm_AZL0JWiFCSQL3sUGLXnge7Y8hsnSTpibahi289l0qAIIOVskgSDyotZw6g9ey0
 rck_htpFwqeTFYhhqh7s3r1I.GgWMXXTN3TCvq8qqDOLaLPBjXiUAfsU.0d8hNTKLeTfRTOpRySQ
 MWNmEKIiBvSOt4QixcZlgyrYIdsxTuKsRx8XNcXWzO.VHupnuZst2KlJFpe0j_sjS5Mkv3MwyS0V
 gFKd3vBcvoJk_w5Pbf8K556StM7qDvROqA7n90Cm1Zul_EY5e1hx0ighjdrOPLcElMoQyQ1JMi0M
 VS.hZiXCoAilasdWVnJcnBykRAHRujaHyXlKSjMR0oWM8_S3u3caUab1s1TAmz4JJlYTzpBJI7Tt
 La3CWTJKEO_QTZT9Een7Ow.WTgQUWoyGef5WlYQUxQHuM3EKIzJuLiVxYlri.j.IavnqZXzbutDH
 07v.vn8u5.cBdeHEekfjvvDw9ihqWR6gs2Vl8M39LoWn3ERKh_1C4yY1Acd13dup4x4WosXBz6uB
 pU8s3YqZkfTYFCOEVDpPARpJdvy_FLtVKpS.GWu8lAU6Ypta3p09OzyxczcG_weYKP7ZA.gbVgyV
 R62y6v3ENKTlZtnwkGGWSk2IsRYEEoNnVZs0XFavnl3D9
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: b1b2c617-78bc-42a7-97af-4eb4906da8e8
Received: from sonic.gate.mail.ne1.yahoo.com by sonic308.consmr.mail.ne1.yahoo.com with HTTP; Fri, 11 Dec 2026 00:54:33 +0000
Received: by hermes--production-ir2-7c4859dc89-5jcb7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 391c3a7a91f9a24e35ff49a1f6f28fa2;
          Fri, 11 Dec 2026 00:54:29 +0000 (UTC)
Message-ID: <9d485aaa-2176-4812-9ae5-41bac4439b20@yahoo.com>
Date: Fri, 11 Dec 2026 01:54:26 +0100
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
Subject: [PATCH net-next v22 06/15] net: dsa: realtek: rtl8365mb: refactor
 VLAN 4k handling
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

