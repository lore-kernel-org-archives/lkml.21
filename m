Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302059;
	b=TXRiyyE6d/QnhHFd2PAE7j353LrhvDAAGXP3xD8fJsMdmoE0m1klIICPIHKGUraSldsj
	 MC2pBwkfWhBayadYQPiQYCVWKVgj40YKme/o+4FqRqCvhJLzvCj+r9BaU66yHff49L0bY
	 /wu1QBnjfBCvk4uGGJerw117dV21PcW/VD0J3HehCbaib27B5ACWHQ7QrMfhjjAzeqPXn
	 x3UKcFYGh1lrcPd9vnaN2zeAEiKGNsqTeHzFkT9dAH1Hn9tgoCAYxA4I/blzZnMrB7z5Z
	 fJrAQ9EgO66Kt3V1nTQZEgVjK7NS8mOatoCnCMVZimS8zpbM1BDQBTt8+hZgRvEqUvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d/2hEPk/xp8A3vECKGMfs9AVF7xsrOSK+yVEQ1SOKhM=;
	b=43JvT8JoDfRspnMX7fQghUU/7vTEDK0eEV/f1JCmb3fLORbUn/B6Lm6ChwrQK43U302N
	 hQ9u0ZETwdi96knRZNarPjzU8IO0Brgr/xP2L9vD6AH6YWriSzK62d/pYQYzu0c1EBAf3
	 gGvjbnodGm1RGVI8vSFmIwX9b4K93ZVrnvcomzg9ZfOOrnlR6CUte7rqiYLVCpCVOhOXN
	 6fDefwGwQfW1onT5aS4u6XXvJobu74H5CP7PacN2EdI2GqhF0aeXCaWMSM1nUR0Ft4VeR
	 ao8l3x/327p5w4yMb1tUiHpmintIivfTBQTcZbH+Mf4E6ptQcdItXeDFJoskjs40kLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/mzklZO";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB8F606A33C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB8F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/mzklZO
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso7761025e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302058; x=1796906858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/2hEPk/xp8A3vECKGMfs9AVF7xsrOSK+yVEQ1SOKhM=;
        b=X/mzklZOhlgdup1/jA5WbzoLhxN65BiSNnIGNwiPL6tktmokKGlUgKRBvCIv2vPdZg
         LNl+H1raD0YOafFQhWRiBvsDp+yYf6+jwLlX1zcaUPs5POUbyc3kd146v+wVJt61QGom
         TfKAo8ntMbP7Bz5FlUhwgmgBmIspyyM1zskoLK5BIx2fTio6QYLgiZbO3K08HDi5NBFp
         bh3Ko/L5c9h37o0mFYG+EzHVcpUVHo0oifSfkd67KJxLBB+KM0nsgCAvNtIgrUIwKPq9
         EDZENkpsYvEH5WJRQARt8oG4zVpYgNh8RydismoZAHLQzKxGWxt3SJt4qAoi1pzERnEU
         M85Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302058; x=1796906858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/2hEPk/xp8A3vECKGMfs9AVF7xsrOSK+yVEQ1SOKhM=;
        b=Vc4B9JEYp2C5of+lWo4OqgH7XYGHpHv4Hc7mn87KpFUraxLtpS0rL5z12uor2cQ64Y
         tZEt9bTg9aU0morFMkluhWvbkiqPRwabuNM4zKpUZsioLEhzkFoch3xSi/kcTB/AQtHJ
         l7LhRu7uEcAiLhq9296XpObTjItaD0r21EtrOwso1JdH225ycmqSZfwXlsEdhtdcxiC2
         yejdbKB+mzOvbPM/Q88ITiaT3CARRqwHbBQHuOK8r4MWc/dp6QeB/Tk7aKZ50sQhP47B
         pteEcD4RVlZ8h8CYsj/50WO3PsyqTL4lrnLx3l9OC3HnqxAK3atFx3yoI9JgCtey9q5N
         X03A==
X-Forwarded-Encrypted: i=1; AL+hErHZeGazSc1zjI0Gnr0gUPom4tQa+M7pCpngog/+tkAk2i6eZVvMhKelUZbkG1EMGzLYYoOxUJE1Ko6p6Rs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vHUXWFC4YP0qjJSjECfxOFhr5WFxwu6weLGG7r0I8mcxOFqq0
	YwHdNJzcrCr7XkbeScP6UfZTVc5ijDLrWEnjj7l/0qrNn1GJwgeRPNnk
X-Gm-Gg: AZFdTZdbWXDjeQmNezq5iMdQQaKGjiyjwHC51l9XyM4Q1b6VnW0WW2ZCORGD5F+cRrB
	iLQkTwud5IDkj3cv5/crqvSglW8YiFRnt1dfCXwkS7dRqzaV46xzGmrcsaP/YiruXzfzRfZZALL
	s9crb2emtmaeEMaOo2Znx8MOyyEm7ooZl9cpMzqeo5+VNHdaSBY7zfmyigzkY3tfJQoioEJTyJK
	x0YRssZ95D984BojtIlwA0SKKOLVag8Dot7lvFv/xZQ8hnBkjOxe/MDRFKqsFMTfTTDDDrF9W42
	NKszR6+SuTFPhg7Eh/+yf2eEVmM0hXP2Qm1ofnFg/tEwHniFz2LmMA2yBKVHfAqL6+Gz+yOaMM3
	NkzY4JAx0k/wPlU5PlZ3es2hc1efKj3van42S2SYLnF3PWlNDjyKimmRsOgbe4IK6F9tD0GsXaN
	+j0prCWohLLmW2dggEUveccO6nzi2MSJvBeayRdg9uwjVMZZd7rw1TghgdA/ejBVMW0TpanG42c
	49M2b3rYNJe/qoMWRvEW6vlK/vkAwQSzJQsq7kN+CrIWrGkkLp0ALy3yybKwy71wWBbmI0n6UhF
	8Jkj6OKWM2Rb+xXHsagIr0jpzJMK0xXNfO4=
X-Received: by 2002:a05:600c:4102:b0:4bb:b850:15ba with SMTP id 5b1f17b1804b1-4bbe19f2a26mr27520265e9.11.1796302057631;
        Thu, 03 Dec 2026 04:47:37 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:37 -0800 (PST)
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
Subject: [PATCH 2/7] ASoC: nau8810: move nau8810_set_sysclk()
Date: Thu,  3 Dec 2026 13:47:28 +0100
Message-ID: <20261203124733.2101884-3-mehmet.fide@gmail.com>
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

The next change calls nau8810_set_pll() from nau8810_set_sysclk(). Move
nau8810_set_sysclk() below nau8810_set_pll() to avoid a forward
declaration.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index e18439c2b0e1..3ebef741f07a 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -512,20 +512,6 @@ static const struct snd_soc_dapm_route nau8810_dapm_routes[] = {
 	{"DAC", NULL, "Digital Loopback"},
 };
 
-static int nau8810_set_sysclk(struct snd_soc_dai *dai,
-				 int clk_id, unsigned int freq, int dir)
-{
-	struct snd_soc_component *component = dai->component;
-	struct nau8810 *nau8810 = snd_soc_component_get_drvdata(component);
-
-	nau8810->clk_id = clk_id;
-	nau8810->sysclk = freq;
-	dev_dbg(nau8810->dev, "master sysclk %dHz, source %s\n",
-		freq, clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
-
-	return 0;
-}
-
 static int nau8810_calc_pll(unsigned int pll_in,
 	unsigned int fs, struct nau8810_pll *pll_param)
 {
@@ -605,6 +591,20 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	return 0;
 }
 
+static int nau8810_set_sysclk(struct snd_soc_dai *dai,
+				 int clk_id, unsigned int freq, int dir)
+{
+	struct snd_soc_component *component = dai->component;
+	struct nau8810 *nau8810 = snd_soc_component_get_drvdata(component);
+
+	nau8810->clk_id = clk_id;
+	nau8810->sysclk = freq;
+	dev_dbg(nau8810->dev, "master sysclk %dHz, source %s\n",
+		freq, clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
+
+	return 0;
+}
+
 static int nau8810_set_dai_fmt(struct snd_soc_dai *codec_dai,
 		unsigned int fmt)
 {
-- 
2.56.0

