Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041862;
	b=Y7qvesetrjhy9hCiE6FpoaRvUf+cU15XpkKw8Xu/p5XFUXQ+iAFd7ZmvlXyVQOBBZQN5
	 kAPz04+/20gyKTvhlyGGERwl3k4iX/VTlGOOnE1c3w27rKz5dl5W+Liw/IfX9mECwG1Vx
	 dkXAa8hvZAlb0zAgLCp4aDt71WA1v8BZD0nf3lrocKx0EYN0752pVfnLb857BoqXbEPAg
	 e1bPvOcdoZbRt2Ff4wauVy9GjAvamIexU1AYeS4gM+a0UdHg7EP+4ycrJ7Zh9deaDbFqQ
	 0L8B3s4n7xLbBMInBstcPkAvSuiaI93C/qhUJu6BL1QgQ33OsEhBDwzBCRg5qBFTXpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5aJ3KM5p28s8ZnwAmBhB+8h+hC9T2LM5+XGZ/GJdIBQ=;
	b=Z7ZUxv4XBzBekXkewxgGuef0Ep4i9SEknHY+7GdVYNZ7Q40bppBCkWwr+xReZUet2Cda
	 NYxwTGx7lIC8kYFh0Qi1QeKXFWZHT7oTZpOBgNOK3us/T2u4/mZGZbl3DUzj6421dnCuo
	 GGpP3I1ZA9dhPFl7X0sQGfymY0rPdYxEFdl/e3ZoriEVCcWNk7mt96Czdjyv+Lgw6208M
	 SgNsM0iMCfYVPjD8uz91ZOSUi2N6PoXDGRq6VjVCALDNAPzMwJTer85Uemrz9/0rasI71
	 9f1PoZAJxXz8K7aHOnzOpweJg6Eg58lhYf9Y1Lj50SzX5zCHtQhyQMvnuUXsEOcLjBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KHE8sp/w";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8708606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8708606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHE8sp/w
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so18618225e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798041860; x=1798646660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5aJ3KM5p28s8ZnwAmBhB+8h+hC9T2LM5+XGZ/GJdIBQ=;
        b=KHE8sp/wI2zRFkGbEYjt0bctthd0iBEuvGWm6fDAtsuqEL0Jcu3wMVP4+Vq4TK3ozF
         v1bY6mukGPBdxNCsCmztRxy6brRJ9dhOItLmJMf8eFyikjyeKQ4t/horFX+zBIAdNCEb
         Pony7bYSy8QEgNUnqY0akGjdALfF0FwWFoOdnzu4Vi1bQZKcElDw17YmUx0VrBQ1l5SY
         cxF+T5T8uS+RzTJuCek6qF+7HUrUFQMJxkcsNE00Ckwm0FY/W/f/7zvBHM7rKBgw6hPW
         10xoQby7IYltguqpVOnJYprwtgdfthhq+MxWpjlpfwp6UfqwO9m2UR4aNGg3Y9LZ6eeP
         3i3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041860; x=1798646660;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5aJ3KM5p28s8ZnwAmBhB+8h+hC9T2LM5+XGZ/GJdIBQ=;
        b=B2G83DnmJExPz2gjMfvjV+aLdLiL/yqDIe/rzgkICxXXEmhmPvhXPbHOOrjgy5pDAs
         bkpBae4UlpbyCj1pQKEsi7fHMwkArWmT16j8pU1yy/KKhy3CsHvQn3WAfFOkVTiTp6MG
         XVYhuaUwK9Fnjnj3ymHc6NzUs8EYnI82kdLHmRpqKUeIdxQtcfMrbex5RuJNOLuZtyLr
         8nZJWWF8Q6hnbzJBnFXTppT9NIARXS624aeIbQNOnfH9eUGAqntsvTisaQMsVqiC55yS
         DTyzYG+CG+9qHrvYBkWmwOxoxTzqa4NGZ9cw1GK25QGxjsoP2A4p/XkCe48koax3CzS2
         4zLA==
X-Forwarded-Encrypted: i=1; AL+hErEbPpNbq3dXXic3eFj7CXaJykdPFVsFMsyZ8Q4Mvx/iFyxX2pQ1eRNSDeyCPUIk4zUZaF9yB8EglepsViA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR5unORK/oHq58IeAUdQD64nGYDyHUkJktnUpbN2FRL16kGe7w
	9a5apNeChSq9ce19orye6sfU13Ao2O1IG1G4BD/kIwb3ZVpkaxCj+WI5
X-Gm-Gg: AZFdTZdesVEvJ0Kesw0l2Lw3B8OjNIREerdPdYJv2yFIQ4OBwUVyh9c7/xWKPNK3hI6
	fZ+cmbUtHXzydwEjpKiitEYKpwr+vzTKQl6RpJ8SvghfSb9tLtiOKcF2jYGTBT04ffdEx+FI7OG
	0CJpUx1XtyRhIAHuq6WF6vGmwldNy+HScwPwXOu7jdOqKWSk5zXseUmhizVtK6lB6u4eS1KeW3r
	NLyLeBPa/t/QerTgTg61IqwxgzNLes3c+qVEyZ4XZj/wbNM6uZfMY8CZq0zQdnFFuD3ZTxHW78O
	L4+OC4dosnsXrjuQmj9rBxpQOTf4qxMESYCcbofjsBWtlIllYzjEh7v4fcugsnE7ZSNDyp0LkFO
	LHhFfpCq56sm0y93Qph8XR7OjoeMWv6vaLu+JQO3MSMa24p84W405dUXY1fyG6O0sFjj5geB9G5
	g1d5Kuq/y8riTXvqHBH7tagRmFsAcfUhb+SWMPpE/N7dJAfsbvqU/O/UpK/bQ2RYQHcmUhIlOKA
	K9uAze3jYry9u3+ipCAkN5s54Bgr41C58oRNNak3xPd/Ojzo4w2ajYWQXv2EYJ9kFar+e/+Kz49
	CD9H+769+8iouVhc+rCXrVNM7zb1fKb+xIm6GE2oSd0CL+6YWUqo2oGzew09iIX+KwlxV7/RAiK
	R4cDuJ+j5NZEItOHWjz8KjsZaA5WaYSBLxHBKHF8=
X-Received: by 2002:a05:600c:3ba7:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdcf8b92e8mr112788575e9.10.1798041860131;
        Wed, 23 Dec 2026 08:04:20 -0800 (PST)
Received: from MarcoLenovo (p200300e2671721007da7a1f123d1852f.dip0.t-ipconnect.de. [2003:e2:6717:2100:7da7:a1f1:23d1:852f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm309510485e9.11.2026.12.23.08.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:04:19 -0800 (PST)
From: Marco Lents <lentsmarco@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Enable the subwoofers on Lenovo Yoga C930
Date: Wed, 23 Dec 2026 17:03:04 +0100
Message-ID: <20261223160304.13588-1-lentsmarco@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The Lenovo Yoga C930 (81C4, codec SSID 17aa:3812) has two subwoofers next
to its regular speakers.  They stay silent because nothing sets up the two
smart amps that drive them.

The amps, one per subwoofer, sit at addresses 0x31 and 0x32 behind the I2C
master of the ALC298 codec and are programmed through coefs 0x22-0x26,
similar to the Samsung laptops with this codec.  The audio comes from pin
0x17, which the BIOS marks as not connected.  The codec only feeds the
amps while the config default register of that pin, in the hardware and
not just in the driver, says that it is a built-in speaker.

Add a fixup that corrects the pin config, programs the amps and routes the
subwoofers to DAC 0x02 and the regular speakers and the headphones to DAC
0x03.  The regular speakers sound muffled on DAC 0x02.  Rename the two DAC
volumes as alc285_fixup_thinkpad_x1_gen7() does, so that sound servers
only use the Master volume and don't turn the subwoofers down.

The amp settings were recorded from the Windows driver (Realtek
6.0.1.8472) running in a VM with the audio device passed through, by
logging the CORB in QEMU.  The registers fit the Maxim MAX98373: 82 of the
84 that Windows writes are defined in sound/soc/codecs/max98373.h.  The
chip was not identified by reading its revision ID or by opening the
laptop.  59 of the recorded values equal the defaults listed in
max98373-i2c.c, so reset the amps and write only the 20 settings that
differ.  Left out are two readback registers and what looks like access to
a test register (0x21ff, 0x2180).  The values select I2S at 48 kHz, other
rates were not tested.

Windows runs both DACs at the same level, too, but adds an equalizer in
software.  Without it the sound is rather heavy in the low mids.

Tested on a Yoga C930 with kernel 6.18.63 and the AVS driver: cold boot,
playback, headphone plug and unplug, suspend and resume.  Volume control
and playback after a pause were tested with an earlier version of this
patch that wrote all recorded registers.  Not tested with snd_hda_intel.

The analysis tooling, the code and this description were written with
Claude Code (claude-opus-5-6) in a long interactive session; I ran all
tests on the hardware and judged the results by ear.

Signed-off-by: Marco Lents <lentsmarco@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 120 ++++++++++++++++++++++++++++++
 1 file changed, 120 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4914343..7aa5068 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -2289,6 +2289,120 @@ static void alc298_lg_gram_style_init_amps(struct hda_codec *codec)
 	spec->gen.pcm_playback_hook = alc298_lg_gram_style_playback_hook;
 }
 
+/* Lenovo Yoga C930: the two subwoofers are driven by two smart amps behind the
+ * codec's I2C master, fed by pin 0x17.  They match the MAX98373, see
+ * sound/soc/codecs/max98373.h.  The values were recorded from the Windows
+ * driver; only those that differ from the chip's defaults are set here.
+ */
+static void alc298_yoga_c930_write_amp(struct hda_codec *codec,
+				       unsigned short reg, unsigned short val)
+{
+	int i;
+
+	alc_write_coef_idx(codec, 0x23, reg);
+	alc_write_coef_idx(codec, 0x24, 0);
+	alc_write_coef_idx(codec, 0x25, val);
+	alc_write_coef_idx(codec, 0x26, 0xb011);
+
+	/* reads back 0xf011 while the transfer is running */
+	for (i = 0; i < 20; i++) {
+		if (alc_read_coef_idx(codec, 0x26) != 0xf011)
+			return;
+		usleep_range(100, 200);
+	}
+	codec_dbg(codec, "yoga_c930: amp write 0x%04x timed out\n", reg);
+}
+
+static void alc298_yoga_c930_init_amps(struct hda_codec *codec)
+{
+	static const unsigned short init_seq[][2] = {
+		{ 0x2024, 0xc4 }, /* PCM format: I2S, 32 bit slots */
+		{ 0x2028, 0x85 }, /* speaker path 48 kHz, I/V sense 24 kHz */
+		{ 0x202a, 0x01 }, /* second input of the mono mix: channel 1 */
+		{ 0x202b, 0x01 }, /* PCM input on */
+		{ 0x202c, 0x01 }, /* PCM output (I/V sense) on */
+		{ 0x203d, 0x04 }, /* digital volume */
+		{ 0x203e, 0x04 }, /* speaker path gain */
+		{ 0x203f, 0x03 }, /* DSP config, DC blocker on */
+		{ 0x2046, 0xa7 }, /* I/V sense filters */
+		{ 0x2047, 0x03 }, /* I/V sense on */
+		{ 0x2052, 0x10 }, /* supply voltage measurement: filter */
+		{ 0x2056, 0x01 }, /* supply voltage measurement: on */
+		{ 0x20d1, 0x0a }, /* dynamic headroom tracking: config */
+		{ 0x20d3, 0x0b }, /* dynamic headroom tracking: release */
+		{ 0x20d4, 0x01 }, /* dynamic headroom tracking: on */
+		{ 0x2043, 0x01 }, /* speaker amp on */
+		{ 0x20ff, 0x01 }, /* chip on */
+	};
+	static const struct {
+		unsigned short addr;
+		unsigned short tx_hiz;	/* 0x2020: I/V sense slot in use */
+		unsigned short tx_src;	/* 0x2022: I/V sense source */
+		unsigned short mix;	/* 0x2029: channel to play */
+	} amps[] = {
+		{ 0x31, 0xfd, 0x11, 0x40 },
+		{ 0x32, 0xfe, 0x00, 0x00 },
+	};
+	int i, j;
+
+	for (i = 0; i < ARRAY_SIZE(amps); i++) {
+		alc_write_coef_idx(codec, 0x22, amps[i].addr);
+		alc298_yoga_c930_write_amp(codec, 0x2000, 0x01); /* reset */
+	}
+	usleep_range(10000, 11000);
+
+	for (i = 0; i < ARRAY_SIZE(amps); i++) {
+		alc_write_coef_idx(codec, 0x22, amps[i].addr);
+		alc298_yoga_c930_write_amp(codec, 0x2020, amps[i].tx_hiz);
+		alc298_yoga_c930_write_amp(codec, 0x2022, amps[i].tx_src);
+		alc298_yoga_c930_write_amp(codec, 0x2029, amps[i].mix);
+		for (j = 0; j < ARRAY_SIZE(init_seq); j++)
+			alc298_yoga_c930_write_amp(codec, init_seq[j][0],
+						   init_seq[j][1]);
+	}
+}
+
+static void alc298_fixup_lenovo_yoga_c930(struct hda_codec *codec,
+					  const struct hda_fixup *fix, int action)
+{
+	static const struct hda_pintbl pincfgs[] = {
+		{ 0x17, 0x90170141 }, /* subwoofers */
+		{ }
+	};
+	static const hda_nid_t conn[] = { 0x0c, 0x0d }; /* exclude 0x06 */
+	/* The subwoofers need DAC 0x02 for themselves: the speakers sound
+	 * muffled on it.  Speakers and headphones share DAC 0x03.
+	 */
+	static const hda_nid_t preferred_pairs[] = {
+		0x14, 0x03, 0x17, 0x02, 0x21, 0x03, 0
+	};
+	struct alc_spec *spec = codec->spec;
+
+	switch (action) {
+	case HDA_FIXUP_ACT_PRE_PROBE:
+		snd_hda_apply_pincfgs(codec, pincfgs);
+		snd_hda_override_conn_list(codec, 0x17, ARRAY_SIZE(conn), conn);
+		spec->gen.preferred_dacs = preferred_pairs;
+		break;
+	case HDA_FIXUP_ACT_BUILD:
+		/* Unique names, so that sound servers leave the two DACs alone
+		 * and use only the Master volume, see
+		 * alc285_fixup_thinkpad_x1_gen7()
+		 */
+		rename_ctl(codec, "Front Playback Volume", "DAC1 Playback Volume");
+		rename_ctl(codec, "Bass Speaker Playback Volume", "DAC2 Playback Volume");
+		break;
+	case HDA_FIXUP_ACT_INIT:
+		/* the codec feeds the amps only if 0x17 is a built-in speaker
+		 * in its own config register, not just in the driver's
+		 */
+		snd_hda_codec_write(codec, 0x17, 0,
+				    AC_VERB_SET_CONFIG_DEFAULT_BYTES_3, 0x90);
+		alc298_yoga_c930_init_amps(codec);
+		break;
+	}
+}
+
 static void alc298_fixup_samsung_amp_v2_2_amps(struct hda_codec *codec,
 				const struct hda_fixup *fix, int action)
 {
@@ -4678,6 +4792,7 @@ enum {
 	ALC287_FIXUP_LEGION_S7_15IMH05_AMP,
 	ALC287_FIXUP_YOGA7_14ITL_SPEAKERS,
 	ALC298_FIXUP_LENOVO_C940_DUET7,
+	ALC298_FIXUP_LENOVO_YOGA_C930,
 	ALC287_FIXUP_LENOVO_YOGA_BOOK_9I,
 	ALC287_FIXUP_LENOVO_YOGA_PRO7,
 	ALC287_FIXUP_LENOVO_XPAD_HEADSET_JACK,
@@ -7077,6 +7192,10 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC269_FIXUP_HEADSET_MODE,
 	},
+	[ALC298_FIXUP_LENOVO_YOGA_C930] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc298_fixup_lenovo_yoga_c930,
+	},
 	[ALC298_FIXUP_LENOVO_C940_DUET7] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc298_fixup_lenovo_c940_duet7,
@@ -8870,6 +8989,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	HDA_CODEC_QUIRK(0x17aa, 0x38d6, "Lenovo Yoga Pro 9 16IMH9", ALC287_FIXUP_TAS2781_I2C),
 	HDA_CODEC_QUIRK(0x17aa, 0x3855, "Legion 7 16ITHG6", ALC287_FIXUP_LEGION_16ITHG6),
 	SND_PCI_QUIRK(0x17aa, 0x3811, "Legion S7 15IMH05", ALC287_FIXUP_LEGION_S7_15IMH05_AMP),
+	HDA_CODEC_QUIRK(0x17aa, 0x3812, "Lenovo Yoga C930", ALC298_FIXUP_LENOVO_YOGA_C930),
 	SND_PCI_QUIRK(0x17aa, 0x3813, "Legion 7i 15IMHG05", ALC287_FIXUP_LEGION_15IMHG05_SPEAKERS),
 	SND_PCI_QUIRK(0x17aa, 0x3818, "Lenovo C940 / Yoga Duet 7", ALC298_FIXUP_LENOVO_C940_DUET7),
 	SND_PCI_QUIRK(0x17aa, 0x3819, "Lenovo 13s Gen2 ITL", ALC287_FIXUP_13S_GEN2_SPEAKERS),
-- 
2.54.0

