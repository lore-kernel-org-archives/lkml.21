Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383037;
	b=bEZjtqEgS83zc/Ncc23+MERxgE+B5wQyW/GqK5nm9MaI3mUUOtQQdSlwhaj8MG9075jE
	 21lTWMHLlM9Z6gdViznbitU/SzF0eG6SlnOVzLXaKAe546R4xfV8DW++3TJPJU+8orLdm
	 1SkfnfybdjSclWUnZvRYJ006W4UjNWfRyceRra02c5zhcI7kpgC0lFdU1A0/TLR/s0+gd
	 nWCcWp7jlriOWxiWy/wsAhRVVpv4mDp9fXUHTPIYJv2P8UNM/qSWi5Sc+TfGCpOi28wMP
	 3CBekZMUlSP0/9+s27g2I2jldDugxp5+TNR/BmisNAKQl/7sTMxXHLnw974O17teSgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iDe9EHlT619/ngKmE+Zm/he2lVdZadxXy+F7/fTUu2M=;
	b=OSaj6s1DGy5XKeN3oJxS+ziPM4FIufaj8+5ZzJZNCocSnkrgOpVcOdxZuzn+RD+lVma1
	 QuBEnYuSH3JXNeokPZHvnzCtlmQ4Ue9gfLJ7ED5i6n3XMj7K53tWaen9eJH/bZQHuyUFS
	 1KuESTZpom4Dc3fvUl7aygK2K8a8TWwD9DqAst9u+NQ7Xu7elXY97s+lANyubz05yBcEC
	 KKkR94OWu9GgXcfwLFTT6twXjoYkF3Ggr1vEtOld8yNj5TZz4ua/i/MxReZSPu2Ly4o0a
	 Gnps/6Tf551qG26Nfdu6cYevxX2PQ6D7KHDbj8TPKjbzhiODPLnMuAsOpG91FF/Q9Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISWjD7xh;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4B4606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4B4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISWjD7xh
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso463192a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383036; x=1796987836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iDe9EHlT619/ngKmE+Zm/he2lVdZadxXy+F7/fTUu2M=;
        b=ISWjD7xhY1iHOpU4cTzCHgMd9BTVrteGqbVhoi32ajSfl/Qj6ZlFwYwsGRLTgekvYP
         INnupfJc/Hrj63mYpRsQIHS6mYLh3r1BQYK/UKEzLRE9pwNhF//cw8ou6y0BTscZYROH
         /tTZEKsiuO3lGzxGKAN5eJf2LsSnVE0gv/i4D+3LUyhssg8kWV5wZXecnd8Pt/NjXuWq
         712G6xp9BC6TnZFZNUs1CRcQA/nFUQyF3gerPyPKJw/QIv8bZzZW9D679tJkspRv3PNu
         l/XhxpyaRA8pgnRGGK4KIaLlh5+zgRQ6Zhdvdq/VSlYgVw4MXT43I1Q+ZUrCME8fBGWG
         cANw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383036; x=1796987836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iDe9EHlT619/ngKmE+Zm/he2lVdZadxXy+F7/fTUu2M=;
        b=eDVUsqF5sd87JThxDa3R8AP1hlN5vXJXZ0azWdalXLBYBTQ4a48UBOMa70Uwme7Lx0
         0JQgsbn7jKHzWmi8Dwdz1+IZZx3tZ52SwE07PQQecT54GyI1c5gadPmjCBGV5qAxpo+o
         NYx2DvW7ZvhQJhCeRXlnnS3TcV7UefhkA3tyLRSO92osNvlw3nh1Wf1xFwYgFLp1Q9zZ
         CjCM8Ua0ze00m2np+SMk8jRQCOalUpBauiJ0TDDSx4B6ZWlkSgT7/HiUekQQ5IoCvNOz
         6hOuavEI3oMIqLjHP8ZRg5aXyqoNEGq6bETbZQx8zimdvsCO4xBTsApvPfM9kzB8r05d
         doiA==
X-Forwarded-Encrypted: i=1; AL+hErFFOjdJ7FMj4c04Jvf/GnqXiaHPguZkbllA9+/sbjSlzFmIPJqp4u3rY1md6PdX9zG1e1tQ8Mw0zyufOeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxYSIdnBud24E4eWLmoU65fp+0e0BACCklPZ9KP0G/b1ULAFqU
	ml3qL02cnKErCUH5L8g4u5cElnfNGE1Jkm+zCxCPjJ9ZPQ1+0zwRbKT6
X-Gm-Gg: AZFdTZdhP/ow6faQdmQ2RDQjtCnZ4IgBLf395nR/KKV11BVfTo4QWwSlHVcLKggC15S
	p+0+BHcQmkfGtIPJYnwXa7OVVqS+TNLXK5Bk6fiSG39CjkQj32IZ3ETMmw73kIYCnX1w50EkgV7
	NjMS+EnK8xDOZqdE6GOdiQIFvyM+rFgf++3agzjxlBT3mWDjzRTENYH5op7/LjHzdJO01wQLaaO
	KYptykowxEp0eFwDrJiP12+gzcLrKf6ewULgOdrTlG/W98csrBMx9hNq6wG5M7UQAB+muym7Jps
	u/O1oikPXmpXXqUHsHs3XOFJwi7tqsNRzqW8rh4KcGb8hXQbAnFo/HpYLpMfnOb3MI6CQm8XOqp
	b8tPjsO5udZIT04DU2PbREsuVs53/EcX/KpArb/IPlq6tQtpb03St0N/hJG13LubcQ0NzYCpnbI
	22GzCzWqFWcbjO1LrO+Uy6SUD5n8aMiZyJMzLiPfzHhWrrXVvC21HDvnsuObVE6EtleYQ6J9Uzs
	P4Gh6WOhswYib0J7LBYpEM8wn6qKs7l83XaZYA4bxA+gXOvxfuRmTcF63i92lnbRGeWKzIxh+x7
	iFGHHfylutTtJWo4/YwXWl8OpvulapE29yl+Np2Rgv7qSDbd/s2ctfFGKkBOO6Jj6o51nO2tG4U
	gzlEOwocVIS32FkopU/XNntEfRCOlapA5Zi/Ug7fsuznE
X-Received: by 2002:a17:90b:37d0:b0:3ac:80dc:f419 with SMTP id 98e67ed59e1d1-3b5e06a234cmr1425297a91.25.1796383035868;
        Fri, 04 Dec 2026 03:17:15 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:15 -0800 (PST)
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
Subject: [PATCH v2 3/9] ASoC: amd: raven: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:16:38 +0700
Message-ID: <20261204111644.63432-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204111644.63432-1-phucduc.bui@gmail.com>
References: <20261204111644.63432-1-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() to automatically disable runtime PM
when the device is removed, allowing the remove callback to be
removed.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes in v2:
 - Enable runtime PM before registering IRQs and components.
 - Restore mmACP_EXTERNAL_INTR_ENB in probe functions.

 sound/soc/amd/raven/acp3x-pcm-dma.c | 41 +++++++++++++++--------------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 700c0ca20e18..1555157d8316 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -408,33 +408,35 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 	adata->i2s_irq = status;
 
 	dev_set_drvdata(&pdev->dev, adata);
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp3x_i2s_component,
-						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
-		return -ENODEV;
-	}
-	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
-				  irqflags, "ACP3x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP3x I2S IRQ request failed\n");
-		return -ENODEV;
-	}
 
 	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
+	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
+				  irqflags, "ACP3x_I2S_IRQ", adata);
+	if (status) {
+		dev_err(&pdev->dev, "ACP3x I2S IRQ request failed\n");
+		return -ENODEV;
+	}
+
+	rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
+
+	status = devm_snd_soc_register_component(&pdev->dev,
+						 &acp3x_i2s_component,
+						 NULL, 0);
+	if (status) {
+		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
+		return -ENODEV;
+	}
+
 	return 0;
 }
 
-static void acp3x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int acp3x_resume(struct device *dev)
 {
 	struct i2s_dev_data *adata;
@@ -517,7 +519,6 @@ static const struct dev_pm_ops acp3x_pm_ops = {
 
 static struct platform_driver acp3x_dma_driver = {
 	.probe = acp3x_audio_probe,
-	.remove = acp3x_audio_remove,
 	.driver = {
 		.name = "acp3x_rv_i2s_dma",
 		.pm = &acp3x_pm_ops,
-- 
2.43.0

