Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147978;
	b=Dmhr5IcHxDwp+oTUC3F2KOihx1YySiTFUmQZGLzmHoTNPdXCfFIX6E0MOvc40Vt8SDM8
	 pquxQFSQPLyVO+fd6XYY2PxO3dbaaoWBB0nsEXmiorysBaACeZizD1Q3j5pcQTQt6ZEd3
	 iIzOyCDtMahis1XZwwx0Y8Gtz2DZlAkLJ3mLlEYb/z9v2yJmxrouyiaZF9+H71Csnv/tv
	 bt5mpvmWSahujBHuwQ3uEj59zXjLD62pM32NX69rnjrE22ahU8qBoTcf2aD6ZYdShb5jy
	 1EHLvgKSD/B9KoA1ZeImJ1aQPzDfUpLb9kySBFCOSiR4WtOcDtfZjEr6CvPvKLDO+kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=0v8m+5qIC2eUy5hI3A6EzLe/RwZNsVG/+LLeQpr46os=;
	b=R7ZvYl933Ms/qIHBqL6qC2r5FJTGMBbZ823wM+Leo6gPNvczIFTwQ+2rNTvQrONndC37
	 +ufPkHnsYrDbjEs/yRoX9mBnM6YmK2J7s6Otq1aRNiqx12D0qU8WGH1ewEEH+M5kEKR/e
	 NkPvaQbZ7RO5pYlQKMqXRg4ICW7YCQxZ7e+mxC34JsGvACyenU29DMqwtKr7t4+1S8YG+
	 L8z19ROY0/L71gshO+UVMjgdpcme1UWAFCCYsCQV7E2JaIl3hmt81z5f+Qp4GZW985DeY
	 MH+/mO51uKUhSrMfYjwKcwoxTVAZIXBpslV4b/Uxk+jHtN9RPVbzt3vkCVW2Zf8Z9GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZZGOlwAJ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8177C606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8177C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZZGOlwAJ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so90409815e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796147977; x=1796752777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0v8m+5qIC2eUy5hI3A6EzLe/RwZNsVG/+LLeQpr46os=;
        b=ZZGOlwAJbH5RlWNmw8xbmDMJD0EdWXq8w1V6uVGsfkQnj8kjJJqR6yZjmRf9wOHz2J
         2gRsCyYiUAp7r51XxkbjCNsGA4PSh6qX3uEuCOsSCAFpFgkr8QxbbAUYuwj0Si48QIhN
         Vh0Hqp+JTspWCBG8WYIvfG3Z7+jc/tjgSDvRkL6XVJsgJPBKD/bWirBmrrG7sD+Hm5T0
         mRnoyH1rjJRu0ydK2qkVgwdArc6rIPt2ZIzdSM1/KQRnmCNodheLhb05l64fJPhBMAZb
         ltK04LBLgVbu0AN83nu8tt3CSj/z9QOCHsE90q6IaVsV/hHyh66DgtFSy1BpEBCjhkLG
         xrzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147977; x=1796752777;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0v8m+5qIC2eUy5hI3A6EzLe/RwZNsVG/+LLeQpr46os=;
        b=1AIk5PtmDwmWodi9/tG0jFhQmjGW29yxHon7tLKAMHZU4oh4BcM3Zbm3Af9bSJ2ls3
         cwy39NWOoOgXdhE++mnj860cFJTxw5tMVLpNK+WZhguc9Ef6WMluTcwJ7uyH/N6rj2fa
         tjhpcvGrJ5orIRzpnrITYFgACiD95P83FM8yBN1wZuOU8bIcUaBm7qIVC7zebKySCYeb
         km3EVusOgC/T8ZO16Jv8/tElRbL1hhRpuCrpP00ZkEggsjtslny47vd030+bzf7FHv9q
         YrsKdS36yb3EB900AxPXB2u4Z81S/zUyxdQ1+/nl9Ass/oBQ8ixj5f0d16mb7I3LTE4M
         WpKQ==
X-Forwarded-Encrypted: i=1; AL+hErFApZ5ZuESvdEU46dmeOyQgcoE3NOYpfYCy6S4PSp8xtsdIpV4qfbxhfKpHmcpyoeL6CYlaVBB9SldkGUg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VIp6w5vx4QM78d6LafLZD8DX4VTqwcnT8hn1OIlauMfLbU3WW
	BFYqVoQW8DAVa0wJWW9mdNOqqrJT6ntVPKlnDLudbcHTZu9PnuFE+vViw1/lbfRWV9Q=
X-Gm-Gg: AZFdTZf6l6ltGIwUCvB9LHOLEp5w6CQ+IlITG17dYkdeYe9ixGw/wCEFkNzgGpLO4Fg
	Bquk3ZmkJgIlZ7gh3qarBETYJBAgzQd5CfrsojjWAgpJ231fFU+8dmfgcpnrN69xQF5RaXKx5aA
	LXLfurJXR9/X4DltwM++2uou2TGDeV7pcFuB5Rfbgeq25Fk6tefjNtWkqvhor+ftjmhcMiIMESy
	nH8b/JA/C1CCqOmtIb4BSIMjYKFzjqXsKCDCI3u65GtAmXaEnm9FX6SFG3R3QBlnF7O3WYTVdaS
	cBK6tFgLwSEgx6hUqW21rAlhdeWtH1y8MgGeBely69OjJOcrQVT8b4jzr3keOmt6QM893crYB1U
	2l9huB+4LVCYTQcQljpPiI11INZH6V7owfrf+zi9IQi58DgtBlS9Mo6FiMiT8JmAlJJUyf22jQj
	2+R6TpzUFItsv1M5sQFRByUfs2MqWEXxRTzurJE2f9bo2hBmqN44YRse6R07AOd98An86B1BqFv
	wMcoCTcp4zVABbwLn0aLKkS/x9E9x4AoJv/KsAtD8852u+ngSts0qx9uFAmOp6y3rbxg9gP/RNb
	XOtBrw46ZiT0f12PbwdPnVuCi0n6UxcQA0YhnZFb9eoCCJHIebTn0vz2QeqUuqoh/0W3e4s6VSo
	ghg8ToKWSoYO1aQ==
X-Received: by 2002:a05:600d:8402:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bb88806287mr615252445e9.14.1796147976978;
        Tue, 01 Dec 2026 09:59:36 -0800 (PST)
Received: from localhost (p200300f65f125a080096efb9fc8f47fb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:96:efb9:fc8f:47fb])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb906cdcc1sm663923065e9.2.2026.12.01.09.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:59:36 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pwm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] pwm: tegra: Make use of dev_err_probe()
Date: Tue,  1 Dec 2026 18:59:11 +0100
Message-ID:  <280e3b3af15fc6d5a9531639f9114ad79e2033c8.1796147495.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796147495.git.u.kleine-koenig@baylibre.com>
References: <cover.1796147495.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=3696; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=ai/aKhBuS8Jf534Iz/uMYm3Dx1mjhMujtAlUGxX5Vfg=; b=owGbwMvMwMXY3/A7olbonx/jabUkhmx+rk9LCm10Mwz7Ps10VC7ndLv+XGvvp7lxfot+ZimsU sqebP2lk9GYhYGRi0FWTJHFvnFNplWVXGTn2n+XYQaxMoFMYeDiFICJWDSy/5UQuPrnjFWwZb+0 can5524BQ9nn5QH9B3jWhlr3bgjr7/j35X3ob46cFrGcytgza/I+WGaujVQ+W3VoZ9AN5XlPf85 N7TzL0afcFNP+THadyWEGFceS27uOT/issju5YobG7/QinXI3q1ksy22Lr2TV2vs+eb/Kubh6hc 6H2+GRjy61fnbfHb3d+NNkh00JeQe5LxRF9Cuul3qr+3vmjQS9hpqHl811fJ+9v9b7p//Mygflq 2WWrnESLZk+PyqkvHe9rHzMHdmInqjTkst275e8dmXO7ahj5452/pOe5deWUHvY7mjuFT+WiAuT WNif9ak4VqYmGkowdGqFbKlwblaO/DiP18LL85xyetdsAA==
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Usage of dev_err_probe() is more compact than dev_err()'s, emits the
error code and handles -ENOMEM and -EPROBE_DEFER properly. Benefit from
these improvements.

Also add a few messages in error paths that lacked an output before.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/pwm/pwm-tegra.c | 37 ++++++++++++++++++-------------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/drivers/pwm/pwm-tegra.c b/drivers/pwm/pwm-tegra.c
index 5cdbe120ba2d..804036120f38 100644
--- a/drivers/pwm/pwm-tegra.c
+++ b/drivers/pwm/pwm-tegra.c
@@ -316,14 +316,15 @@ static const struct pwm_ops tegra_pwm_ops = {
 
 static int tegra_pwm_probe(struct platform_device *pdev)
 {
+	struct device *dev = &pdev->dev;
 	struct pwm_chip *chip;
 	struct tegra_pwm_chip *pc;
 	const struct tegra_pwm_soc *soc;
 	int ret;
 
-	soc = of_device_get_match_data(&pdev->dev);
+	soc = of_device_get_match_data(dev);
 
-	chip = devm_pwmchip_alloc(&pdev->dev, soc->num_channels, sizeof(*pc));
+	chip = devm_pwmchip_alloc(dev, soc->num_channels, sizeof(*pc));
 	if (IS_ERR(chip))
 		return PTR_ERR(chip);
 	pc = to_tegra_pwm_chip(chip);
@@ -336,23 +337,23 @@ static int tegra_pwm_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, chip);
 
-	pc->clk = devm_clk_get(&pdev->dev, NULL);
+	pc->clk = devm_clk_get(dev, NULL);
 	if (IS_ERR(pc->clk))
-		return PTR_ERR(pc->clk);
+		return dev_err_probe(dev, PTR_ERR(pc->clk), "Failed to get clock\n");
 
-	ret = devm_tegra_core_dev_init_opp_table_common(&pdev->dev);
+	ret = devm_tegra_core_dev_init_opp_table_common(dev);
 	if (ret)
 		return ret;
 
-	pm_runtime_enable(&pdev->dev);
-	ret = pm_runtime_resume_and_get(&pdev->dev);
+	pm_runtime_enable(dev);
+	ret = pm_runtime_resume_and_get(dev);
 	if (ret)
-		return ret;
+		return dev_err_probe(dev, ret, "Failed to runtime resume device\n");
 
 	/* Set maximum frequency of the IP */
-	ret = dev_pm_opp_set_rate(&pdev->dev, ULONG_MAX);
+	ret = dev_pm_opp_set_rate(dev, ULONG_MAX);
 	if (ret < 0) {
-		dev_err(&pdev->dev, "Failed to set max frequency: %d\n", ret);
+		dev_err_probe(dev, ret, "Failed to set max frequency\n");
 		goto put_pm;
 	}
 
@@ -363,8 +364,7 @@ static int tegra_pwm_probe(struct platform_device *pdev)
 	 */
 	pc->clk_rate = clk_get_rate(pc->clk);
 	if (pc->clk_rate < TEGRA_PWM_DEPTH) {
-		dev_err(&pdev->dev, "clock maximum frequency out of range\n");
-		ret = -ERANGE;
+		ret = dev_err_probe(dev, -ERANGE, "Clock maximum frequency out of range\n");
 		goto put_pm;
 	}
 
@@ -372,10 +372,9 @@ static int tegra_pwm_probe(struct platform_device *pdev)
 	pc->min_period_ns =
 	    (NSEC_PER_SEC / (pc->clk_rate / TEGRA_PWM_DEPTH)) + 1;
 
-	pc->rst = devm_reset_control_get_exclusive(&pdev->dev, "pwm");
+	pc->rst = devm_reset_control_get_exclusive(dev, "pwm");
 	if (IS_ERR(pc->rst)) {
-		ret = PTR_ERR(pc->rst);
-		dev_err(&pdev->dev, "Reset control is not found: %d\n", ret);
+		ret = dev_err_probe(dev, PTR_ERR(pc->rst), "Failed to get reset control\n");
 		goto put_pm;
 	}
 
@@ -385,17 +384,17 @@ static int tegra_pwm_probe(struct platform_device *pdev)
 
 	ret = pwmchip_add(chip);
 	if (ret < 0) {
-		dev_err(&pdev->dev, "pwmchip_add() failed: %d\n", ret);
+		dev_err_probe(dev, ret, "Failed to add PWM chip\n");
 		reset_control_assert(pc->rst);
 		goto put_pm;
 	}
 
-	pm_runtime_put(&pdev->dev);
+	pm_runtime_put(dev);
 
 	return 0;
 put_pm:
-	pm_runtime_put_sync_suspend(&pdev->dev);
-	pm_runtime_force_suspend(&pdev->dev);
+	pm_runtime_put_sync_suspend(dev);
+	pm_runtime_force_suspend(dev);
 	return ret;
 }
 
-- 
2.47.3

