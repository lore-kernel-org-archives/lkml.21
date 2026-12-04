Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383393;
	b=bTIRiModoMpqDSrAuZBLpWqWOdbuGxnketbOdvIu9lh8Zqp0RqfMqe6WqLCQiSmaCFRg
	 GaUzlsbldO9JJmyj8fpV7fVKZMvRFVASCQMzdkKueyV5YejIWO3EKH2MSvvFkXnjPEeUT
	 B4qj2Uy4wTO5VrNS26hKJkvR+CFkch2otl/LtCzPOQwRkgLc3OeceZ8o2lwrj9NTyUwvc
	 1YNCtEohEyrWhqohtjay9AlJL6H4c/aVt1oAONcnPWOC5hstqRWZgH8uQuraLSF8wPRRB
	 EQupCs+XtbUNNVYASeQ2a9MdJSEvrWzGR0qOJr+E0vikSyUphALzUquW9xmaFrYMszA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gCkegJ7MRGS4a+N3TLYbljukuJGcpfT8+UWfG1JRJzw=;
	b=MeFJNM5LSEShYXyr1XSM97n6qcdo1h/fyz8gmmJeDJVKRxcoeQNn3jzQnZWuOAMxJ06+
	 9tNFnY2NTgLYljWgs+1WeaogT2j1vrA+TnBlgjjHLt85n9vZ8JU7w8EtUtkTyyzUQgezw
	 AWcw4VEMwYlG+E8LnOxaop5gBTPzw2Vqkx5xJKWdpuo03chW14dMxpgpG7a724R9HDCiq
	 ImbKremUEn1V/eQlHTKID6r0hCbYuUUImZq6/KjpKXqJW2ghM+bazqORB6/13Qq1S7THS
	 YX4ayB5ueJ2LhMpG44QIE0GfK3OE407YxosHefMXjpft1cOeuGyJO6P98s0fk6iQmvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMwwrf1P;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61135606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61135606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMwwrf1P
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so442321a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383392; x=1796988192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gCkegJ7MRGS4a+N3TLYbljukuJGcpfT8+UWfG1JRJzw=;
        b=NMwwrf1PrML9N/mqzy4QGNcad4CnuX44bBf5yZkdINZgyx4SWrFSPLyzTJNiiFOQWK
         ucVtCRsfuGOJhskaYvTR3oIa/Xyx7w7k0nrhoau/C/wsswmjinNTlEcu9uMm1BnZ/Pu/
         o8K2wDG7KbE4UJdHY/k0kgmMspJcenHeMtBXpqJyZdiVDeY9hjgmRUhKVBVFzdUEDIKq
         Az9RwVAR4NVI/847IYOYzIjbj/V589SLvI88fVFJSaz6M6at01Im/gxkneqUNHlh4DV2
         rWpxk8utZ4gYp/0evambOew9Nzrv+1jhihEqyWgINfSxkQWLZDPy2INs45OAsKEQ8DUu
         shGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383392; x=1796988192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gCkegJ7MRGS4a+N3TLYbljukuJGcpfT8+UWfG1JRJzw=;
        b=RzMIVs+OmtnIWNl6JmYgmzpoAlz9crt7OCdLZx1265jHsgoAu6FF1c/xxKZ8pgf5dG
         D8V8Giev/2GmjV/GWaYpr9Wk5hlMhrNS87dsX+J0I6fZZDcjUvhDxF2tufsuFddfpIUi
         Lh/d3raNUlmLL6u7Hw+vZaWTpTogabM8VGXZJ5GdCVriGmFbl8K1dymUpl1DF6XVfsDv
         NmNRgSRPYso77bSbFUeq2oB1R22g/sInNJLtivZsnssE0tSSwDYUkYoGJV6o/k0lKfGa
         i2Lg+w2nL5j/+wzKK+AV00Y6sF37t1nzAt12OpMwvB0nBLQ28fe9mo548+v85iBDjSUy
         rqig==
X-Forwarded-Encrypted: i=1; AL+hErHNhFnxtUMYioRMO3FBBB64+SY0JSOJuQNV9VsHGYCJpxgcHOGeQFvo4YPSWjKWfIjs8ORRd6elCdxuw5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6Vm0JaMfNI7dZDbL+jmm0z8wAuaca1DJIvisUAPJGGiyewu2z
	Xlv6Lzs0HBpVyAbImy0uUGbqa2cJFK0lp0ZFzYlMj0pgY5XFG7UWg0CG
X-Gm-Gg: AZFdTZcgnWm5Lt+lTS4tz39K5lKyYTOrnygXI/foGFL5EuFCu/2Vq8K1vNobJeNTCQS
	9OvfokwNT2AS9GYKhKF8YZkeOuVTl0+s/QsCixSIh+jSRRAvfCVSehS/9L4moDzO1lgTikDBq34
	AEc380z3kHTcnatUQPw9se9BxZ49aeqKx9LptwCyllswAw3Qy35enWt+uyKmXTBiSH8TGltpF8m
	rAWqPKzXxE2+EUsIOpWiN/8/Qf5bfGvEMIeomfO4/iN6pjXzvHZB0B5BefZQY0zdV6lmruXajuT
	8GxJsyEBnBkcW85XSEKHgjct6DHovMGdZrGsf1ieTtsow6v9RhhPopKDzaVMfLENjYhcaOv2T/E
	VGVqljlDeTCo3xOmm9JUmDwLBhrRzhjxjwhX8VwUnpMZ1EZWwH9hiUk4KDJfUIH4PeU5ZBYkj9e
	98kXQ3m2Jw3hBahoL35E1TfPWZcQKKZQNwlo1pFXU+RkPmsiaSibS0LYMu2LHRRVPcdMKykeWGj
	kN0TqIYjyC0mYZbklIuFVS0ciquR7hXw5Y38M+M91OtuI8/Xj4HWTGQE6MNDC/VYwO5p09Yk+vs
	DgxCuSSS2uOa+OAhQnm0QFN8MDb5DV4MN3LOzSxfRv2brbiM7Gj5Ms/1lHDxutIniNZIUYqjAFO
	LeqFEIPcklRn48HNdj/y5zGt6zlzj3C8NXP8VMlHAb20u
X-Received: by 2002:a17:90b:3852:b0:3ac:7e3a:1033 with SMTP id 98e67ed59e1d1-3b5e06ef384mr1484571a91.59.1796383391608;
        Fri, 04 Dec 2026 03:23:11 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:11 -0800 (PST)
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
Subject: [PATCH 01/11] ASoC: tegra: asrc: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:10 +0700
Message-ID: <20261204112220.63695-2-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra186_asrc.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra186_asrc.c b/sound/soc/tegra/tegra186_asrc.c
index 07ad7b3b8604..a86db35cf920 100644
--- a/sound/soc/tegra/tegra186_asrc.c
+++ b/sound/soc/tegra/tegra186_asrc.c
@@ -1182,6 +1182,10 @@ static int tegra186_asrc_platform_probe(struct platform_device *pdev)
 
 	mutex_init(&asrc->ratio_lock);
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra186_asrc_cmpnt,
 					      tegra186_asrc_dais,
 					      ARRAY_SIZE(tegra186_asrc_dais));
@@ -1189,16 +1193,9 @@ static int tegra186_asrc_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register ASRC component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra186_asrc_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra186_asrc_pm_ops = {
 	RUNTIME_PM_OPS(tegra186_asrc_runtime_suspend,
 		       tegra186_asrc_runtime_resume, NULL)
@@ -1212,7 +1209,6 @@ static struct platform_driver tegra186_asrc_driver = {
 		.pm = pm_ptr(&tegra186_asrc_pm_ops),
 	},
 	.probe = tegra186_asrc_platform_probe,
-	.remove = tegra186_asrc_platform_remove,
 };
 module_platform_driver(tegra186_asrc_driver)
 
-- 
2.43.0

