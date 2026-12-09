Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823450;
	b=hWINj5c57D/xR82HDcoQhNul8GA9ndZqDqHUlA7tUD1aOwXWa01ePBG4KXu9urUTy+ZE
	 6fN/BqSG6BqLQblEQQU9fwXFF/boB/73vg7xdMQ/cyNWskDMmZ/U+S7h/k+RmXBktZD2v
	 2dTrGm47y24vIdab8lh0WY3jSsRchyeXJGLzmDnGAR59eR1WhVR3x3B9ty8GYXocpDfYL
	 w8iSklB50m2ypH4f0qJw+GSYrGOdVqRyCOwBMPRjtK7ChgRA/KrbIQuC7gcxflzLlu6f7
	 XJyEDXDSurzCfeKw3BSm7ZPLsoyjRV9gbfGrmOvCEbPKPE6BhpQsCHIbLVw1euM/Qjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/c0FrD5q1/92hlhmt8Z41xpG50giltLwKb/a6CjTH3Q=;
	b=0AbT0dlKwDmeE+sLfTTB9/HWgIaUMT+H0rOXhrdjK8m6V4LgiTrpHPhK0mQFXu3uMk2s
	 6JW8a4GsC0bzU2oLmw9rcnDMA5cAqdvdegxymcLI+i5uQyTRJ+NzP04JKB6RAOAFCsNoK
	 mQUsLTZOKi5OJgk9Nv7eUH52YPqLzEqZgg4qJM5pMppZrOI4H6dGlFavtzyP//XCocrQd
	 IzXCFyWm2kANVv5RfztjhtFwNyWwP5b/8HhYYSshkM10TW+gF+OSs3l7citTV+Zgqg8OW
	 94/xrFJaeADoOCgNWW8uyG8JtPkgs1iUyY9pGE2Y1nM0s776inbfnzBOpqZsXChpCJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRN9jWT2;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790F4606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRN9jWT2
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso1229764eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823450; x=1797428250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/c0FrD5q1/92hlhmt8Z41xpG50giltLwKb/a6CjTH3Q=;
        b=lRN9jWT2tsN73Gxr2bChcZI57oLljeDD+K9NOu/Pa79klERzjevLRUecm3BdXORr2M
         NIiG6gWJkbTQzpQS7X0AevMk8d6gO/AOAq9eT5bvil1JNl5elM52eb2FqHZr4GTfnSWl
         TYIaqagprBY5X25wxXJhQ6aRpeS15z76V0a1sIdDKl994Ke0vx2IUYjHvXg/BoRvbOaM
         gru1GPq1lgsJ0HHBTNmB41nBUYNz4/p4ISsicZf2X7v6ahxSIPZL40FPl2n/f/og5YAd
         Iv39fMqkNQQRx/9z23UBi62JFCmFvgAtt2zYfpeEg6aE+EpweV4v4QN0lhbtU5IFtqwM
         ATqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823450; x=1797428250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/c0FrD5q1/92hlhmt8Z41xpG50giltLwKb/a6CjTH3Q=;
        b=l2lqRSHOmmWpS7HYkBcVfqbV3QfQAkE23shoIrFV3yEBwF6NTt5ceqnOUKNm0tky97
         sqvFf/UoZh0mPsVzhs6lfQ7RlTTeAnfmaD4Vo6/I0hFo/9AHOVhehrhEr/GBcPfdici/
         IDGg4O764VyL6GmhmaWE1BTfC8hwKaEpehpr0BNgjhPDcwNVwhuylwOF0ELxsSIlI/yf
         f4YdBmtiWXyNa/v8LGlM5Ap9EO/DKB9b2yA0OotLg18nuG5oY0CqER44TwCgAEmzFYDv
         vwiLcNhnMZxtF7MLJ5uzey0lLFr1kJyVz7nx/dm2zEdktcq7K2jnTb+pNRWsF5w4LqoM
         t+wA==
X-Forwarded-Encrypted: i=1; AL+hErFg/UCTZQ4tRWYxDCK6JhUy1T9NJHCn56vP/cJDH3hiEaAQI/+TWFq+YuvqHk2juBM9hI1EjCa6Hwcb2EE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHflvv9U2pCyLhLlncOnuNW+1cETeOcQ2DsEmhS29OaXEZQ/ABG
	8QAOgAfp/B86tvLadckX7bHI31kwQUM4bUSQRPKDtwCYKgUYa5Bz24GT
X-Gm-Gg: AZFdTZdc6+z0/nbPVbpzPIh8uEqwZyHfo/6a2sYIEcClO4i9JMTjeY1OwpG87AuTG8q
	kXHC4nBq3GBu8nyyqujN+ZS8pr75g39pXFKoacyyGSAdRdV0PRuKQFO3VBnQHfqYF6xiKXQnfUK
	zAtittwyjqcV4L7dBqVcwgKmp5tXVEOa2WEN7JfFUJ/TDWYJZMo1NtN2Ee4glODbRx0cPlPuYsI
	sK9xzEZj1V7SfZ4Q462056cy4pzioeXVDr450MKeqXTNJuxrEkN/rBMNmZL/eiD//WadEEa2qvI
	D9c7Id0rQFuO6gXKYmFBB+0KwMhppIfZM1G9tyOHvj+Y6PlFuTnpA8Xq7z6TteuiUVuY0moSj8Q
	lkHubJSf+mEiTrtRDV13dzdBuyfqchqPNuROx78DHnFxWrgQAxEUAAu9aOuaz2u0xU8uaZnpfha
	y01C5DJH4i6GAAEj1vpNT0UpleIeEa83l4BeRAqlSq3DHa4Fjemdyu8xtuAvMvTU3LEfCiou8DR
	TsM+CFbq7rpF9c/Fo4k30ZvoTBosXW6UTI8wwzaq+uLoqr28Q1IwYZnOFkojfqb/RHnnzl+Ewv+
	qptkCpYtwDjxVTHiw/ScuP0FTF190vMguRGuITV3YhgueLwkCwoMseB0yOjgsMFb8kiNjTfAiQQ
	dpC2lMPgIGaHl+BDeMvMLiLVokQGHXMRi8BFj4W23XXgJgQ2YDUpRQJi8Iv8M0L5zteOeDM0taT
	Gu
X-Received: by 2002:a05:7301:6482:b0:386:c960:278 with SMTP id 5a478bee46e88-389bc579df3mr2793530eec.17.1796823449670;
        Wed, 09 Dec 2026 05:37:29 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.37.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:29 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v4 07/10] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:36:16 +0700
Message-Id: <20261209133619.1215-8-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133619.1215-1-phucduc.bui@gmail.com>
References: <20261209133619.1215-1-phucduc.bui@gmail.com>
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

Move runtime PM setup before component registration and use
devm_pm_runtime_enable() to handle runtime PM cleanup
automatically, allowing the remove callback to be removed.

Disabling autosuspend during devres cleanup can runtime-suspend
the device and clear ACP_EXTERNAL_INTR_ENB. Set it again
before pm_runtime_set_active().

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v3:
 - Move the ACP_EXTERNAL_INTR_ENB restore before
   pm_runtime_set_active().
Changes since v2:
 - Move devm_request_irq() back after component registration.
Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore ACP_EXTERNAL_INTR_ENB in probe functions.
 - Remove redundant error messages.

 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index 8b09e66610b5..df708da12cd5 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -400,6 +400,17 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 	adata->i2s_irq = status;
 
 	dev_set_drvdata(&pdev->dev, adata);
+
+	acp_writel(1, adata->acp5x_base + ACP_EXTERNAL_INTR_ENB);
+
+	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
+	pm_runtime_use_autosuspend(&pdev->dev);
+	pm_runtime_mark_last_busy(&pdev->dev);
+	pm_runtime_set_active(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp5x_i2s_component,
 						 NULL, 0);
@@ -413,17 +424,8 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "ACP5x I2S IRQ request failed\n");
 		return status;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp5x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp5x_pcm_resume(struct device *dev)
@@ -504,7 +506,6 @@ static const struct dev_pm_ops acp5x_pm_ops = {
 
 static struct platform_driver acp5x_dma_driver = {
 	.probe = acp5x_audio_probe,
-	.remove = acp5x_audio_remove,
 	.driver = {
 		.name = "acp5x_i2s_dma",
 		.pm = &acp5x_pm_ops,
-- 
2.43.0

