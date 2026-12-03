Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287916;
	b=k1LKfh9E7TYbRxJJf8N/2yYC0yQ5Y4IOYWB3GQz02c8tF9rvovdM8Jvdf0bFiwjPzNKs
	 HM2mrx1v3iL7mkF9ZSeeKsRMayfeWiMaj6YltsRBkRRihA2yOUj2dhA6mJ9eGJFVQLx6W
	 4tSZOSLMqL0qvPY+kcj8woN1GKjAiF+E3aaduBoXqMb3CYCLfo8eX2BIBrhb3h4EalHJD
	 tYOOpnmxLqTKUmjDLZPhkH4mq9UfHfCk9sIRa1R1k37rZkOaUh7NOF9e+CAq++20g8/sm
	 swLrOrOwVHluegyNrNbAlNioCxW2gP6veoaOtpxVoYGb6kCst1sIukTshWeD67Tm7oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1fOmzXn3u9zo0sna15AzAfOlCU75reFcJrhzZETswUk=;
	b=QxNfkWZjpPLvlCwFviPmiKuf+aoPXgws/so+dImnuFR1Oeny2/SJ9m6LbCyZal9NrX25
	 Wz0XO1C54jvC7kj4gWKMLZ8MDytSdS/fEijK2usufwLK1GpKayVA4uFSj4mzOUbMq/2kT
	 LNVjp+4hNAoeXxvyIf9F03MVbZgl30hct2t1V5YtLw55s9jgJYHniYI9C4qZ/VP6Z32JO
	 8wuJdeMH4PAUV0KQJoR6G/yEeVK+d4ChDLDpLXuswOZYKP07M9sisgPvNf7e/vmLVNRTg
	 ea/NFX76hAQTWLYA/17sehWagiuD6SmhV9zlNvAEfUm1OKX6HQBb72CdRNblLgGG72w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GMNMLq7N;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F60606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F60606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GMNMLq7N
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso6528820f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287914; x=1796892714; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1fOmzXn3u9zo0sna15AzAfOlCU75reFcJrhzZETswUk=;
        b=GMNMLq7Nd1jtcylBxWAjqPddf1QJXvn6dPn1w6qO4OdgwO3oyvQ62/dl6+8mo8EUSD
         L1SNlbmluFWW7RUzVhWwH4IChF8sT7M7y3vofBZswtssdO5x3kWYQ2k3vyr+g5umBRnk
         f71V0d4Oa7z8LPOkck41tKf+tpGyy+LrwY1Qk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287914; x=1796892714;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1fOmzXn3u9zo0sna15AzAfOlCU75reFcJrhzZETswUk=;
        b=K7rcoCPLD+Aan83sdyTIICIQH76/GTANtNBrYf7VMYg5JERKW9RRqr7zfpaXLqQaF5
         bhUJAKmeuiBDjuGUQbmh34bXj+dSmy8zljW5R3YTr87hBYeG0Rk65LajP4J/vT2gMDc2
         ryGv4nnwCwdtexSB5Zvyl3O88ANkfaTboBK5Rbx7hailExwRtTmxbNn2l6XrVZ4uVXpD
         oncgxwx8XrQnRxlNa4ZRKK51Yhy/bgvv/cYGrt8nLS3jDnrjJPm7BXTTeH0txgoyM99l
         v6qLOcmJqxvaQROH/6YHQ7DjUg77LukmTOtSC0+GFFCSYsGNmDnWZlYqtBBpionhmYCo
         fXIw==
X-Forwarded-Encrypted: i=1; AL+hErFUkOQOfW32YEO2kCHkdMnzB/+9ywf9WTB0Md8lfElUMwXRP4tzAyEs2hgeAgFQEPkR87QwIdut8n3Xmpw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Le7rm+8uQ5Yhiq4jsqNeuKfZtvS6/+xqKEshvBRO5MShXPmJ+
	2YPm/985dZ3r+PGr1PouK9u4Ig74KQ1FiqIcXbOrCLr66VlxNZW0ll1xFwzDEcICoyM=
X-Gm-Gg: AZFdTZcv4Ap1NO02suSPT3V1/fiCcHHmn9ZQLSe6DSPp6F7n9V2wn1OvKbe1t5Lewey
	yffC38QGmBouY97RfKq1ESTDkHi3jW6Bl7WpdpwWKA684h0J2HsNcJ7Z0l8erQLJGY5af+o+KYI
	EKvLzkod0AVMZW10vMgR44bWLMoksyX81/QBfZmSAqRK0qhxUxTl8G+B2qCkZ7VO7JOBgDsFwJ4
	Pf53k07X99N2+JVANscOWQkfGVaRxm/xMU+whuNjBV7A1MjIoFtltWLKpR9V7N62/2VnNe+m8m1
	1kV4dnbiI7UNeG3+C9tf3QN/9JtndO2xh1NiBE61B7ffk5HWE3OlOXUXammuwD+ndyUaZ2u+92F
	f79pglH2AyQLms2XPAAWe1k6ZABQlrTgEwM2zQbFmVMyWdLw3Uhxe9GgwsjnJq3G5ergNwhH3bU
	BvT/WAqhqpz3HM+URqohw2G3cFfb65RM5BkDPoQiEfeJ5cqHih6LmJfcXrkXtqab2IvcoBn8F8+
	OJGvqQy7PNssjefeXferSsde4JkCIzW8bYMXWxrbR4p+dkA4kYgCcgjPqH039siNKdHsE7QaQ/F
	MaZxU5tMgJ/C41hKMruW+BC1CNwg3+yfsqAfToi0LfdGe3rSNCz3EVeVdgsSySz5tbnnU/T4V7I
	X6lEyDlg5GO4=
X-Received: by 2002:a05:600c:3ba5:b0:4b0:a307:46f8 with SMTP id 5b1f17b1804b1-4bb8880f29bmr928502315e9.10.1796287914240;
        Thu, 03 Dec 2026 00:51:54 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055483sm59493485e9.6.2026.12.03.00.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:53 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:30 +0100
Subject: [PATCH v3 3/5] ASoC: pcm179x: Add left-justified formats for
 pcm1792a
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-work-v3-3-e8a96f1c44e8@amarulasolutions.com>
References: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
In-Reply-To: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

The left-justified format is supported per the datasheet, but was
missing in the table.

Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 sound/soc/codecs/pcm179x.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/pcm179x.c b/sound/soc/codecs/pcm179x.c
index 31083b438b0d..559ecaa32f59 100644
--- a/sound/soc/codecs/pcm179x.c
+++ b/sound/soc/codecs/pcm179x.c
@@ -75,6 +75,8 @@ static const struct pcm179x_fmt_table pcm1792a_fmt[] = {
 	{ SND_SOC_DAIFMT_RIGHT_J, 16, 0 },
 	{ SND_SOC_DAIFMT_RIGHT_J, 24, 2 },
 	{ SND_SOC_DAIFMT_RIGHT_J, 32, 2 },
+	{ SND_SOC_DAIFMT_LEFT_J,  24, 3 },
+	{ SND_SOC_DAIFMT_LEFT_J,  32, 3 },
 	{ SND_SOC_DAIFMT_I2S,     16, 4 },
 	{ SND_SOC_DAIFMT_I2S,     24, 5 },
 	{ SND_SOC_DAIFMT_I2S,     32, 5 },
@@ -144,6 +146,7 @@ static int pcm179x_hw_params(struct snd_pcm_substream *substream,
 
 static const u64 pcm179x_selectable_formats =
 	SND_SOC_POSSIBLE_DAIFMT_I2S	|
+	SND_SOC_POSSIBLE_DAIFMT_LEFT_J  |
 	SND_SOC_POSSIBLE_DAIFMT_RIGHT_J;
 
 static const struct snd_soc_dai_ops pcm179x_dai_ops = {

-- 
2.56.1

