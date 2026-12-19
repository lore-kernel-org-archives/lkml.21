Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712358;
	b=O9DzOseWscF58GrnDqb9fB6UmNiwbNbH0xVrqZ8bxrRaQ6UnCneV51q1WNSvPxIGJBzv
	 J05wxnGf75+YscyxFUEEGwtFtSQ4/SDeYkQepoNOhB8FiVd3WTdoXTtzcZhBOVQT6pK24
	 Bt7nL4zvrrJb8ADRD6bZkF/UBIzinL0PEWREERy4eJafnQVbQnWBvhDw3twHLCFNbQSNI
	 RCffJYLATyM70FnghsUNI/nQLAagU5ueloJMTFQPmh5R7VbfN0oXyJ2D6z43FmBLlDyRV
	 kkUjq5brc8clUkGPlXQ1H32STq5D6Ib+l5D2cCkNobXM/QS/CxG+G/QaVHhXmhK1Nig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L7Egy2HP4qPv4UtxGtVsi35Sbg5YCDoX54BFiIFUi4I=;
	b=Xsv9mp7yx/4m95FMmpo6fJjzPUL1t8L0kixjp+VOTdb5X4tlYvjClCgpjELMHZ8PrF5D
	 2/yoCXBMXeAiRx4fASFdMmrPduMRlL+0UEjJJAJszaUBBdyQGNiLbW+SsJJP0ofm9AUl+
	 G4FO/4nMffiMqLcZ9FUkMqRi6c44kAHKcUmxG/RaAi8gBGbPXoY1EL4gbiDFL668YYz5C
	 AP8/c89kbnnT44G1W3St/rLG1NinbLRF09ktLkIXLGrbATA+7Mjqpe7acQvzN5kehCBIv
	 rss2Wtmv9qUQLRN05jIiEgGvWVHhCur1JGDQhG27nACfBzwq8OxCFCy0Szm/MAdpLZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dLZWb/Mr";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E471606A33F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E471606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLZWb/Mr
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso27843915e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712357; x=1798317157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L7Egy2HP4qPv4UtxGtVsi35Sbg5YCDoX54BFiIFUi4I=;
        b=dLZWb/MrQbaeoK86OxjukH9jNRpjr49ZUK14WSUYLfTGKujq8AQHjo5O+fdisMWrGm
         3l4eeUHY5kcZPqirAQErrda3u8XeVTNWQ+0ob5RiFvgzRp0zTMaLf/4zhGspIBiYga00
         rZOLMPlzfCCYKlTwJv97L3Q71CW6OO6RGX44t4XgRC8uRd2x+RYkXi5ep1ous5tg0azt
         HW23VA7GLD+pkoan7C+6Niio5dzr+Hw8DOJzvM3edHPeXd7TPnIa0WqvroNPMxfj2D0q
         oZ4nVH6T0XQBEB37eSZc8Qt3Kk35dc3ZY+ZsfsMvX5rxH3Kbj4cZbFOhP9XbgJpxXoQY
         X1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712357; x=1798317157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L7Egy2HP4qPv4UtxGtVsi35Sbg5YCDoX54BFiIFUi4I=;
        b=d7RY6CamUjXn4CfPDeMwQAMiSSglG6sBiIOs9rIUoA5p3wSjHpGSaYSbm5k7+2W8Cc
         6MyhShPA+kxlrFcrI/R4XfQPcWEf3eGzgj87cm2lKUkf3VU9hMf6NiFszszCes56IqSb
         n5mv3KUAtQCCCoAYulnABG3Hf6GcYmbbspn6MSalvMxNuPH2smjbcm/1DdjZg6Gms3M+
         8k8FypQ7c6yAaMKNudRAfHd3IsNu/gOmAeYYjOIlVNyBL9Tg0TU4HO4NOIdD1gc1HTu6
         Ho2ISkc4l5vgCC+hprNSWff3+RfrQfWyCFNv4jhPlQr7f6w0e9WKp4YdyRueFQzme+4b
         2VTw==
X-Forwarded-Encrypted: i=1; AL+hErGdKPToltdA3ZTOLnh7+IX7qTXvt+l9GQKXSBI8gb+UcZfCiPzSV5y4ZW8Vtio48KxnjEXxZuegCENlEJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZJSSBWZbj3GKG9AWaIYLV66mWVmwB3hRUl/lCmoTPzcNayT7i
	1G8S+6OcMnNFTREP4KIEOJ9ATTG0Is1Tb90YC3d4tyi7oZ4jfm3QyOci
X-Gm-Gg: AZFdTZd9OKzz77w1SAEoFFuXy0QXrX2vViQbEhlvnTMcgeKIno5sx49Dhmqj74w0M+m
	tyskuPa1jIni6gPKk4XX2KaMCLhE/HJHGOwrb4KyT5gslKlJ9hekhC9vx8asrnZdkzk8HhJ/6U9
	1Ufx6ktiDat34DLBgE+k4O23JgysPZcQbPy9cwIMD7H1bAoZrVL7dliI3zolGHFQP+XECO+RNcA
	EE94jfzSsepLDHr2u5iN1fW8aHzW28/FEqW9p4VbUM8YTJGGZLEvWRqGxdSMvj7h6N7B9Df7hoq
	Y39cOxUFMA57xvNZ3cL3fNGBRtRcTEGJyD1qX6k1pxC4Cy2xWuOOotBcgL3vUnpqh/5z6TbewbB
	/mei18vQhyUuVarbgG3PNrbwPQIdfmVMFXDEViDHuGwfDa+ikEp9ATgCqMOrqJfKmZRDBQO2ORf
	8l2WE64B2IeK03+WzaG0CXssJ5f3BV0eqO0dfiKWAKwT+sskToHM+OCF5HTuHgH6uHv2eQtL1z/
	Z7pbplEOaS1yjs5O6hw2bHKz6LzBoCqMY9Dliu4H6FSgaTGpehDKeRuGmKGIAE49NJEKgIIYq5C
	2wZ1+6qHtZoAVm/XinPZO13Bklxj6unvDygSsKautD9lwOnl9vCkYXHrQ5UuhkSWqFR+2QMd5Uw
	Fq0s/tFRb24eKKx3MOKScfhojIeKKYSkdLn4AB+bzpC0=
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr35274105e9.27.1797712356634;
        Sat, 19 Dec 2026 12:32:36 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:35 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/6] clk: sunxi-ng: a100: Allow audio codec clocks to set parent rate
Date: Sat, 19 Dec 2026 21:32:05 +0100
Message-ID: <20261219203215.343285-3-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

The audio codec needs 24.576 MHz on its DAC and ADC module clocks for the
48 kHz family of sample rates and 22.5792 MHz for the 44.1 kHz family.

Set CLK_SET_RATE_PARENT on both clocks, as already done for the I2S module
clocks of this SoC.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 drivers/clk/sunxi-ng/ccu-sun50i-a100.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun50i-a100.c b/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
index 1f81c7ac41af4..1883b2508d65b 100644
--- a/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
+++ b/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
@@ -616,14 +616,14 @@ static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_dac_clk, "audio-codec-dac",
 				 0, 4,		/* M */
 				 24, 2,		/* mux */
 				 BIT(31),	/* gate */
-				 0);
+				 CLK_SET_RATE_PARENT);
 
 static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_adc_clk, "audio-codec-adc",
 				 audio_parents, 0xa54,
 				 0, 4,		/* M */
 				 24, 2,		/* mux */
 				 BIT(31),	/* gate */
-				 0);
+				 CLK_SET_RATE_PARENT);
 
 static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_4x_clk, "audio-codec-4x",
 				 audio_parents, 0xa58,
-- 
2.56.1

