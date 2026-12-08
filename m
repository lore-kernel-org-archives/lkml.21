Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728496;
	b=iK6Pj9zsC0guUzmsr6RR/sEESisIoteQhNGvdi+x1EqXcalPUalANYkZBUQLqtVOS1W8
	 NhK+gAnRI8oRnBL0MoRor0F7jQATdytqrN0FQfe5y3OVC6Z8kOVzkwNmcAhkJout4rfzc
	 ymF4kXPy9JNm+Ed7ecxjZTmqnNml9PM4KvX9R5iut4eisSQGudz+oXZWXCSUbq0h+33wn
	 pfkMyUlfIa2OdgPWOXcDlKo2elO8HPIVBP7p6F8UbFfjsQRfGuY5qDyJ3xit27T8IjcuG
	 Hr1hWbnJnxLZ+mqV25GM/bzEzNrwEHQyaM9UKB3eCPzhdjogDBEvG3Q5M3/Jbnt/VcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FzuTYZ5hKCBrH0x1Evnn4hy2BQr3oQpf09evwVeJrHo=;
	b=fCzM+NVdSrYgzeibNFXlwFZZ2Gj2ePeRYjB5g2k8lA14uWFWCUwIs2SXWS7nhqEPfYJ1
	 cjAD/bft3Fp7o3lj8Ice6e4eCZesxmsQRItlLsPOEi6/KfgwaDOGQpzI0Pl6TPsWnWYzP
	 WfKH96r+/AQFE22ekETWJ2WLDX+uVZT6rqkqVZjYiWXo+qjcGHNZDAA8zJabh2IHlAxPJ
	 /Jrxo5tbbC32PIBnI5WgbiuWTvj7/vhM4tzgH04wLKnL70rzfrcAkNiSqxnFL+yvg++dV
	 UtxQ+kQvl6W9X6FH4SNvnGQgctVzcXY9RTj737wmFz7ytNnDG9VhfItz/lJCv2e7Bjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3XuNsRD;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D4E606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D4E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3XuNsRD
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f041f88577so3951825ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728495; x=1797333295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FzuTYZ5hKCBrH0x1Evnn4hy2BQr3oQpf09evwVeJrHo=;
        b=J3XuNsRDmgD2tb5+tLL/E8XA9s6SjEsm4WD7vaZcwl51hSYmAiShVHW5EUF7sLQ5KE
         oOw2YUnddpwmx1881IHqIfXOXUTic2YWlz2HQvskcFCydkYtSUknJ7W/bxCZLbmCpOY3
         Ttx2i/nild/E5FNnNNoWH+tRylCVuWxHbmODCZefGtw8xWYr+5xetxeLJY00D3JivCI1
         FRhCg5VamkbRJMulQJdQyceKBKr1gnPi66v5XgMIh3dVuty/Y+DE6fwX7q8AJY3dvVo0
         XKksVy/bCRxoQBYioInTgt726gysrsH63Yf2UbmPNtV3qW0dq1hJH2bvQ6HFJg5aYqE+
         gbjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728495; x=1797333295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FzuTYZ5hKCBrH0x1Evnn4hy2BQr3oQpf09evwVeJrHo=;
        b=QAOcMMZYnu8ECVbuSOAFH1FXsBhQRAN+xwiEgjDIQidpUkKjZYSB2fxQ62l8xLxjPo
         h28V30EpSRghtI9N4bwOGHXxg9rl2LEeUmSMoVQJur2K5fOKstOP2ZBnl/QxlZIqXgBB
         70lgSPvr905yZuMQByxW+NhTMdNIK2j9mO8B+d7wla/E4isDKv0klU0IT1t3N1kOnqX9
         tQp6kzWVZMCQeo695k3TogA/daYRhZ8Xp8LPnjmedwaYG6KWlyKe7qqyDjvsstRbvFy2
         ZuY1GWg/ncdCahQEHQd75GWR05nP2+/F4g7HW6vzqo9r7aOnzuTs9TNb4IarYgS7IeD0
         OjwQ==
X-Forwarded-Encrypted: i=1; AL+hErEk+ltIQnGbqrw22J9gghIVl/+BQu75ZZqVlfoq3uFR8kbA3btAwGinUoL2gg4qISkumhClEXcwyYalaGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGD/AzhDXykH+kZJH3uO3n6On7SzLE8FxGmS7Mct5um5bB2Thk8
	ZmkRKZ2qM5KNP9XWn32RF759INPMW28u/Pl5NlOd50/wZVtmFfxxtz7t
X-Gm-Gg: AZFdTZdnOLEKSN8lw/n1gM3cH7OhALCLl1Ws9kBzizRwCuiMbeYeZDADNvK7Pi0uBgm
	jPV3fVLVoNa2fx2ZUHFDoyBT4LHsCawVpfEGIcX9Ht3cNrdsQbfIcD5TTas0eeiHRIRcT7dyvTq
	ZUO+ZIJAiuNYOTMBhz8Zs9kVJVN2jjUCt5AhibhfCt7acSKlRvfHm0zwVwlnA27gfLiQiOqjEDC
	tW9mQumpjYhSGkViSZeERkRZFG90om53PBmkSAlpQo/parSHOjPdFuAnHCLX/q7tAP8uF24uUBL
	4jF2GxNk7cd1YkkNXOduTEkbR+79bTEly9yheREBEc360CiX4UWeMWpi/lJPdOmsSWgVn3VoLqU
	s97HCOKePCgqIrrQ7jR60upAx/JCo6LtHv8PnyeirS1ll6I3v8rLt76h6BQ3tu2ceqq8E20m+6I
	OsO2djMGVnub8qfh9fvk42k0waD9q42nxUDzebz3AIIx/kdb1rQ6w3HaWqtJ9naEgX0BZirk09J
	HctUtIrqrNdskjS093LFWOkNv47Qatr9zsh0gXL+iC6yHHTcU/bg1xDDJqjNqFr8qd3ODSyTqB5
	BIkLuA+3YRGW76LlrgdXCfiv7/1xHmHbsvHgvJswSS+sNwxtzIfHBQKzyy9GDYw7J88hKiFyRk/
	HfsMjzGKSzj+q5SfO0Rq+yrUVOzyDhcaQQk8zFQi3m8LD
X-Received: by 2002:a17:903:3d06:b0:2f0:a8b5:431d with SMTP id d9443c01a7336-2f1ba12d4bamr128562305ad.21.1796728494998;
        Tue, 08 Dec 2026 03:14:54 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:54 -0800 (PST)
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
Subject: [PATCH v3 07/10] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:14:06 +0700
Message-ID: <20261208111409.59054-8-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111409.59054-1-phucduc.bui@gmail.com>
References: <20261208111409.59054-1-phucduc.bui@gmail.com>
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
the device and clear ACP_EXTERNAL_INTR_ENB. Set it again after
requesting the IRQ to ensure interrupts are enabled.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v2:
 - Move devm_request_irq() back after component registration.
Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore ACP_EXTERNAL_INTR_ENB in probe functions.
 - Remove redundant error messages.

 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index 8b09e66610b5..01c1e8c8c18d 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -400,6 +400,15 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 	adata->i2s_irq = status;
 
 	dev_set_drvdata(&pdev->dev, adata);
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
@@ -413,19 +422,12 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "ACP5x I2S IRQ request failed\n");
 		return status;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
+
+	acp_writel(1, adata->acp5x_base + ACP_EXTERNAL_INTR_ENB);
+
 	return 0;
 }
 
-static void acp5x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int acp5x_pcm_resume(struct device *dev)
 {
 	struct i2s_dev_data *adata;
@@ -504,7 +506,6 @@ static const struct dev_pm_ops acp5x_pm_ops = {
 
 static struct platform_driver acp5x_dma_driver = {
 	.probe = acp5x_audio_probe,
-	.remove = acp5x_audio_remove,
 	.driver = {
 		.name = "acp5x_i2s_dma",
 		.pm = &acp5x_pm_ops,
-- 
2.43.0

