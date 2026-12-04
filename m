Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383618;
	b=p2keBYth5k4Y0d1lYfGtR+TzSx99EKRz7TCm2FF+rGwypYxPsGP1XGxEj0otim3ZcIlI
	 oKm13gP45vMzb0ah6MDcNbld3yJyWU8RYsjWHeJDZ9r7+aqjxM/be8JwrsCYneiDOJgQH
	 poh9QdEaBniROe+7cqsL05u9r5Zhk97Zuyt/7b1ht2LoOuHBKXkF53p83iTQzhd2+MCSN
	 MBx64ylQciMMAeKUlXGz/EgmuZW2VqxRB6jP6ZLtr+rKBOU4XxtY+IRoaXegXle7iuTSs
	 YfUACqSFqUrlSyy9tnX+YVwld1qsvAMM2LC7JB1v7DdADfxy6Mlv+HFwglyr+c/1Afw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qScKg6si8ihR1HFcct6KWGh1Udq6jNAZx90AKKJrCNA=;
	b=GDazeoK8ONTpmbRZPN2+hOHdFx8l7wZ2U/qh+JQ8XEfOJQfxfbGi5EpwnGCiR2/fGzPU
	 adYgcmSLPDHlf3UOaW5WTbTnQWnYhQqIRr4d6WC5aGvghS8KCitfRszVfJwpxnZiWJc7y
	 LqWTijgtggsAVETBq1kNonTy87axiAYmWyDbF+Ys6p5bIhktYQRMuJKZ8lOgVeDsMdrLF
	 xU7yNh8VHaYmJp2a5dKqOHIwU0VfhPu1UvEp68zdE2z051i31lWgnpBOghYxGRztUgOeX
	 bjMkomT0RFdIM42g1qb0//rc0QhlDFQJ+VrdDq2nWY4MYl097Lff80eiUGO9my/hVqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gllEp70S;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBB2606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCBB2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gllEp70S
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f041f88577so5717935ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383616; x=1796988416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qScKg6si8ihR1HFcct6KWGh1Udq6jNAZx90AKKJrCNA=;
        b=gllEp70SI+Umge1hQA+JuoUd/g2TMXMXkvwW3QXPXOWjx/f+uWmTPWozrqcCTDjUGV
         tmYrCSpB1swOmLycra3zk+r51SKt5DSm4F2mfLfSZVEPkQWdaHm9WOXH6lCQOFhqfaCJ
         SU5WQT7kJswXU6voPCHeglCgLNFi6pyXw6ymXgkOHUWQM5LrpIzkL1QrLVKGySQ6hMPR
         tFv7M9qe5Wy73KnkRPvMtNvQyie7g8dO5dVgA6kttvNlLVHMhRaxEX+mhEl71lq+RsSl
         +CWNH6JoUvHNedJJniMxSmiYiBK5ltYwamlo4yaM7H+PdWBKnoxetlTfDwllUjJF3ZK9
         NXqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383616; x=1796988416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qScKg6si8ihR1HFcct6KWGh1Udq6jNAZx90AKKJrCNA=;
        b=2IDCd/GQ/F/Bz8GpNrMaMyhhBGLfUvVOzn07ZXCayROYhSuUQiq005PQD6CUdG+qQ4
         447a/CJ3Uz2RfC3KGsiNx1d44oRb6cT7jxvsYEj8SnwymRfXZJ5jGDJNawbZyc+aHqVm
         tP1yv/Zw5XCjO52xlJ6wkp0YPG99X/IkEVTS0t1zHK4eSGGhjkmqPlebjhd2jJhDQFfT
         6xJTMKy7E7wxxYNfYQNTzTLJoZuRcqYag4J/M18zQhgte8jx6Rfpfli+oTjE3s9w0ZRh
         j3hHCOiAGwHkNF4BTT65kwGpTLCvaN0LRc35nUwUSHKXsxiO1NuWZBgugvZjUzykHVyD
         sWuw==
X-Forwarded-Encrypted: i=1; AL+hErFp01/0UQx0NISqWEoonu3oWx02fv4IG7JBiWlDMOF+201vNkMK0//uWieAuf8D28K7sNa4oBL+5h6s2P4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVGatpvChicAPIeAEb8v+ogfo06sLGTBXAYCbhghGCUsdKH4pt
	LYDe4B+BnfdFekCuISPJq4aZLu9NsRpuxzEaFW7ivdH3UdHYyrGDYBGc
X-Gm-Gg: AZFdTZdhcviCmIq9R/NA1JbHew88SFu6hnibJDNU7TWiYiKl/sTN0RwXu37UifM4iA5
	aNSPMbuLMoQXbdtxExjtwezB0W/PfwwaGkQzlee7uOshJOYSWVBhWfH0vB2usOskWcyjB187iRC
	B+7Eti+vi9fDBuIQc1PYZCrYF14EClDp1dpLwa61js+sUVcEoI4fAbutUVbmH+fq7BuZVj4yktf
	d+71FVN+zYOU6Gz8zPo0IzfU+35FlrfWtiMNmj5EEYslqVD+2XmcXaDTUrjHOe0WJzkSMpV5vl1
	iZVnmcTukC+TFt9SZHCzfI+7iNUeVLVTZyIyWUTlXyzSYn7e9fKu/6p16CE7aFHYk6Lrlc+DgdW
	9Fjv9+J7tkcEHKScn+I0CssRfYT1QcW/j1cet0FqUe4SRmBwzeXDi3sCkMFNUAOCu868Tiq2BZv
	Evv+K6X+6OXCYEjuzcwGcDNI/WThR/H1uzyQlxsxw4R+gc2rIAbOvYxUDBztp+GCkrr0TxaeQ8O
	YBZJ00VFh1r07zkGqdGekYcYH8OC1XzvzPKH+cIdZbFVegDJ2bJ/PM1ks3JjfU1An1BymAr6Qed
	LXZDGj0wnzS5IuYTJkIZzmK/L8XgRJk9YWZwgWrvALhX4w2Eo91KBeY3k8KS/mhQ3vz/FlezwBR
	wNf6Vi0CUBt+gquPjYjjSOI9R7xbhW2adMlla43SyiqlW
X-Received: by 2002:a17:903:22c6:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f1b9ec5b81mr15001835ad.3.1796383616193;
        Fri, 04 Dec 2026 03:26:56 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa36fsm10124665ad.25.2026.12.04.03.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:26:55 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/2] ASoC: codecs: ak4458: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:26:25 +0700
Message-ID: <20261204112626.63927-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204112626.63927-1-phucduc.bui@gmail.com>
References: <20261204112626.63927-1-phucduc.bui@gmail.com>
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
 sound/soc/codecs/ak4458.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/ak4458.c b/sound/soc/codecs/ak4458.c
index 11b5e4cc11f8..9683e775a564 100644
--- a/sound/soc/codecs/ak4458.c
+++ b/sound/soc/codecs/ak4458.c
@@ -782,6 +782,11 @@ static int ak4458_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	ret = devm_pm_runtime_enable(&i2c->dev);
+	if (ret)
+		return ret;
+	regcache_cache_only(ak4458->regmap, true);
+
 	ret = devm_snd_soc_register_component(ak4458->dev,
 					      ak4458->drvdata->comp_drv,
 					      ak4458->drvdata->dai_drv, 1);
@@ -790,17 +795,9 @@ static int ak4458_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
-	pm_runtime_enable(&i2c->dev);
-	regcache_cache_only(ak4458->regmap, true);
-
 	return 0;
 }
 
-static void ak4458_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
-}
-
 static const struct of_device_id ak4458_of_match[] = {
 	{ .compatible = "asahi-kasei,ak4458", .data = &ak4458_drvdata},
 	{ .compatible = "asahi-kasei,ak4497", .data = &ak4497_drvdata},
@@ -815,7 +812,6 @@ static struct i2c_driver ak4458_i2c_driver = {
 		.of_match_table = ak4458_of_match,
 		},
 	.probe = ak4458_i2c_probe,
-	.remove = ak4458_i2c_remove,
 };
 
 module_i2c_driver(ak4458_i2c_driver);
-- 
2.43.0

