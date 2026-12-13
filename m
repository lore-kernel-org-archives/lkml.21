Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179007;
	b=LPjJx6fnTNeU83REeqboHXBwmLV7wE+Ip2YdaEnCi5C9BLX3nl4HEGEXqKnCf0w+SFVx
	 3sahZPbUjoufGr26DxImRXxJyx/bFKuWJNL4pef/7q5YsaIkcYjqB1yIQ8ws1TBBkbMp0
	 uJQJShfxOUNC9qG5XhvDA6KGWV/b5dpja7UKk82HuO7TJuSydXAbEsp4yhkT6RoG5jtOI
	 BzvfegSQAb/69KICg8svVVi2Or+GBaq75feKgQMBmP/t2cT02OhZ7dwAw2TT+s3Kzh70d
	 XZKC5rpAEe8dKW4Qr32NBywPVRXkvWOSS1Iza1583JL2bb7bicIVFOjkD18Y1tzxDwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179007;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=v6LCDakCcB87AJc53CVlyMCZyNLcPZ5JY8TUurLxuN4=;
	b=e4e40GuyBTEHJGPvwo3Q6uN3ZLwTGEV8P73MibuzO+98K9MYmglAG0LofUtmQRfyf978
	 vDD/pQP30y1bBGHjPJnt8NR8DK7X8fDEo9y+Pnj0Yyw3OZvN7/IRIEnWscpsWVV46sbHS
	 19hNg3n/Z3yDvIaewz9XhrbQBjYL7pLpUcIEF8Xu4mt0Sq6PMktBe7r9P4UK6UCpF9QxG
	 6baclnQhauYmWguD6cIZEbJUzFez8D30x14vd+pCaRWnKT9qjtFRYS+pFufJgc4zcSS/U
	 ZbSjUtAWUu8VzGgqvkvE82tc4ebrjtA/t+G2AFT9baQ0Yr9dcaJO2w8cX9tf8vGoeMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=S5tkJqN+;
	arc=none smtp.remote-ip=66.163.189.83
Received: from sonic306-21.consmr.mail.ne1.yahoo.com (sonic306-21.consmr.mail.ne1.yahoo.com [66.163.189.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EDE606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20EDE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=S5tkJqN+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797179006; bh=v6LCDakCcB87AJc53CVlyMCZyNLcPZ5JY8TUurLxuN4=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=S5tkJqN+SZfjBlcNwQf6DW0ukysj/IScsWJjjNGPleL/41if+8W/rF1uxf7zszk28ZU743jVqZF
 U2+gcnAyy9X6Au1EvVAqyyGGJr6TEZDaMxo90tBRXWEIBu1EjC6KFqaT+0cqtwVCbUw7Xg3GZal0g
 uhZCM5nf2MGTKDxgYgthI4Yl6xf4fOnQw8NmmN43IgXbVB7MCWYfBvLf6okLTFx7W9RN0VCGkiaKC
 K3PTTFcU6A0pGYU0dF16L6eQERE25gqlDGhsJIvZDnKFPg05u0IWaP9GEDU24tCslh9uyWzhnZ28x
 2oHWbgMuABDrT8m+ZmGJ/JbhGu+yXLVkOMeg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797179006; bh=Og0zxxn0K2wc9hMWSp2iSRkT+szNhLvPFxkjMicvCcC=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=b5be8BtO+MdG4pnqldhIMMNve1G
 +9gORf9MwnL2JE+WM4jxCB7as2AobKZxRw40Gx5VmmQ70FEg8WqtYRoC3PsSqZ9aAeaEoS2OYBAlt
 hQCFqwYk7Twrg2JhS15rlY6t4wA4tbg3mzuetFUx5uyKg+MwUpLJ4l7gH9IkCqAC7f3YcBdB0b25m
 BfEfJPNEaqGCsPJSG295Hem+5Gx4xbINQTHr68q4Z6LfuIp5O0/av0S8qlYJlEbhFuCEzOAkNRlf6
 LtlNh7fuJ49b0Qx4VPQwed0tZJp8A5f/3SRwqCjltah2JiMdSWgJBtwiMd78ay1PlskTCsSMQaqbs
 qIS6s+g==
X-YMail-OSG: A5jFRLgVM1n5JUAHzYWmh95Hm7uNvBvMk2FowKr5QKTkOCxSpZRW9Z5rKDUw7ej
 ik6PHhDgFYdGz9QSTLtcQlDU_ZJjHJhhVzGZ7jF4Me1rSnte0SIOwgSVg.q03ys2kiqvi4Co5DVT
 gq9Eh0uhj3qcayMlz8I0EdmKJWVJz3qR8xwpj4gojpa57ZSFse8u6V79Nz7ysP6NInDwpcpsVK1c
 Aig.kgbEOv2abo33E6EwIhs6xLqePDmbw0TuQ2du1xrj8zwkETzKGdPKbUEJhb5vTK8VYVV3bJEk
 6REuObkH6RbALW3G5tCGIasRKTZgEoL81wT4Cbc0e2c0CENgSY8JA3j5rGDgRceYVqdYZXmaoIqM
 5uFpFkv5cX3jxCr3YRmg0cWTyixL9T97WVUZFb4ssiP.1g18mU4QdIA1H8Z9JWIl5cRGweloZ38e
 7k2sfSIXmRAd48eHUDp3EF_5pAJfRgr4vairXy.te6SGtNXy_sp4N0JOaXGYnLzxpCq4NVux56aS
 htlC.8y7bDX42cS8ZWwYMsmXdK7VoCsTHVR5cNsS3CZUhyZ88qsZnyGPMHHgzXnP92tD2pz497KH
 ZEUC2.dbJmHf65y7GiJy_aMTOs8Oe8uNORJMTMNR5G14.9ohl2wGNlwxMN6cBIKHuVcPu9AkEhna
 QKBeVZvNSPIi_zstfiEBjimoL6oThniANOxy54br7Q1TBHudQn1YYsFxD7oYeqjVtOVM_jvEiGSN
 Jpk6n9TY1y3cijNgAktGUPW5SUeGyc5RCoAsGjZn9QJ7VCwgrp_4jPwbD4k5jqQPlhRVSen_NZVF
 NhVBlwum.q6x0rWT2r0DvCjKDVPAtQkSONG9PjQ1OIOFNSmYUMF5fb2kUAjG7kLXCMEn7Iv2Ljrk
 ze5WrHyau4VKEMia_Ix6AUCVdUz6DuqT5O74DfuUozJSjU3NerhKekw.PVKwuarfTemKpSrqoVMX
 eOhVIvc0iYhJdlYcZ_9gv1rFAApKZpjhuEU9zN0z0tOjMPb0kXZFJgEvAlx65VwbYpzioBCZTtPo
 vDc86WnLyibQfZF9pAuasSCRX8GPZ4eHFVFDiTBzPBUoR4LkkYX6L4jqZMKxNEbXz0tFe9DWQpYK
 8eOM7qVt9An2JZHMqwDdehHmRElZTgnmpvRH1D52LcYz5HZnyIoizhibwK3FxQ4F1iwz4b.74Dxt
 Ib4xwiIDBExp9mBAaE5lX85gVcTYVy3eX767Y.7mKqUFqlaxLoq3JzI2PpXM1nMzyG1v0Zaia3_R
 GR09.1I7y2p4AN7495dZfVs0CmjNgQg9NJ0dYzg3ivn9FRm8W2Ee8COSCPmwq9cujamHru0GxMfH
 VSYZ6tQ6TAaMCctL8I9DSw0HVRzR6N0JmV0XaQ5yRWEfocsV3qGTF.r.Pv.NGQR55kH.CcFsEZZe
 ckRYJuqV.309igK7GU7YDF39R.5HCU9AG_ngKchhZPfw6W6aYvxoG.VzLI2VO_4z0l2Vg4H4g1Cb
 VqvZcnv1xqxEkgBmmX08ztrg2K7kU2v1lDAWbPzdz8PbezOp35NMMXst4nek7BsoWBhRpd7kQZDA
 kZAtuHnEQt5yVenFYX5AXFqR91fFbHiqvF7NtinMWjsGHAc_g2Ylfrngxjy56ffg6stYvMoUKc.O
 q9hyPPaKUYkaT_VpYQ0f.N.Hy9fDExT.vsvAyvAZVM7.ABgvyZKKg8ywmRApSE7HcBBHLr0q7LCg
 J9kzplbR9Yj1POzLAXUu60SgtilN_Fx.H8WVCuFB10qZcYOGit1T.oyZyASCBIYVW0TvlvueEihg
 EITxtZNgsaquizotI2nS3WocH1GEfCl6J70UPbIyiKMZTMZK87H4Tsd6KFhJ64OAdd9Y5MO1CX1v
 RisVN18NDmPl8q9AvKxn.58kUExUqeD6uXMb49R0AfDVouUCIVl3lOCUpAdNZzqEQek0hASb7JiT
 n3.9Bxp.eOghJLvg6bw1bOfTqA49.W7O73gmpKKTVLFK9KxJaKABdCyrh05BTLhwQNs1tS4MfU2Z
 vw2isVLWOFwuRuAHpEnPyp2wX2toXTI1dyUP8yo3AJ8lJWZRk7QceX1fonPya2Rk0kb01kcJ0JMd
 tI2q0UnrVaJq247VS5WMG1thNmJZGSrRV.OoB3M9BJPL1VBJaO6.TwHM0qfBtM2bWK3rpWWzKIJT
 TykEZoUzZMrH66.DBZ4IAcnv6ZWrUHOQfAABGN8EjRwj5x8UNwC6WQWNIIEhaU18GhRLVhoPj_fs
 VuBV2EsR.FnlPpC3yd40JQpBFkvTe1LXROLvyuPwqyf6kQhNvIGvTWw920U5Rc2.8mmKU9UcctVW
 wcPhVBWVXgJhvVsuE6NJ_qTp3NSh8pgVkLhMEqWi1BA4O_QVsdiM-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 74548ac3-5a3d-40fb-8a67-2064620458a4
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:23:26 +0000
Received: by hermes--production-ir2-7c4859dc89-jz229 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 7266be8ca227ba113abdfd34ea72fa0c;
          Sun, 13 Dec 2026 16:23:22 +0000 (UTC)
Message-ID: <d369538d-bee2-4550-a661-983e4be1aa1e@yahoo.com>
Date: Sun, 13 Dec 2026 17:23:18 +0100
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
Subject: [PATCH net-next v25 04/15] net: dsa: realtek: rtl8365mb: set speed
 for family D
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

The family D force-mode layout differs from family C in the register
location (per port instead of per external interface), the speed encoding
(3 bits, with 2500M as a distinct value) and the separate force-enable
register. The parameter validation and field packing are intentionally
kept in a separate function instead of a helper shared with the family C
code: further chip families with their own force-mode layouts are
expected, and each family keeps its own implementation behind struct
rtl8365mb_family_info rather than a common function that grows
family-specific branches.

Nothing points to it until the family D info is added together with the
chip table entry in the last patch. Until then it is not static and is
declared in rtl8365mb.h, so that the build does not warn about an unused
function.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Tested-by: Oleg Gavrilov <gabonpivovich@gmail.com>
Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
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

