Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376866;
	b=pAa0XGvdOe0ZB9MjbXDiJyrP3AOVudH5zFyHfg1EHxBAK1//UK7LeaP0nzF9XLAm+yko
	 xlXtZIhD8yO4KSEbNz0TAZvdlubQ5M0LerkbHqiBJK3MmUU3km0OOI6CFCNs4iQ36var3
	 97kgeflSmfQFmlg+veEhnwyZfyRrhkJJIohAJs17VOnf1KRr/vgBpo0lafMf+LXRsLT8Q
	 NTuDVvxWuHdc2thRUHvHATF5XZC33gl15iRulD/AKigk9pu+P2OQoPyKWOaWiyuy8oXN/
	 M2L10Df7onBa15qSicWkhGq8Px7ikBlsqySC0/AbRpPma7Mvbf5lG6pTkctb1LCFKoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W13WKZzdfa/3xoZJT0TAU6qLiQ+ZztgPIQvQfRrB6TE=;
	b=ZeL4y2bHHR2+c6hXoOHKFel9hWjz//SQnErGwC4B7sY6swiRU4aYZmI8qrAVhJWN3XJN
	 /9sUvOLG/qCfzZBeKv9sml0AXUdcR8+vVizU8nvcpa/7BsdPYGBJF83X5uw4dIJr7DivU
	 eUlm++TPaGYnry3yvV/9viQZA7CdtQXLebstKIAgpjO/B5/+s/QULmgV+jtzaBMl/YSeC
	 yHZDq30r5ZFMbtNJHpja9jmELUJIPScN+YxyRQQz8MuLh+zP/YAOaRMvM8hMRow4DjSC6
	 QDKs10Z6kO+mKq9g+hCF04dLi0bREJEXYK55ahgR+lAxAdbT8N7L2f3kSs1qyKYS7yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWHyVe82;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AC0606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWHyVe82
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so334723f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376864; x=1797981664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W13WKZzdfa/3xoZJT0TAU6qLiQ+ZztgPIQvQfRrB6TE=;
        b=pWHyVe82ax1tt8QIRQmyaJ8e3eMdyzGhwHW2oUeSD6Kfa+6tArWoYUjsD7kFnvVDsZ
         9Zofx0m1XOtIlZsWQmsDcp25lf7B7XBTK7+yVNw9LoArMzk2yYO7UTdWIEAKC3/VPZmS
         EL29OOMOUbvPBg7DjeP7QEtHjkPAFUeHgO34BSyttOxfHizW1J+NKLUW9M/unn3ktjKb
         UVZxmjpJutyZbFqSELAajj4U7FTwMTyEnEyJ0w6lpGxVIT5WMLRxlKMASk3P41DK9VMH
         ltVqlUhXVNnm/eWWDnK7h32yF2r0co8Pv8BbLiWxDczDs/CtQi1v4hWzu8Wn2FKtuO+6
         luxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376864; x=1797981664;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W13WKZzdfa/3xoZJT0TAU6qLiQ+ZztgPIQvQfRrB6TE=;
        b=NoKVwUw/2eHyABDMhpuO3cAmuiZ4PbZ0FI/GTJNC7y+NJUINKaPE17kpYhqR0Fa7sJ
         2Ly4CYJ5dwUpDWORWn1uAXTxBqhYxBApVfzImCIlRINReYskMbvK9eGfn9kbSQo0sUzP
         9bDiZEH7m3I79azMlTc7xM1jOCNbKyfSqXWWTlCiDVNO23qyEVw18wDkgUbC5nwwZQPI
         i2JCnj6ojBo68ik3Jxmfak0+gdo7VCa1wbr+rzbsgaIJKV2f9TAyxTQDTmoz/KXMP0kd
         4lxt5kAlOfm7iW4lRQqbkcTgPFOLsit23krlVlg5k+0XmoDSDyxb08M1G10LlV7wOX0d
         z9lg==
X-Forwarded-Encrypted: i=1; AL+hErFyoVFowTGAch0V3o1CVSyage5GSTOFKpzcjRY2vmIlcNx9YM9nptNQxujzm3ub15yQ0FtmLBuWZ0XVKlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2tQltLLwqI2epsPSuuexO9gpuhZ68L/rbTjOJ3O+3qd2zXneP
	d8EUgN+qYRXhQ/fVIiqfhQfrmVbchuGqY47x+BkQ9RQPx4GO8baqojrH
X-Gm-Gg: AZFdTZeIQqYWFlzRAlfyeZfsruTQGh8MhgJdu5cvApWhNV3WMVNA/nNiWxzDIaAbG24
	REJSHX85LDCVnvZGIgMGU4aqVq7kBfc46OPtvdRl/Bd7A2j4iAO06XH1LAwEDR0KP5KRkxgDOuE
	2k7pWBFkbB/q4pIDqTpbiZjJEB/jHalVqjPZ9uRSXfD4sgeOHhrX4GlJoyaD2VpYIbKMqM57aRG
	rV02PNbv1Ib+dNiIBaIGRoJpwSs2mzCBr9hxhxnm7gq2D0aP5wK88cQ6r0lBRi3z58eq+W8M7Ci
	j4POysYQmZ0qNY8PhQN6TAzxqhMRM2QgusTo6iszefRAUtlpWDCbN+clfejikZ+ID/gEyCQIJZj
	Id8EGJhPtasXFdgsYUjOmUG2eCKlr8q0l6o1rzyGHw5zNH6CUuixrUHAuA8CIbjwAjK/Q/XQaCS
	CYa5Vo0RtjNRSN/TZQzcDs0MULblKRSM8dt3qOkriaLxX+gKC6RQzp/in7ps4yohETSk494Zkzn
	v2UY40IUJt7XdWpKMrzZD8mskgLb3Rq+luFjgHQ0dWwC6c2ft0LEO+CZIke0gBQJFp+siPDGF77
	CTnkBmSRphslsVA6aDLoZUzcWVnXcWHWQkpzET2y2wbrMkpxzlJPr/Gxe5lfRRFOKHjNVzeQoaA
	Fe2j5s6o2OMAOCZRx+30n8Gviyx/qdFs+7ZfsteZB6TPTTiQg3rvSmZdIrotsh08mWtp+Dm4mQy
	zPGoR3AEYI/Vdn6Gkr2SiueecyqsTRVtLZJvcmElfZj5zWBw==
X-Received: by 2002:a05:6000:4386:b0:4e8:c223:fad5 with SMTP id ffacd0b85a97d-4ea7f0a82c2mr627758f8f.22.1797376864181;
        Tue, 15 Dec 2026 15:21:04 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5ce08sm1502995f8f.21.2026.12.15.15.21.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:21:03 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Dmitriy Barabanov <qbarabanov@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH] ALSA: hda/conexant: Fix speaker and headphone on Huawei MateBook 16s
Date: Wed, 16 Dec 2026 00:21:01 +0100
Message-ID: <20261215232101.2409182-1-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the Huawei MateBook 16s (CREF-XX, PCI SSID 19e5:3e5f) with an SN6140
codec, the speaker is silent unless a headphone is plugged in, and with a
headphone plugged in the sound still comes out of the speaker only.

There are two reasons for this:

- The speaker pin 0x17 ignores its own connection select and follows the
  one of the headphone pin 0x16.  The speaker is therefore fed from the
  headphone DAC 0x10, which the ALSA UCM profile mutes as long as no
  headphone is plugged in.

- The headphone amp is enabled only while GPIO1 is driven low, but nothing
  sets up this GPIO.

Add a quirk that selects the output: DAC 0x11 in pin 0x16 for the speaker;
DAC 0x10, GPIO1 low and the speaker EAPD turned off for the headphone.

Do this in hp_automute_hook, because the ALSA UCM profile disables the
auto-mute mode and selects the output with the playback switches instead.
So follow these switches, too.  Otherwise there would be no sound when the
user selects the speaker while a headphone is plugged in.

The fixup for the MateBook 14 can't be reused, because it doesn't handle
GPIO1, so the headphone would remain silent.

The speaker is still audible for about 40 ms when a headphone is plugged
in, because the codec reports the jack late.

Tested with the SOF driver: boot and suspend/resume with and without a
headphone, plugging and unplugging it during playback, and selecting the
speaker while a headphone is plugged in.  Tested with snd_hda_intel: boot
with a headphone, suspend/resume, and plugging and unplugging it during
playback.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Dmitriy Barabanov posted a quirk for the same machine on 2026-12-13:
https://lore.kernel.org/linux-sound/20261213140220.40362-1-qbarabanov@gmail.com/

Compared to that one, this patch caches the connection select of pin
0x16, so that it survives a resume, keeps cx_init() from turning the
speaker EAPD on again, and follows the playback switches, so that it
also works when the auto-mute mode is disabled.

 sound/hda/codecs/conexant.c | 104 ++++++++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)

diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
index 5b5250043a50..376a05f5c152 100644
--- a/sound/hda/codecs/conexant.c
+++ b/sound/hda/codecs/conexant.c
@@ -43,6 +43,9 @@ struct conexant_spec {
 	unsigned int gpio_mute_led_mask;
 	unsigned int gpio_mic_led_mask;
 	bool is_cx11880_sn6140;
+
+	/* MateBook 16s specific */
+	snd_kcontrol_put_t *output_switch_put;
 };
 
 
@@ -315,6 +318,7 @@ enum {
 	CXT_FIXUP_ACER_SWIFT_HP,
 	CXT_FIXUP_HUAWEI_MATEBOOK_HP,
 	CXT_FIXUP_MATEBOOK14_SN6140,
+	CXT_FIXUP_MATEBOOK16S_SN6140,
 };
 
 /* for hda_fixup_thinkpad_acpi() */
@@ -888,6 +892,101 @@ static void cxt_fixup_matebook14_sn6140(struct hda_codec *codec,
 	cxt_mb14_route_unmute(codec);
 }
 
+/*
+ * Huawei MateBook 16s (SN6140): the speaker pin 0x17 ignores its own
+ * connection select and follows the one of the headphone pin 0x16, so only one
+ * of them can be used at a time.  The headphone amp works only while GPIO1 is
+ * driven low.
+ */
+static void cxt_mb16s_select_output(struct hda_codec *codec, bool hp)
+{
+	/* The pin control doesn't silence the speaker, only the EAPD does */
+	if (hp)
+		snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLENABLE, 0);
+
+	/* DAC 0x10 for the headphone, DAC 0x11 for the speaker */
+	snd_hda_codec_write_cache(codec, 0x16, 0, AC_VERB_SET_CONNECT_SEL,
+				  hp ? 0 : 1);
+	snd_hda_codec_set_gpio(codec, 0x02, 0x02, hp ? 0 : 0x02, 0);
+
+	/* Turned off by cx_suspend(), and not turned on by cx_init() */
+	snd_hda_codec_write(codec, 0x16, 0, AC_VERB_SET_EAPD_BTLENABLE, 0x02);
+	if (!hp)
+		snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLENABLE, 0x02);
+}
+
+static bool cxt_mb16s_dac_muted(struct hda_codec *codec, hda_nid_t nid)
+{
+	return snd_hda_codec_amp_read(codec, nid, 0, HDA_OUTPUT, 0) & HDA_AMP_MUTE;
+}
+
+/* Select the output that is switched on, or let the jack decide */
+static void cxt_mb16s_update_output(struct hda_codec *codec)
+{
+	struct conexant_spec *spec = codec->spec;
+	bool hp_muted = cxt_mb16s_dac_muted(codec, 0x10);
+	bool spk_muted = cxt_mb16s_dac_muted(codec, 0x11);
+
+	if (hp_muted == spk_muted ||
+	    (spec->gen.automute_speaker && spec->gen.hp_jack_present))
+		cxt_mb16s_select_output(codec, spec->gen.hp_jack_present);
+	else
+		cxt_mb16s_select_output(codec, spk_muted);
+}
+
+static void cxt_mb16s_hp_automute(struct hda_codec *codec,
+				  struct hda_jack_callback *jack)
+{
+	struct conexant_spec *spec = codec->spec;
+
+	snd_hda_gen_hp_automute(codec, jack);
+
+	/* Don't wait for user space to change the switches on jack events */
+	if (jack)
+		cxt_mb16s_select_output(codec, spec->gen.hp_jack_present);
+	else
+		cxt_mb16s_update_output(codec);
+}
+
+static int cxt_mb16s_switch_put(struct snd_kcontrol *kcontrol,
+				struct snd_ctl_elem_value *ucontrol)
+{
+	struct hda_codec *codec = snd_kcontrol_chip(kcontrol);
+	struct conexant_spec *spec = codec->spec;
+	int ret = spec->output_switch_put(kcontrol, ucontrol);
+
+	if (ret > 0)
+		cxt_mb16s_update_output(codec);
+
+	return ret;
+}
+
+static void cxt_fixup_matebook16s_sn6140(struct hda_codec *codec,
+					 const struct hda_fixup *fix, int action)
+{
+	struct conexant_spec *spec = codec->spec;
+	struct snd_kcontrol_new *kctl;
+	int i;
+
+	switch (action) {
+	case HDA_FIXUP_ACT_PRE_PROBE:
+		spec->gen.hp_automute_hook = cxt_mb16s_hp_automute;
+		/* The hook controls the EAPDs, cx_init() must not turn them on */
+		spec->dynamic_eapd = true;
+		break;
+	case HDA_FIXUP_ACT_PROBE:
+		/* Follow the switches, so that the user can select the output */
+		snd_array_for_each(&spec->gen.kctls, i, kctl) {
+			if (strcmp(kctl->name, "Headphone Playback Switch") &&
+			    strcmp(kctl->name, "Speaker Playback Switch"))
+				continue;
+			spec->output_switch_put = kctl->put;
+			kctl->put = cxt_mb16s_switch_put;
+		}
+		break;
+	}
+}
+
 /* ThinkPad X200 & co with cxt5051 */
 static const struct hda_pintbl cxt_pincfg_lenovo_x200[] = {
 	{ 0x16, 0x042140ff }, /* HP (seq# overridden) */
@@ -1149,6 +1248,10 @@ static const struct hda_fixup cxt_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = cxt_fixup_matebook14_sn6140,
 	},
+	[CXT_FIXUP_MATEBOOK16S_SN6140] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = cxt_fixup_matebook16s_sn6140,
+	},
 };
 
 static const struct hda_quirk cxt5045_fixups[] = {
@@ -1256,6 +1359,7 @@ static const struct hda_quirk cxt5066_fixups[] = {
 	SND_PCI_QUIRK_VENDOR(0x17aa, "Thinkpad/Ideapad", CXT_FIXUP_LENOVO_XPAD_ACPI),
 	SND_PCI_QUIRK(0x19e5, 0x3289, "Huawei Matebook", CXT_FIXUP_HUAWEI_MATEBOOK_HP),
 	SND_PCI_QUIRK(0x19e5, 0x329e, "Huawei MateBook 14", CXT_FIXUP_MATEBOOK14_SN6140),
+	SND_PCI_QUIRK(0x19e5, 0x3e5f, "Huawei MateBook 16s", CXT_FIXUP_MATEBOOK16S_SN6140),
 	SND_PCI_QUIRK(0x1c06, 0x2011, "Lemote A1004", CXT_PINCFG_LEMOTE_A1004),
 	SND_PCI_QUIRK(0x1c06, 0x2012, "Lemote A1205", CXT_PINCFG_LEMOTE_A1205),
 	SND_PCI_QUIRK(0x1d05, 0x3012, "MECHREVO Wujie 15X Pro", CXT_FIXUP_HEADSET_MIC),

base-commit: ad0d75422cd55b023025d1ab30000c152a1848ea
-- 
2.56.1

