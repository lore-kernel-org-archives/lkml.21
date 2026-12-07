Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643603;
	b=LP6n4uucrpvLgw4x45l3Md94Vob8iR7E8LLR6V7tEcfr9adIallJ2IWhlA9cdqYc0cq3
	 7hUMbVPYmKRNWrUYAUuc3/IM10T9i8gtje2uPKvrpXpeko/Ou+GCpDIXyY/Qo6HtwxorB
	 WWYKdp+3cBLSrykyLpaajvIpQ/rdXLoAdUfUgAgsglOwPx5KQlzXfDe/+xbIQD3rbjStM
	 VoWT9ZJ15kX9WjqaD3dnt40NsHXWV21v5NSD609YR+Ra23mIrVxdTiJ5EyBx3SbtESunE
	 U/Rl64lU1wCEiVLGrCo7SPuznojHzHjTXK7B0pEqBlEq6JiMCbxs0lrtyQNbAv0CvmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GQUsoA+AJAMKPNwSmVnLwtqo6HmYr7TMaQ2DY6ilqpk=;
	b=miUuLj1t4tS73JInA8v4/gwrlsSZ+6a7OOaEGUosPx2mynAsyXTrfZgFFlrhHI30YwXW
	 w8XA/e/oybZytrK1uTjlE6IRlqUQYGJ7fVbDoSLADJlYN6kgHpcOrMreR//hup7QePqVX
	 sdeewWZl7irmjij5Xc71YPcQvuJAsdns6ypB9sLPX5ogqAJ2ifch6CLg/SftoZhnFacBq
	 ZAznmctLpZSh/H3mswGcRkB9dTUhQZ1RxKnqQf80b8Xm092OHrbK/HLLyozOFAoqiIDZz
	 4B3Ig1oyhMREUi1TZG+V+XWrLzsFDkrtEkjDZlY98j+52Liv6nZOcbllUO/pNGWwKow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmPRO+Fa;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043B9606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 043B9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmPRO+Fa
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so503086b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643602; x=1797248402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQUsoA+AJAMKPNwSmVnLwtqo6HmYr7TMaQ2DY6ilqpk=;
        b=qmPRO+Fa1X0P3LQcGJs4dM9NFGX86El0fbl2UseXuOx7rHFImsO3bepmr8m5jn8VPC
         DAhPIZ3V5UnYXppKdJsXTM0jF0cqA4rXnh85ySTXXvbpJ93xMmsa1ZInAftwWKKWpacS
         s+I7U6ou+sA+g+ixBPYfpAJu9LKqyBRF+eHke8QQMKtFBc+/J99TxzRTyt6wb7Ie5RMS
         s2hgcz0r+xF3pppC7Wweurwr48AHrPvZtKw2fS7aEaP7TnbqDIQDT6CA7DTA+9OWI9Xq
         lXR/fTS7YnmQ24tv/ieRrfW0RcpCfPKQ6/w8d0uwYoFxfc80QYibkRIPDiRI9YEjsSFY
         OKlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643602; x=1797248402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQUsoA+AJAMKPNwSmVnLwtqo6HmYr7TMaQ2DY6ilqpk=;
        b=VH5ERQGVuLnwo4tOz3q0DZJyQYIZff+zOKEBIGAPQSuZkmlXOufgkH4qLciF0QPvjf
         FnzsyYLt0AfyeMyaksGYYe+OI4IzL7zjNhM9idaPAeHJQCM4ZJURJkKiUMBE7Ye3KZSs
         WUmKRNSc6G/ZHoinjSUjeeD52RLGYm4wOm54DB3ohMp/cEABoCqy+LnJBuZXApBE4ZT/
         vMaS6szb7V/C9OBL0kGz0UGbB+idYblSYElcFVRJecsdewCrwZiW2M87E5EHrD4S7DL0
         vSJmb1gCpD8bqG76P9ljgNyzNzLK+Yv/oZdAD+rwOg1LaUL3p8kPVu5bL9tvpvhrJz+6
         XEJA==
X-Forwarded-Encrypted: i=1; AL+hErEHFZESm1FoeZvgihFCR2118OTGElziWt7dXOePBKb7xMrmKHI4SEBvM5UPRTWm7ZjWwiqAB19ern/3s50=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg64oAP4AEYgvKj3dHb8ApJpmWP1ZA0/YAYZIvSVL/nxOccm5x
	mB6p5i3c8z386nEIfvm09Is8n7K/3E/8dMwDH2z3HiFYS4/XnGibcV4d
X-Gm-Gg: AZFdTZcgvuKLz4tqZDofKwUGJsLh9I0V2QfXe1MLzDfz2AztJbX7CK57TFg29Fb8jYp
	+1D58Fj705Vc34mlKVY+86lFnGTvRPVtKzM5Jc3HtctKIUtn/9jOLMT4/jQPMYXgg+ql4WCirBr
	q8QMA6sC773nw7Bt+hLTDf7zI7Eb/Nj5z9+Pr0CTl9M1RVFvRqfaquIUJkMGtsh1vbxk5eDiKHq
	mGyuUHgxpEixQsPZEpXmyqO9m6jVrMb9VGqPEKF97F96+81JM6smDx7wi9w8g3NsdbKIf4C4Ew4
	l5tA160ZXkitDpA545r7AiqlTMYGQfiVcJKKYwv5X/kdVaRNTiZp2ofizmO89ivqvKD5TDDq69z
	ffBt7MoRV3+KuVbZKpfVQiBitSxRQp4j3tW4mx59UKXhPKsGGyaz3FrB8c3mXmfL5CEJjNlSYpT
	qbja4jY0w5wj0FSbc8SqjJe6H906v2juUbRFdvTjZGUzYK41KMwoBwiV8v78XrnANjEWfyt13Vr
	rsyBOEpQHn8i3C6ZJ5CGX4M3+YZK0LEsVHRNMYdDwou7xMgRJJCd8NqdszM8ekirKX2qJfEgEXN
	UaG58pviaPaaVZMLhse8ag9YMWXggjziVxgHox62g+qMry7nur0+195Bzmsxvcuohp1eMTi+3hz
	QMHYpSkgBNqjeSA/QhK+FXRR2w335eY38VvherzUs5kPM
X-Received: by 2002:a17:90b:4c02:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b5e0692b3fmr8969738a91.14.1796643602175;
        Mon, 07 Dec 2026 03:40:02 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm17178836a91.0.2026.12.07.03.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:40:01 -0800 (PST)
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
Subject: [PATCH 1/5] ASoC: codecs: wm8994: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:39:22 +0700
Message-ID: <20261207113926.491450-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207113926.491450-1-phucduc.bui@gmail.com>
References: <20261207113926.491450-1-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/wm8994.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/sound/soc/codecs/wm8994.c b/sound/soc/codecs/wm8994.c
index 8134be7277f6..77bff17147c2 100644
--- a/sound/soc/codecs/wm8994.c
+++ b/sound/soc/codecs/wm8994.c
@@ -4738,20 +4738,13 @@ static int wm8994_probe(struct platform_device *pdev)
 	if (ret < 0)
 		return ret;
 
-	pm_runtime_enable(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
 	pm_runtime_idle(&pdev->dev);
 
-	ret = devm_snd_soc_register_component(&pdev->dev, &soc_component_dev_wm8994,
-			wm8994_dai, ARRAY_SIZE(wm8994_dai));
-	if (ret < 0)
-		pm_runtime_disable(&pdev->dev);
-
-	return ret;
-}
-
-static void wm8994_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_snd_soc_register_component(&pdev->dev, &soc_component_dev_wm8994,
+					       wm8994_dai, ARRAY_SIZE(wm8994_dai));
 }
 
 static int wm8994_suspend(struct device *dev)
@@ -4789,7 +4782,6 @@ static struct platform_driver wm8994_codec_driver = {
 		.pm = pm_ptr(&wm8994_pm_ops),
 	},
 	.probe = wm8994_probe,
-	.remove = wm8994_remove,
 };
 
 module_platform_driver(wm8994_codec_driver);
-- 
2.43.0

