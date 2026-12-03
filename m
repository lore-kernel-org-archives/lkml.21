Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302061;
	b=fl+s+IRGChCWQYYViPZSQBwyo94/ydS3CfGRuZGWAOrdyIN1SV59XiTMoEaKCaQ6rxxT
	 674xy9pT4qK0+SGgoEcovKCQKVbQ8dzm+P+TYpjFjPyivQ71EDd0xNOP6yg03aB9+CN2Z
	 16ToHaUxqzTKFm8gsTlJ67PprVyjm8wHobhW/IAONyyIijBbYJPAhKcwHirb5Yk0ggbOT
	 8Dr8LE/gNqhOjn7mtIZx/kl2kO46KvHA7oXEoMHx2WmdikNFY/ZCk/ZhAMRtblpYmMVGx
	 mMLcVzsD88vJPUxQIj3q0viwLjRHO2Pn3VEZG65CNHMxV9G+EPJ+WO3DoYExqxSLAew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=55eFSkncGFA1NcuGD6JtVCubCE1q4ALGAUlQDT4wuck=;
	b=CGFLVBOp8xIIwzMHLFxftBv5/WyCrus2RgjMaiBGjGLhJU9xsUSlpP4KbM84ZpcEUgvb
	 ixEfFCs3G6GyE+EH1+I3kbwTmp4S8d3zs3PyLp4HP2mB+7rdIdrRvR9awQudCSXQ4yPrP
	 O15E3LEu8r2Oep9pjQjxh8Ld+iB7mlYz93mueYvv4AueUysAFRNvuDvMtkpWfCwRr3/v+
	 unyfc0wSRpkaeRl49bSIHYQGeaMkeT6us1EG1Vtq1C5hueqo71DBj/BVpjzhYKQcyMc29
	 jN3CcJBOaHd06Adb/KVSYQ9O545ZO0N3VzJqsgnCy7UVyPhJR3F4K71//AcBFF/tQhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzJ5q+5N;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60544606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60544606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzJ5q+5N
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492f0a1b685so10378634f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302060; x=1796906860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55eFSkncGFA1NcuGD6JtVCubCE1q4ALGAUlQDT4wuck=;
        b=ZzJ5q+5NXABwH/xRFmVKfpY0uT3jarRZIabjanWLvvzM0M2+plLyQ2E1UXybYqdeNt
         airMyqLWynaSN6pUp8ilXbCQL+guHjuSX5uZFpWuaqUGBVDjs6qKl1hzKwqmLiqB9BAa
         YUIMTISifZ9g7DAO/B+yXlayCyzwpMBo/lYNBsIIf1I0Jqe8PZgsfgFQ+MucZe5gW9Lk
         gmksdDD4vuzEnH+GCOnSn9X8vJtzchNstW+PZaAuFQjrAZvjV1Zep0ZsNm9I8SwyYRS8
         J3erv04BA918iZGi3dg5HpfCsgqfOongdNOYHovLtAnlgh0kZq7XgeEJmHcIwZ8axXt4
         DK6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302060; x=1796906860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=55eFSkncGFA1NcuGD6JtVCubCE1q4ALGAUlQDT4wuck=;
        b=rbuZjyYZ/ppQAxpZIOyXoZWF3BLYyo9yDH1qK+KV66sW1ICulmWQaUqimP/WJCxmxz
         /HvUtGskWkofDVHZe3KzRIDHrwPn9EGBFAVtcPOgqdI9JNjZUuMOhPHaF2dFWf2lgRrP
         jjSHUA99kPaCKVx7jhxUhkou9DjQStnImK6FroLMgY561A3IDaIg19fbuLdAYxONP4yw
         hJ38mOc++SXv92MRa1OGSo0w4w6Fp/vIsxqZsjzJ0jqAQ2EpqCrG98X6Ic4B2I/kBxtZ
         aexdaz3sOw8+25VYrSdGy7Gir1NLEVIz+mS6yCPOOnof0ZqfgtLep7DR09ezj6X6ZE9J
         uD6Q==
X-Forwarded-Encrypted: i=1; AL+hErFy4c5NyqZAy5ZxpeKp3hLHLu6mp9cYo4P+9cedlCVgPqRj1ap97v+O8qyAWeks7FrbqoL9JWCK6PqYR0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BCBW4mGJ1Vu6vd4d/viDUM/hbKnvQXtuaLw9KKIM8IR0bG7M8
	SuTyrF4L3fqTe0QnylTYAu3sZnBft2Yuxt76rVde5ZZm3Ar11dxgTfpERukg5JL5
X-Gm-Gg: AZFdTZf261TWiYX4GHbN05kxaZ3DMrKSOkIpVpM5vC7EW4yuBnVbgT0XE/JygWaoVcB
	qwv0Pas1Q33NVTQlyhLN8myZe8FnFt1w2FHeFiuWXccQOobjzC8h6EQd5geWyD9azAc10RFVsEf
	bl7OoDsXYUwMJriNEabA4KafqVG/tWbDq1/ojkLVt+40YZUC4UC8Z0PiocSmwxAvwXIBpQKUFR+
	HbiXpKV/7z9qfESLCFFwl0dqaS5VpTvHnrg7TJZgYl45YvUeKIQvH4Rpc7Py8lyGeNkVBd6b7ml
	jqp8tqDX3hBoLWZ/rYZZADXCuz/+fQHLpk+8nlpzF0cCBtOqaoieMTzRBApHC9EZ0Q/g7P2cgM5
	SK8uumWo5vrBCgqN1gZvKgsLINm1LYmi3OfKkxjspPNd1l3Oe0R00xXxduE4+PnvPX4nn0zzeI6
	1nHktfarsUW37cQC/NpNMEWAH1HguZQv9GGK6PXYymyvKgtYxyaskJywwkQBcgU4SVxr7PNSPU+
	YKRcxhuv//oz24oEEgdXQqDH3GWzO+peAercYzHGwgUBoVlkjk1p77MCt9J1aHORYeTaiJvjQsy
	izViNOcAjJpYCxA5uCe7JLDBoQIro3mMFj8=
X-Received: by 2002:a5d:5d85:0:b0:4aa:e105:381a with SMTP id ffacd0b85a97d-4abb58ec01dmr85959254f8f.51.1796302059812;
        Thu, 03 Dec 2026 04:47:39 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:39 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 4/7] ASoC: nau8810: Lower debug print priority
Date: Thu,  3 Dec 2026 13:47:30 +0100
Message-ID: <20261203124733.2101884-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The PLL parameters are of no interest to the general user. The message
is for debugging, print it with dev_dbg().

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index de268eb68e53..b5b18994ebaa 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -567,7 +567,7 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 		dev_err(nau8810->dev, "Unsupported input clock %d\n", freq_in);
 		return ret;
 	}
-	dev_info(nau8810->dev, "pll_int=%x pll_frac=%x mclk_scaler=%x pre_factor=%x\n",
+	dev_dbg(nau8810->dev, "pll_int=%x pll_frac=%x mclk_scaler=%x pre_factor=%x\n",
 		pll_param->pll_int, pll_param->pll_frac, pll_param->mclk_scaler,
 		pll_param->pre_factor);
 
-- 
2.56.0

