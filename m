Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964835;
	b=VgR0VlVNJ9BU8uObrXIG0pSFuOde33TXvrxOamY7U2fg4Z9WhrYRRRi5sTFVfpsF9UJm
	 2yeQEN3gi9v57LIsR9ouRVjCNlMf0qiEAbRT2zPte4FrYUfiVcHF2UN0pwTDDX7Kkk4YQ
	 a1kM3v7jj2c5X+8tj1Ti8O+fqJ2KaIBj7cyFq9tyZbaSZ2aHdTl7JhjxJKeBDibvL0xLx
	 a1jjuyuGA5RsEsEGJeS6bXTUnfECmc0NikbLXNdhHSY1nKezrHCr/KvWYoeYyM5+FzyXo
	 0SR49fxcP/lxr5U0wDdoO4chVUdkX68qoUpd5je6DMwkCUWqaj558pJlcqRl2e1b0gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964835;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=;
	b=zBtXCSWScH3q9C7MLWyk4qKcQ46mpiIewQaKnEwSJLiB9D7pE8d69kebpu34CxYW2cMT
	 jur1ZC6WmPQUPmCNik4fvD3N0HetvdjOCDt2TOklmUwdCzXPhZVhs9zR7R9QOnAVtnDBk
	 9AAMCZOcVUygqkSZtm3Yczozjgu0f/3yVt7pYFmZIAxiSOqfxPG5tM/VbK1qRuoBgofJE
	 z5PLiQSgleTKthCOAtEC2qwXmtsVuyo63Aq79+CpGsRA6zM1ORYyOLj77biRp0wkDAdtO
	 XUFyj+JSgPD6MY0NXDBcz24Cc0f9xjOlpXCEzrIzo7YNPwmkOxA4nxWxYqCK6ztSZHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=uFFppNZm;
	arc=none smtp.remote-ip=66.163.187.146
Received: from sonic316-20.consmr.mail.ne1.yahoo.com (sonic316-20.consmr.mail.ne1.yahoo.com [66.163.187.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786F5606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 786F5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=uFFppNZm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964833; bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=uFFppNZmy0JNs82woM8zcew4MR+SBGYU9dtTHoUE5u1TQAKn6VfwWZkD/SooSNwzB13PKNGAdiOgsEOgLF+mKNgomITzwin3WbnxK968bpDiA8va0hL51NoyHaT0HsGDIpvQNeZqXlRBpI0pUV8RVgulotg90RKBIrHT2oadiv2gxRDRJhSOR6EeZDB7cg3rhnkVeVz2ZYzPe79rTtCImAn4Z/ft5jYJNLJeEftSRWIx9qoXw1A1+BsTYw++SAkvoXVYvJrmPM2ttdNmHlf5wnDffGFjgIR4t8i5xUduigWUr2dszFUKYEQDVhbhX6ENdJY1aw9ftSvYD9KugKnZWA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964833; bh=LrYN0Bxb1x7rvjlTBGLn8ULmQe695TzU/YV1cug0Qsu=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Cm/gY3svYWk5s+2QMILaqR5uF0tIuPtgakPWs3GZKS/Rvb+hfKbhTm/vU7vnZ+tgr2vmMAsTucgZxVcFZ8B8qE1H+pnbc6onjC3AnSO4OZnuUoG0yDPoAL0FFryiVFw9fA1TY6Y5MB9rs0/ogZBqwDNtHtmLCONhAZi0yrDEg5QGdn8NDNWxDx9pBlIGlhOlVlTIX5C2fadUt8PgZFwf+A5YAXWYsJuMEyNyGI1v9RcltvZUK+ejzi5rYyUr90kexwVDa6l4gjgBt6ED1kGZ2ouJ69PXzns3wkaExtvS40w53fG6zG9hxQHf9O/6xrPKArKwYPxlxRhPtrrAFpL42Q==
X-YMail-OSG: WKyuzH0VM1ls.cfqgJhefV3gnXA229ocuj7aLGXt4423ZiJW8OPpMocGV.ZCI3n
 DrOClaNEJvZlSqFqnQzhLoAde_e5W7bKvZUsAUCo52R.fXHziro8R6ruO3dPzMMjzwceObl.1Ghz
 iqzGFcs85z3I_Et1p8FQyLNBXk1Jx1Doiaj1w_Pd5aUCIhXNF_u0GWWAPFWiLGgl60zqIu_Sxv.u
 NO9KAmh4s.oJ0Z_H51E9bZJqvFhr6SfBswJjDiPWDlJewOIlkmD_nZR3vqrk2Mgt.Sirj2AQ.lNg
 3uEd15eVmqNU2n0NuBWNbSTqcZaSOJa0iP1wIyBXE8VEalbYKtHtfJuLX0VADYrphuBDy9NJit7f
 5dddGQnVODv6Rs2Z9nBffcR7RHRFnqZgP9VdB0jhAAQkqO9TNtYIrnD1vLeFmYFL.KG8GntLAZQX
 8DoQvKAWglKFxYFOR1BLDNHtZ6SvX2YhvES0UcmunwI1k8i4y0LWfxO1F_dBcVO1tczfOa1SReEm
 .d_E6Y.bZSWF5MXfBKa0AECPJXqTgawNEGSxQL96LE.UKqZjMs9.TLc5qQbqge9gD5TaDsGj0IWs
 npU_Qd6W0u9478DkshVp3SdqncmBKUveRIBZm668_FhvXfm72NVaTCUXGORkiVcj2fNj29CD8vQl
 Eo_e9gNU29SQ_xgfoVAjINE997Z.gxB9o2P2DZbE4PH4CtC7vNZTe19FKt6APRc3EgEzj5kcFF93
 CuC7ww2kXaeV1sz3hQOxc9HdVxRfUQF3dIJLLrQatr_E2dDhv2fYl3JwXtJ08hq5Da6CenmmpVWt
 Z4rxPAKZoW.5vUFE4hBUYvfRwrQ.ZsZ1Sg2whoR13RBhDKXSf47uE.9T5ulR5F8MMonsovKF6J1P
 XmifU9QQmH.qrXJnFtMUYXD3tF2vV85X2YjYGXSPVjNPDYSI37hlzcOi3iASNuzD7VFKLUxeu5I0
 N4zW3EmO0x1yw_kEW4EtBBiw6WerYneMqyCXbd9mJvzo393mQ3p9FPXUpHd4XECBMOzwRWQgRMEf
 3Nd2zVqZTsKSJ4tAeiAsAjY4_KXGCosO.tH4J.b3Siz0xEfT6jDwYZHvQLATO7299WE8dXewb.Ud
 gSJLXvUxpvVQR6a.Kocj_OY7Slm2Yn0Ah_w0scbY7aL.8R6r5Z7DxJzFNifFBvIQ1qpUDdmRYl5y
 zuM9xx1PKcu8jsemCzVFJX88TnfreX_mlcep0RkEGAtl_wOksAuIeX7Bu39pNbTKa65dVAwlJBEb
 zoZI_U0IJ.ypD33JjzgKhSYYbqiGtry8jT7GPO.rgPxgwhavwZTmGeK2k.T8o3Rp6Pyutc9HFfB5
 v7pzTsa4m04SduohwYPw7MVWyiDAIWvsJLOeO0sA3nVXFAHY.bRtaskqY.YxBZjkHzCmEzlYUUcu
 R4jfrVX5CMgYyWoWp7m2hr.xQiEZuoOx8hoFbCgYL4ezYtsdmRaX2TImE1dvBUZkN7_8BdvRaT4_
 nxtj9MNosA2Td5hyEEhvaNlbxZhG3YihPjI5Krm0CX9onC3JwFU1HarSBrwV0dmaXV4o828HPg_6
 7SJvWn0ZB_PqFhIIiDVhY8jp85RvGQ3M2hpMjjyJtpVC94IQhru3YKiPtyH6BxgXg76Ifa2c6Cgl
 QdnFopImwuPn6tbhTAj1L7sB4nGtf7kwHx8.8NxX30AwFlSVj_bI904RqxcoCvhVRWIBsn8dMlIX
 .K1TTYd0gulQLXJEjkT8pIFcq0TGx1PYT0_OlZjkxcYR0G77klZfotOW3dOBdca8rO8LDDJ9bsXO
 PgdW4kkDdm_HrHBnactLdyTwcXatZVujwbhe2yfR_Jl1wpWtnwrDs9dAkBNQuV0oMvraNDN66bds
 YeWQyH_GWcRsJmdyzex0dFOeMDIvQMXxHY.KRHpuHab6dtrgE1VS83EtL02ETmaeGcYBtg_ShUGW
 e5u9vJcGZcZhfu5MDeKcsP3biRT9I3LblMmmMweKO.k1dovkiz2eh0A.kCOxVDoVP6OpcYW7Orr3
 Hx.ky_d.tlpM8e50QIrkOqSM4gVSE9ykINjsyaeSL0Ocq50cpzEv3SPVywNvVssiewEuyHeVl1jL
 sgXeeWqhUo1dq.Vg3cPMK1ngf7aoE3Uk4T4IhHzkgBJ1UDRELW4mBZwxHzT6LDqvOJnCC6OR.2db
 gTExabAOf109gNSqm5Psda7tTIllU0ir7P055EnSzAOMQHXbYRVzqBwBkY5qNEUTrFi6NounIqpI
 NGqUiwZafzQiVfTKF4DW_Ymg_e9gXZ0kNeqYax57nbR1pf6bGjOECPylgHxDwAu77MzKe4JjkO8p
 fOkDK5hQwKDdsp9iucUOs5TkH63YsrGC0sBXVyQ--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: ed96fdc2-5bee-42f4-a26a-91ec3a939dc4
Received: from sonic.gate.mail.ne1.yahoo.com by sonic316.consmr.mail.ne1.yahoo.com with HTTP; Sun, 29 Nov 2026 15:07:13 +0000
Received: by hermes--production-ir2-7c4859dc89-jpc6b (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 6aa8edea2c435ff0277586adbcd6130b;
          Sun, 29 Nov 2026 15:07:07 +0000 (UTC)
Message-ID: <539643b4-1450-4009-ace4-967f1b534d26@yahoo.com>
Date: Sun, 29 Nov 2026 16:07:05 +0100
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
Subject: [PATCH net-next v16 04/15] net: dsa: realtek: rtl8365mb: set speed
 for family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com>
Content-Language: pl
In-Reply-To: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com>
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

