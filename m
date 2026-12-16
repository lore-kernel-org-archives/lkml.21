Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419795;
	b=pzs9Ir8jS2DEtRJPR0nnDNcYEe7blSeR3+DNDWjoAycmU7MtVknGq7s1pNwsuEkgGd2A
	 I9YzbCaySR9ub3mSXiF75q+/dSS9kiUnN11QtTbozU7cd8KkwB369438H9lIpASJiEUqs
	 P41odwi8Xdt+aFd7a3WCiQayXl1ardd88xk9eOKD0dFogdBzEycHkuQlTlg3MRbNPoEeU
	 GcujIbYKNPU1MJ26AOK0GvuKBMZ/i/SKlegOlCMymJG6nOjG+g/SDL2zcy6K+6GkDgSa3
	 BDaYDi7YRTpU11C4iZMKQumQPSUR6hCJowMNWlISM41wzXbKIPsrkwipkbzNFzF8lhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=eOcbsyHNfsjK/ZIoPN96hQ0ffU4qJzlWXLwf+YHCU3g=;
	b=M0/sen6+5/JX1/EqaUUdXp67v473uR0seLxQ2JXpdIOW5B5F4QaObr1Pui6W/WUsvwAx
	 dfh6Z0LJyubk73MAc1AeshJu+I7x+GzXva0PhBiqYOw9zgGcvoDrOK0qjLQOObipkUPZ9
	 NA2wO0PMZztd93ixIJctzPNG3Z0RUwoghYeYZTD5uAoGI/7JW151I+iC0ILIuepqfZjY3
	 eV8qXeFUJld3532piT7GeeWK76L7rlJIAHHJ6jgaZ8lwD4LHwicshkvU2d/xZ3abZ3H5C
	 WYzpIy20KE7d0/Shj3gcMOz6aEFkDxJLgs1V2pgYIwqJTvT8pXO9mZaTFpe1f/qmXfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OpPUjkNI;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E81606A695
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E81606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OpPUjkNI
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eb32d2d94bso111091f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419794; x=1798024594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOcbsyHNfsjK/ZIoPN96hQ0ffU4qJzlWXLwf+YHCU3g=;
        b=OpPUjkNIKLVde5VMwx0AkbvWBjYf1SPzPQLqab3VEoM+X/3bIbdM/97yusf+kq96Qe
         FcqJtIS9C/m0ztIUrSSxwbI4czyiobBt0eS1+EEloRxIgqoTaO9WPrY/aB3mL99DQ7Dp
         cbzIcEyYgFp2jVHEEV4cidMQfGTWQNw34ZpdHmgiANgZEOXVKLCIADUvgPx2+H4eF9PN
         laXGga/2a+3AwcbYsGBXxWBaVE+pBmxlOarFkoa7eCOfwGuVvHGuclXq6dfJBoDZz3vu
         JbabyOdj2cblv82++S6IYr6MLMldm2bKZpOT2rnDH/pjFoASSaAfIEWGYnVTJwDbfSqY
         DXwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419794; x=1798024594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOcbsyHNfsjK/ZIoPN96hQ0ffU4qJzlWXLwf+YHCU3g=;
        b=kMRikrDEuD/YCkY3B/cQ/YLPWq9OjN/xVvQSmVMwI9/5sEDpb8NUR2J+pz0603YVEx
         m6d8rvi42Gj6rPHfdZ3pg/+vCFnAv0GvhOkAd+NuWX2nKLF/A97Zw3pOL12auQkLCejN
         P4JMMnSS9lIXzVJGsxxY1p+H4tPz0uOES5M8nXXEKMB1sd9kRJbFVaN4yNJthnMFeBN3
         Rj7tSm/6CGS5FgDJD35WB4lU6A87A5jvQybjjFGgbadUigM/UV4Crd9qjm+eimNlMK5P
         iLJycFuCDlx3CRAxNEt9xQGMzoHGsSN/cjmxblUiU0m6d+UIkvSlggCJtlf9iYvBVeF7
         1zYQ==
X-Forwarded-Encrypted: i=1; AL+hErHcmyVJs4Mb4Y/WrtTOvR1C+Jeu6pugZmDclp9WrabEP1x4qnvp4fQub5xWPJtiNKA4gndgCraSNaoh2dM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb1XWGCkbF0oYgYX0D1R+Jd14DUk8HDaAg2WasZf18se8Dosjm
	cVJMXQOZBtlsqxz4GAslKN6zkLic90V7GHs5EOWNC1A7C/WzZS/BDgtHfdMlnUjn9NM=
X-Gm-Gg: AZFdTZeud9wCLojrAXA4jatuJiiJXx4m/79Ll8BiAhTdJbF5CZ5n6WLg2xEE8AhKixs
	B7JC+XLF8UIkIswzExus8MFDl6hyoe/u5oNo65uOCtoJk4DsLeFxfMWxav8aEeu6GITCQZUJ8c2
	ubtHO4pN/gCH2WuCS0ikYvIBCLfLqVs1c3kdx2XHy0esfSAJK9eUDYmDanOI3tAorLQKZz2QodK
	unSD3E8tRUZVoDuE6sLkRFZIMQ0y4xMUw4aPTD7YwrMOPyY6D1COWASwEhzuzLVvJNA1OQ7OiEC
	q1iJ1Nv2EcKO0maVSzO63VfoEdB29+autJMCRth7Lf2VWfB1/bHKh6+IoCVcNfKnpsfXxb4YxcD
	BOHuvj/LTSS7Sbr9xUAkWBYOM5kHOdKpLHnCo5N/+d3hGId74I5Js7yd3vgfTAe/9g1dCFApgal
	Ag/Dxi2Okk2IW4cLdI+GiJUiq6u1RoNFoCVI5kSjTLsO7OwoN/oHMu4wvHQfhu+Atbz2UYJKUvU
	JCJZU3TIqS5Z2984S6vp/hem2lsCffauFpfhC54C3nQP3PmnqQcBrl0JWszBwh2sBQqVYzmgYIG
	YfBV2RG7r4Ssmg+NLwvqum/blRARnv0FJwsujGmaw4Ew/hc=
X-Received: by 2002:a05:6000:27c5:20b0:4e5:5137:a642 with SMTP id ffacd0b85a97d-4ea5bb7e173mr3489648f8f.12.1797419793668;
        Wed, 16 Dec 2026 03:16:33 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:33 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:21 +0100
Subject: [PATCH v6 3/7] ASoC: meson: aiu-encoder-i2s: ensure clk divider
 gets disabled in hw_free
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-audin-v6-3-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2507; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=kQsKTrzimpNVbFJe8eoL6eDhQnzqUkUfZdxwJpDxaho=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdwPdih6zUz8eE47Zc8X0QLVEs7OA18cfocve+72w
 NE7baJbRykLgxgXg6yYIgvL9Hu/C0rVHhonnCyAmcPKBDKEgYtTACYy243hv1vnxX2cooYO8/un
 TRESn7ZsdWnl4fB3V1+YS8vm8W7nW8jI0Cb++ZOmp03Z/fu3f99+XPyk/M+UoJhXf6Rn71j04vv
 8TTwA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

A recent Sashiko review [1] on this code revealed the following problem:

  If a user opens both streams so snd_soc_dai_active(dai) evaluates to 2,
  and explicitly calls SNDRV_PCM_IOCTL_HW_FREE before closing them,
  snd_soc_dai_active(dai) remains 2. This skips disabling the clock
  divider.
  When the streams are subsequently closed, the ALSA core skips invoking
  hw_free again because the state was already changed to
  SNDRV_PCM_STATE_OPEN. This would leave the clock divider permanently
  enabled, potentially draining battery or blocking system suspend.

This commit resolves this problem by using the 'clk_enabled' field of
'struct gx_stream'. In particular when 'hw_free()' is called on a stream
the code check what is the status of the other stream and then only if
both are off the clock divider is disabled.

[1]: https://lore.kernel.org/all/20260917212019.4ECE61F00893@smtp.kernel.org/

Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
This patch is unchanged since v4 because, as I mentioned in my reply [2],
based on my understanding the race condition should not happen. In case
I missed some corner case please let me know and I'll be glad to fix it.

[2]: https://lore.kernel.org/all/d90324be-c43d-4d28-9f1a-e28e437031e8@baylibre.com/
---
 sound/soc/meson/aiu-encoder-i2s.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/sound/soc/meson/aiu-encoder-i2s.c b/sound/soc/meson/aiu-encoder-i2s.c
index 58dce9f08c9d..70ea39c77b32 100644
--- a/sound/soc/meson/aiu-encoder-i2s.c
+++ b/sound/soc/meson/aiu-encoder-i2s.c
@@ -219,16 +219,14 @@ static int aiu_encoder_i2s_hw_free(struct snd_pcm_substream *substream,
 				   struct snd_soc_dai *dai)
 {
 	struct gx_stream *ts = snd_soc_dai_get_dma_data(dai, substream);
+	struct gx_stream *other = snd_soc_dai_dma_data_get(dai, !substream->stream);
 	struct snd_soc_component *component = dai->component;
 
-	/*
-	 * If this is the last substream being closed then disable the i2s
-	 * clock divider.
-	 */
-	if (snd_soc_dai_active(dai) <= 1)
-		aiu_encoder_i2s_divider_enable(component, 0);
-
 	if (ts->clk_enabled) {
+		/* Disable the clk divider only if also the other stream is not using it */
+		if (!other || !other->clk_enabled)
+			aiu_encoder_i2s_divider_enable(component, false);
+
 		clk_disable_unprepare(ts->iface->mclk);
 		ts->clk_enabled = false;
 	}

-- 
2.47.3

