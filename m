Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419798;
	b=UXxZlfOCT/G53GQoPI1OSNVnE+sbKAN9QtqAPmjL3UxxfWrkk2CmGLH3ONbJFB641E18
	 ZnvetfGoUU5P5RCDNSg9aIw6JHQ2n1hIigJkiduBWr4uEQ5pRQfVaz0jdrC3nE5jK6mjd
	 axKbeOlbVkjGd/8C+KGvTRIxjqnrjqygoMCJqn3qW9AhjDGpqUtDU97/FQX4cf8FFe7Oh
	 j5ZsuHLqJatRUflFASQLoixOnHDcPae227BM0MXTraibehA/EGZa9kqXXxZYNa5CVdfz3
	 cJKnMCNFM9NHB1c5FU7hk2WqemPYOCUS2KxHk6ZfOs5/oHuQ3CDKGl7b4FGfxPXG4qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Emo3bpg1NPDlBV1DS9ag6ahJ05oxmzFb/5DD90t3k8o=;
	b=hTvemMP+8SSFwMaF/gOoyhbWPfuFUp1dq57hJSkh3WGnnImYd7qxEmh+pB8w64u08ZT1
	 iFT/h+Ej3kncWI065CBMkRWIrzL4/EuDXtZ37UlTN4A8iKgADZMZfyke04mDyrqoED+s4
	 WHIN1bBSOsqi5HLxf9OnaUf19hZqS5wZWCULz1Ojr7WlqIlprJKNFJ5dw8+SWEHxYsV6Y
	 tyeZd5HKpOkct+bwMdAdMxsPLuCESlJvuvKZfZ8rZijjlnOQHvIL6X8fhZdGm3MAv5nBV
	 2h/ESIfAvjl/GIHCKkjr2Srb1gIVqFlsyEGW34rQO1IbR49uzsCvy5BRBZioZHYlV4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="jmXFHJ/1";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C60606A68C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C60606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jmXFHJ/1
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5688a6079fso28965866b.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419796; x=1798024596; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Emo3bpg1NPDlBV1DS9ag6ahJ05oxmzFb/5DD90t3k8o=;
        b=jmXFHJ/1YHmygjOOE8+GHSUCvEy6+YYDAuCen6a/J8mpY/mPJfEAvEP1BnxgqeOYcL
         kw3RSoTh37pGe9VXObm8/e7hFG3OEPVeVuY9deGuvZUzR2+JOr1+7ZR1jIr+t8fq3S0+
         4WRApnAMRCVoXNH9TVKhUb9Pew99RRSKplcF59NVHuS1FKz4r/+XDTvoOM+JC8RsrRfz
         Y7leMKBsAFEfeUnMJKKmvJvpsmvn+cwZL65k+WwMaPAgJoVHfL4tq22quQ3U8g9Q3pyI
         wun/+8GDX42W+8piR/UFdbizOItj/NAcOYeFYwtXWUnHrDMeDrA+TmCm384W7GVMWddk
         wlSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419796; x=1798024596;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Emo3bpg1NPDlBV1DS9ag6ahJ05oxmzFb/5DD90t3k8o=;
        b=XbASK040D7QfLDuBTOqUuam4w/aTgbbPjDUFrGiK+3vBS5bF77dJI0nUWFZGGUeAu/
         h8vPqNotK3UWj2pHYUxOIZv9XNq+csjF0gg9H/clDmg34aY+mm/Zg7xZutj7WTEbHVpy
         zrnhovacwxKGg9VisOBrz9dZgux87GzacLFZkC/NzC4qjihcGrBeW7wow+o+lbLB4WB9
         1ZMlw+5R46JxxZEGDSKhwe+wvNMqXDY2BNIqSs84QNgD4aHgmMUyiKIBXTMfXZBfL21P
         ly5DikgDxyRPAHJtwi8P3IOVTSdbol9aSVyhClKkBUknl/0si3afaOVY80IAfWWTEBIb
         JpwA==
X-Forwarded-Encrypted: i=1; AL+hErH9s4F8Y7sqsTyR/Zn9tC3cSM6eRULEar3T3M8isd09MBDH5NDSzrcM/2ck8NTXSVMW2rg9WjY5XA1YIGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8iOc260aeAf5vnP67D3Sis7pb/MQ9MbocUDJKe1Zo0Ux50QGv
	JQZSnXGR0rWLxlTKnh0nuugq00cwxG3vdSZAVhuNrIPEjrsIBWod4cwYnXuwKNPH8EQ=
X-Gm-Gg: AZFdTZeeVvLZWKlR9XvaGd613+sqw/FOBg+Tb9qNJlYQFflOl/juaykLw3z3vj9s5qx
	x1i9vSXgQCp1XkUUezPQwlu7JSKNfk7xP2zREZUJtrQ+ifae48+mf26rBgZ4fhRLVDEJVUs496B
	BA2Hkm7EIRIBECInl0ByZTG1r9As5X5SETQHGg1y83qNi3HiBwZoZ4kmcEEMUJWGXuMYXC9WrBR
	1UxZKI0IJ1pbcV8PS3G41IkrCQ2NWqgJc36l2Ychg++7qTdOKgQszfusImsuPq+491PiXFedgj5
	0yxRTqkq7nKd+Zxqs+jaNu18ZrXLWs8eieCiQGDvE8SdkoTYJTbaKzgQ/nX9m7wz4sfEv6OZzPw
	sInaaF42sbc4CNT87/tb9CjLk0F4gabPh7NPl0PMofEfDr4nNUOPx2Jykm1QsQ16mrWuNcYfyyL
	jc874xy3yOJgTWIUTZVb7He+waQCM+cOF/uAn4223kE+13zETQZMVghwjDv4ueo2cw+Km27oycV
	fdoayscf/DyCMaOMWzqnvtx7fInbw/FIhvIi2mGLI7c55a7Acpyl4BBGTdwGnfonCWpp1kCPxVG
	Qv94K8uYu/50ZRd8pBZ8aLRLEHEZ+Kva8jFgBhdFGx5G7Rq/I/YgNb2bLaD+jmK5bDN0
X-Received: by 2002:a17:907:1907:b0:c52:4a90:fb91 with SMTP id a640c23a62f3a-c5674bb5c22mr151459966b.11.1797419796108;
        Wed, 16 Dec 2026 03:16:36 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:35 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:23 +0100
Subject: [PATCH v6 5/7] ASoC: meson: aiu: add I2S Capture DAI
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
Message-Id: <20261216-audin-v6-5-8589dad916ff@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1482; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=KsaDhybMkLGTxWiiF5S/+IFh0Ltf4+5Cw0KRez9dhy4=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdxclw7dKjzCsEh+us2tyF31NvmHWVIX2edmt/l8P
 ejuOP9uRykLgxgXg6yYIgvL9Hu/C0rVHhonnCyAmcPKBDKEgYtTACayx5GR4Z93XaL29Wu36yqU
 vJq6H93+o3baOm1LvOH8y2ueBt85/YLhr8iy1ov9j2Z+vqW3dKa/0EvZlZ3Pc6zetIWJSR68sGD
 TWxYA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Add capture stream to CPU_I2S_ENCODER making it able to handle both
playback and capture streams. Captured data is formatted from
"audin-formatter-i2s" widget, buffered from "audin-fifo" into an internal
FIFO and then bulk transmitted into RAM when the FIFO is full.

As for the naming of the stream "I2S Encoder" is kept as base following
the same pattern used for the playback stream and with the goal to minimize
changes.

Supported format for capture is currently limited to S16_LE because it's
the only one that has been tested. According to the manual also S24_LE
should be supported, but this is kept as follow-up.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/aiu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/meson/aiu.c b/sound/soc/meson/aiu.c
index cc890579487a..7be288cbdec6 100644
--- a/sound/soc/meson/aiu.c
+++ b/sound/soc/meson/aiu.c
@@ -153,6 +153,13 @@ static struct snd_soc_dai_driver aiu_cpu_dai_drv[] = {
 			.rates = SNDRV_PCM_RATE_8000_192000,
 			.formats = AIU_FORMATS,
 		},
+		.capture = {
+			.stream_name = "I2S Encoder Capture",
+			.channels_min = 2,
+			.channels_max = 2,
+			.rates = SNDRV_PCM_RATE_8000_192000,
+			.formats = SNDRV_PCM_FMTBIT_S16_LE,
+		},
 		.ops = &aiu_encoder_i2s_dai_ops,
 		.symmetric_rate = 1,
 	},

-- 
2.47.3

