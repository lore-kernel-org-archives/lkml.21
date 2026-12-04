Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421868;
	b=ou+2Gud1+kB3dll2GPIYL3LD41OsdWqWFE2BYZMAWeuqwPHrlEMiu/i1tMr1isjaaunq
	 S9CFuQMogm8+/QtCbrS7MMJJKbpZWXqopPLNCdYGO75RxJr+Ze940LyJbrKKh0u5fhvYw
	 fJE/RkF+A5T4V5NRHAMVrUI7Utb9DYu56rg0Eu79Mptl/UNvwGAfBysKbJO2yIv6V4AXM
	 zoN2IUYMInIh/1mTpqrwYBXmYGd0jzqQDQK0VzC2QupYKk4QQzDKaZ5HaeiUjx2twV6Nt
	 kH2GfvvqQaNNwxmW3tK+H9iVcrx+OfDrF+Bp5Fz20uF48TSSfbrfjXTB8abrJXDBQLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421868;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=;
	b=r9Q6o9gy+8Rq2EN0uPqPcDjB+8D3BQ8aex6T7r4z4p6QZuzMQxCQT16thwN7glvhjpE+
	 C4SGVziqRWtoMFbj++UezUSp7Ja9n8ZRGLEzxhlw0Fdw2YK0o91FQ43vNw+Wdp2RIbJcl
	 Y6Q5YB/qrHDcpvbPgwE5EpbDyBMo/3K8FJNZFX3hGsbVeskpygJFHOMUAbZhEjSZKCE1U
	 oIItnUewr1goBF6TPdfjKD0pwO1IW6x4M43kWDQPrkYDD2eWW+aRi8JTct3L6GCS3o0uI
	 3HoHFMjZ6YRAz7EsLkebplHXFstyL6/7NhbQqHwhH4Fu1ecek/QpLN/uGo3M0bow4Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=rQW3+wVX;
	arc=none smtp.remote-ip=66.163.188.148
Received: from sonic303-22.consmr.mail.ne1.yahoo.com (sonic303-22.consmr.mail.ne1.yahoo.com [66.163.188.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C51606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C51606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=rQW3+wVX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796421864; bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=rQW3+wVXS3aOver7icFNqFaFqX7fPcmEzGoNVI5DP6fWY62GzTAGyXYdrluCZa69FIBPvP7LvA/
 aDQlVdWVSv0K+gcU8CEJkBsDZPkhPhcyljTrX0UVydIvkve/0qZTIjemlMG3Klq5x1cvAu6NiQxc5
 4eCEVp/msX7vs0ZRkVrGA1aKaCEiZWJwnks7yuIFil6N5ESvw5kA2QrlFaFb40OIQZ81moYqoX2CS
 YUOGNaWVndY0p3C0AygXVlTPJCChx72d7kdOxOv++2Aqynu19AveDjdf6+ul6b82n1IZT6BP2KrHT
 pEdyhgURHYF+V0dBsaz0tUM4zRpSp72FM30w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796421864; bh=f+xxETWU7apin5RaL5mEI8kQGQocRSvyxszvX0vajwf=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=MUbcq7WswweqqRembFfAqGooutx
 m4NCld2QZRjKU+BSaZLEI2L3hYCvIs/eecx84ITdV3m8wbaZSAIY84F8kp3kqatn9mOFCLjWepzQx
 /o2q8mGzuGtYTWYGEC00YbxTdT/VZg3mPR2tZ/vEb3zl0aGjk/q1ZGykRxynPy03/eRyxaQpamq0T
 UPDNrvSfUMEZp6dHeXcHCjzl50tBxAX1c57JeCFYbGAN/qyiTf81n5z3KG7KJ6yntHpckAOsaA9yD
 geDDL6FJUJr9GjSrhN+lE2d4doq7bBPtAiPiTgSDhPitiIoR77NBLBLTZx8d7xiNk3skTUeg2kU53
 AsBRCiQ==
X-YMail-OSG: rQ5m5b8VM1lEMhgsOjztma.i1nO2ryLlihnCCNNf.7qIDKhNOgZkw_jWZ3vrKJa
 C_OyrY03wLyvnWyCRDRIXILAJry8wFH0fI9ZIsoIjEKDWY2ZWy8gQjDAwjovZoJWyG7hhCFLdyYJ
 RUb183L.EBJB5z47J3ZG7QDlxAkw7.rktOStdkcHBwjcTa5KOl6qt7tdN5LVxtCMLIbyYDC6p9i8
 WwvGXeZaIYUM.6S7vZwdqG5W.DgMRCM4kFemSvKVT76rbIv.i9QUzAQRhj.ZFaPLD.1xFAAKlbE6
 tkTENkjixJ1Kl52OojFsnKSQqqpS_mf3BB5K8OihCh_Keln1fpwgq4PkOON5jyXLVZEdPonHny9.
 aQIZ2Wb0eH4gEjXCEBW2DvQxj2HfNNBe41UbPknHrvAlloNUN44lDwOGORvE_iSi8_sBW07SXjTx
 n4Nn0ORg2vZxcal5jdgbzzJnjSggf3DIslo7_JFjHfnQEcOHvi22DJdZG3w.g78K_0iNy9UxNxL2
 9PAnLyaKJNRC_jIn7kblYFVc48hLLMQs23TQDzQ_kmJRKy9JbyLZaHjNJ4_7t8.yHiGepMhYwfqE
 E9bjDg99CCsYzTNTRS.vz5G16BxQEu32SqW3XThQ753pugb87xp2UaPM3L48VH0gFgtuwP59CjPd
 AC62Hr6w_osMjFb8j5WILyAmdumLSsZC1MJbDPSDAuAa99zV9EdtzTmG.6H858FrvZp623TOfJVC
 KwOs39809vD0HlTO2kPzHeTI6UWKSyHDzNLFHbQT.vEqTZLEP9XircJesMVgcc5m5uZVAc.Ne1Ul
 NTqN7bpnOuDlwizHwpVlI80sm_8QJMRQtyjSujm6MBvnND1DBTaSt6jUHSjCV0yLcQR8Uvvh8yJ4
 del6OPfKBtvf.qDkWheewtBzWQyhb.oOcVXZcK9Y8Q4NM0UMoAy2NJ9b263_j_rhf15GmkPhqUtl
 dUs4vUT9tcEUktB2qehQgtPAS0fW5fwppxGex8AqrqbO6UM.qNx5D0rJYtiLQpg2c4W_JtznXl6r
 RmSX8AQhE9LIaQdbrWtUxiDwtFlYkxa.bjiLuGcHc5PR4aLr9uBD8MOlNVW3qLPDvThaVENH9_HE
 uroQUnU_sPfonXnEk_5k79FwQSviCEoGg9K0sFWiz4RoQ9BM6JGzrknBFgDxTw05uxCGL4Fu_Yf8
 IsMG1F3TUXZ7s4qC140SELXzzfilQrFjHzuBukN4G6Z_1bS83fsnP5uCAIPW2RSrruQiaIjLoDew
 flhdV1fjOYAim5lxh9Pqun6820nGT9YF5188XW8Dv9cOg2.wuR3Lt4ughw5_kS7KAhogcnrQm9ES
 j3UI1YBctikWj3Yd.y0el9UK4TSNOy7MrPTFJQDsFDO0ow9JlbNFK7uly7Pp8vUHfk3Ne1f.KUX8
 EQ6nEQLZbY2oW2MbwtHKCDINFgIFGTXzKEGKoW2xYiK1yIJTcnDOnZ_3VpWk8zvnElXePBUc6Yhe
 GGv0shuAu9sytUpbftboWwMZGkRsqOdcToHSjSfT5uwkOktNjBi0GSA4R4Eg1wUjEojSwVatlH2Y
 oWA2ZGihCX73nqkuU1ZoTEgPJ8YbDIIZVCs1xYmdtiRbjJ2TnKFcTNdb5XXJQ5w8wpf3DH4m4ZSh
 bm6f4isstcOdvVFuQI2IS8bA6KSWBF3ePCFu2gFN5qVVbD58Xh6kDT1gcBRn84PVDrv58.7q3ofO
 BfKr.kPb7q2tBFTjeoI9mk2cz70TJUw9rAmT6_H3fDY_w6FUM5RCHux4tTD8mTG1VsTL2nE1qQds
 SZsAC8J7.3PoFzhHhKXqeXzcI6_XVFxyeuNCcG7jnG1QqpwGJ1vn2.ld2hLGd9e0H5AWzTmWtvRh
 YcUiL1RNYFvkwEnt_5DEC0M6qBnIio.QrrAHOSLhu9rTn1mZxUOKUK4jNDy5foBdznf40gOBPjkJ
 e4qJ7rR0mTAsNXwNBx1iraiMRUGQ95TRck1oQyfpqNxe_GGuUakdNOr4bKsIe_rJ39UH37k6mvf0
 X9ZeFVxOB4QKfBH5udA51GBHmRG2FahPokuUEkGCv.VUuRNOazk6GB1Hecg6gJgYmwKy4mG6W5yz
 uqVUrWx4C5VGJAfjvxbgSY4y61r_Ir0W2zQbFVtNvLVi20SD1MHz0k7ZX.VL3RHbOYJI3kiS9JAN
 uMZV5FmJKRBGmJ.V_MyMGNIs6D1CE3q9i9dUP8cd8HMdMGDhEPCgrWWvTixdELq9Ld2MUzMWS897
 aC.JvnpJ_p22QVqPsWBxyb3EmWBHoESEsxrl_AOmooB0gAtDrUMIn3XZj4cNwxFWbeA9uypFsnOq
 7YY.39qfoaaM9BcQieiRQi3_XNVK2iUGff5vSxuWrTA--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: e35f121e-4bf5-45b3-a4a6-38a840e7f15f
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.ne1.yahoo.com with HTTP; Fri, 4 Dec 2026 22:04:24 +0000
Received: by hermes--production-ir2-7c4859dc89-vw2vb (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID de3af766082b3ab7fc4b83278806e301;
          Fri, 04 Dec 2026 22:04:20 +0000 (UTC)
Message-ID: <dc675f3b-ae1f-4707-9769-3d38bfa32bae@yahoo.com>
Date: Fri, 4 Dec 2026 23:04:17 +0100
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
Subject: [PATCH net-next v20 04/15] net: dsa: realtek: rtl8365mb: set speed
 for family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9efcb80a-517c-4413-8261-4f9380e0eb83@yahoo.com>
Content-Language: pl
In-Reply-To: <9efcb80a-517c-4413-8261-4f9380e0eb83@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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

