Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181463;
	b=W+wL/9UjsNjSijDQ7WeLCG1XlVR3DfpmxbmKAIi4npYUJPYfSq/TmqC3g2x1SNVH5fQl
	 8QNS07tl3r13jmztOevnusniqr/PRjAzptS6nNZ01d0BrO6u2aJyQXL/AIr1B/bT89pFm
	 c15Ej8SY7JNgQtYBtfg51iKXroQKJ7Q6/yKkoRFcfSbwx407Big7LjOLbJdhaRI7vdxm4
	 Kk12zJJrtAL5mEfpGhI00S/SyY09ecYZgi1t5yP0eWGx9wYqWOWK7OySIwJdLBaNUBUfT
	 wTWZjkyg+lV/r//L0M2hWNGthBcj0bQNxbXJVfePlQs5EWAdqPuCiuvOvYdHbo+qmkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MYVLh1ghgOM7xPsMaxGNZfPF9PBf7DX21lB25HkaxFc=;
	b=ZDk/FGlJBqL632a26EkFqaTefg3JpmjIh55adyDj1PuVgaqZffGdcw5wY/wjCgtvOr3O
	 UviPhlS8tO+8FvquRr4XsnNdGAEA7VPp5Ldc1KrRqAOeI256k8jE8aVT48iGZoK/+9mSI
	 EHDHySuPEeRdviYQDYUaQTwF4gmYw8kqivNZy5m73NB9LLeZ1qjLwM88DERrSiS/2Zolu
	 /TFodQWbdMBd8W0Hd9ESwQzXLMhtXTtJ7a91ntMvT+4S661auJhKviskd2b49qgX0nWyM
	 9/pOfjp0CQSTm5TQLe49Ya8wldtvVQs9yHvT00y1BtTUfvTV+Ey03BcirOyY5S+pmgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z/C8MUbQ";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E65260A3831
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E65260A3831
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/C8MUbQ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so8778326f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181461; x=1796786261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYVLh1ghgOM7xPsMaxGNZfPF9PBf7DX21lB25HkaxFc=;
        b=z/C8MUbQi70ZJx7v8TAjB9rDU9PnCVXkRkxKxGztCjYB3QObKEBKfFtH1vOcAz9v8t
         0vlD1aosf4L7Zf20/Ds9NaSHgwzxYMzwhXKEhDa0z7WF6zvvOc6GSM1pghrozd4sEHue
         F2Vmehxi7DB2SYOWdUtkbcCcRtUTmQGUT11L6gOsC9AUoPKivVF8NqIoRS/wP93Y+q5v
         LN96lSP4KxhKrpBY4xRr+4GqIGMbk0PoyCXcUiN3SaLRRTh8K53WquPqEjbE8HX4Jswk
         jAKc7imSzPxFXjFeaj80sXs+NfHuI+qplIVwcxEowHMXLe1kMBz0mNAHnP5f8RQE3d12
         LUwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181461; x=1796786261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MYVLh1ghgOM7xPsMaxGNZfPF9PBf7DX21lB25HkaxFc=;
        b=CgB0s5QlW2M7GmMXVOKBDZwrHCZN54yNxO8wVF9B3M28TbK+8dURUvCHkE1fdtub29
         7WsrxZZQTclw/bDWHIINYnItYig1aUfU3lp02p9MsoV5Hv+5CwP61A4luRD8qHM1VAdp
         rPPuwJrbN4PtqTVsHw6L1oP88lE2rMD7ayL5CBWyN8LiBxuUGwbO3FCzsFI6COBpfIXQ
         Db3W9R/65RYpphRBrxVUS/c6MmP38KFfMbH1BwHU/xGdM4hsr3AZokzJLcXIclCI358s
         Q0j8RPSY6UEqzpOBon9lKi3DQ5pWz+B7uhtDUpGvwS3Ar9EfU1qH6Y75WJa8iX2m9L6q
         ugOA==
X-Gm-Message-State: APuU4Z//nhjlhFxHIHI4tfV4mT8rHZWsd2YSMsdLg79vnmMDzYx8tnm2
	Xvpvtj0gvf9TzVOZhN6U7jQ3/QFRvjfmiYYRzw55Nalt6xFhXIYLEcnHCPy9YvgYtl5D+hfc
X-Gm-Gg: AZFdTZeKriYQljOhC9DF7wQTPDj8ZiGg/uonurPoykD5a+eCFmZhFK9EXWumrIBkSq6
	Y/vlnBMKitwrNanSratVTBopKUNRCdoWxfXzIvrsJsq9XqVvCh7B++UOlV3BxCDM/Hzay/qMck6
	dnpAJt8qGwMJG++tDcr6qn7xhX59MmPQssFq+A97iLRP/FuMT5O1y1mS3DgFYqXukSXKRIEOFOg
	ycF5KacWR+ub6yiUvtfDJWAGfZyMOU9FE2R9bnT7SdXzSQD6/rY01L+rU+e1BcJyCTZ7zW2CakQ
	6eljFvvHCDzWQbZ0xy++n8lOr27IjGqhDKGYGEnt5ljIMoXCEYQmy+bxnQ2NSCR4vv0kK6NWeS0
	hLz+WZEF2MTHADzXzxC7gMEwXS8QkHgZRrGFeUm3DUlgNYo6zEIWeMU7R9BZoOiFDo1Dc7gnjpM
	g4K8x+EvXNxvK94UP0PELjsomid4YRcBuRdVm6FdEMHQH8n0DwTqeg3y6CGhIolUvbmlpzx7Awk
	FGYmvNVvtlSYrxKNssOxxXTxSLQlGLHevSMpi4zvK64d+y5z9h1wJ4ppV0FaVJFtM88lla0LSMK
	lPdxHkRkCyIyBoOhr6Cjl0Sv76Ltu9d7pPsEKsBxptoy2hKS4BrpEnggocs=
X-Received: by 2002:a05:600c:8486:b0:4ac:aae6:6401 with SMTP id 5b1f17b1804b1-4bb8880606fmr779299325e9.12.1796181461105;
        Tue, 01 Dec 2026 19:17:41 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1050648415e9.10.2026.12.01.19.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:40 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Cheng-Yi Chiang <cychiang@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Benson Leung <bleung@chromium.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	chrome-platform@lists.linux.dev,
	linux-sound@vger.kernel.org
Subject: [RFC PATCH v2 3/3] ASoC: codecs: Initialise PCM hardware tables at boot for page size
Date: Wed,  2 Dec 2026 03:17:29 +0000
Message-ID: <20261202031733.1704898-4-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031733.1704898-1-ericcurtin17@gmail.com>
References: <20261202031733.1704898-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

The snd_pcm_hardware tables in cros_ec_codec.c and rt5514-spi.c use
PAGE_SIZE in their initialisers. That is not a constant expression with
arm64 boot-time page size selection, so the tables cannot be static
initialisers.

Define them with DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(), which keeps a
normal const initialiser for a fixed page size and otherwise fills the
table in once the page size is known at boot. In cros_ec_codec.c the
table was local to wov_pcm_open(), so it moves to file scope.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 sound/soc/codecs/cros_ec_codec.c | 30 +++++++++++++++---------------
 sound/soc/codecs/rt5514-spi.c    |  5 +++--
 2 files changed, 18 insertions(+), 17 deletions(-)

diff --git a/sound/soc/codecs/cros_ec_codec.c b/sound/soc/codecs/cros_ec_codec.c
index b6f7016a324a..f6e0395d47a1 100644
--- a/sound/soc/codecs/cros_ec_codec.c
+++ b/sound/soc/codecs/cros_ec_codec.c
@@ -874,24 +874,24 @@ static void wov_remove(struct snd_soc_component *component)
 			&priv->ec_device->event_notifier, &priv->wov_notifier);
 }
 
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware, hw_param, {
+	.info = SNDRV_PCM_INFO_MMAP |
+		SNDRV_PCM_INFO_INTERLEAVED |
+		SNDRV_PCM_INFO_MMAP_VALID,
+	.formats = SNDRV_PCM_FMTBIT_S16_LE,
+	.rates = SNDRV_PCM_RATE_16000,
+	.channels_min = 1,
+	.channels_max = 1,
+	.period_bytes_min = PAGE_SIZE,
+	.period_bytes_max = 0x20000 / 8,
+	.periods_min = 8,
+	.periods_max = 8,
+	.buffer_bytes_max = 0x20000,
+});
+
 static int wov_pcm_open(struct snd_soc_component *component,
 			struct snd_pcm_substream *substream)
 {
-	static const struct snd_pcm_hardware hw_param = {
-		.info = SNDRV_PCM_INFO_MMAP |
-			SNDRV_PCM_INFO_INTERLEAVED |
-			SNDRV_PCM_INFO_MMAP_VALID,
-		.formats = SNDRV_PCM_FMTBIT_S16_LE,
-		.rates = SNDRV_PCM_RATE_16000,
-		.channels_min = 1,
-		.channels_max = 1,
-		.period_bytes_min = PAGE_SIZE,
-		.period_bytes_max = 0x20000 / 8,
-		.periods_min = 8,
-		.periods_max = 8,
-		.buffer_bytes_max = 0x20000,
-	};
-
 	return snd_soc_set_runtime_hwparams(substream, &hw_param);
 }
 
diff --git a/sound/soc/codecs/rt5514-spi.c b/sound/soc/codecs/rt5514-spi.c
index bcc2ff28b125..f619f3475397 100644
--- a/sound/soc/codecs/rt5514-spi.c
+++ b/sound/soc/codecs/rt5514-spi.c
@@ -46,7 +46,8 @@ struct rt5514_dsp {
 	int irq;
 };
 
-static const struct snd_pcm_hardware rt5514_spi_pcm_hardware = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+						rt5514_spi_pcm_hardware, {
 	.info			= SNDRV_PCM_INFO_MMAP |
 				  SNDRV_PCM_INFO_MMAP_VALID |
 				  SNDRV_PCM_INFO_INTERLEAVED,
@@ -58,7 +59,7 @@ static const struct snd_pcm_hardware rt5514_spi_pcm_hardware = {
 	.channels_min		= 1,
 	.channels_max		= 1,
 	.buffer_bytes_max	= 0x20000,
-};
+});
 
 static struct snd_soc_dai_driver rt5514_spi_dai = {
 	.name = "rt5514-dsp-cpu-dai",
