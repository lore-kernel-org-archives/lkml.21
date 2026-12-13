Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.185.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177834;
	b=2Cb7j6JC1JuUGKfh8/FNHxmdZ6ArZiKGuofTZixLepCYuDJkvx1Ua3AQ004VOnqLZWmI
	 vTXzUIv47oy1P3mH4vUWS8ooh8mSwD2JcG4s8ooD2N4sgfuOJ+Q0MYJSzWbqNbR2A50jg
	 MJeBned/x4Ov9addiZjlaereFCfp4/E0d9uBnJXZRLOdZXfX1kCm5z+6KP88s8adeQH4+
	 Bn8ibeowtmkNhW0XHRT3TOo/zHk+GApfsa25HbOJHPEEqQKACpxC7iWAIBtJ4vPVbphUv
	 OLbawbV8FDYbZjX2DgyfJiDrc/exONjATatnqP9zeei+lTXFCy/sXL2ZD2Sq9SzPVsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177834;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=gvug1VWnVnhfmKCBeFdtyT/npTKpku+Pg43GIXJlcFA=;
	b=bm9Vncos71mAlkOeeXNZV6W9Itkd+Uu2sVi89t0jWk4q+TQwi0/SoIA1QPvaKRKB32wu
	 TjN0k0vLlO9BOz7GqsgcUnk/aMTtitRB1MKsmMFdN+b3E9yTPD7/JbPeq9RoPnR4eIdt4
	 NeXQR8U/8aHovgvo20dwG4JYYfZKhR1wCxKwA4kqk+3vF92AVxouis70sXMqu3CI+EgrQ
	 OEzCe1TKFVBXn6RWghCbh1AKKMCBXd9u2ZafjVoaNrcIBvC9wuRStgX7TtdUvQXFnA1TD
	 7bqV0ltKiUIUccwD7XhTe366u7V1fwgfOlteXfC3j+sx0QQiTCPfla+On6gQjiBsdjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=eBGRUnhT;
	arc=none smtp.remote-ip=66.163.185.31
Received: from sonic313-56.consmr.mail.ne1.yahoo.com (sonic313-56.consmr.mail.ne1.yahoo.com [66.163.185.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3994606A334
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3994606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=eBGRUnhT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177832; bh=gvug1VWnVnhfmKCBeFdtyT/npTKpku+Pg43GIXJlcFA=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=eBGRUnhTdv59bsn8NTOVahfGm/Xcg+wsB9GhLLG9XU+WFHQOzS/ca2mVEP9zGBkBN6mBRUSJtgF
 6LVuTuZTHjNGvLJX9WdS2nfKoQDEdyD2b+qGJVQdiJlYftnVYPEZvFBZaHlwnI60igxd7UoARX6z/
 Miro2gtYOU2PuPdSZCnO7snsyIteRtsYZqrOVv7lHfHF6///7rVKTLRSO/OGVk2IMD/BCsFh1mykL
 Tb3mfh6+CYwEw9FzaXbKLqlJobCs0lDr1i3WKw+x2c37kuaEsOmT3lddK/NUu0JCJiJklSuhw+wHm
 y/Ds1mLjGmMvSx73VHQvbNloDUDIPmNLM/FA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177832; bh=RezPi1bQhYOm4WA8uK6ET3olFfxqwAIVWwji9Br+VOC=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=lx4LYkDoMcbtYYmwdnF0hCB2t2e
 vJCifddSTWfNEIUsXuI1/LZdmHA222Kqbp4uG/2JuHXg7RIHpkh/sRFH3lnfhzOoEt9m3+sc8MSuU
 VITiMQhXadlre2FErNp2lq/lpas2jwhLKabiPNhKfKHOgjCSKYek+QYuCAa0m5UrcAqXn0ltCszS9
 49d9+hSDB0DvebK4XKIhdQcrAUR+nHIVD98F5LSJk5HtzQVknAtsBLFNvSKfdeM4rEBylBCkkX7A5
 OO81DaPs6+kmTjk0auPQb8NSmQ9q5Emd/TnKlHiLnGMv9wxY42R3m5I92tod5xLsDB+wH9PT575MZ
 bE8WiQg==
X-YMail-OSG: J9YjkfsVM1no4GUDBTgXN9e4bJVXcOwvYskFhbwhYv6KEY4mjIhHOx9iQsC2H2O
 pcQcl8Q1Np3YpVgSLkoBP1u9x8qRr4NyNXedbZdbzXnABKxKAVG4Obl25SKgdHz8SAIldl35Thqo
 1KyggqJT41z0I9cDfxvcFOiLgTjuVVE28he1Lq34Ux6zpm.3wwYf2iA0sDKhsMh1lPq.YoA1Ms12
 ldG3FPYek4inPXvTKrQVao2fMQYhqL4gL43K0a6UWmtI2ltT0e2pIBCHj7as1czJvbSmjxvJ987B
 OC8WHSs3tL5iVnyw3e4Jzk0kqPyIvGQ_1S7a9Tr0vENh58tWCDeR70rh2HMydU3EXJ_SWZAG_pAe
 Hhw4opknRh4YwyvjcPcHsO_rk4Bsx75ucIZW0UiC9w7N53r.6rRTXExcgX38CWxg.dI1PbkPwZOk
 mqIAfUmNiVPSZ5GgVypp0QYZNJWkr6OO3LHTS_1pDpWS.oUxv9MQKnemSAwriLSkeo6RGnfSuZP6
 d_zBU5DCDzuYCz4jYNVxho5x5rhNf4qL5GQm3TfqTgLTzdl7mHOp0o5IOPeU9LRU6Szk.TV_r_Sy
 ZHP1623pS39NyUT.Es28MsWVDxZJLtJ3FUGiOPcsPeLdiy0nP0nvQdt22gxz1fQMxUhNYUQNVoMP
 c.E_nogt.3by.GKAry5Zn7QqUIdV48LPBD13BBDb7EchS414OCSaHJEaYpS7MGRWncD.F.GeHldn
 45MWR9rYNk9x_t3veqlmlv1cWkr2.MgEhbVkimq9YXXO_Bl4LrQpWKobNgWSECzoAyq4XojZxzsS
 045jqJMaOXDBo1wECXaVBGDe9AwduOdy5e1IWTBjxalac5K5fyGHS_ikDW9lAbGj23ZHjRaSSnOs
 14jmDh_3FjgTu7L095iQQzjzf7dD7V_m.nYh999O3EDe4yBG94mMm88BqAslm48.bJMi9jTFYcX0
 cqhFm3lAG06Fg7Lly3kKcdiKgFoVY7sQVV4vuwieIYPCEu3.pI1RBgR1XY4_no2T5uggCnadJRWe
 DrhuliPDXAoc3sGscpGXPLaGLcH5W66vnUWz2lawZ31jaBIHLgKW0RHWu7lyivP.T3qJDwylTurJ
 oXdBy5tAKQ4jvE3wDLwuaj3AKozgMHy3nTXVTrBopQmDEH_Aa3mBKCB8VoTKE.mMw1SkphbV87c4
 elMWObSR0ncriw8ZsJpZBKAxXuFP6bVJUN_TNjpkLI6ThAnp3DgqU2ajk1JqjsK5vStxo64qmgtG
 3etWyoxg151JcfOUrSO20e5r0rGKLEQxz50_LoeGICAHrpk.ASKmFryKN2TYnoJNEECBECvNYKOv
 i5gDbh03FIZh0tINZnFve5SbCGWUD8mJc82ynyU14HLyC6hAl771wD0uRq9frDCEmNfkFHk2aIwP
 Urt7g_KRq4ooJ.kdlXyMTTLInxo1.IN_DA4b.J4EgP_6rzhDZkokCePrgGoWqL2wQLc2lILK0Xrc
 B4w8TEXJVHgqHfCbPRpyqKWGw07rlMTF60ij8N5WbT2lnT0_dExRtHnzXxsLbattbHbAf1k.peoy
 IErEbR8fKOdPiMZFhFCSvAgWaUY9hKAXAm0VEg8OaavJaTeyRhFZm6xxHmkTIcUKhdG4B941erIE
 IgyKLp6HpgU7uq3OSZdNA03fiLdOsNo34hBVYfyQsZNoipmUNPYLViOok8Frdpa3UdDr1uHNyVQb
 epIHb95a9at6Pq.3CfQ8j8E3G9hTKMpbNKj1nS_EU2nU6AknlmGh4nx4iyQHMHJ41y8RHm9qTQ1N
 L6mahXImqd8RDelLoAaHZoPVOwHs.tBXoK7lcvj_OCGCAWJVNdQFLZYRr3xIA9sIFA6TwUDoyvW8
 xQsQ1dO5InAsWry27L4R5buSxgEFx1b4ya0QsG8riK9GdfAz09tg1AuKux85bP3sdXVnjX.ZtgNn
 1cFNoxCvlSw9o9VVHx24yxRi_FMiqDun.Uz3ktUWX71SJ.eKzhRDrXTv71TYPW48ccUvBNg7gtGP
 nF8a76OsKn5sCSggT7ZUF.MxZ_odgzjdXZiy8ru69SaHUkKoLTXTF.f3aPWVkhZSi0DguXRuogek
 n7DoX.pzva3KIJUUuc25ph37kjY5dXZpivclLQjwNHKt5VJ1T6J_e46IvKduLhAVTHz5bE7gjsFg
 oSvj.aBB0w2lq17xDpC9shwCxDLpzXZ9yTIrio53dh4GsXnXENthI7RVEyr4Zg0h4Z1nIabKYW6O
 L5dJDfIJIc_jyDJKwYX9hemDtJus_h1dwkj8_Hk.K0YJFHIcDdaewNukkCP7QvMmPbo3v2DWQQgu
 gMcFcGu5.rXS5vFBM0JDMb.rhKi72ydMjo9TQdtmu140OmLo-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: a201a8d1-d62c-4a29-9fcc-337a8b7374d6
Received: from sonic.gate.mail.ne1.yahoo.com by sonic313.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:03:52 +0000
Received: by hermes--production-ir2-7c4859dc89-zw6f7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 802deb57d947008b26183832c99362eb;
          Sun, 13 Dec 2026 16:03:47 +0000 (UTC)
Message-ID: <81172ac8-849e-48b6-aee3-ce0ff7273a63@yahoo.com>
Date: Sun, 13 Dec 2026 17:03:44 +0100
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
Subject: [PATCH net-next v24 09/15] net: dsa: realtek: rtl8365mb: use raw VID
 for PVID on family D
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

Family D has no working VLAN member config (MC) table. Its PVID is a raw
12-bit VID in a per-port register at 0x0700 + port, whereas family C
stores a 5-bit MC table index, two ports per register, at
0x0700 + (port >> 1).

Running the family C code on family D therefore reads an MC table that
does not exist, and writes an MC index into the VID register of port
(port >> 1) instead of the one of the port being configured.

Add the family D implementations of the PVID helpers,
rtl8365mb_d_vlan_port_get_pvid(), rtl8365mb_d_vlan_port_reset_pvid(),
rtl8365mb_d_vlan_pvid_port_set() and
rtl8365mb_d_vlan_pvid_port_clear(), which skip the MC table. They keep the
family C frame filter handling and rollback on error. The shared code
reaches them through the vlan_port_get_pvid, vlan_port_reset_pvid,
vlan_pvid_port_set and vlan_pvid_port_clear pointers in struct
rtl8365mb_family_info, so it needs no is_d() check.

Because a transport error may be reported after the new PVID has reached
the chip, also make a best-effort attempt to restore the previous PVID
when the initial register update reports an error. Report an additional
error if restoring the PVID or frame filter fails rather than silently
discarding the rollback result.

Also clear the family D PVID registers when the VLAN support is set up.
Unlike on family C, where VLANMC index 0 is the neutral PVID, the
register holds a raw VID, and after a reset it keeps its hardware (or
EEPROM) default. Without clearing it an unconfigured port could report
a stale PVID from rtl8365mb_vlan_port_get_pvid(), and
rtl8365mb_port_vlan_filtering() would accept untagged frames into it.
rtl8365mb_c_vlan_port_reset_pvid() does nothing on family C.

The error-path changes in port_vlan_add() and port_vlan_del() also apply
to family C, including the membership check after a failed deletion.
vlan_setup() calls the new reset hook on both families, where it does
nothing on family C. Successful family C behavior is unchanged.

Nothing points to the family D functions until the family D info is added
together with the chip table entry in the last patch. They are
non-static and declared in rtl8365mb_vlan.h because struct
rtl8365mb_family_info in rtl8365mb_main.c references them.

Apply the same best-effort recovery while clearing a PVID: restore the old
PVID if clearing it reports an error, and restore the previous frame filter
if programming TAGGED_ONLY reports an error, since either write may already
have reached the chip.

Remember whether the deleted VLAN was the port PVID. If membership
deletion fails, use a shared VLAN helper to read the entry back and
restore the PVID only if the port remains a member. Keep the VLAN 4K
entry representation private to rtl8365mb_vlan.c and assert that the
helper is called with vlan_lock held. Do not reconstruct the previous
VLAN entry from the deletion object's incomplete flags.

Use one family D raw-PVID write helper for setup, normal updates and
rollback, so every path applies the same register mask. Also report a
rollback failure if port_vlan_add() cannot restore the previous PVID
after the VLAN 4K membership write fails.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
---
 drivers/net/dsa/realtek/rtl8365mb_main.c |  70 +++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 268 ++++++++++++++++++++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |   9 +
 3 files changed, 334 insertions(+), 13 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index a15aa17..f176726 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -2385,10 +2385,11 @@ static int rtl8365mb_port_vlan_add(struct dsa_switch *ds, int port,
 				   const struct switchdev_obj_port_vlan *vlan,
 				   struct netlink_ext_ack *extack)
 {
+	struct realtek_priv *priv = ds->priv;
 	bool untagged = !!(vlan->flags & BRIDGE_VLAN_INFO_UNTAGGED);
 	bool pvid = !!(vlan->flags & BRIDGE_VLAN_INFO_PVID);
+	int rollback_ret;
 	u16 pvid_vid;
-	struct realtek_priv *priv = ds->priv;
 	int ret;
 
 	dev_dbg(priv->dev, "add VLAN %d on port %d, %s, %s\n",
@@ -2432,12 +2433,18 @@ static int rtl8365mb_port_vlan_add(struct dsa_switch *ds, int port,
 undo_set_pvid:
 	/* undo the pvid definition */
 	if (pvid != (pvid_vid == vlan->vid)) {
-		if (pvid_vid)
-			(void)rtl8365mb_vlan_pvid_port_set(ds, port, pvid_vid,
-							   NULL);
-		else
-			(void)rtl8365mb_vlan_pvid_port_clear(ds, port,
-							     vlan->vid);
+		if (pvid_vid) {
+			rollback_ret =
+				rtl8365mb_vlan_pvid_port_set(ds, port, pvid_vid, NULL);
+		} else {
+			rollback_ret =
+				rtl8365mb_vlan_pvid_port_clear(ds, port, vlan->vid);
+		}
+
+		if (rollback_ret)
+			dev_err(priv->dev,
+				"VID %u: failed to restore port PVID: %pe\n",
+				vlan->vid, ERR_PTR(rollback_ret));
 	}
 out_unlock:
 	mutex_unlock(&priv->vlan_lock);
@@ -2450,6 +2457,8 @@ static int rtl8365mb_port_vlan_del(struct dsa_switch *ds, int port,
 	bool untagged = !!(vlan->flags & BRIDGE_VLAN_INFO_UNTAGGED);
 	bool pvid = !!(vlan->flags & BRIDGE_VLAN_INFO_PVID);
 	struct realtek_priv *priv = ds->priv;
+	int rollback_ret;
+	u16 pvid_vid;
 	int ret;
 
 	dev_dbg(priv->dev, "del VLAN %d on port %d, %s, %s\n",
@@ -2461,15 +2470,41 @@ static int rtl8365mb_port_vlan_del(struct dsa_switch *ds, int port,
 		return -EOPNOTSUPP;
 
 	mutex_lock(&priv->vlan_lock);
-	ret = rtl8365mb_vlan_pvid_port_clear(ds, port, vlan->vid);
+	ret = rtl8365mb_vlan_port_get_pvid(priv, port, &pvid_vid);
 	if (ret)
 		goto out_unlock;
 
+	if (pvid_vid == vlan->vid) {
+		ret = rtl8365mb_vlan_pvid_port_clear(ds, port, vlan->vid);
+		if (ret)
+			goto out_unlock;
+	}
+
 	ret = rtl8365mb_vlan_4k_port_del(ds, port, vlan);
-	/* There is little incentive to try to undo the removal of PVID (if it
-	 * was really in use) as an error here might indicate the ASIC stopped
-	 * to answer.
-	 */
+	if (ret && pvid_vid == vlan->vid) {
+		bool member;
+
+		/* vlan_4k_port_del() attempts a full-entry rollback. Verify
+		 * membership before restoring the PVID; the deletion flags
+		 * do not describe the previous untag state.
+		 */
+		rollback_ret = rtl8365mb_vlan_4k_port_is_member(priv, port,
+								vlan->vid,
+								&member);
+		if (rollback_ret) {
+			dev_err(priv->dev,
+				"VID %u: failed to verify VLAN membership: %pe\n",
+				vlan->vid, ERR_PTR(rollback_ret));
+		} else if (member) {
+			rollback_ret =
+				rtl8365mb_vlan_pvid_port_set(ds, port, pvid_vid,
+							     NULL);
+			if (rollback_ret)
+				dev_err(priv->dev,
+					"VID %u: failed to restore port PVID: %pe\n",
+					vlan->vid, ERR_PTR(rollback_ret));
+		}
+	}
 
 out_unlock:
 	mutex_unlock(&priv->vlan_lock);
@@ -2484,6 +2519,7 @@ out_unlock:
  */
 static int rtl8365mb_vlan_setup(struct dsa_switch *ds)
 {
+	const struct rtl8365mb_family_info *fi;
 	struct realtek_priv *priv = ds->priv;
 	struct dsa_port *dp;
 	int ret;
@@ -2497,7 +2533,17 @@ static int rtl8365mb_vlan_setup(struct dsa_switch *ds)
 		mutex_unlock(&priv->vlan_lock);
 	}
 
+	fi = rtl8365mb_get_family_info(priv);
 	dsa_switch_for_each_available_port(dp, ds) {
+		/* Put the PVID in its neutral state, if the chip needs it */
+		ret = fi->vlan_port_reset_pvid(priv, dp->index);
+		if (ret) {
+			dev_err(priv->dev,
+				"Failed to reset PVID on port %d\n",
+				dp->index);
+			return ret;
+		}
+
 		/* Disable vlan-filtering for all ports */
 		ret = rtl8365mb_port_vlan_filtering(ds, dp->index, false, NULL);
 		if (ret) {
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.c b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
index 9eb58f8..6f9fe50 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
@@ -44,6 +44,10 @@
  *
  * VLANMC index 0 is reserved as a neutral PVID, used for standalone ports.
  *
+ * Everything above describes chips that have a VLAN membership configuration
+ * table. RTL8365MB_FAMILY_D chips do not have one: their PVID is a raw 12-bit
+ * VID in a per-port register, and no VLANMC entries are allocated.
+ *
  */
 
 #include "rtl8365mb_vlan.h"
@@ -124,6 +128,12 @@
 #define   RTL8365MB_VLAN_PVID_CTRL_PORT_MCIDX_MASK(_p) \
 		(0x1F << RTL8365MB_VLAN_PVID_CTRL_PORT_MCIDX_OFFSET(_p))
 
+/* Family D: the PVID is a raw VID, one register per port */
+#define RTL8365MB_D_VLAN_PVID_CTRL_BASE			0x0700
+#define RTL8365MB_D_VLAN_PVID_CTRL_REG(port) \
+	(RTL8365MB_D_VLAN_PVID_CTRL_BASE + (port))
+#define RTL8365MB_D_VLAN_PVID_CTRL_MASK			GENMASK(11, 0)
+
 /* Frame type filtering registers */
 #define RTL8365MB_VLAN_ACCEPT_FRAME_TYPE_BASE	0x07aa
 #define RTL8365MB_VLAN_ACCEPT_FRAME_TYPE_REG(port) \
@@ -175,7 +185,7 @@ struct rtl8365mb_vlan4k {
  * This structure is used to get/set entries in the VLAN membership
  * configuration database. This feature is largely vestigial, but
  * still needed for at least the following features:
- *   - PVID configuration
+ *   - PVID configuration (family C only, family D has no VLAN MC table)
  *   - ACL configuration
  *   - selection of VLAN by the CPU tag when VSEL=1, although the switch
  *     can also select VLAN based on the VLAN tag if VSEL=0
@@ -1289,3 +1299,259 @@ int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
 
 	return fi->vlan_pvid_port_clear(ds, port, vid);
 }
+
+/**
+ * rtl8365mb_vlan_4k_port_is_member() - Check VLAN 4K membership of a port
+ * @priv: realtek_priv pointer
+ * @port: port index
+ * @vid: VLAN ID
+ * @member: set to true if @port is a member of @vid
+ *
+ * Context: Can sleep. Must be called with &priv->vlan_lock held.
+ * Takes and releases &priv->map_lock.
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int rtl8365mb_vlan_4k_port_is_member(struct realtek_priv *priv, int port,
+				     u16 vid, bool *member)
+{
+	const struct rtl8365mb_family_info *fi;
+	struct rtl8365mb_vlan4k vlan4k;
+	int ret;
+
+	lockdep_assert_held(&priv->vlan_lock);
+
+	fi = rtl8365mb_get_family_info(priv);
+	ret = fi->vlan_4k_read(priv, vid, &vlan4k);
+	if (ret)
+		return ret;
+
+	*member = !!(vlan4k.member & BIT(port));
+
+	return 0;
+}
+
+static int
+rtl8365mb_d_vlan_port_write_pvid(struct realtek_priv *priv, int port, u16 vid)
+{
+	return regmap_update_bits(priv->map,
+				  RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
+				  RTL8365MB_D_VLAN_PVID_CTRL_MASK,
+				  vid & RTL8365MB_D_VLAN_PVID_CTRL_MASK);
+}
+
+/**
+ * rtl8365mb_d_vlan_port_reset_pvid() - Put a port's PVID in its neutral state
+ * (family D)
+ * @priv: realtek_priv pointer
+ * @port: the port number
+ *
+ * On family D the PVID is a raw VID in a per-port register whose value after
+ * reset is not defined by the driver (it may come from the hardware default or
+ * from an EEPROM), so clear it to 0.
+ *
+ * Context: Can sleep. Takes and releases &priv->map_lock.
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int rtl8365mb_d_vlan_port_reset_pvid(struct realtek_priv *priv, int port)
+{
+	return rtl8365mb_d_vlan_port_write_pvid(priv, port, 0);
+}
+
+/**
+ * rtl8365mb_d_vlan_port_get_pvid() - Retrieve the port PVID (family D)
+ * @priv: realtek_priv pointer
+ * @port: port index
+ * @pvid: pointer to store the retrieved VLAN ID
+ *
+ * Family D has no VLAN MC table: the PVID is read straight from the per-port
+ * register.
+ *
+ * Context: Can sleep. Takes and releases &priv->map_lock.
+ * Return: 0 on success or a negative error code on failure.
+ */
+int rtl8365mb_d_vlan_port_get_pvid(struct realtek_priv *priv, int port,
+				   u16 *pvid)
+{
+	u32 data;
+	int ret;
+
+	ret = regmap_read(priv->map, RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
+			  &data);
+	if (ret)
+		return ret;
+
+	*pvid = data & RTL8365MB_D_VLAN_PVID_CTRL_MASK;
+	return 0;
+}
+
+/**
+ * rtl8365mb_d_vlan_pvid_port_set() - Configure a port's PVID as a raw VID
+ * written to its dedicated register (family D)
+ * @ds: DSA switch instance
+ * @port: port index
+ * @vid: target VID
+ * @extack: netlink extended ACK for error reporting
+ *
+ * Reads back the previous PVID and frame filter first so both can be
+ * restored if enabling the new PVID fails partway through, matching the
+ * rollback behavior of the family C implementation.
+ *
+ * Context: Can sleep. Must be called with &priv->vlan_lock held.
+ * Takes and releases &priv->map_lock.
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int rtl8365mb_d_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
+				   struct netlink_ext_ack *extack)
+{
+	enum rtl8365mb_frame_ingress prev_accepted_frame;
+	struct realtek_priv *priv = ds->priv;
+	u32 prev_pvid;
+	int rollback_ret;
+	int ret;
+
+	lockdep_assert_held(&priv->vlan_lock);
+
+	ret = regmap_read(priv->map, RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
+			  &prev_pvid);
+	if (ret) {
+		dev_err(priv->dev, "Failed to read current PVID\n");
+		return ret;
+	}
+	prev_pvid &= RTL8365MB_D_VLAN_PVID_CTRL_MASK;
+
+	ret = rtl8365mb_vlan_port_get_framefilter(priv, port,
+						  &prev_accepted_frame);
+	if (ret) {
+		dev_err(priv->dev, "Failed to get current framefilter\n");
+		return ret;
+	}
+
+	ret = rtl8365mb_d_vlan_port_write_pvid(priv, port, vid);
+	if (ret) {
+		dev_err(priv->dev, "Failed to set port PVID\n");
+		/* The write may have reached the chip before the transport
+		 * reported an error. Restore the previous value as a best-effort
+		 * operation.
+		 */
+		rollback_ret =
+			rtl8365mb_d_vlan_port_write_pvid(priv, port, prev_pvid);
+		if (rollback_ret)
+			dev_err(priv->dev,
+				"Failed to restore port PVID after write error: %pe\n",
+				ERR_PTR(rollback_ret));
+		return ret;
+	}
+
+	/* Changing accept frame is what enables PVID (if not enabled before) */
+	ret = rtl8365mb_vlan_port_set_framefilter(priv, port,
+						  RTL8365MB_FRAME_TYPE_ANY_FRAME);
+	if (ret) {
+		dev_err(priv->dev, "Failed to set port frame filter\n");
+		goto undo_pvid_write;
+	}
+
+	return 0;
+
+undo_pvid_write:
+	rollback_ret = rtl8365mb_d_vlan_port_write_pvid(priv, port, prev_pvid);
+	if (rollback_ret)
+		dev_err(priv->dev, "Failed to restore port PVID: %pe\n",
+			ERR_PTR(rollback_ret));
+
+	rollback_ret = rtl8365mb_vlan_port_set_framefilter(priv, port,
+							   prev_accepted_frame);
+	if (rollback_ret)
+		dev_err(priv->dev, "Failed to restore port frame filter: %pe\n",
+			ERR_PTR(rollback_ret));
+	return ret;
+}
+
+/**
+ * rtl8365mb_d_vlan_pvid_port_clear() - Remove a port's raw-VID PVID
+ * configuration (family D)
+ * @ds: DSA switch instance
+ * @port: port index
+ * @vid: VLAN VID for PVID
+ *
+ * Reads back the previous PVID and frame filter first so both can be restored
+ * if clearing the PVID fails partway through.
+ *
+ * Context: Can sleep. Must be called with &priv->vlan_lock held.
+ * Takes and releases &priv->map_lock.
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int rtl8365mb_d_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
+{
+	enum rtl8365mb_frame_ingress prev_accepted_frame =
+		RTL8365MB_FRAME_TYPE_ANY_FRAME;
+	struct realtek_priv *priv = ds->priv;
+	bool filtering;
+	u32 cur_pvid;
+	int rollback_ret;
+	int ret;
+
+	lockdep_assert_held(&priv->vlan_lock);
+
+	ret = regmap_read(priv->map, RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
+			  &cur_pvid);
+	if (ret) {
+		dev_err(priv->dev, "Failed to read current PVID\n");
+		return ret;
+	}
+	cur_pvid &= RTL8365MB_D_VLAN_PVID_CTRL_MASK;
+
+	/* Port is not using this VID as PVID. Nothing to remove. */
+	if (cur_pvid != vid)
+		return 0;
+
+	filtering = dsa_port_is_vlan_filtering(dsa_to_port(ds, port));
+
+	/* Changing accept frame is what really removes PVID. But only do
+	 * that if VLAN filtering is enabled.
+	 */
+	if (filtering) {
+		ret = rtl8365mb_vlan_port_get_framefilter(priv, port,
+							  &prev_accepted_frame);
+		if (ret) {
+			dev_err(priv->dev,
+				"Failed to get current framefilter\n");
+			return ret;
+		}
+
+		ret = rtl8365mb_vlan_port_set_framefilter(priv, port,
+							  RTL8365MB_FRAME_TYPE_TAGGED_ONLY);
+		if (ret) {
+			dev_err(priv->dev, "Failed to set port frame filter\n");
+			goto undo_set_framefilter;
+		}
+	}
+
+	ret = rtl8365mb_d_vlan_port_write_pvid(priv, port, 0);
+	if (ret) {
+		dev_err(priv->dev, "Failed to set port PVID to 0\n");
+		/* The write may have reached the chip before the transport
+		 * reported an error. Restore the previous value as a best-effort
+		 * operation.
+		 */
+		rollback_ret =
+			rtl8365mb_d_vlan_port_write_pvid(priv, port, cur_pvid);
+		if (rollback_ret)
+			dev_err(priv->dev,
+				"Failed to restore port PVID after clear error: %pe\n",
+				ERR_PTR(rollback_ret));
+		goto undo_set_framefilter;
+	}
+
+	return 0;
+
+undo_set_framefilter:
+	if (filtering) {
+		rollback_ret = rtl8365mb_vlan_port_set_framefilter(priv, port,
+								   prev_accepted_frame);
+		if (rollback_ret)
+			dev_err(priv->dev,
+				"Failed to restore port frame filter: %pe\n",
+				ERR_PTR(rollback_ret));
+	}
+	return ret;
+}
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.h b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
index 62ee59c..a5d4906 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.h
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
@@ -34,6 +34,15 @@ int rtl8365mb_c_vlan_port_reset_pvid(struct realtek_priv *priv, int port);
 int rtl8365mb_c_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
 				   struct netlink_ext_ack *extack);
 int rtl8365mb_c_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid);
+int rtl8365mb_d_vlan_port_get_pvid(struct realtek_priv *priv, int port,
+				   u16 *pvid);
+int rtl8365mb_d_vlan_port_reset_pvid(struct realtek_priv *priv, int port);
+int rtl8365mb_d_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
+				   struct netlink_ext_ack *extack);
+int rtl8365mb_d_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid);
+
+int rtl8365mb_vlan_4k_port_is_member(struct realtek_priv *priv, int port,
+				     u16 vid, bool *member);
 
 int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port,
 				 u16 *pvid);
--
2.53.0

