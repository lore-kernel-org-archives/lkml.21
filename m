Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383435;
	b=S1jaSqYPZNa7s3KWwQ/WXnQvCp5HgNnKYnDOgUX7Nj6C6cSc2q6rJQRnPBfpfw6D26M3
	 FNziP4LCWPjYYkouTIkBODYyAfTex89bVd8LiSt3V0ijpov9i+QOZ2UTC4Z7zfO+dIYs1
	 cSk94z4HdkL8P95VH7bkjD/pkp4pbsuebXrHinXfgw+9uAW8tV28fncbNGu8EQlBwoh7U
	 N9V47R8jtApyYNENvvbBkwXMe9+fIuN3zVAkEb2+CXVcSuIcbLfqoK9I1ZjEKVeX8ZadA
	 WcgOHTm03OF25cF8rdUyNk/sEi1GjNVC6aktOtu1Jp5G+zm3MThQccjzZLmnC8pBqCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uqmD5bN3++vT3vjhgDoVI0UkjUqwsOGMlfRRqL1bZ2I=;
	b=tBk19PbVwGDhEq4oXmMwgGO6ngqhw1Xz1kquHClG3vrmWKDPVwH2RD3GYr7p+EJsi1J1
	 eb79bLJix17NIO+xH6VO032JHK3nmvnZqebIeK25PbgwUR7vIiBt79KdB3wWE5bX4/1lz
	 rQh97c1cUz2+keTVqglN1KnlwS34r0OlkXJgVKDG/KkpQAS4rSe73Dxo9vs6U2lE3iSXC
	 jGvo3u1mui3ALzu/xm9J6HAHnnH6rQP9774J7McqpMQXtYd7jqhebi//8xcPc2d5gD483
	 mWb+JrfA8UhFVUTsEcXk8NcqSm0L24iMrUY9cD+Cdh+Z8ZYslRdmZoJLXOKgntqbY/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QJCp1YN;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACA7606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DACA7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QJCp1YN
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso1048681b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383434; x=1796988234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqmD5bN3++vT3vjhgDoVI0UkjUqwsOGMlfRRqL1bZ2I=;
        b=0QJCp1YNXq5IrtsdEHf9w6jnLVivjjEjsDRWuZcz4984b4Sts2B4b6dD7hLUM7aViy
         cqpCAKc2TRMcxz0ejzmTUZYLtxnr+HLasYUsCe/s1ioZ+5jVt5Z7A+rdfRDPt0jVKfiN
         NSgJczX80tGig/BYXnY6mbwR83SNSgOrUDC8yp9bLKT3VL9l5pDGX5+j608BlQuiAqBa
         vG1bW3vc0K7vttXCnzZPpBLV28zn1ra8BqIAaQPZe37sw8A9sokBw+N7Szbr9qV1vUHw
         g1pLLH6kkDfL26uMtdNdQpPUjAbsdESWvri9+dsF9QnVK9wnyhtmcSpju0aqhXcCLV/f
         9yeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383434; x=1796988234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uqmD5bN3++vT3vjhgDoVI0UkjUqwsOGMlfRRqL1bZ2I=;
        b=boJOLlDXnS4xME475iyqVcxldpRWPHcfcOWydYnRKKwpf/AZj7t4hC1z3rILCi129R
         ASi+a/nyu2QEdXtjKfFIRTwJ7l4giCAdliAskNqncHBraV95AvdONnXWXsxzHsLPHix7
         mNfVnSnacQ7uy7qcX5f6z2whOzj1Vfkzq8a6t4jrUyZgh5hMBdpufoHdO3uNUMr7CdWq
         FHdBRbpaIztKpgCPgCZpq8wr5IWKWhte7nEqyMmegHUe3iah61YYWfil4NuO3inf7Sr1
         5S0DZBLoTPvboTsKO6FpTntD/BgWc/fFqEO8zZ3hAl1EJ0ostiq1pbuSSMrqsDMGpevW
         S3Yg==
X-Forwarded-Encrypted: i=1; AL+hErGmd7Bg7UxBBAuB0IC28O209CVhszmix1q8fSnLn3DXzLmK+vXj9XQvbX3rOWb898LauBndV+6wZAgKcFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJYM/H21hIY48TPo2Pinb84rWx/ujQEtZ6xrKo/SB0LpB0DRAi
	85EwBXkx3RA5Wwvx/Vp2fuszlV9V4lPUsDRuO7KVNAjQ1scIksblPuCK
X-Gm-Gg: AZFdTZezrzLWgb4nsh1nZPb+7W5nPDP7CY5ckpLoJMCEdj+p8MkOUYp35ZeJm4KGN5R
	E+cuM6skkxqK8fODdtBqbWKzGD8K6qn1hWcIuDoGeHNX168I5N7O0OUEfpBnIxeW0U2CnYKlzWi
	QnWbZabgV9M7vYMP+rZmqNnQTVV2Z3Tt6cDV9EOa01VHXDBYaCym5nRWaGayeS/vRvnK3Z2dB5K
	UczDDo6kL/drf/JM531KzPI+QX3r561a7YkP2FCudBWE+zKAcXd1I9K3h0LdXTk7CRdBVFpkvSW
	qteFQNGw0fkiGofZujBCH8rXuIcstC7lXqPimkUNfXCQkoLPFdUtLmoctEUCwRxchLEKjgdHrkl
	xMtKV/oSf0vIK1PAkz59osdwFHD2QnQUALgrOOesIOzVr6H7qDR7Il3gpbfRnDn5ZJ2h0wqAHMg
	NNEKJwIikMJT4F4qhKhKEB3cjfw0TVNc/CV0cg0pRiZKnwJh61MlLRI63wHlB06NG1G3Uht40pn
	WEkXGX4drMSKyskuYnPPFqi/f88JW0cSolNQ3I9EfoPQcw+iXq2sO0kMDrGE9ET4H7/KC8XCAEp
	jxeJnehSzujRdjB7Wt/56mh/A0XOM5KwRfBfNREU4/GrA8f6UFwKG2BG+0JpdjOoERaH8B1K9gz
	tJXLcz7rDueg4PNHUQSRgKMtSRiKAFkKusv0en9DpYN+e
X-Received: by 2002:a17:90b:5848:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b5e06194c4mr1005663a91.10.1796383434106;
        Fri, 04 Dec 2026 03:23:54 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:53 -0800 (PST)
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
Subject: [PATCH 08/11] ASoC: tegra: tegra210_mixer: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:17 +0700
Message-ID: <20261204112220.63695-9-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_mixer.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_mixer.c b/sound/soc/tegra/tegra210_mixer.c
index 1c19c8c35466..c97b8491f661 100644
--- a/sound/soc/tegra/tegra210_mixer.c
+++ b/sound/soc/tegra/tegra210_mixer.c
@@ -924,6 +924,10 @@ static int tegra210_mixer_platform_probe(struct platform_device *pdev)
 
 	regcache_cache_only(mixer->regmap, true);
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_mixer_cmpnt,
 					      tegra210_mixer_dais,
 					      ARRAY_SIZE(tegra210_mixer_dais));
@@ -931,16 +935,9 @@ static int tegra210_mixer_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register MIXER component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_mixer_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_mixer_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_mixer_runtime_suspend,
 		       tegra210_mixer_runtime_resume, NULL)
@@ -954,7 +951,6 @@ static struct platform_driver tegra210_mixer_driver = {
 		.pm = pm_ptr(&tegra210_mixer_pm_ops),
 	},
 	.probe = tegra210_mixer_platform_probe,
-	.remove = tegra210_mixer_platform_remove,
 };
 module_platform_driver(tegra210_mixer_driver);
 
-- 
2.43.0

