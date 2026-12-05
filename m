Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491925;
	b=CpD0rv3NtSvHt2kz43wHtE0+RKHLPOMl4Nk7cTjJ4WvISvGa5viF2L3zLZk7ELUOyRxp
	 G4txq2UXbbfsBwEPnXv++xOx8tTtwvKhwMgGKkx5i/jDp1xUFhIgOOp0uTn1q0MToqKdz
	 Gdvs5eSXgFw3hinQsL9hnOnND2qVTHmv6gwO8n/wnlQsUuatsKAJ+4UFr873pjpoC17tI
	 xaEHb4O1QGOZ1z/9e4+8PT+CHdJtReLL/fZ2vuPda0Tj7myzkeZvOBpkEnjK3XZfmIPvM
	 vJ26zbG001t6V1Wb/pDcFr2jL6dc6HwBqQRrkmN5LvwLgHSz2SnWn/UIB4bZ0VGnw9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=l9wuWDkUaE4LKjjWvub3MfQzAICz/hAeYJyz1G2fQ3A=;
	b=tuxRFkd62xq57kdRX7MINqhQ6qSdyhL2Ms+NShGd2V4B8syFZrC1KLzm2nY+DDnLsq3p
	 yZUGmwOz4S9NSMsSt/aY6187qyq6M1YZjGMmNXGHb93QqBRVkgMKEw3MEjKctup8r3lNw
	 pb0iMpHcq01va/gpHGvW0As7ioFEkGCtCw2hjUrBrQ4mL83dNpldUcVmG7LmnFg/+0yLA
	 gtlT68CbTXgKD4AdIja8yI+zqfDfoKyWXXrVkdplDgbvAcDHj06pmI/6ykl0fctml7+9g
	 75xQfYee/4sF99xG3/BGXfy1yHj/AfKlproWXuwwQf+2wEKclIZPVvqCyRQbbNIeSsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tk79gNHm;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3F2606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tk79gNHm
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so824762eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491925; x=1797096725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l9wuWDkUaE4LKjjWvub3MfQzAICz/hAeYJyz1G2fQ3A=;
        b=tk79gNHmd+bfEiK6czawviLsMky6mH5a0/2YPVajX8s5DVPXafXLHaBCEQtZS3F5Hz
         K9uY+rxyqdkjPTqii143HeMDJRG/8N30/gRFyelfONbLtXSfyAbWfvZMDuQKpG7CNIvk
         S488IBieqS1SFq+aJPNUiSORk2o6v10lsgqaCB4256TYLem72U0ZRV3/ogp83oo3xYrk
         4pYPE6R50kQg848fIte/SkWCdJ5kFlhj1/Vrsl/8lZZa202OCyoA4fXpIwLx2pz6WqTb
         fQFJu0NDv9WmQ7XlMj5LYM++vdWHTrrfuZZDaZiwHjycJ2ASvx2w1++a5ZartOnvcdzF
         2+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491925; x=1797096725;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l9wuWDkUaE4LKjjWvub3MfQzAICz/hAeYJyz1G2fQ3A=;
        b=0AYgRbuNhVpn4/bOXYJw7d4hSGOJ+PgCtqxcl0LMn4XXyljFNdj8U+48uxQwGD9pRF
         uWDwlEK2Sv4gjjwOhBHexvb5NLyagU6Oxy2JjaAJ0wvGj5nPC9Me/pQLJLGMsk73KNGV
         cP2glujytk0LODfQK/4H0ZzF5BaLdLYMKPfP0DItucdQuE3P0ccJHueEdFK+oGy5txoD
         qdyLRe3EEggKigy83nhp0glwW/LBq2IiLewoIv9nkoq/apYKfJWFumI2iWHXvt4eH8yY
         uz1Emi3LLdyWZec/oIS5ty30cLmEyq9kI1+t9YsaGsucre6gfYz2f0dKuobJH1EbaMZk
         S7LA==
X-Gm-Message-State: AB4q+uEBgRR2mxBiYGvPWex+I7PZYMW/N24iO5gEhDnKDWZgrN6rpaux
	eyCXQRN/uoxeLEQ3+JZEzj5Lho6eRK9JBe6uLA+Vh6MCwsHy2+8BhlzH
X-Gm-Gg: AZFdTZfDe0wQHg/dSa9RwMWkRA9dxv7Z2corIvakTHxJNH5cB33ASX1Cw9RdAGchdPu
	3ppE92FYkbx5++A9Jg2NS0w/UJd1ngYn2BbbegkJ7quNgc+kRRoGE7uqhhDNQ8jGMfSHnZd/lLM
	cj8+1COdavVgNCFCoLODfqoxMgQzyIrgYCfVCn+I7fRRMc2VWrkghFtAF631vvCiyap0UNmb3qd
	DsdQjAMMb4UQBuj+dcZWm6oTv8RICgcbFQsESEAdvJ5/mMaHycpU/dulDzCbJMiMwfR46hGiVGz
	dXRbdeaxQ+JhEpD9gpqTSSJfTMCpQ0Zr805Ilt+J3t1WWy0YTk6Fu1FQbN6HrhVnmtE5K6RNd66
	kU/OuibvnKERU3PfnNpnzM2zSJAERlfKIg/qSVVhXOST4Jj8DFSEaiVzHAcDoQ6Ud0pAOrAWk3q
	danCDWBuf3WmnGnwuguwgPFGSULRfQD5vkNr7sQP8QtGy1RxJ/ASYrSHQ85VyZ5igT49au4RdEM
	564TVSMOtD1M62a7a2Mkpe6q4eHhip1FPvHYk6BjSSSmYdv7ND2UvnHVDy81ic2iuEu6+CLmzNA
	pwpzyWu7Ts78k08Fp3M8s278hdi+i2dNNtRMYnV0wDE3L0xU/+sEw+lEoT1vllrGa8djiJznzCE
	Qv0E0jxBoWA==
X-Received: by 2002:a05:693c:63cf:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-3875217d870mr5637799eec.32.1796491924372;
        Sat, 05 Dec 2026 09:32:04 -0800 (PST)
Received: from sumeet-VirtualBox ([58.84.60.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm23879211eec.2.2026.12.05.09.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:32:03 -0800 (PST)
From: Sumeet Pawnikar <sumeet4linux@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org,
	linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	sumeet4linux@gmail.com
Subject: [PATCH] thermal: Use dev_err_probe() for direct probe errors
Date: Sat,  5 Dec 2026 23:01:50 +0530
Message-ID: <20261205173151.725935-1-sumeet4linux@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Replace the open-coded dev_err() and PTR_ERR() return sequences in
the thermal MMIO and UniPhier probe paths with dev_err_probe().
This preserves the original probe error while providing standardized
symbolic error logging and deferred-probe handling.

No functional change intended.

Signed-off-by: Sumeet Pawnikar <sumeet4linux@gmail.com>
---
 drivers/thermal/thermal_mmio.c     | 9 +++------
 drivers/thermal/uniphier_thermal.c | 8 +++-----
 2 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/thermal_mmio.c b/drivers/thermal/thermal_mmio.c
index 201b70b6be58..dcecdd27ded8 100644
--- a/drivers/thermal/thermal_mmio.c
+++ b/drivers/thermal/thermal_mmio.c
@@ -69,12 +69,9 @@ static int thermal_mmio_probe(struct platform_device *pdev)
 						     0,
 						     sensor,
 						     &thermal_mmio_ops);
-	if (IS_ERR(thermal_zone)) {
-		dev_err(&pdev->dev,
-			"failed to register sensor (%ld)\n",
-			PTR_ERR(thermal_zone));
-		return PTR_ERR(thermal_zone);
-	}
+	if (IS_ERR(thermal_zone))
+		return dev_err_probe(&pdev->dev, PTR_ERR(thermal_zone),
+				     "failed to register sensor\n");
 
 	thermal_mmio_get_temperature(thermal_zone, &temperature);
 	dev_info(&pdev->dev,
diff --git a/drivers/thermal/uniphier_thermal.c b/drivers/thermal/uniphier_thermal.c
index be4474729b59..43b5ba5606de 100644
--- a/drivers/thermal/uniphier_thermal.c
+++ b/drivers/thermal/uniphier_thermal.c
@@ -285,11 +285,9 @@ static int uniphier_tm_probe(struct platform_device *pdev)
 	parent = of_get_parent(dev->of_node); /* parent should be syscon node */
 	regmap = syscon_node_to_regmap(parent);
 	of_node_put(parent);
-	if (IS_ERR(regmap)) {
-		dev_err(dev, "failed to get regmap (error %ld)\n",
-			PTR_ERR(regmap));
-		return PTR_ERR(regmap);
-	}
+	if (IS_ERR(regmap))
+		return dev_err_probe(dev, PTR_ERR(regmap),
+				     "failed to get regmap\n");
 	tdev->regmap = regmap;
 
 	ret = uniphier_tm_initialize_sensor(tdev);
-- 
2.53.0

