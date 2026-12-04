Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383411;
	b=aD+RYTr8t3UTYC9lusXxhUkYbwxoPU+wg0xs41p9JAWgpekxDC4VEZy5B8NIMReiRf+S
	 reIbxBoYlhB8HtuOaST96nbpwXFtoVYsJGQhiLS+z5IEsBsbC/31BhaftxrEQGxfz6pFd
	 R8pgIykU5elzGD5C3tiOQE12ZUwGyn4zcf9O9l47iocYUDpFU47fIIu/p8/nnzqfS9IPV
	 dL1JuolJ9WyaxW9kdy7NTe5W3B2+SKfWLrRWpI58jDFPh25W/JwudwZcOMKWdum3cTRpe
	 sCOtGS7dSegOQFS/c+9mAzE6LjsxpL64yk517GTUWsVe7DHlQ3EFv30PVTXpoqSC6dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wfMv2hs2kHbwnKnSacT9FxCKtK0HVzAqpIu5OuOYZpw=;
	b=JZgvawU1K3h9QNpOw1tCdYeI3jMR1cycIX6wzTKGl8LTJIuSPLKTn7Ltb1aYyEORNxWo
	 cnYlESEQIYRNzoI9qDT2gQsX+/RcWEErxr7uzd6AXIbTgaSV2AjwipFTaf03weG+p4a+1
	 8l8nAsyfDoHMAKKadsSX9yDUZt9CSWWjkTmwhutaNw1avtzQfYNjRAqk5iKZUeGvX1qlh
	 tZmUB0eI9HKdrTDIpqmq9xp66ozDOlMfxzs8WI0odVcGKS6LUpLP5FGYCjFxUS+LAURYo
	 0GmEanGEC55O8o2Fc8cDFmPdt1MQCWYPKB0eitLvvLFL1jNEuv43wNORmtpcRBWBIeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjLCMci3;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC95B606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC95B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjLCMci3
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso435937a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383410; x=1796988210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wfMv2hs2kHbwnKnSacT9FxCKtK0HVzAqpIu5OuOYZpw=;
        b=cjLCMci33o41zC+fzi/nKGDs2XPl+i0bAma46z5J3GwsKtGb6Wa33kFjzcC1Z25Z20
         rCm6Lx+dCS5cB6Gatw0P93uqgtavzzu2o3tRYMl+sR32tdTGJF1hq9HDm+3J4xpAVvF3
         v+yab2vQcYlDMFlcOEw8E9YiKuv+74mSw/LEC1KNzs4VQYIwY/gV8tRzLpMc5zMqXzC5
         9WTMBV50lo64d/qNzmCekmYC9ANtiD7xIsHlKnfLus0b/VGSNF57MfP9mrkwzLOHVIih
         /O0xvX9SzIU81rm44XD4VO3Iux1FQvJzwPK3qNzvOJNCOKntyXBSWob7ORrUCSEc+q3M
         mfeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383410; x=1796988210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wfMv2hs2kHbwnKnSacT9FxCKtK0HVzAqpIu5OuOYZpw=;
        b=lJGHE2QwkFhytGR8iUPyDVJkImu+avN8gew5m8+wUfrp2TrXN9Y7+K6z2SSRcQW/nD
         8j4urJFXM/lshl16lUBckHKWwqtoJb1YE8GQL/+153WMhjZkP4ZQX2N7o7VAVPzzYStt
         7eB3XfGUKYP+erNdSvbfOlC5YzIsyf6+DCGsQXc8mRjT+T+jguvQzVX0eSF3yDGJBmz8
         n4LpC9JFMNDmt8z3r+k4uj0ZXzGT9xsj7oPiYIfqtiuCS23/9lnjqTgaBoS7O+lfmxq8
         Zygj8i0WjQP92bf5GEeDZy2AvueIAe6EbM37+lcEWfGxxN50pXOsSX0okmj1k633eYK/
         MQmw==
X-Forwarded-Encrypted: i=1; AL+hErESo8BOThCrb7muPh067fa4hgpUwbIlOerBxnLYcd0s8ahtQlokW8e02ewFn4ZUCVZg1IqrUY8lcalbx48=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN9XGr6CetnXOylHVZDIYU6mE2xrBQLW4SxOkkfDAvjqHQUier
	qDr2OgjVoU6bs3l6mxgHc72yE+qfHERl6599LMsXwocXeitWzGjj4m96
X-Gm-Gg: AZFdTZdY0l4cnNMM8T6Gpc0tu/KdjgKvLLISjHPBdYZn5c+bkoNTvQKvGdcS06VJnzq
	IxNHWEiaSJ7FvejOYR0qHhhmmwwuYJeatJYZX5TFeV0pxB7iN3eleRdIN9G16ft8adVZXc7gbdK
	PrOJvTLiBsAjVXOCJAu1gMkA4EikW5wUFzn9tGHQ1IRmk1lC064Tq1vFJ8ufSOvzl4SpT7lcwk6
	z6toBqvZNj40D2iMe5tgmxNiUN7TDM8vY9+uqYktp9HOtiGcerRMpazeRskYy9ZtjQ4BFc/5qAN
	38m3Eq3+xb4QDth7Lj7x3XNjFONSuaNWXPvECqduwCtqPYOODLo79hBK6J8fcUToYbvkVD5xEs3
	k0xHZF7c26F4werNcNDuy6UV7gYJMgWVGv205UahsEHdVKDW2rrzJxqB60DlTukExbIB4aURBSZ
	36MaqkriqpiRuqSjpId51Y7JoWSUglEfbz9+T9s7V+fZaYOAYLPyu4HNXyBC8J7UiQo+nT4yCVm
	IMzeJ1zrJjXunrxMXUKcG0wx/ZEWJjf/wyDTl08i9GNkrzIWx9J4MP3n6GJuYSCQ6v4Wwjcs5Kx
	UHn6XpPB+2FA28zunxlzUW6xaFz4FcYofXtjrEEpTKiP7j1NEHOAkM5mpjYJTB4MUetsdV4T8db
	QXvdgVVQjezb5SnwveDGDAB5iiCJ0aIL23ogVzEaWJcBH
X-Received: by 2002:a17:90b:274d:b0:3ae:898e:a123 with SMTP id 98e67ed59e1d1-3b5e0658b82mr1274010a91.14.1796383409991;
        Fri, 04 Dec 2026 03:23:29 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:29 -0800 (PST)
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
Subject: [PATCH 04/11] ASoC: tegra: tegra210_ahub: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:13 +0700
Message-ID: <20261204112220.63695-5-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_ahub.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/sound/soc/tegra/tegra210_ahub.c b/sound/soc/tegra/tegra210_ahub.c
index 3deaa599f53a..943bd335eadc 100644
--- a/sound/soc/tegra/tegra210_ahub.c
+++ b/sound/soc/tegra/tegra210_ahub.c
@@ -2632,6 +2632,10 @@ static int tegra_ahub_probe(struct platform_device *pdev)
 
 	regcache_cache_only(ahub->regmap, true);
 
+	err = devm_pm_runtime_enable(&pdev->dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(&pdev->dev,
 					      ahub->soc_data->cmpnt_drv,
 					      ahub->soc_data->dai_drv,
@@ -2640,23 +2644,14 @@ static int tegra_ahub_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, err,
 				     "can't register AHUB component\n");
 
-	pm_runtime_enable(&pdev->dev);
-
 	err = of_platform_populate(pdev->dev.of_node, NULL, NULL, &pdev->dev);
-	if (err) {
-		pm_runtime_disable(&pdev->dev);
+	if (err)
 		return dev_err_probe(&pdev->dev, err,
 				     "failed to populate child nodes\n");
-	}
 
 	return 0;
 }
 
-static void tegra_ahub_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra_ahub_pm_ops = {
 	RUNTIME_PM_OPS(tegra_ahub_runtime_suspend,
 		       tegra_ahub_runtime_resume, NULL)
@@ -2665,7 +2660,6 @@ static const struct dev_pm_ops tegra_ahub_pm_ops = {
 
 static struct platform_driver tegra_ahub_driver = {
 	.probe = tegra_ahub_probe,
-	.remove = tegra_ahub_remove,
 	.driver = {
 		.name = "tegra210-ahub",
 		.of_match_table = tegra_ahub_of_match,
-- 
2.43.0

