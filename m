Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010491;
	b=QDLKrvXcH6eRODs8q9NEFwQ/LxVxj9jt/LhidfgzjG2ASsb5Ek1TvgcSU4EDqw12NJ2y
	 kdYPp+niQUv+zLf/gre3w8XgvqUzR7N4PwjiVMpyQb/rr3NKW9l5s2rLj5+6spX/qD6Zz
	 o9FqvsfBPPZH1E+u52l73MFGOpwIaRdTHgWJrSKSyKdOIHvg7RnxDt4yJJ8unYw6zW3oG
	 I6mZqDDDYaBz7YvvG8KGynQaaJFXfWpYOSyWRcWPeHi3d1NXBzzBFEw0y+OETk6tlSk39
	 GZyX2X6XazAR84iOXjP4KKwt6NTbmcdEelo6FPxNwCwpiXaLGaHa8w/8h30DMAd1T2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GgI1qJM0gQu9lb6/SFF/sQm7kSnyZh/UVGfvKAr1AfY=;
	b=iW16+xqg3sRjZsKaKAgG+FZyf8OWXvQwcws8aOQxazEduRwPCoFbbUPTd2T7i+s3MlKb
	 L1aHHbBukYqQLv/4NZzuoSdKNMLa4fsKaO9/ga7ZQo4rJo+/rl1Yf0m+lOxis2VGnGb2r
	 y8d0YgZEo80svTYXhtUIjV8ToZqSQb946ofp2rCTTugL7fV1/HVYtavA8/Z6zHC5qKO9L
	 Luv4J4CKZStYFk+tTSIjyLEPXjkjfUPltDD1d/LzX8oAERl5UwKet21ct9xpQfmW7EH9h
	 0kvqBLJDS/imIE0smZKp0dOhg/6vXJolZSAfQwCK9zcbxH2Id4eOnwBapSq+xdXJeQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcDuhOBR;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5137606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5137606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcDuhOBR
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so1130531b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:48:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796010490; x=1796615290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GgI1qJM0gQu9lb6/SFF/sQm7kSnyZh/UVGfvKAr1AfY=;
        b=TcDuhOBRcFOscQ8HnFhPPw2PhEk2/alfVxoEEu6OrVmgzh/S+Ph9fWNdX7sJumxYoO
         rLTwPQb24OU6O+gyspZ7Y7R7wzvonhA8KahZsYXII5y9kaoFWwtc1XMClrj0gWuyuuso
         WdmVXWd7C+yI6obZPGvKl49Cet42jEvrdC1C0GjBSCph+TiBXzLtGhi2BiojlMVFLiwx
         LzGMBbHayFH2w2yap647ssNC+/hPsgRydMPwVjUs2w9ZQAvx0m5isPhMQOvDWMtX+uGF
         O1JE7CPU87X9gfwf7PDv2MQruEASBJvN4dxL1C4KgEcK7dGf/oVnnz1jMOuU6f4/mNq8
         qeew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010490; x=1796615290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GgI1qJM0gQu9lb6/SFF/sQm7kSnyZh/UVGfvKAr1AfY=;
        b=Ud+X4IZvSGHZ8G33Ih0AnIOxBbZoDGnHvoJ8AJ0eb3pfS0SOODIe8xwsMyX22scAZ1
         LMN78/bEFXzm1/pMgyHKQFFkGwUPX9wveGCWXECuULxHiVz0tQeXPvle02DQ+GnQGGEJ
         L7iL/PojGLiEmJNeVp7GQkjnDgK7Re7oG3T/AzlPZkxpGEVGWaZumxFsYEPYt8OhaJku
         FUQjCCPHK8QKVlJXzNkllAGk/5THn6KxdtV+u3Pw5i/VrFCHK8PsQ0WmHGgAG3ahJPoq
         VPnpnkIBPlxAQzSMpzArcAxDEjQxLqxhX0v5Afs9dwydunF3Z4wov/VyQ0w4J4L5+chz
         nj0A==
X-Forwarded-Encrypted: i=1; AL+hErF8QAkMJuVwLLayTpTQeos/seQat+M2Qe46wl7iHIDMobK5VPp2WNeEzETgvwOVQbcvtH+2Sr93viZ5tEY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6lV3Yx06aKobteRDKuKEC+aVUciXbxt/ebDJcDS2jk8puQEAN
	yRx5jOHFh9yDGUo0iHO/eE2FFKEPEtp5Qf5nAfnOmX+e++TFKFn7HIPH
X-Gm-Gg: AZFdTZc/pAuz/k+Zagt0RNEbSSZU8e3Vrk5mByE3CljHQL0GO7UMcTxfcbuJX+oJBeM
	dZ63QZHjpzlbOGWsHIwmctPyAiSI318q3S4QSP0rodbbHxCiqCDr5YT0oGEgzIMHnsi1yqyUiJM
	JZViyehicdZMwkGOi4bWFatN/8i2/oxuSIqpQwLUYADVMElMd6FIpqsMCFPAup6DlFWqJejg1be
	3bDD6/Rs9MyNHfBOxQVeKW6nCuOBB4RNUZEP0L9grdRn0QhkzLlbUB+B3+Mzu4vMSkIg2dsXS2U
	9Cup3+9rpSwsULbZjzmvU5rd7vgIkcK3l1RTFvTa58QY3uFcnuNsH82TFpd80NFwjzMhCqYGaJD
	XmvSNYV5imeFxVdMNKiQyUy+rDOhaGAirKX7Yu6YNz69wslqTeq7jgxGy7LHCTyIJ/nRtZVvy+J
	C2EFX3eIFX8J3KeTMzuVYA/Mp8+AIspmJw3B8W3BQLuoTJ2yDkQdFkEC5oVgkUQZo8LNhT5mN/a
	yNQsOCu66vX9mTAcFNV5YdxqsGtDMGZqdm5hIwSi2NsVL64aSsBVNdeR71UphjrD7ub0wB83MdR
	iOKt2WgHIzIpqElSbM6rQ4p0ocGMJ0feid0wLW7EGQ8pBfFdg95vZTGeoB0DYOycapfaq9L5hPM
	OG+5FV40=
X-Received: by 2002:a05:6a00:9283:b0:8b0:5438:86a4 with SMTP id d2e1a72fcca58-8c87bdb534dmr31915268b3a.16.1796010490190;
        Sun, 29 Nov 2026 19:48:10 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ca64ec4b9esm14602129b3a.24.2026.11.29.19.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:48:09 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] ASoC: hdmi-codec: Hold the lock while the ELD is updated or read
Date: Mon, 30 Nov 2026 11:48:00 +0800
Message-ID: <20261130034800.824934-3-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
In-Reply-To: <20261130034800.824934-1-rongh7426@gmail.com>
References: <20261130034800.824934-1-rongh7426@gmail.com>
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

plugged_cb() rewrites hcp->eld and hcp->eld_parsed without taking
hcp->lock, while the ELD control, the ELD proc file and hw_params read
them without it too. Only startup() takes the lock. A reader that runs
during a hotplug can see a half-copied or half-cleared ELD.

On a Raspberry Pi 5 (vc4) I toggled the connector between forced off
and on while reading the ELD control in a loop. In 120 seconds 3 of
about 266 million reads returned an ELD that was neither the monitor's
nor all zero: the header copied and the rest still zero, or the first
16 bytes cleared and the monitor name still there.

Take hcp->lock around the ELD update in plugged_cb() and around the
readers. None of the drivers that call plugged_cb() take a lock that
startup() also takes under hcp->lock, so this adds no lock inversion.

With this patch the same test gave no torn reads in about 255 million
reads, and repeated playback during hotplug still worked with no hung
tasks. Tested as an out-of-tree module on 6.18.39.

The problem was found by the sashiko review bot, and the patch was
written with the help of an AI coding assistant (Claude). I reproduced
it, tested it on hardware and reviewed the change.

Fixes: 25ce4f2b3593 ("ASoC: hdmi-codec: Get ELD in before reporting plugged event")
Fixes: 0ecd24a6d8b2 ("ASoC: hdmi-codec: dump ELD through procfs")
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
v2: rebased on v2 of patch 1; the unplug path takes the lock only
    around the memsets and reports the jack after dropping it. Build
    tested; runtime testing above was on v1.

 sound/soc/codecs/hdmi-codec.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/hdmi-codec.c b/sound/soc/codecs/hdmi-codec.c
index 7946f61..d3bbca2 100644
--- a/sound/soc/codecs/hdmi-codec.c
+++ b/sound/soc/codecs/hdmi-codec.c
@@ -318,6 +318,7 @@ static int hdmi_eld_ctl_get(struct snd_kcontrol *kcontrol,
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
 	struct hdmi_codec_priv *hcp = snd_soc_component_get_drvdata(component);
 
+	guard(mutex)(&hcp->lock);
 	memcpy(ucontrol->value.bytes.data, hcp->eld, sizeof(hcp->eld));
 
 	return 0;
@@ -526,7 +527,8 @@ static int hdmi_codec_fill_codec_params(struct snd_soc_dai *dai,
 
 	if (pcm_audio) {
 		/* Select a channel allocation that matches with ELD and pcm channels */
-		idx = hdmi_codec_get_ch_alloc_table_idx(hcp, channels);
+		scoped_guard(mutex, &hcp->lock)
+			idx = hdmi_codec_get_ch_alloc_table_idx(hcp, channels);
 
 		if (idx < 0) {
 			dev_err(dai->dev, "Not able to map channels to speakers (%d)\n",
@@ -841,6 +843,7 @@ static void print_eld_info(struct snd_info_entry *entry,
 {
 	struct hdmi_codec_priv *hcp = entry->private_data;
 
+	guard(mutex)(&hcp->lock);
 	snd_print_eld_info(&hcp->eld_parsed, buffer);
 }
 
@@ -960,6 +963,7 @@ static void plugged_cb(struct device *dev, bool plugged)
 
 	if (plugged) {
 		if (hcp->hcd.ops->get_eld) {
+			guard(mutex)(&hcp->lock);
 			hcp->hcd.ops->get_eld(dev->parent, hcp->hcd.data,
 					    hcp->eld, sizeof(hcp->eld));
 			ret = snd_parse_eld(dev, &hcp->eld_parsed,
@@ -971,8 +975,10 @@ static void plugged_cb(struct device *dev, bool plugged)
 		}
 		hdmi_codec_jack_report(hcp, SND_JACK_AVOUT);
 	} else {
-		memset(hcp->eld, 0, sizeof(hcp->eld));
-		memset(&hcp->eld_parsed, 0, sizeof(hcp->eld_parsed));
+		scoped_guard(mutex, &hcp->lock) {
+			memset(hcp->eld, 0, sizeof(hcp->eld));
+			memset(&hcp->eld_parsed, 0, sizeof(hcp->eld_parsed));
+		}
 		hdmi_codec_jack_report(hcp, 0);
 	}
 }
-- 
2.51.1.windows.1

