Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.185.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950458;
	b=qsHs22lzdAbjnzBdNZZV3xV25L7acX/JJ7GC3+kiax7lB416khpcMD05qCSvRdvrbSYq
	 VCt//Kqu6AZhYVHQDVZohs/tZHu+S+f16A9XKyiD7c1hq/lEkTIib/8AMdkGAcCbPkoL4
	 DxIGNYLiLP0J9dd32P2kSQGrkHAA6IZXbdNlMNJzHsUJXr7k3Hb+IuUPsmuDIaWNOBfda
	 HOCddP4I+AO7itBjpxZ4OFvlAbaf3K9zyG4j7bjgND+ZoKGhk/HfxJfI3j/UTDLn7d8oz
	 FmrGVLgMlqr3RK+UlsyI0TpmDW6xqwNMOwMveHf0lWhyz25cFwA7pFFFYJAIRRwLqNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950458;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=;
	b=G8r7jYBIS9pGKYDEXbD0rOI3tFhurdTtfwXqxsoao4bwnApc+c8Bj3VHJlTR35b/YWrF
	 WKve6+/LQ4574IlS+Gpxgs2qcalAlPykcv9A6tScjLSuhQTiX35gEKUWAVtQhn4/iaem9
	 3fgyKsXcBhRium+hi1EWPDZlq8RleHtIV27yL5iil0Nh8jB1m0kdQ2MrDsaS2UxeW1S7M
	 fxYLRcThT44VgnlBxlFuBmePAYrU3RLyZfSdW0yOnl4mQu6l+BcFc126SMzZ/tMKDv7L7
	 zW5VMA3diY+64u4ACEFE6GcAg7/u1Fx3bmpstEAM2jkp3On4mLbPn7ys4Ipft+DPorQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=BdhD+Un2;
	arc=none smtp.remote-ip=66.163.185.148
Received: from sonic305-22.consmr.mail.ne1.yahoo.com (sonic305-22.consmr.mail.ne1.yahoo.com [66.163.185.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E21606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53E21606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=BdhD+Un2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950457; bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=BdhD+Un2lB+2yVLx2ta71oigpYdfhnf88QZ/C2mQ6UDfYId87t1wRjHFFMU8HyOqkfJHciDsTZ1
 uzWm4vDUm3rYsX1EjTYhk0JnnoW7a+56dGzO1aJHl7weNQsCQRlieNCpBNGJq49kbcb9Ksa6Ql+oN
 kyE/aazmB7pL6Ff1byGVb4YDEkcaIvrfX3zGNsOywtvuFxaK1/CdnJqSGaYxrih0l6YTCKvDVs6Ru
 fNmpbDWztBiCLrXxj9moOMu0rMp8USQp2RMtHjYROEGLDGvdILI5HdJwbwTIx+nVFXdyz8QOk/qwv
 Cw+lm0wz7naGnakW1Kb9foIelhTygo6c4YUg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950457; bh=T9NkaQHGzLZVE8KVxiK4WnbmAeaieKtAV8TOJth8k85=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Nk09g3khc/z1xJV7nu8CZuripi9
 /JMjOLcrg+ubsESozgATzhbAbEvAAp/ywZerJIC7s/tr/i95ST1kRrNN/s7sv0NEBIkVYqpX7Qs/9
 zkHmvQE+lMAgDH6eZTP/mhqe+25hCHqIIASQzG7k+95EnlPyiSTO94Yu9tC2EcQqxhKqyNgNtmFW6
 N+2770ihfdeidpz5toDA3tab42H5MPUQnO4EWlODSIMMYg9iviafU0k08Cnl7psIA8lDgxhbLvQdZ
 HtOTxtvH2vo7bChgA9a78qRzwoHCZo7rFb7q7cBxtXd/uKxeVAU9Ky474UxaLVQ7mWSy5yS8nUjCL
 hmKHxig==
X-YMail-OSG: e70bluAVM1kAlc4m0Jt_G0MV1ZR9qmEXmaA_yjynd4tgq1DU5se5M5PZLNRr4.L
 BqdofTIRu_Nbi5OK2aXWvnThLVXcuSKt5rg322b2mGy53RD0_lNxU18Y1abzl4ci2.sHabtHGYki
 nsJVptyMipkMhnh7.aRMQBcc69obwHur8ENcY7px2zInv6uAqmj1Vmvj3CbalJ5sp9LUpVe61ZLH
 EiUNl8L20NSGdatS5Ff3dr6VyAFIbUBuae_vTeaDtrodHjPQmXiBT1oWEnlW8L69_F0DJTRzQ3W9
 _u_Tx8yhHrBXWx7Ao_08Pn0Pg392e8Mhhmk.y3LlTyUe9i6lQZdOV9JnvTL86SGCeVpcL8V_KPWc
 B_TruK4nyBoEKvN.my1uHGwehhDo_OzCEIM5JkI6KqJTNVvln90tUMKTd3VQh_cQACcbIrWDVSc0
 pEevXLikWAvcbo9X9fxvIHDPiqURUp6hPkJ_Y6htU9QnIyePoITZQpVV01mnTucLfGOoaqutR..N
 UjLSlXf1WBP18RpA8yWN6UdQUt3OdLuRVT0Y5VLsBx4eTRK4573FmRV5KuQdFMNxthTHUc7FY1Ym
 mc54ZAV1jtfkWkDdfqJ2TA0Ka__u4Sf3ma_z55KC.sd1i00lD10fYZYpXydTuagsUIhOfdSR_dUk
 BGhOB811bl1jqvtnHkhCMZ53L5C9C_0PbpPUnLGBT50YXQsihdHiPSadL9yO9EJ9G68AH901P16j
 JAO9zwL89eeVy4pflAwmjq7d03wls0dH_LicFokY.nFIfBhmXOlL64K8JOqMIZ.BoV3k1wE1X8GK
 LrtLcxvu5V8qAQaBwQwvLrMa2CianacvO9wpfaJWc0yiKWA7y0JbnnbiwP2w3CHLGmUoFv6fRkId
 IU5YTauWKQMN7SmTFp5QY6I7eXjjJZ7ca1Etk8EBu9DwQC4Vp8xl9oA6s0CFilu1NkTJD7YyhKNz
 rj6UzedtGc1QVnx1HxQDvlpALIMM82ozP5cLY_C.1OV7LQeojbP6Y191QBC3EZSAb7cjSOxTxv9d
 BVKXKCTUKFoedrapDdNnmKr7K4RRYyTl1JBZTVwTlaZiqzVNuGeyd55xRxFf9FYFW5F9KvpIPwun
 ae1U_Y0jTLhNg_YnEdUjafV_fjTuktseIX.guFfKdzMz1OC87ycjoqGP5lFWm3zhW_GVVHdfZ0vV
 iNuM6peiAfcmwVTniPXrrSBT6BYlQm1TVuhX3US1dG0b2xDu_1GRHNTV49KHUrrvGZKwg27Wgnb7
 zSaw2Teb1a_DtwCx_PRhoeiqXoq5fflPMesDdmVse29sHxxGhEQkIYbtSgB_7GD6g7NTY8O3P.s.
 _jvpqiCqGhPaErC8s5h_lDKQRK5fE7x4oWyOmHUxafVSrPzeyYoRCdsEeHqKPqkWX.sP2SNhybXz
 1Xy1XsDxVlvdERjkNgSNOmFAXEkBxTea3zdLQt.hK2x1sB8m4gnWKLo9QTvpU5cRJflIpY8J5IVZ
 Zqie7L599Z28_aqjQaSFDAF7kd1NevtFKkl.cRAK113gF0C40EVzvb.5VOojV7bGt2UzzAn5Xvqj
 Z0w1TAewISVMWtl1KPdEoM7R0orJQF1HHE8yqFerk6lVx6ZmVppXeermUtpqUEsQXie0WTLmB0iM
 9Irj0ryvlt2DakzUpU8ArTevaYnxFwA3L2v9jqd5sOCfKKD4_NTHIcxEPgkX07mAm9hs44S1uW1C
 qewTTPq66xXm074Sgw5USnTKvHAuGaqAxarwpOSoafNskYtafPWe5wNKKlS7gq_m2lnj_vIyYPou
 1tVO9L5xSjBQsnnaaWxJdKenVER1f2gwhJEY.qBvKcG389x7JxOxcZIp5aSjG_Yts2_etu_zuya5
 qym_iSBeyTwwlA_e02eO5SXjU44ax_fg6NohhNKMzrE7anLrcYrB5JpMJVQwJRbxC57GUn7284PW
 _UMcms5PN2fimKcOzXAWn5zzy7tPQAjAlUt.2V4Bz1_1DDO9kPsTzraMO8heCUCbnVG09B0g1W68
 UOmwmJKjoW8pmdyMqACHUuTFeSiPV9eAGIv6KbOpQaFDEXHUGwjsslTDkkkd7HgxAfqKLjbPhMHo
 gba5VXIegWKs4jhVc6nDZUOF4yWOClnW_N4gKXXqqq9IzIM.FU2bIF3WUtvk3pW9.VL_8g95agrz
 jxUWovbyAP86j6W_MO9kUXJ_CeJICi1Jigl9AvsdaCqzvkQJPJCov4LElBakjHeJp7HfKRT4HJoH
 wGcXa7ha584lnDFvEJyiX8eoQydisuoy2jP3DuJE7X5KsEDR4cAEa8YZkLLszWAzZO1u2nJTdDIJ
 UWFQ2E.RYDOIS6XjdFDX2QpFkbtsA5miarw6BJek-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 84c14b27-5011-4561-977e-61dbd17be8d2
Received: from sonic.gate.mail.ne1.yahoo.com by sonic305.consmr.mail.ne1.yahoo.com with HTTP; Fri, 11 Dec 2026 00:54:17 +0000
Received: by hermes--production-ir2-7c4859dc89-5jcb7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 391c3a7a91f9a24e35ff49a1f6f28fa2;
          Fri, 11 Dec 2026 00:54:15 +0000 (UTC)
Message-ID: <266e610e-42a5-48b4-83cd-f90d5bd49d2e@yahoo.com>
Date: Fri, 11 Dec 2026 01:54:13 +0100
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
Subject: [PATCH net-next v22 04/15] net: dsa: realtek: rtl8365mb: set speed
 for family D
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

On family C hardware, forcing a 2.5 Gbps link speed requires relying
strictly on the HSGMII SerDes configuration block, while forcing a dummy
1 Gbps value inside the standard digital interface register. Family D
introduces a dedicated hardware link speed value (5) for 2500M. The speed
bitfield width has been expanded to 3 bits, splitting the most significant
bit into a new separate register field (FORCE_SPEED2), which maps directly
to a distinct per-port digital interface force layout.

On family D the forced-mode configuration (link, duplex, pause, speed)
is written to a per-port register at 0x12c0 + port instead of the
per-extint register. The bit positions of TXPAUSE, RXPAUSE, LINK, DUPLEX
and the low two speed bits are the same as on family C; the upper speed
bits go to bits 13:12 (FORCE_SPEED2), so FORCE_EN (bit 12 on family C)
is not set. A second per-port register at 0x12c8 + port enables the
forced mode: the vendor RTL8367D API writes 0xFFFF there when the MAC
is forced and 0 otherwise. This driver always forces the MAC, as on
family C, so it writes 0xFFFF on every call, including link down.

Add the family D implementation as rtl8365mb_d_ext_config_forcemode().
The shared code reaches it through the ext_config_forcemode pointer in
struct rtl8365mb_family_info, so it needs no is_d() check.

Nothing points to it until the family D info is added together with the
chip table entry in the last patch. Until then it is not static and is
declared in rtl8365mb.h, so that the build does not warn about an unused
function.

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Tested-by: Oleg Gavrilov <gabonpivovich@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/rtl8365mb.h      |   4 +
 drivers/net/dsa/realtek/rtl8365mb_main.c | 108 +++++++++++++++++++++++
 2 files changed, 112 insertions(+)

diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index 390ff0a..a9bf4f2 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -23,6 +23,10 @@ struct rtl8365mb_family_info {
 const struct rtl8365mb_family_info *
 rtl8365mb_get_family_info(struct realtek_priv *priv);
 
+int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
+				     bool link, int speed, int duplex,
+				     bool tx_pause, bool rx_pause);
+
 static inline bool rtl8365mb_is_d(struct realtek_priv *priv)
 {
 	return rtl8365mb_get_family_info(priv)->family == RTL8365MB_FAMILY_D;
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index d124702..5c2e470 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -346,6 +346,8 @@
 #define RTL8365MB_PORT_SPEED_10M	0
 #define RTL8365MB_PORT_SPEED_100M	1
 #define RTL8365MB_PORT_SPEED_1000M	2
+#define RTL8365MB_D_PORT_SPEED_2500M	5
+#define RTL8365MB_D_PORT_SPEED_MSB_MASK	BIT(2)
 
 /* External interface force configuration registers 0~2 */
 #define RTL8365MB_C_DIGITAL_INTERFACE_FORCE_REG0		0x1310 /* EXT0 */
@@ -364,6 +366,26 @@
 #define   RTL8365MB_DIGITAL_INTERFACE_FORCE_DUPLEX_MASK		BIT(2)
 #define   RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK		GENMASK(1, 0)
 
+/* bits[13:12]; bit 13 reserved, no defined speed value uses it yet */
+#define   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_SPEED2_MASK	GENMASK(13, 12)
+
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_BASE		0x12c0
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG(_port) \
+		(RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_BASE + (_port))
+
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_BASE		0x12c8
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_EN(_port) \
+		(RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_BASE + (_port))
+
+/* Per-port force-mode enable. The vendor RTL8367D API
+ * (dal_rtl8367d_port_macForceLink_set()) treats it as an on/off switch for
+ * the whole forced configuration: all bits set when the MAC is forced, zero
+ * when it is not. The meaning of the individual bits is not documented.
+ * This driver always forces the MAC, as on family C, so all bits are set
+ * on every call, including link down.
+ */
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_ALL_MASK	GENMASK(15, 0)
+
 /* CPU port mask register - controls which ports are treated as CPU ports */
 #define RTL8365MB_CPU_PORT_MASK_REG	0x1219
 #define   RTL8365MB_CPU_PORT_MASK_MASK	RTL8365MB_PORT_MASK
@@ -1729,6 +1751,92 @@ static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
 	return 0;
 }
 
+int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
+				     bool link, int speed, int duplex,
+				     bool tx_pause, bool rx_pause)
+{
+	u32 r_tx_pause;
+	u32 r_rx_pause;
+	u32 r_duplex;
+	u32 r_speed;
+	u32 r_link;
+	int val;
+	int ret;
+
+	if (!rtl8365mb_get_port_extint(priv, port))
+		return -ENODEV;
+
+	if (link) {
+		/* Force the link up with the desired configuration */
+		r_link = 1;
+		r_rx_pause = rx_pause ? 1 : 0;
+		r_tx_pause = tx_pause ? 1 : 0;
+
+		if (speed == SPEED_2500) {
+			r_speed = RTL8365MB_D_PORT_SPEED_2500M;
+		} else if (speed == SPEED_1000) {
+			r_speed = RTL8365MB_PORT_SPEED_1000M;
+		} else if (speed == SPEED_100) {
+			r_speed = RTL8365MB_PORT_SPEED_100M;
+		} else if (speed == SPEED_10) {
+			r_speed = RTL8365MB_PORT_SPEED_10M;
+		} else {
+			dev_err(priv->dev, "unsupported port speed %s\n",
+				phy_speed_to_str(speed));
+			return -EINVAL;
+		}
+
+		if (duplex == DUPLEX_FULL) {
+			r_duplex = 1;
+		} else if (duplex == DUPLEX_HALF) {
+			r_duplex = 0;
+		} else {
+			dev_err(priv->dev, "unsupported duplex %s\n",
+				phy_duplex_to_str(duplex));
+			return -EINVAL;
+		}
+	} else {
+		/* Force the link down and reset any programmed configuration */
+		r_link = 0;
+		r_tx_pause = 0;
+		r_rx_pause = 0;
+		r_speed = 0;
+		r_duplex = 0;
+	}
+
+	val = FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_TXPAUSE_MASK,
+			 r_tx_pause) |
+	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_RXPAUSE_MASK,
+			 r_rx_pause) |
+	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_LINK_MASK, r_link) |
+	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_DUPLEX_MASK,
+			 r_duplex) |
+	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK,
+			 r_speed &
+			 RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK);
+
+	/* Speed is 3 bits on family D: bits[1:0] go into FORCE_SPEED,
+	 * bit[2] goes into FORCE_SPEED2 (register bit 12); only 2500M
+	 * sets it. Register bit 13 is reserved.
+	 */
+	val |= FIELD_PREP(RTL8365MB_D_DIGITAL_INTERFACE_FORCE_SPEED2_MASK,
+			  FIELD_GET(RTL8365MB_D_PORT_SPEED_MSB_MASK,
+				    r_speed));
+	ret = regmap_write(priv->map,
+			   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG(port),
+			   val);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(priv->map,
+			   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_EN(port),
+			   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_ALL_MASK);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
 static void rtl8365mb_phylink_get_caps(struct dsa_switch *ds, int port,
 				       struct phylink_config *config)
 {
--
2.53.0

