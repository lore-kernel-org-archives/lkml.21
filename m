Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728431;
	b=DYf5KL3UgG4/8raBF/JekXD5xkieHJrenYqwjeBWPx8J+bTykLhH6jtY/oKZ6DFNMC5Z
	 sx50QMszoDPYTYvb8WOCiGgqfbYMcl7BVbY2G0bhBECPAW+tNZAkm0Rw1YQ0sTkR5SPSs
	 dG4HNB9YNwhssna1P6RXAswXapgRL3j0O2N12PZf0ajr+zubr8YYAxU9entwnxDHxP9wQ
	 Dw2CnVBKurygJWd/jrZHkUXi+yGpyys44Ph8vwAiT5DAlr78SeQFd7VNfZTRMRGHqrRM5
	 KFNlStOtIKdUDjFI2rZENtu3MX9a8yZzsu1XYgPR4GoAQXhNwZLZEOijXXdJ2d+6h4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
	b=ozvytFcsO4T1kBAhvvKaT4mo84GClomHzoNjxIH1NdreGSTtsozTK0jYmyMgNWDKC/Z7
	 tXHFTvrGnpNWzNIgH8wQChLOLjCMM3+kSj4yIIBSLcpDMR+/gsWLb2muUFHrWk8cg7Oal
	 W/BZ/3OPj+yuamB9oOcHD+xkPJOru4wULPrPXgCW1pHpF2yHNkNo9gDGr5L4BtfDX3uDm
	 gpYszot3mIOQpnls91jNwBQmaiJ6Q6Nn1+yAJe8/2gRoKJM52e8O/ufFHB0TG2hlji5Pb
	 rrnG6zDhZ+A4q5fXSzwhWqazYCCVGcamVWmYfI+B5xfbJl+78K1v9TNI1CSqWuMkgLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MsRouRLp;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EA3606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57EA3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MsRouRLp
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so1033258b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728430; x=1797333230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
        b=MsRouRLpYw2XEMjHW0uSHQFepMpT9xxzzlbU4RGRRClt9RLxlG9Eo1hDL28RAMgPYJ
         5UsRojUv4/GNvrzA25nr5FQ3FDia3KdJfLcYQzHGiKRaCegs/WBaD7sr6lePHXXyKO5h
         KBEeAy0S19insFq9tOHYwVHmEkwH0RRKr9/5kUKQCM/uoaO5vzZhllrqZh8J+sRWGvTc
         Fm5FyIneTV1ALQ6zDosp8bYV6nMDzzxLCUdkwBMak3kIzPHR1lUnMp0KlVvI6jlNRP7c
         +9QPKXPGdwF5xYzsPGv4gmZYHx2Cg3Jys4b4GjbePEqyotXKzUckKs8nVOAEKvQh7AHT
         9OdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728430; x=1797333230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
        b=rj7/N9iSDfoEGhsdhWfvC2jQ3h73sxrTI0JyebSybaA6n6PqMU53//qtFZ7P7kljgo
         KOr0o27Qh7DYwNuP0gi08jAP3mDIyPbQT5TNBy47PtBgH3nbmB1Si0OzAdkD1h8VKH2I
         7RThv2NW4sB+fI1mqiFEnpaHC+4hq0rOlL4WygtfBDXkyTy5FzqMDHoYl725K61YsuY0
         8gOxzx0LPEMHOoFELXaXxC44CZZ/1Z+puYmvuxwzrKZtNYkqk/uqPTYTkZjpc0ubQXkn
         E1Frfo/I14O6esOsCpAh1nGUUpHhesK8aVsllX74ZLCiSFLTyDHe3hvGTkii4Z+vq6tu
         rATQ==
X-Forwarded-Encrypted: i=1; AL+hErHeojwK1zhPG97gJ2VeaFJCoVBQWIJK1zpYm8nGLhd8ehjj2GpGYIzRfne6us4ZNlz4gg5L5c3c06OcULs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tbyRRVbeynVvdN/sN9GbKRHsjDwJsQXK4kJ9TB7fny3R9EODE
	UvzLZtBwxE/vTEgRdYiJzCrTOMvGWiTTylAtG7sLn9Tsk4H91dr3uZvW
X-Gm-Gg: AZFdTZcBL9ifX/M0ne+Q+mudCR1e3OJ9FFbawUeaPU+IWH1BDWQzm4lT4m+94pJtHKS
	P7ZtCqGI5wgtCQ/YHmQ0JSLmnLzggqHEGnBMA3BIx7quKT7zHIN3UpKxGtEfmEh1M5hc4EPH27o
	w1NvO6FQuN3jzF794kRqNka53wuDgn1jzGH1YQIzE4pI2q4dzwvEUZmkF8w72jb3xNaMEQ7hzTV
	zKaJ/mQd4nAH/pW+yrLXj0In8AEKcPgeKzunKQtDqnmY4cjS4av4QPuV4iqhAP9DSq4YIEWoKSI
	3QcC+3LoGd+nWJu68qoFycnlacLLY9IEgjDXFY5e6ENGhV9d0BWdQWyvwkLnxgfJ/kVI+xDLJzD
	b+F8UQ+YhIXf54bL6afJVWccPwho85gZb8y0b9iUr1Tk4YNEgGjltMRbuD+0n/moWTJYc9pKmjS
	Q365hLIaMrnl17pbdwHi/6aZqkm1vqG9S7F4S8i8rcAkdsJJqGeE7evCt2XmYF6XeATOktsGXe6
	27tq5wVkfzlTg60tUUB+pYdqTrzVzquadMeR4/Pk88QBXp+2V8lDv2q398Vvz2760r+BqFLUZ4g
	CtVGfmqpIEDonSzXZwh04L8Zl2WHvHm9uh+46azulX5ZNaOIX7SvpV0dzeFDggFSI42QYAhHix+
	riggOCL+QLPsVlkq2ZykdwXNJugVPiMWLHresj5zMay1AvbJsAMfRIU2AW+KJwrieFQ==
X-Received: by 2002:aa7:9306:0:b0:8a0:2580:c43f with SMTP id d2e1a72fcca58-8de2cb4d62dmr12648315b3a.20.1796728429607;
        Tue, 08 Dec 2026 03:13:49 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm7614011b3a.9.2026.12.08.03.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:13:49 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	u.kleine-koenig@baylibre.com,
	Arnd Bergmann <arnd@arndb.de>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	amade@asmblr.net,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Tristan Madani <tristan@talencesecurity.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 2/4] ASoC: codecs: cx2072x: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:13:13 +0700
Message-ID: <20261208111315.58981-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111315.58981-1-phucduc.bui@gmail.com>
References: <20261208111315.58981-1-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() instead of pm_runtime_enable() and drop the
now-redundant cx2072x_i2c_remove() callback. Also enable runtime PM
before registering the ASoC component.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/cx2072x.c | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/cx2072x.c b/sound/soc/codecs/cx2072x.c
index ee6abe6eddca..0ad205dbcce4 100644
--- a/sound/soc/codecs/cx2072x.c
+++ b/sound/soc/codecs/cx2072x.c
@@ -1672,22 +1672,15 @@ static int cx2072x_i2c_probe(struct i2c_client *i2c)
 
 	dev_info(cx2072x->dev, "codec version: %08x,%08x\n", ven_id, rev_id);
 
-	ret = devm_snd_soc_register_component(cx2072x->dev,
-					      &soc_codec_driver_cx2072x,
-					      soc_codec_cx2072x_dai,
-					      ARRAY_SIZE(soc_codec_cx2072x_dai));
-	if (ret < 0)
-		return ret;
-
 	pm_runtime_use_autosuspend(cx2072x->dev);
-	pm_runtime_enable(cx2072x->dev);
+	ret = devm_pm_runtime_enable(cx2072x->dev);
+	if (ret)
+		return ret;
 
-	return 0;
-}
-
-static void cx2072x_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
+	return devm_snd_soc_register_component(cx2072x->dev,
+					       &soc_codec_driver_cx2072x,
+					       soc_codec_cx2072x_dai,
+					       ARRAY_SIZE(soc_codec_cx2072x_dai));
 }
 
 static const struct i2c_device_id cx2072x_i2c_id[] = {
@@ -1717,7 +1710,6 @@ static struct i2c_driver cx2072x_i2c_driver = {
 		.pm = pm_ptr(&cx2072x_runtime_pm),
 	},
 	.probe = cx2072x_i2c_probe,
-	.remove = cx2072x_i2c_remove,
 	.id_table = cx2072x_i2c_id,
 };
 
-- 
2.43.0

