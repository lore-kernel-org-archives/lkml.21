Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354263;
	b=X51rztrXlVdooAZCEkd7LVyeDbKwbCG25GUcvXc2o1/c5H+HJIMzShzHEI8JH78aGVEM
	 +2t/ratdz9NLanbCKgCdMMAgezQkkB/qD6vOqM6V41RWkqGIuJIhZO+QmksN0q2xgbeme
	 iVzeWHGXiBh/huQDxmOvJ7BPx2HY9dZBK08MKnH/ENIztq1lROqAcT0ntj64QiTifv1gc
	 oHU2oO4vvzfgljl8paYFRTnQUxPFSN5+C2uT6bq55ZcLXm1R4WLCDex0m2czKqoF54yZz
	 LPCI0dtsuUMNB21XwcPDU7jAZq7YimIrEoaOXW503fiDYKLvonJy3nU8p54iiR41lzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=;
	b=F6BPWjst5u9sUCNDRH/rrk8U9Bhlp4EAxwSXlvMOsRTkBWMjCeIaNB7xPrIQIrFIuPZU
	 3gDXelyNHCe03GxLUJLkXMa26HMlPNHnG0NNX6c4GLo4y+qRaJzDEMqx954ZMFxbQNdbP
	 5Ocp0HXI/HN7AkAJR2IiR8F0fWocNZzf88yVt3R7TLgMbg3FegZi9J1ERP4CpUKxPQ59N
	 y8gdPJvl3a2y061GhZUYJpf0QUitCTMhqbQCjAD8CIx7D1DyCL2z1YhmZCDwR2NzLlxXe
	 Jrvn0GhHOrHKkpnD5h3DUSWAPjJpTahhdsTLyOtAsjPwBW1fhkPNAnYzGRXLZE9iOCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTg7fq9m;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0154F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0154F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTg7fq9m
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b2f59de176so411581b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354262; x=1796959062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=;
        b=YTg7fq9mkGDdNI/HvVCbJA1cz6LqF3mrfAr2rX81o7VHPE8pFLHmZ3b/UjcxMHSdwv
         FMxPuYgPKr9zYCPtjf72FF38GpP4WF6bV+Mi77MWeDGFavtLUV7Rtnado4N7sunyYI44
         g17o4imVxETJy1GGnAqnP6VEjSSYRawF3CsXB6bsQLNRQToqKcbfjUZoFgUazHAevfKz
         7y976gi7JjT9x9H0HWzbciV41XEJUs1IQMBSCffpSzYTTaqfUmmB5LPU8N3lUyM0XBvP
         2RwpHkBCYQRrWDvvEoaaJw1xqyWSOqewkxCNd65lx2qeRvCs+zkC5P5GcPrtlPFA7wBX
         aiBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354262; x=1796959062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=;
        b=wjDFYk3dqTx97g5sweAf/HNH+XfP7JsZNF1NeB8AK/4zz2lncar22wD3xXRVavxTAx
         zIStD1U7nJ/5pyDf3vDvlok3Q/Oa7GWI92DkhcP6ht+b7KuEV2+0l88THdNdiBi4qYXc
         sDr6vw7LgclX9M9SmJOmMbK/5KJfWtjjitPCZURisStRboB6hHTdieAarNkXQqD0a3AY
         CVq1EVGv77TkAMrmaboddjSDxqFQEzSQlbQZuWTYf2aUEL5G5HoG6QidfqC+tBTYKPZA
         3L6UPn2neWqM9lT6fM84OjzB3K4xdFxvPIpYqkel33i8yYr1lA7ESyZNyWmAPbt8bARG
         ThaA==
X-Forwarded-Encrypted: i=1; AL+hErED23crj4JAtjaEIfqwHs5AtI5Y1D27FeS/KG0Jj8djFTPcxS4465Vo+BZTFeb3XeyvsaW89vjfLbdkHoE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+bMbrOS0T4e7W7BCrJBUF4TBzuzDYrisUtaIhG8HQZO6vKEfE
	dyAR/7mMpA8VSBqL/W1rkyzxw9NhB3m9LIdL2jXqJZ0oFUOBIVVy8XaD
X-Gm-Gg: AZFdTZecfs1dMQUUG5jAYojoFS0kAmLFrHskkLOTtbtHZ5NSa+r+p6BUFBQvjP0c2ZJ
	sHEONf5fZf4dpJjOSMXmzKihB2fdvavDlbzxpYVdDvoQVl1wKe3pCnpLWbv1uRmUWraBGfMacVL
	0oiwvVUp10fqLukhsBNI/ylLokiVRMojwc1nuP154YdjXzFndzLWhg7JEM/6TavMIFx6IMf5Tzx
	zc7FVxtB/TXLbXAy5KhUIpDJJkVaNYyr40msM99wdK4XWtKb5sC4BIbwUBiq8HOUOujuUYKLUl3
	E425w1X8plil0x6FhzZ/a+3fpJ58HC2WLtPjLJXpVyNwu6rtKn+ZfNlGUIj8JJrGErMuu4sisVj
	6FRDpjqNGn4JwaL2GQqcSkvvVP8fCnq0IyWOtQ2DFXSi7SRXdaDr1APwSnsZDhASWWGPUHf8Iv2
	5tVN4bd8CDxzGgTjuY8TEUZX9UV3xpAoubesJZ1EDUBaYQBbTUe9u8ZsGUH1orkOXQVLjQn8Zo0
	cV72N662QzsRdegt8Q+sq3reWV81OFzCqResAzdsP3Y1skSzc8qB8WNi7vHbt/LzZ0dlugNIR5g
	WNAyGdlQHGzU2cKvDXIFTHV9TIJJA9ynwIfm7SEonQ7dhpYv1A5vm2GBSvdQKaNikrZiK4j3pJb
	ffk8TDq5ly7mVvqWlhiDj5gKVuToAEKgNd/FFi1uwS1So
X-Received: by 2002:a17:90a:dfcf:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b5e053b045mr530513a91.4.1796354262223;
        Thu, 03 Dec 2026 19:17:42 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de2aeab8sm602899a91.1.2026.12.03.19.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:17:41 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	linux-sound@vger.kernel.org,
	Kees Cook <kees+treewide@kernel.org>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/2] ASoC: bcm2835-i2s: Remove redundant clock start/stop in trigger path
Date: Fri,  4 Dec 2026 10:17:15 +0700
Message-ID: <20261204031716.9685-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204031716.9685-1-phucduc.bui@gmail.com>
References: <20261204031716.9685-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

bcm2835_i2s_stop() is called from .trigger and .shutdown, and stops
the clock when the DAI is no longer active and SND_SOC_DAIFMT_CONT is
not set. In .trigger the DAI is always active, so the clock is never
stopped there. In .shutdown, bcm2835_i2s_shutdown() stops the clock
itself right after calling bcm2835_i2s_stop() once no stream is left.
The check in bcm2835_i2s_stop() is therefore not needed and can be
removed.

Likewise, the bcm2835_i2s_start_clock() call in .trigger has no
effect, as the clock has already been started in .hw_params and is
not stopped before the stream is started.

Remove both, which also keeps clk_prepare_enable() and
clk_disable_unprepare(), which may sleep, out of the atomic .trigger
callback. Drop the now unused dai argument of bcm2835_i2s_stop() and
the outdated comment in bcm2835_i2s_shutdown().

No functional change intended.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/bcm/bcm2835-i2s.c | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/sound/soc/bcm/bcm2835-i2s.c b/sound/soc/bcm/bcm2835-i2s.c
index 8702f1d062df..68be1ded6f93 100644
--- a/sound/soc/bcm/bcm2835-i2s.c
+++ b/sound/soc/bcm/bcm2835-i2s.c
@@ -639,8 +639,7 @@ static int bcm2835_i2s_prepare(struct snd_pcm_substream *substream,
 }
 
 static void bcm2835_i2s_stop(struct bcm2835_i2s_dev *dev,
-		struct snd_pcm_substream *substream,
-		struct snd_soc_dai *dai)
+			     struct snd_pcm_substream *substream)
 {
 	uint32_t mask;
 
@@ -651,10 +650,6 @@ static void bcm2835_i2s_stop(struct bcm2835_i2s_dev *dev,
 
 	regmap_update_bits(dev->i2s_regmap,
 			BCM2835_I2S_CS_A_REG, mask, 0);
-
-	/* Stop also the clock when not SND_SOC_DAIFMT_CONT */
-	if (!snd_soc_dai_active(dai) && !(dev->fmt & SND_SOC_DAIFMT_CONT))
-		bcm2835_i2s_stop_clock(dev);
 }
 
 static int bcm2835_i2s_trigger(struct snd_pcm_substream *substream, int cmd,
@@ -667,7 +662,6 @@ static int bcm2835_i2s_trigger(struct snd_pcm_substream *substream, int cmd,
 	case SNDRV_PCM_TRIGGER_START:
 	case SNDRV_PCM_TRIGGER_RESUME:
 	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
-		bcm2835_i2s_start_clock(dev);
 
 		if (substream->stream == SNDRV_PCM_STREAM_CAPTURE)
 			mask = BCM2835_I2S_RXON;
@@ -681,7 +675,7 @@ static int bcm2835_i2s_trigger(struct snd_pcm_substream *substream, int cmd,
 	case SNDRV_PCM_TRIGGER_STOP:
 	case SNDRV_PCM_TRIGGER_SUSPEND:
 	case SNDRV_PCM_TRIGGER_PAUSE_PUSH:
-		bcm2835_i2s_stop(dev, substream, dai);
+		bcm2835_i2s_stop(dev, substream);
 		break;
 	default:
 		return -EINVAL;
@@ -720,7 +714,7 @@ static void bcm2835_i2s_shutdown(struct snd_pcm_substream *substream,
 {
 	struct bcm2835_i2s_dev *dev = snd_soc_dai_get_drvdata(dai);
 
-	bcm2835_i2s_stop(dev, substream, dai);
+	bcm2835_i2s_stop(dev, substream);
 
 	/* If both streams are stopped, disable module and clock */
 	if (snd_soc_dai_active(dai))
@@ -730,10 +724,6 @@ static void bcm2835_i2s_shutdown(struct snd_pcm_substream *substream,
 	regmap_update_bits(dev->i2s_regmap, BCM2835_I2S_CS_A_REG,
 			BCM2835_I2S_EN, 0);
 
-	/*
-	 * Stopping clock is necessary, because stop does
-	 * not stop the clock when SND_SOC_DAIFMT_CONT
-	 */
 	bcm2835_i2s_stop_clock(dev);
 }
 
-- 
2.43.0

