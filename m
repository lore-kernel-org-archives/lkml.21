Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287917;
	b=SciPhtaJ20wk1afM+jTP2TIrdWZ3xoPE/MpBKhCGMNEPMb3M9jGzYaWW7nNVOcaqSo/Y
	 2txWxIY4bpjsEdKBKGL9VxEporM2eks47byKUT9LeWKE8BmMfbPcn3hFaJR5VJNExG5Md
	 BgmjN+aypnE07TZELJD/y6InDaDhBpgMb+i5QSiZkWnHuHJt/uiWEv3a2hanwu0QKOxsE
	 c1PUax52BMCbFCpqvtKB8O9diwcLaShs/L8o7cXZAynRD3iciC2D5PSxOqivipGfi0ynV
	 Q9rpkgpxynhfu6sfTS/Ji0KQaU/fTPBAtsmE31H2AyfTFj2PbZ3O72CKEpNDY6FLmpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=V3YlNhhuf2Yco7e2pUD4j0ggYxqqI3uL3tBoX+88A5k=;
	b=hoSIehlxoZ+Z+lYqeySRx8Fv+8ZHUexMYOCXk03ztMrtoTtOU7jvfT5i6+8JgX6AW2Fe
	 WxRStNnYkeNcUI6qMkC3tfvaiudNJ3xGEZy+AE8VCMNRbQz+1yixJcZmrizFwXezJoV+n
	 epcZnMREd7iHVcJNFy1RjJSgWsQt480CITeo39/JOSjiCtqdFUpNud7SMtRsmtIpI8kuM
	 wHsATp7IRTlE4Vj6jz+TC3Bhe5bsgvxzVqoYxgF6wKv3bHDMXqrlUgkCxJTxFfU45TG6E
	 6uG7fn9XpfBPKUjOczQKx6EXqpw7CoysahvpkOSynTgVuS3QICTamd/GO9UfoWzDPUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=P5CvFfXB;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A24606A69C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A24606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=P5CvFfXB
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so129582905e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287915; x=1796892715; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V3YlNhhuf2Yco7e2pUD4j0ggYxqqI3uL3tBoX+88A5k=;
        b=P5CvFfXBDgLiray/tmezYzLSn3VqA6PsdVRhm1hHBBaGCwiwJzBfAlX35ABZmK3kc7
         mSG5hDZceaWe0QiYIHLZxWdp9d4ceSdxAguQS43i6iGTHmiYMOzU/rBD6ouduPbep6gC
         GCJxwKBSHD4S4nlkp1u20SbXX+EEQN39BnbpI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287915; x=1796892715;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3YlNhhuf2Yco7e2pUD4j0ggYxqqI3uL3tBoX+88A5k=;
        b=E0dbofD1rFjgWGJDP+GtebmuBK7fDQiXUJtpJpo3+XjfcGJJA77U6sTK61CMosxvMg
         gKlVbu7BPQWLjWJZKFRnDgp5n2TxUXk8zyheozaPOixnEOjd2LLzxjjkOzLzEkAfNPbm
         ydK7Z5L6cFkjfyEIwUBJDWgn1QvZW5F08NvxJGIdJsthVhhsPsg38rpmffkZi/fAMQ2v
         0LiCCXWoYJyud3a974yjhXnbymyIf6F1tNMydHS8pvLhJ83z6cg5pEnUyPximjyg9SP9
         BWh8UuW0+QDndr9W3U95hcuiHWVdkdf/ZjCESjrcRbjOMdUVtywKgguCpWLUplWQgG36
         EOtA==
X-Forwarded-Encrypted: i=1; AL+hErFuEGgDKC5uQwteu4XEmtNqZcQIKideX/fCKXtVgO1CYerLESGFJ8yfSBStPB6vXfwGBnXFGAYb7zdaL1g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sX+SIVE/zEVfiS0BEc8Ex1e9Q8uWArMOsv7OihNgDqQUmqDgo
	ekN1I5RO04fk2WnzCvAyuGuXwz4E6oKvbC0D3ZAivzXjbIeYbPE2GzFaRT4soExHcSk=
X-Gm-Gg: AZFdTZdZy8QL2H42daKSMmSjoE1TIxCc4GwnTYiBC802a7qGmNr7CZOPb/2TwM/dCUn
	id8gd5hlhhGxjj81TUToSn/VlP7lJpBo4hfHu5rIKQu7upvOx3ZoCEsiC3vG+4qzJqEDC0CXNla
	4FWN3Hi/DgmqQCBsbc1xCIaEFYUaR9ZWLpjHLaPBM08gjPn/pUN6rIHhMvslI6uQQnb8ZdWxf6A
	1rC8i89afLmjfEr/ytmNC1AJx7pDCA4NqQE+VnA9FxoNbt7WG8YbdOe5i686byLjKRkCQIsGrv+
	R1u33D59wJIG4/ZbJYy5FfQTHu+ilaxHEpkbjh6mViQ2kDJBn1uJ3M82VtF9zE9iB1ZpbioX8Ob
	7pHukpLh6vd6xRmW3F/8KBBFyy80hGO2LKyyhQ6l+y7VqD07j6uaFd5b27ymZRcM885cClxJnR9
	6PdVtm9Eozkp+HPnWmBPAj1chgPXUcrLwjli+Z7SS/H1V8z/XFZynibpIdceyTpdghLDjeXB1Q/
	0TH+ODOrGCqxHbDWvY5M41w1wAf3DSyjH16D9PsxfrMlmtDKJWCOsDbpt7yVDgml1t2WqvW6MPy
	vQ42BtPXY/1GTjKb1Iq8bqyoCz/sJtZIzShdADy0B38tpSDfwDLMRZasyptmsGllEOupsonQ8lO
	TjOLLbvxfDA==
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr868419535e9.34.1796287915412;
        Thu, 03 Dec 2026 00:51:55 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm62479815e9.5.2026.12.03.00.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:54 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:31 +0100
Subject: [PATCH v3 4/5] ASoC: pcm179x: Add compatible string for pcm1796
 and spi_ids entry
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
Message-Id: <20261203-work-v3-4-e8a96f1c44e8@amarulasolutions.com>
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

The PCM1796 is fully compatible with the PCM1792A.

Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 sound/soc/codecs/pcm179x-i2c.c | 1 +
 sound/soc/codecs/pcm179x-spi.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/sound/soc/codecs/pcm179x-i2c.c b/sound/soc/codecs/pcm179x-i2c.c
index 5337bcc7c62c..e81e20fadadf 100644
--- a/sound/soc/codecs/pcm179x-i2c.c
+++ b/sound/soc/codecs/pcm179x-i2c.c
@@ -32,6 +32,7 @@ static int pcm179x_i2c_probe(struct i2c_client *client)
 #ifdef CONFIG_OF
 static const struct of_device_id pcm179x_of_match[] = {
 	{ .compatible = "ti,pcm1792a", },
+	{ .compatible = "ti,pcm1796", },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm179x_of_match);
diff --git a/sound/soc/codecs/pcm179x-spi.c b/sound/soc/codecs/pcm179x-spi.c
index 192fee90c971..4b873f2986c7 100644
--- a/sound/soc/codecs/pcm179x-spi.c
+++ b/sound/soc/codecs/pcm179x-spi.c
@@ -31,12 +31,14 @@ static int pcm179x_spi_probe(struct spi_device *spi)
 
 static const struct of_device_id pcm179x_of_match[] __maybe_unused = {
 	{ .compatible = "ti,pcm1792a", },
+	{ .compatible = "ti,pcm1796" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm179x_of_match);
 
 static const struct spi_device_id pcm179x_spi_ids[] = {
 	{ "pcm1792a", 0 },
+	{ "pcm1796", 0 },
 	{ "pcm179x", 0 },
 	{ },
 };

-- 
2.56.1

