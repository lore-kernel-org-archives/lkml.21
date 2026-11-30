Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069361;
	b=4nG3Lz5ckFCzndsT1YKO4yp4CtLX0K8XYoFQCfUjTj1vSsq0xpsI3+R6qcQDNHgHDfm2
	 GCS49UZNo5y8gve2szszI1RFB8KqqG/KwdPbhDGf9lP4zjhZdJ6sHJl9dvgnfvCEfv2ff
	 ZTv0+I6eV4QAVONkBsA3uXG+jEBqNSTUWbOzu4gTctBmMw+Wxuw2XuevyhkuF8XzyDuK+
	 2XmgjPdVZ7OK21FIYlCUzkQTT8WLsV9yz8cBNDAE+jq+Qsg5mgCnKHLf/8emJzH7sdlvV
	 NtFI4NA+3YLNh862P7V4o5oajzSOHAZm0zQiPmuq1jBx9OlEY/kEsDmLXAaHzyJ5hIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069361;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=;
	b=otWSGgeZ6OWCcSVzccw1YSlx6D6xBkBtJnoBeW0QdMDHoMxLuO8Qjpbuj6kDDzhAHXG3
	 x8TroUQmg8uAq45CuckcUDP2yKG1U1b1cVqoY9TFw/Q/j1Q+58Tjbj4YUCyZKrV327P4l
	 pVCSytI5CndT3LgC8CnngMz+s2IWDyLTHgdO/AOePs5uWNTjPoPsGcL3/svYXBOd0p7LK
	 EVPhtIW+dlGPZ3ch1KtbXRQtFiPWND0Xy/HtOgKDKdo+evXfIlhk8tu+cXY21shSAC9pe
	 /2N5Kut9nIL9nwlley8w1xfzOrREmXHCa259bn5oiyPLq1nWMaQmZX9rVgPl+YM+LZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=ObB1VXbx;
	arc=none smtp.remote-ip=66.163.188.148
Received: from sonic303-22.consmr.mail.ne1.yahoo.com (sonic303-22.consmr.mail.ne1.yahoo.com [66.163.188.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6557D606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6557D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=ObB1VXbx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069359; bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=ObB1VXbxfSGA24JOQvGDEIPCU5xDdKsHk706IZS0uomqg/bOqLx48fp6hvpQqNeiUiMpFNQQEBRDyavLsn3lrwYxNuIkm2E+Hj6uRUhQL9AiPDRFvfTlzfhaTb9GvxyfBZOsWUafx7+unqvGKT4vMBXY41Wy3JcyJpfmskZiVcEOg0ZFTlNZai0WQfWJ9CDzjFVHsw57q0ctVKAQqW0N0dYv9i7QS1vCIdlYkjl8uzS3JvFLR3eh7MqypJ8iZR2Vp+FZ3iefeznF57T4COyFKfLpiIRBjngpfEirpEWPmeOHLwhhpyDbGD3huQkIIORMYKC2MNRW8zHAKgPS9wOPiw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069359; bh=h6ZqEnTMRjro3/+Ak/vTHkQR+kLBU/55Hb1HfiWt6/l=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=IoLM0nAMrnx+ysSaZVW8UZNx0eljoPTAd04gv0+haDsvCBTGx7PUxGkCzrArzv4F8snbbm8doHHjy9p0Su1/wBxUP9bres8ryRGWOSoFyY9hT0yDjUL8oPK3sfFKYM6E4Iw7st2XJDcK/VYvfqZhNhFsYLYL4eMpq9CIAbQvVKXP/8YoHW/psdj4y7Fkmk2OMVUgioV2AmBYjz1071LXihU+S7pOxocKfh/tGGsbo/uuNjxCggF4Nm5vJzGSgepz9p8ouiSryNU7pBsAOXZhwBSgMoWobOfuWd3SBg89AUMrVrjJMY/6D/EYxxgew3Zd7u8ovtC6ejULikqCoqznBA==
X-YMail-OSG: noXshSQVM1lTDLaf_mEGtDN7xkDKagdKhwonvEc.cD2BeBcC4PfwvwMeeOEz8dE
 Hk85q6WOV5UrZMahcnfGeAyax5iEjDakvfOP6DP6xPK2o2Xow6CMFFb2dDkzBc6BUnuRSehRHoY0
 MqGLgUUfZZATWlIgo4_GW8zun8zv2t4.EQC6W1yvE6L.nHKBsPCc6FGaH9GNzr6eNvY0mdwz1gwk
 VDtQ.h6tLDPJBOWJhqhmkyZyz8Cm0DZd.DD46m8DX9KuCcLWhCYi72rXwrHrfQAFpJz3bsGuGqI4
 cnnIKvA.7V0uOk8niZPS7xWgE43YKPD3HOwYlzjThdCuC7jvjoyXTAAyJjpfPy2KekpOejG_VUSn
 .1gOdSROgmZHdVp3.FJLltLkZN9QeIW7Nb_97dYB7cIVb.K_iRRgI1Ilxtz0DFvPbb_HZe0FG0x9
 cHmv8nTHj1kVszvCdIHKimdMLsMQCoOQbILIM5AshlMtU9BYcBOAV3nIVob8.kVjQ7BSXbBCl.EZ
 UoaSIv6e83htn6FvRBkbu.YisEnf2AB57wpFAUlezEiUl5nPKES7yWakpDgK_Br7yNvwcdw37XBl
 BcZXrkqO90gKe99Di6VDG3WzFMpNLq9sJs8upxk4mdQawonI735cF0ZSK8MU2idrqCqqUQyCFov1
 K5KX32TPETPBf6odVdwjvGUdZ2ZRzm6Hh7HmxEOsU6jVTDbUOPu6uwMjGBzyQ5eyhXwfd8tqBxX9
 I2Pu1MhmHYym2Ke8wb6NEW5rhEOJK3aWKQJAKizW4XzFIkU75Fz4YhqGDQfU7v3khcEsw8xisHz2
 b9ieTSnEcNmc16I6Bqas_TCfBqJ9LuEZG4qrIMwb52w98ZQRMSdx1RbWfpgMCUCjOVzJUN7Q9V6q
 HK6AvsTYhCkTyGDEe9HGn6xHLnMRxL74m2IACzL1SVXLTdhrd50BWuHRUVWl1qUWD3NtSF_km1ht
 SpHWDhG9cTZWA9HMBSEjqWZX19iT96tpV0jsRQZadU1UT2aOk5BJ9UF9vBQbaCTBHw_LFyfqoYzQ
 ByWGiXBNUF3EZo28M1_ngCj33mF3PRUDft0GGY.ZzJr2pnhoIhho9iJz_z89Pc7_A325v5F6MQEZ
 3GR7lsX8ViK.syZfbh56xCxjK0EUBQz2isJ_s8_CWLcyEaV24Uza.okxyOzDNeHjMfPNQESWeU4m
 ISh6wbiloSY79fl_NjQ8qOrrxp2Eq.FbX0Ps.xep24JiGd4skRVUstfmlzRt_askI369rmroHUPW
 ZjUNYCq_5GrJu2bZAVFZRWmmvza6SIZ8DmcVt96UY1nl8CL9kmQdEL0mvVcPUUBJV8TXdr9HQ.VD
 5iis28LtYrltd0.ZC8cSVT2FZAx.5oJWU.XjulUhzq1Mt4wInUfucZgxz3NJk9.P.oGQFkxXNJTL
 5DdkZgYWlV7Wh30i.gt5Vv8UJxe7B.6KfbkxHn6EsJ_FjlRHhqsoOcyKormlImUQ9FBbzW4kMUeU
 uQEJimoWmh2AX4ISrSC7Ofrzj0gtcldxpIQgt9LNNmyQRkJVKKRbFihtEzIoIdxQmI8qwij4JDfT
 S1AsmTSBTFpoBJEFnNN3hG8zrAmsz_aVhb13ZDoi_2CMiQ78r3ST5okvc2AGZLl7i7NZzPyAkZsW
 xTS_pmjQfvM5j7quphb813BnmZ5MnKCYaJ8QzS_1as_13nPyhgn3hWqHMar9pTlJD.lLrq7N9nBJ
 JaxawIIaaLk3SYFJIzq412Oe9WKmixvY8ZqnRunS5mFNaJmejAGLaozzgO1z3O4RU4kYWUbWSU6C
 rzFxpwvIny5byGEY33DjzFrCdQfJZ1MlCDIHotkvA284O5.hOLn2oy3jTZ0l0nT47HJyzO4vKlHf
 crEYON8UTvxxRgnvyW0MDFgOnRtQFcvUAeD4ouYvO95a61nKc3seA0wfQmc3AGSOHnKcBXUcrm.F
 _ASizYBYewvqPtBln65Wbq2kDvlFOHSx9HPtczAHU5AK38SOZ0z2p37k3aC17rEtsfsSwuL4GZiz
 68aWLGOoYVMkZFOJNCksSm9wlM6zxbyLcbLCSQoBOqoJKAVYPa98ldKt1Lu4tFRkKwABtTtaDZuL
 2fv.zmGxEb8TZtcSBmml1sfWW5XphPRnchpTCXfmLetiOQGPfiHezBCu4uHkheRHt7XH83BXtzrh
 P6hHdbKZMEjRfsfC4mRuLB3wKd4Lu9EfIwoREaLhdcpQK7fzBOdceYpolRbABsC2fdGG0YoHCJef
 7Tgf33U0w3a0d5TTrLDzl5VxFEmj0Gq5kxgLEuhveJKRsPs6r8w1pATxsEOQSpap0aul2Z55PJDF
 Cr53uSvd4PyeRJcpDxkvmZt1Hq_WQvqHOR3RYSuMW18FuP3k-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 71f04ae4-4ef9-4b0d-a02e-9bc2b020b3ab
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.ne1.yahoo.com with HTTP; Mon, 30 Nov 2026 20:09:19 +0000
Received: by hermes--production-ir2-7c4859dc89-jz229 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID b4f406eaed6b96c4614484b120d769f7;
          Mon, 30 Nov 2026 20:09:14 +0000 (UTC)
Message-ID: <e7985915-3646-41af-923f-6de7b3f77457@yahoo.com>
Date: Mon, 30 Nov 2026 21:09:10 +0100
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
Subject: [PATCH net-next v17 04/15] net: dsa: realtek: rtl8365mb: set speed
 for family D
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

