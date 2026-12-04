Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383398;
	b=rWrsW79YMXJgqrLGr/csvGOtjjrgVuxOSnWU4wZGN7XGC3Zth9dy2UAolrahxjboeJ5O
	 Gk0HvsKtHo0c4+//13uJuy2aguC/58v68pauwYYvIVkNFbN9wFQLoNmfdyDf8/CH4F74m
	 SBl0FU5EzSOrfizEXZoOaxIwt9dQtagKljmAhLYeKLyqHAwQsz8gGYEhQAqnzaAy6eIU7
	 bU++BmzoBVZfDjbiHYzcYp75LcU3xFyuuReJKTZdyM+lVGP512WaQjZ6rMwlykwQu6VEc
	 V8ak5L2LLpiJ+AFD5k4TECYDQSralUsY16STXxW6jiN/S1sVI6kXnMETre4Fm6e+u3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HlkkIQhH/g8X+a657BUKkfQfSxWERxKE7SxNI9mxCAM=;
	b=jLQSSjjAAmSZQRykUN3WBvnW0Ao9fSggfCeQLvTRmlBwgb3H0uC4pMRQrklLxOxmYYnq
	 BBTmd7kZ8hZNocMyY+ejzvjCYVCywTg6tA0G8zlKTMmkwXTWqa/4q7rPvSqtM3X2ymycY
	 4ZV2uVCiFROQNZeTZA7pnpXCg1jyWF60aKc+NpCrN8XtdJ5hNSE8lnEB2aKNYndO7DFMQ
	 M7KQj7cJi19c5bKxz1w8N9eI6jnuAUkOjlfGNvAGkq/Qgl1pXanSzOT5Vp//lYk1vqzed
	 6sx7gHtUDtlP89//tPW76cg15ZUGa7tZYrX7buZ3IuvmTH0Y4u5kyvxRzH1c2Uzyhdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbH9rIKT;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80988606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80988606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbH9rIKT
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so486315b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383398; x=1796988198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HlkkIQhH/g8X+a657BUKkfQfSxWERxKE7SxNI9mxCAM=;
        b=rbH9rIKTqziaR/axMg96tXW2Dx2n+3CEu1275JoaI4pmMc2Ynp/gREWSzKAjC2ecVY
         87qmNPOQif24zr/WENWsxaBHDczeg9+BdYRjjlVvqldyNv8JJKpv9qiW6C1Y6x+ONn/T
         LgdIMgCXjSlRWeomUO4aglXTrhMTiM5m6hjLSlcidQNGfCtn7fpa5bNKjmjE5lJO5tld
         LgFfqksul1JV/FCITZIH51W2vvlJ05egHWWM4Ynsju3k+atAMfaMIQjwD2fKibF0vlf8
         HS27pwkzlMVEmlRpCsn+vk1eGdLS+onQrpgM8OHmm4H9od8KU+Fcw6R+krBjRw7dj8LU
         Mawg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383398; x=1796988198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HlkkIQhH/g8X+a657BUKkfQfSxWERxKE7SxNI9mxCAM=;
        b=gnaajJS50WIrC61LdLrx4PmheqoVCNrbC6MTbjzsvWzGjYjZxFMlsLBYY3m2s1xr45
         iZ/at6uTvWmqueXy3uHPsa0201c2EEXKZedEk1JOA9FciKlO9z2Sz8dHGZ46mtTOmJ8x
         U2KWq58DZBvtwxipwREcpUqLOV8PmGVsBON5JXsGSXFqQ0iGutzCBGqTB24JCqO9HL/Q
         D+K8S3tQXs1/NODb2eOVFGJFWcgO9kdi8Atk5meyuDrUye3pnJEOs7zrofZzW+5Q6M5O
         5MRoIxx/rA4Ya4rLwomIQPM/4nI1cK60mvK8G9lraHO0hv+lxO8edFo3EbSW3uq0N/W3
         JV0g==
X-Forwarded-Encrypted: i=1; AL+hErENQRfCfXrN+OkrMG0JDMlSWB5PwDGZAFvCvuBGVWdBViRyqgVJy2fOZjgpjr1jVo51QwoDlutU9eRB7II=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsXlbeVz5oAqnFlpEB7fqNjSzLk407/9yy63m8s2FXE+h6Lzak
	B4yDXWffge0bZ3yJawBq4RAo1i8vq17lIaE64Sqf79G04HMSGBQFf+Yc
X-Gm-Gg: AZFdTZfRe1xS5JK7mWZLlcJrLd+/JafwU4Fq0PI/B/ZKH2ynm3tsnToXBfXbi2DCk5t
	F4KZ/pcXOD6PqKMBTR5KSsxi5Cr1Bs0dgeocxX7XlRUiGoURHYOui8focB56MyJDVa07UHR0I88
	e3APZc1LUJYdak/YmaOTGXGernRsHAPNpemQCLlQroQYpcBC0S2DG0XtMtUvywgDRmoQl2r0rg0
	2zdAqNdVYDySZFBierMabmR/h+b49Wa9Xk+gnmeLcYPiNFc6ejXUQmJwElDvduYB8IHfco0s2ke
	ynf/oCeJSZQcmqiCB8Okhq2OZWPjcN/cBgxrMbP5pjAyjGqwptLdsesHYiZ03ts1uRtF+1wilb6
	n5smxw9UsjwuwyHxH3xkafnpQk9muW7ePd2HQ0yNXh4NfQPMRVh3oyT+I1eBBjvnMBAN+rMxOTS
	YvzGIQbW8uY6EBGkNr9ReRmyn5eS1PkUhJ794xs4d4/Y4uEu6nCacXPAI5DpvSpm6uWoKFy++O7
	tmzyLt50Ak+SxUzSPzhSx/CemOhBCSofJPfXAAP7t/YuKyZ0VVyPy8di16kXUxNfpDGDCY51LGC
	DvE6lqcSUwmRgHYd3GL8ZVGFCDIwErWCr1sErVB09AMla2crM8/JFd+09ROZ/DL7XDf303uyYkE
	LrTMnpno/bozVHfVL3jKNz7wQjwmdXa5yHlxxUaneN/tV
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b5e064b515mr1316871a91.59.1796383397820;
        Fri, 04 Dec 2026 03:23:17 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:17 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sheetal <sheetal@nvidia.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	u.kleine-koenig@baylibre.com,
	Danilo Krummrich <dakr@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Piyush Patle <piyushpatle228@gmail.com>,
	Chen Ni <nichen@iscas.ac.cn>,
	HyeongJun An <sammiee5311@gmail.com>,
	Anupama Kunkulagunta <akunkulagunt@nvidia.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-tegra@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 02/11] ASoC: tegra: tegra186_dspk: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:11 +0700
Message-ID: <20261204112220.63695-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204112220.63695-1-phucduc.bui@gmail.com>
References: <20261204112220.63695-1-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra186_dspk.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra186_dspk.c b/sound/soc/tegra/tegra186_dspk.c
index 8896f4f937f6..98c6afdf8a66 100644
--- a/sound/soc/tegra/tegra186_dspk.c
+++ b/sound/soc/tegra/tegra186_dspk.c
@@ -510,6 +510,10 @@ static int tegra186_dspk_platform_probe(struct platform_device *pdev)
 
 	regcache_cache_only(dspk->regmap, true);
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra186_dspk_cmpnt,
 					      tegra186_dspk_dais,
 					      ARRAY_SIZE(tegra186_dspk_dais));
@@ -517,16 +521,9 @@ static int tegra186_dspk_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register DSPK component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra186_dspk_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra186_dspk_pm_ops = {
 	RUNTIME_PM_OPS(tegra186_dspk_runtime_suspend,
 		       tegra186_dspk_runtime_resume, NULL)
@@ -540,7 +537,6 @@ static struct platform_driver tegra186_dspk_driver = {
 		.pm = pm_ptr(&tegra186_dspk_pm_ops),
 	},
 	.probe = tegra186_dspk_platform_probe,
-	.remove = tegra186_dspk_platform_remove,
 };
 module_platform_driver(tegra186_dspk_driver);
 
-- 
2.43.0

