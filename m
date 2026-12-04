Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383423;
	b=pMne0CHa9/nsyCApP+WgvSxNzQG1LGT1waN0dxE/YASHR29AYhlOaq6x8iSesDFmKBmI
	 XFdBG7wGAkSeYswzuVbBKF2wJT/e8YZ481JB+daJJegGar8Xf2ljcCaaoyNDBCYrGLFpF
	 Fea2D7eizs+NiIXw0+n+VCXNVolnEyK9Uy5TnV9b0Ysl9EiKvCYncQO6rsodQZHl2/dpk
	 6w40VTVv5OhS3tR/YmoxCo+LytyGE4+2I1qe0c+EuLIgjprVdOUsC/W9O7Do5FUS5/HtF
	 I1M4+EVyy+seo45nusMSfGs0eG6MDWx49h1g1k4y+i/z4pU4MukirFBX53K7Ipi+pkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=btma0jrgGsMLItWcZo+1uhu5X87BQy1vd6UkxWy7OfY=;
	b=naQjOspC1GaMauyzvN2xXcYquJmGWB7CPTGDyeCD1nMOWTlBvS41Hw+oai7264rIJl3j
	 kqZtg1ECXbvC0IC1mfcjLQQ06oc/4hFTdw4FvYbpTP+8UPbdTG5kbwm3WB1x252v3YrFc
	 0GuW4OqCA3l1uJbkLfcK0fWEi/8VURGEBuMjqqTcsS9oz1mfJ1JQsZpmPHHppX70WaTs6
	 kh9q1t8/RSNaT+oaWk1/IrveTwBnLzXIjCqimWt8ynwc511sV32qZTEHzdMzUj0YdRTn+
	 3F53NMrZRt2eus+gYXEnAiFNyLqA30R+phO3qaMNfGWkH5sSCKxcaYEduoL8QveAPaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jX6Qi55d;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC37606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC37606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jX6Qi55d
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so576322a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383422; x=1796988222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btma0jrgGsMLItWcZo+1uhu5X87BQy1vd6UkxWy7OfY=;
        b=jX6Qi55dJCLWVi4C+53c50JzAgi9aGB3vCYQlMiuVfqqS1rw0cXzZECGiz20+W8PjD
         0x69wQ33oLBYbG1RpB3LQLagHaq9lSa4+SnlsxIxi7Lplnwuj59CO0fbhyohFX5FZ2JU
         5ASqq+mG1vtxOXvZ5A2Eov0gcG2KGDhi5s4dEs18b6mgZptAOOQgSa3MZKzcomJYqUmD
         gCHe6JYnoIq6Ce7oHIbVX6XFRwjpGc9TjMiVTjqwh/cHjAq4tQRhpbSn8Ll/EIsSGxNT
         J8URWnOKb1LPVJDxyGCPUxVllA+tAdeHPtDOj35BTvjuR2b7zs4axPxlt9AijALwho7Y
         HZrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383422; x=1796988222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=btma0jrgGsMLItWcZo+1uhu5X87BQy1vd6UkxWy7OfY=;
        b=mTSqvnaZTBtdafiIWiEXlM4+OA+pk2mQGspcWB5XsiTK7m+xpOX1c/k7p4JyC+zYuM
         qSjOPospLV6nYbYw7vCxLpAUlQSazjYRwrAHROGE8pbLdnwz7b0PxQ4JC5yXddrki+5Z
         il2AlBzDZPl5SVm5tLCjqvX/b3q0mzVIBMArHuVC1B3ryKjAvfXj6+2U1UceQlSQ9pJv
         DU8WHKIV7bwixTcdsZ1IHhdrFYnbmHxRZIdI/y0qFbNAfK/bVibVzw+beJMa6pzVcj1p
         U+z+gTx8Ke+tSls4fs2kIxcGSEoZMhaOBLF8qCcjR/r6IV9rNeH9M8hhqJ/mTc0El9C/
         pjDw==
X-Forwarded-Encrypted: i=1; AL+hErED/rTFJkZ+S7f/u6sdlAx5lX0+fGj5Lf6EVqGm9aCS4IiCuZvxJeJTg21RsU/L/UznExLuev39os8agmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtp9mM4326QZxkds23giV81FvkGSTecznc04d5C9gai8sU7tk5
	3mymBakMCthjVApMFp+i1XjERTm03CuKFqUbVQR8YE+kv+OnapNpDv/i
X-Gm-Gg: AZFdTZdg2PbB67n3WS7yU6tlhsKTyc18+Z8ijnanPBPZyjxiA71HPtgJu8NM+cYCmlv
	8ZN1SrFSgxix5N6Bc/2Kr4Pi8IJDDi41YScHhemze4DOxqhm+0dRZNnVSWDbnCxET2ijWoNVeck
	nE9HmTnq37tFlenlDoAYReop2crgrGPLHc/v4hVhr6b0nJ0f4+eXE9V+FO1NIAp2ou+Dq3PtQ/k
	OLh92P1IU1pn5oprEqTnKQos7mIMM9PuGrOSijdR+JqiOeF3qs4ZBhtQuXhHU6YuH8U99oKdJHv
	AIfLqePGccmWD9xXD5razrjns/Viq4XnT1m7cbRRCTqsNDwC5LBHsZu96fKN21qAaMLHiDP15yD
	VTiSW5LwC1GRoDYQaejN8/INMWMOTriYSbtQ6euwjgEpornpt7Yx4i+gQ+uiadF6NPDgRcOnRXb
	xHPFKtR0uqGCYpAQm8i8c4khCdtcrvY4xrICvld/HKWcJeFehvkyNhI/QmTzDOb0CAsVSW2TgAK
	l3Wx9iGM6N0fNj4iFN5kx+f/E/cUJM2HT2tI9SyitjPL5gpcG2lJaTum+n4TDATPW1cl/lv7dJh
	EWZIBcPv16hkDq6JNy4rjqWo3eOvEODCGuWe5nQhwgj70ATyvwxKuI5RgmZQ77pGZCEsEWUQWxR
	Lpqt9zf+rZdKF37unXtBwrFO8sJ6nlA==
X-Received: by 2002:a17:90b:4d8c:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b5e0653970mr1614072a91.14.1796383422031;
        Fri, 04 Dec 2026 03:23:42 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:41 -0800 (PST)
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
Subject: [PATCH 06/11] ASoC: tegra: tegra210_dmic: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:15 +0700
Message-ID: <20261204112220.63695-7-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_dmic.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_dmic.c b/sound/soc/tegra/tegra210_dmic.c
index 3123057abfe8..4a9e7d0f1c57 100644
--- a/sound/soc/tegra/tegra210_dmic.c
+++ b/sound/soc/tegra/tegra210_dmic.c
@@ -522,6 +522,10 @@ static int tegra210_dmic_probe(struct platform_device *pdev)
 
 	regcache_cache_only(dmic->regmap, true);
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_dmic_compnt,
 					      tegra210_dmic_dais,
 					      ARRAY_SIZE(tegra210_dmic_dais));
@@ -529,16 +533,9 @@ static int tegra210_dmic_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register DMIC component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_dmic_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_dmic_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_dmic_runtime_suspend,
 		       tegra210_dmic_runtime_resume, NULL)
@@ -558,7 +555,6 @@ static struct platform_driver tegra210_dmic_driver = {
 		.pm = pm_ptr(&tegra210_dmic_pm_ops),
 	},
 	.probe = tegra210_dmic_probe,
-	.remove = tegra210_dmic_remove,
 };
 module_platform_driver(tegra210_dmic_driver)
 
-- 
2.43.0

