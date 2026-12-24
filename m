Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117398;
	b=UeMBjssmlPUsLSFQI9+lxW8WDxthswQdUwdJKIW4aiLvODw4TxUnW9X7GfXR6HTobfbm
	 cqbU1O07xGGotevrN1+w7vrpMVB6JmqxbVzXuHADDRirJSajTbNdQPQy7pDc2J0Pl1d7H
	 KSF53VANJju8Iy6T7+mbxQocXUmDNnJbQ41Erp00ChFTkSvVn0prBKBGXWXNOejQFArb5
	 haYHwmEFlHkIv+ucdo8dGqW0Envuxoc09jzBXNN9wNKQrJeZvsVf0xHTTz2SLLfcWH40M
	 YGNvRTsGt8ZNbO5LBgFQROHDrH/DOtPP+2SXGgKTlNg8gY7QGvavjDdvTxOExXZ6Zlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bUXCI023nLsyi7C+4lAbyY3KTF8hdowb6/ZlfmCt+MU=;
	b=ZlMbAYCLrsLRNC0jtP7asdZcC5cGAStnS5dzc+LEaUD6XWVjEz4vN/5Kiuiu/SJFStE9
	 C4U1KdVozWx/UN/F5TEoJSQUYDcPRq+yLxkOhcxGqtiPZJgbrRgBGQ5TyYGak9hEozY6W
	 IebX616eBb8gCZ3buEKPdqdY463jivGjZa35lfbdH46dEYl/chl0lTi/HkX4OOdwz5DIp
	 VFzCpi5D3SajH6fBslT1M0AJAiGmw0Y9MIh76gXK3xyrCSr0xhZyAtpb8SJcqhFGhLHbL
	 uB1wmPwUFPXO5D9PZHsTcbfCP3S3C2RVeY7e4lDPl5g/U8B1Vpe1zKROHcbbF5FxBgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlffDsTq;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E30606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlffDsTq
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f59c999af7so21779325ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:03:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798117397; x=1798722197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bUXCI023nLsyi7C+4lAbyY3KTF8hdowb6/ZlfmCt+MU=;
        b=GlffDsTqjVVrHYZ59IHrcSco3wGB5YZaLPrUJC46UjSslwq3TftnEI1PvzXto1/9Oi
         riZaPZF00T0xFZ8vPtyK+2Wk+ldh85STvLcV2trruUbddfiQa/erGSq3ek4Z2qUB1gMl
         Cy83wYiX2lUR/Wgq6soxJD/bMRCgolM2o0w5fSsgNKxQc56nRWAUrYVejiYCn3q8ecC8
         kxcmafHW5J0tlYfCDq/s6BIrrxYjVVYpbiGeIRexe5ryKuamAnsmGjXXp13i6/KrGzBe
         +kKIE97D3RDytmtvj5kSTKPAp+GZ/G3sMwmP8XYdUewJVwlXq32XwcRzw/iolxvFASOJ
         n7PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117397; x=1798722197;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bUXCI023nLsyi7C+4lAbyY3KTF8hdowb6/ZlfmCt+MU=;
        b=DWuHSkaMPbCnFeGZ40tSlOkQsffLuQvV6p28XPnI5yrhkdULSdwNijqh/J+aSf31C4
         x9gHCkqnG3Nj0t9BHUcQHhPRmapJ0lIFstaAoc/Dls7Rzl+uHDyjwE47vdGpO1vdRKEr
         EeWcirRis7EON/feS682KSe0ZYOcCIqYTZ/ccO+dihr9lmmY9ffHbs818Qm8EQYvpo9A
         iGnzwSxtT0yDqMX3ZU8Tw5Ke4z4xPytNrce9Ua5zdCmn5g1n0yTk2D9hseGDOetpVPlv
         9Ora/8NKrQo3zVGGINNqHUmLtuiqJSERJ1iN98txgbAwxWIbHyUAhbWZFW0W2pSk+2Sr
         USHQ==
X-Forwarded-Encrypted: i=1; AL+hErE1LC+I50dRmZMP/L02BBYjeejVneqJnWptPkbRebAKY9BaN3y8gNRDADzh9BkCOeR1qEROrsODzr1MbJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxHR1KiL9nF+2DPbCj500sPTmFYouMtxvAVrFd8dXEuQbV1bG4
	grlN1wmmVtaCAKhuz44i2Vi3kv2PsW8gNEeHHF5ns9CyyEah0QeksLYf
X-Gm-Gg: AZFdTZeQLdU4Za+rTOunAlKs443rcuUogZPKItlWvPjTh7BedmH7mmxvyvbOaNak/yk
	ZkiCyVRnrgjR3Cmt0GZ87qb4xVhQnVvFHNeM7Qwd3N+WLXBDuwGoehcpCTG5Y2a+LKpcOeO2oXq
	He0lACCTNjKZvidwc+cO8cnc+ZddUhiR/SDgQ4e3Nfl8X4I4dLFQhVf0If0+NbsYpbbgw4G4NDd
	ilNEmlHAOaTrmpP8Z0zRLmeD5DG+Nk2XcjMDU2R/9sQ6w0CFffRb3rog1J6Tcvm3Yhr1S5ucGKW
	GuMvPEcuzenqthQJVQg9ega6js/Xzu6d0NxSBckKPYSKwP+RR+H6LT6c1y7pWjjC6gXTOdmUznE
	ZDD+2E57sTRjy96UBd6FRqQ34b+KLq90PwCsv6q34lgxGvohpoj+Cd4OSGWMkN1YwKrj8ylD9lZ
	DjShWca4esbHlBg4dp8lG8aBLEFfkg4CZgSXi6hnB4Ap+fr3M18zMqVEwWw0fHEXr1omebiPgsc
	vpM92xhkeSgnhK7UX7RLJdbKB4ZeTUOv9Kh78oKK5gtKZuJznSshTFW3P8ZURXtjfiJR7Wg4jyL
	8V6N4oCSGPq9biGi5BW6Rco0/RcVE8pu1KJL6h+VaTEppOdBJwMM
X-Received: by 2002:a17:902:ce01:b0:2f5:3364:727a with SMTP id d9443c01a7336-2f7722e76camr70488615ad.17.1798117397143;
        Thu, 24 Dec 2026 05:03:17 -0800 (PST)
Received: from bima-laptop ([182.253.251.165])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm115926545ad.67.2026.12.24.05.03.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:03:16 -0800 (PST)
From: bimskttt <bimatokyo@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kaden Berger <kadenb816@gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Fix bass speakers on HP Spectre x360 14-ea (103c:89da)
Date: Thu, 24 Dec 2026 20:02:54 +0700
Message-ID: <20261224130254.101225-1-bimatokyo@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The HP Spectre x360 14-ea (PCI SSID 103c:89da, codec SSID 103c:89db)
is currently mapped to ALC245_FIXUP_HP_SPECTRE_X360_EU0XXX. That
fixup sets up the treble (0x14) and bass (0x17) speaker pins
correctly, but it assumes CS35L41 amplifiers. This machine has no
CS35L41: its bass speaker amp is enabled by toggling GPIO0, as on
the other Spectre x360 14 models using ALC245_FIXUP_HP_X360_AMP.
As a result, only the treble speakers above the keyboard play, and
the bottom (bass) speakers stay silent.

Forcing model=alc245-hp-x360-amp makes the bass speakers work, but
then pin 0x14 keeps its BIOS default (unconnected), so the treble
speakers go silent.

Add a fixup that applies the EU0XXX pin configuration and DAC
routing, then chains to ALC245_FIXUP_HP_X360_AMP, and use it for
103c:89da. Both speaker pairs now work, including after runtime
suspend/resume of the codec.

The code and this changelog were largely written with Claude, an AI
assistant from Anthropic; the result was tested on real hardware as
described below the cut line.

Fixes: 50a098e3e9b1 ("ALSA: hda/realtek: Add quirk for HP Spectre 14t-ea100")
Signed-off-by: bimskttt <bimatokyo@gmail.com>
---
Testing, on an HP Spectre x360 14-ea1xxx:
- Runtime tested on 7.3.x only, with the fixup forced through
  hda_model=alc245-hp-spectre-x360-ea: both speaker pairs play, and the
  bass speakers keep working after the codec runtime suspends.
- NOT tested: automatic selection through the 103c:89da quirk entry.
- This version is rebased on sound.git for-next. alc269.c builds
  without W=1 warnings against 7.3.9 headers, but this version has not
  been booted.

Kaden: 103c:89da was mapped to EU0XXX based on your 14t-ea100 report,
so this changes the behaviour on your machine too. Could you test it?
If some units with this SSID do have CS35L41 amps, a different match
is needed (e.g. on the codec SSID, 103c:89db here). I found no CS35L41
on I2C/SPI on my unit.

 sound/hda/codecs/realtek/alc269.c | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4914343ea..cfea979bc 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4146,6 +4146,29 @@ static void alc245_fixup_hp_spectre_x360_eu0xxx(struct hda_codec *codec,
 	alc245_fixup_hp_gpio_led(codec, fix, action);
 }
 
+/*
+ * HP Spectre x360 14-ea (PCI SSID 103c:89da): same speaker pins as the
+ * 14-eu0xxx, but no CS35L41 amps; the bass speaker amp is enabled by
+ * toggling GPIO0 (ALC245_FIXUP_HP_X360_AMP, chained below).
+ */
+static void alc245_fixup_hp_spectre_x360_ea(struct hda_codec *codec,
+					    const struct hda_fixup *fix, int action)
+{
+	static const struct hda_pintbl pincfgs[] = {
+		{ 0x14, 0x90170110 }, // top/treble
+		{ 0x17, 0x90170111 }, // bottom/bass
+		{ }
+	};
+	static const hda_nid_t conn[] = { 0x02 };
+
+	if (action == HDA_FIXUP_ACT_PRE_PROBE) {
+		snd_hda_apply_pincfgs(codec, pincfgs);
+		snd_hda_override_conn_list(codec, 0x17, ARRAY_SIZE(conn), conn);
+	}
+
+	alc245_fixup_hp_mute_led_coefbit(codec, fix, action);
+}
+
 /* some changes for Spectre x360 16, 2024 model */
 static void alc245_fixup_hp_spectre_x360_16_aa0xxx(struct hda_codec *codec,
 					  const struct hda_fixup *fix, int action)
@@ -4738,6 +4761,7 @@ enum {
 	ALC256_FIXUP_ACER_HEADSET_MICMUTE_LED,
 	ALC256_FIXUP_HEADPHONE_AMP_VOL,
 	ALC245_FIXUP_HP_SPECTRE_X360_EU0XXX,
+	ALC245_FIXUP_HP_SPECTRE_X360_EA,
 	ALC245_FIXUP_HP_SPECTRE_X360_16_AA0XXX,
 	ALC245_FIXUP_HP_ZBOOK_FIREFLY_G12A,
 	ALC285_FIXUP_ASUS_GA403U,
@@ -7461,6 +7485,12 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc245_fixup_hp_spectre_x360_eu0xxx,
 	},
+	[ALC245_FIXUP_HP_SPECTRE_X360_EA] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc245_fixup_hp_spectre_x360_ea,
+		.chained = true,
+		.chain_id = ALC245_FIXUP_HP_X360_AMP
+	},
 	[ALC245_FIXUP_HP_SPECTRE_X360_16_AA0XXX] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc245_fixup_hp_spectre_x360_16_aa0xxx,
@@ -8166,7 +8196,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x89c6, "Zbook Fury 17 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x89ca, "HP", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
 	SND_PCI_QUIRK(0x103c, 0x89d3, "HP EliteBook 645 G9 (MB 89D2)", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
-	SND_PCI_QUIRK(0x103c, 0x89da, "HP Spectre x360 14t-ea100", ALC245_FIXUP_HP_SPECTRE_X360_EU0XXX),
+	SND_PCI_QUIRK(0x103c, 0x89da, "HP Spectre x360 14t-ea100", ALC245_FIXUP_HP_SPECTRE_X360_EA),
 	SND_PCI_QUIRK(0x103c, 0x89e7, "HP Elite x2 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x89f6, "HP Pavilion 15-eg2xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x89fa, "HP Pavilion Aero Laptop 13-be1xxx", ALC287_FIXUP_HP_GPIO_LED),
@@ -9319,6 +9349,7 @@ static const struct hda_model_fixup alc269_fixup_models[] = {
 	{.id = ALC255_FIXUP_XIAOMI_HEADSET_MIC, .name = "alc255-xiaomi-headset"},
 	{.id = ALC274_FIXUP_HP_MIC, .name = "alc274-hp-mic-detect"},
 	{.id = ALC245_FIXUP_HP_X360_AMP, .name = "alc245-hp-x360-amp"},
+	{.id = ALC245_FIXUP_HP_SPECTRE_X360_EA, .name = "alc245-hp-spectre-x360-ea"},
 	{.id = ALC295_FIXUP_HP_OMEN, .name = "alc295-hp-omen"},
 	{.id = ALC285_FIXUP_HP_SPECTRE_X360, .name = "alc285-hp-spectre-x360"},
 	{.id = ALC285_FIXUP_HP_SPECTRE_X360_EB1, .name = "alc285-hp-spectre-x360-eb1"},
-- 
2.56.1
