Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091677;
	b=letlDm15DnF0OLPwdUggM33IXKR4/G3jkceFcOKsMTiGjkfV3UgNuA/TIoaOl4vVR3Ef
	 ewOjm8ILyiMUTfTC42sWDY08JEB9UJUyUkPM1/7JsC7Up5/RQBhC5gUEqzcs/kCmu6hu9
	 2zC46RItwyCcwhGDKng9bgGHf4RCbuv/2/sBzAbbVLOaRq8kVLam0hwgtpgsrL356naFq
	 szB4PwheFqFMfxCAPcJ3eAwkMuVS9zhquzsPMB/v7Kk3eGqnRjvuLo9No0xBJurOkepk3
	 pMnOmw0z6NewQkLufwOlO8/1NOJLPSrQUgo9JWPuDebP+MoU/KSFyr2z28luYxQML7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091677;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BQjG1YMU84atX3J7f5qMmQ6ITthv/EKtrQgSP5l9QJM=;
	b=BOBCyEC3Vf1tEZjAgERyhsJkd0vb3L0O66NnDlQkLfvz80Yo/ax2sgtYVnyeOKXiYRkI
	 goHXYT+UOj2mvmeeMwKBWzinnz/2mlkhg3x4FbkRrdQ8+MOi9t7uxPtZkgYHnvtWO1ytZ
	 9VDLpLFp+22naylf99SlojXhUa3E/1HVfnqdWm5YFyJcMKX/9j01UVbEvpVB9pxUpofnQ
	 luhpa1Q9JqneRdoFYfcy8yHTQlt0+mFQQgOLNmpFAvCDOq8BxHfV4vy8QwI52zG256dJG
	 HC8KKzU7Jb8vLytcpOZSC6GDtTnq0c71BEi/kKJHBoJvDrYusWzWt87Gg31+sHWZQ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=J428J+Ir;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA648606A325;
	Sat, 12 Dec 2026 16:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA648606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=J428J+Ir
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797091674; x=1797350874;
	bh=BQjG1YMU84atX3J7f5qMmQ6ITthv/EKtrQgSP5l9QJM=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=J428J+IrdVFeJNeoQy6dpAxY1kdVTCOGf4hRiHtbSKhVJmAPRhyh7xk2M88CmeqK3
	 R9PzBhkkBS9v8b8Xhygfz6i/X7GfmXacm1dY61F0GY+arn7RDld2a1AC2ctGwuMOBV
	 PW7AMjF0ftd/NlyIdbPz1eVo1HXkCdeqw4QgulwgNcPrw9e8MxeOt0pBLtdoCQTlZX
	 wNgvNjyxF4at8YY7UZCpyB6P05NGedv5j0feNZwc+JOdSLTK1R+Hng9CvKbgs+pJFb
	 dIkBCTvwSkGfDl6bfp8hVk97CE/lAjWcF6Rz0fB/9f+ubc87/EktVI62I9mkLN7bs9
	 wgBf0Xz4FgcZg==
Date: Sat, 12 Dec 2026 16:07:42 +0000
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>
From: John <therealgraysky@proton.me>
Cc: Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, SkyLake Huang <SkyLake.Huang@mediatek.com>, Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>
Subject: [PATCH net-next] net: phy: mediatek: add LED polarity support for MT7988
Message-ID: <gf65re3MhJh6eIAiPTwnrURhbPOcakgfN3eBmqb6I6zzulF2Efjj8xQzbnjpy3HJhUfjCn_16eE5vI6Sp0S8x-L9JsvXACyQdm2F5d0oUjY=@proton.me>
Feedback-ID: 47473199:user:proton
X-Pm-Message-ID: caaa4ff79fc4b1d8039db49cd92f237f4026fb6b
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

From: John Audia <therealgraysky@proton.me>
The MT7988 built-in GbE PHY driver sets each LED's polarity at probe
time: LED0 from the bootstrap value of its pin and LED1 from a fixed
mask. Boards whose LED wiring doesn't match end up with LEDs lit while
the link is down, e.g. when a strap level is set by a resistor rather
than by the LED on that pin. The generic DT "active-low" and
"active-high" properties can't correct this, because the driver has
no .led_polarity_set and of_phy_led() then fails the PHY probe.

Add .led_polarity_set for MT7988. phylib calls it from of_phy_leds()
after the driver probe, so a DT polarity overrides the probe-time
value. LEDs without a polarity property are unchanged.

On MT7988, MTK_PHY_LED_ON_POLARITY set means active-high. The
bootstrap code sets it when the strap reads 0, i.e. when the LED pulls
the pin to GND and must be driven high to light, and the Airoha
EN8811H uses the same sense. AN7581 uses the opposite sense, so the
two callbacks are kept separate.

Signed-off-by: John Audia <therealgraysky@proton.me>
---
 drivers/net/phy/mediatek/mtk-ge-soc.c | 31 +++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/net/phy/mediatek/mtk-ge-soc.c b/drivers/net/phy/mediat=
ek/mtk-ge-soc.c
index 9ba2a812c52e..026ac20d5fe7 100644
--- a/drivers/net/phy/mediatek/mtk-ge-soc.c
+++ b/drivers/net/phy/mediatek/mtk-ge-soc.c
@@ -1329,6 +1329,36 @@ static int mt7988_phy_fix_leds_polarities(struct phy=
_device *phydev)
 =09return 0;
 }
=20
+/* On MT7988, MTK_PHY_LED_ON_POLARITY set means the LED is active-high,
+ * matching the bootstrap logic above. This is the opposite of the sense
+ * used by an7581_phy_led_polarity_set().
+ */
+static int mt7988_phy_led_polarity_set(struct phy_device *phydev, int inde=
x,
+=09=09=09=09       unsigned long modes)
+{
+=09u16 val =3D 0;
+=09u32 mode;
+
+=09if (index >=3D MTK_PHY_MAX_LEDS)
+=09=09return -EINVAL;
+
+=09for_each_set_bit(mode, &modes, __PHY_LED_MODES_NUM) {
+=09=09switch (mode) {
+=09=09case PHY_LED_ACTIVE_HIGH:
+=09=09=09val =3D MTK_PHY_LED_ON_POLARITY;
+=09=09=09break;
+=09=09case PHY_LED_ACTIVE_LOW:
+=09=09=09break;
+=09=09default:
+=09=09=09return -EINVAL;
+=09=09}
+=09}
+
+=09return phy_modify_mmd(phydev, MDIO_MMD_VEND2, index ?
+=09=09=09      MTK_PHY_LED1_ON_CTRL : MTK_PHY_LED0_ON_CTRL,
+=09=09=09      MTK_PHY_LED_ON_POLARITY, val);
+}
+
 static int mt7988_phy_probe_shared(struct phy_device *phydev)
 {
 =09struct device_node *np =3D dev_of_node(&phydev->mdio.bus->dev);
@@ -1525,6 +1555,7 @@ static struct phy_driver mtk_socphy_driver[] =3D {
 =09=09.led_hw_is_supported =3D mt798x_phy_led_hw_is_supported,
 =09=09.led_hw_control_set =3D mt798x_phy_led_hw_control_set,
 =09=09.led_hw_control_get =3D mt798x_phy_led_hw_control_get,
+=09=09.led_polarity_set =3D mt7988_phy_led_polarity_set,
 =09},
 =09{
 =09=09PHY_ID_MATCH_EXACT(MTK_GPHY_ID_EN7528),
--=20
2.56.1


