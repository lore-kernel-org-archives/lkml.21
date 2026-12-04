Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383454;
	b=nqe8QynU7hKaHa22QLu5FUd/okSPPduNbGOXDO9gj3Sy64JzZP3kuUVm6P0yZdnyKlNR
	 oWci4kyILyAuSeu32G3fM5mXmKaaYXCmMmAjFz2HNti80BZVall/KTjpdaD+cFGkLsHLN
	 xVzIOIBWygSYXIpOBVyrFGDspg4ALEd/QVWzX11q9FpezDAxuXjfU9Em3k1ema7td+nb7
	 MUhJMbmRM62HbkClu494wGtLnuNcpwp2JuK7qS0NzZ77qsjgOur+HCk2WKrI6d71BryLV
	 ZCAw5C3CvN6XSmG5lMEKMqa3QYYnJfcjEJH6rcucQMmohCGrWJrKZjgrI4PrFIiRWZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GztamTfXUGA2uHaH3s7iH+eHiVa7ALQB4dwbGeTKWlw=;
	b=2kcHCqQe/Z2b+BrsZdh239tNOQXprBVeGXgLgVKPmpkkSflZ01REjCsJrVN8so33pPEV
	 oaUMyVrOCWA7AIxBIXXzKOomYq6IwNtCAzG/vpmhZJst0ToEFnacRUFK2oZt3asybu0kF
	 cj3HaPRyeFLN4yoS+uxDpKejDuTjDGXvJS3bNBmEVoxV81tksx1GtJ1sSSDJ0VH+F5bf2
	 FZGErn5D15lCWMI3WS6pkpsvNPGYOBbPO8v6u9T832jkto9/oOPF3cQLv4xXnMlXD0xI4
	 7WwV/RO0ByW1ry4ZnIL8WLHJM6QqF/fJSuVl4vhtrJyNWb3A0iiscW/CTLN7UULk65w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCJyyPcZ;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA7D606A6BF
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA7D606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCJyyPcZ
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso385560a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383453; x=1796988253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GztamTfXUGA2uHaH3s7iH+eHiVa7ALQB4dwbGeTKWlw=;
        b=UCJyyPcZg1ZubdQzBn/trFZmslVbd6PtDi7H5hswjEjAxZBVRQQIr5rEX95g9V6g+R
         BJx5odjRb+m7Ect4MfIAb7CcZyc8Jo1woOf/zjJYQZAtUg3p2UKZ9VauRcxzYYQKoK7E
         AV+2xp69HYD+5FIwfkqdEWJ3UGRGNjCL23hX1Vs+C7N5LKE9yneS63mxEdei8gsyMytg
         gblOB5DGnufBwi2mhkfdf2VKW4dFS5EoFOgoj6FGRgw58lTnqBshyefWnrtERbRf6N17
         dnR+QRFpZOzwiMNI1cc+3dSRNTfNgghdBbzf7gsVJryh1HAKrGJKTiPFszLHvGK3u6Sx
         RgKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383453; x=1796988253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GztamTfXUGA2uHaH3s7iH+eHiVa7ALQB4dwbGeTKWlw=;
        b=mr5qtdMnkOwpClkdKHDAshB5/Ln+Euj9VTs7Iqid1Y3HSg0/FjSxfFV9cLUbuyo764
         yxHDAHop24thTg64xGnBSAevuFDn22gV7XyVrPplZylY2YGHzGB6QemMsKJ1X5trudUy
         X48Hx/U5q4Ms2RzM3CRKIvpgw0TpA7B8qRtEZhr/tAVgsLBud7l1+MN4I19aymDYX2aG
         SxiYNCGFuA4ah6rVSxrp8+fqUjnLFCfI0fxX89VDctCU3vB+3+MRJaaF4YoKhNcFKYXd
         inJzhBeIfwVYHHP+5LKs3+VEGLs08OCh/+AMqUsrSZtgPcbudWqyrRV96sWs4UJxnqGw
         kdvQ==
X-Forwarded-Encrypted: i=1; AL+hErF5MOODXK2EM1IXAn/9pgPDPGsR7iPuuyQYZa/EyL2Qi2eZBJw2d1mD2e04ZOp9VmhS+TAE2Gd48QlXLmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/67nQzMYD+RSQZt/0u95eTjacL48YaHepJxRjhiuMq2ohHcGl
	hx1XTClShRJ02VvqMX8hOs0HBRXFnYfuuiGgLzkA5awrqQsLUIDXgj4g
X-Gm-Gg: AZFdTZdcKPsqmthhgUH6zryjOw0v57ndYLiis+YG6rZ8+AsmDCF+vc6bd2W63Nwpfae
	jVcMLY7yA432FRhwVVoqppABBAD01QTGkGCjPo/XF6kKk5cnh0ADjQyF/C3YdmZXaJv7ih7wGkx
	JVVEebY4RYvGmB4g6CTggiVGjyLmC002uh6YoTNsFrztXw+/d2fvSJrTDXrHSzbq2Wk6YPpnPid
	qWBtkjc4ld/BcuoLZrXqnpHLFVcKi7oIsuXVawElDIogo53XmZwfZ+MdijOEZCaKv50j4nQT+yG
	e3M26+kSEEGcNjirDEPfTk9C07UCsb3vRnvXRSSI9uD2jd4sKXjHuXE0eC+/Ur/bf+Bplzo5PrO
	/JvRWk6EdfOBarMgr8FQh8S+uojYg2i+oothEBUVI01rokiHQFcUgxJuEhiH1tnSxizfT/Dp519
	Obf8rPpV0Tt0I0mEwflubKCAY/36RPHGhGa4aORoiEVIdEZGpVZ9haLXHThP4ePOf2KbEynZlHG
	6Jsi9EPHt4xJsjVS5fcCLZt7mAHYEiGWLRLxLJY8mqk2x9RkqnPqrt4uF/wpLe4xHX1XIt5+jS2
	2PYusVwuQRKONbZTk2Pa6K5DHvGJ76xLCdp2/5rrnKYFg4l1KY8iOkEEz8a699ONck2HfZT5tKh
	V7+ZceCs8/S/c0lbW10vKppFaiTTnythjdz7ByRdHMKEzI7KanOriBdx5SED2eQOaAw==
X-Received: by 2002:a17:90b:3c09:b0:3b4:1bf1:988a with SMTP id 98e67ed59e1d1-3b5e063e237mr1386288a91.55.1796383452920;
        Fri, 04 Dec 2026 03:24:12 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:24:12 -0800 (PST)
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
Subject: [PATCH 11/11] ASoC: tegra: tegra210_sfc: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:20 +0700
Message-ID: <20261204112220.63695-12-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_sfc.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_sfc.c b/sound/soc/tegra/tegra210_sfc.c
index d86cb2276630..d9e5b5a6fb47 100644
--- a/sound/soc/tegra/tegra210_sfc.c
+++ b/sound/soc/tegra/tegra210_sfc.c
@@ -3604,6 +3604,10 @@ static int tegra210_sfc_platform_probe(struct platform_device *pdev)
 
 	regcache_cache_only(sfc->regmap, true);
 
+	err = devm_pm_runtime_enable(&pdev->dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_sfc_cmpnt,
 					      tegra210_sfc_dais,
 					      ARRAY_SIZE(tegra210_sfc_dais));
@@ -3611,16 +3615,9 @@ static int tegra210_sfc_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register SFC component\n");
 
-	pm_runtime_enable(&pdev->dev);
-
 	return 0;
 }
 
-static void tegra210_sfc_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_sfc_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_sfc_runtime_suspend,
 		       tegra210_sfc_runtime_resume, NULL)
@@ -3634,7 +3631,6 @@ static struct platform_driver tegra210_sfc_driver = {
 		.pm = pm_ptr(&tegra210_sfc_pm_ops),
 	},
 	.probe = tegra210_sfc_platform_probe,
-	.remove = tegra210_sfc_platform_remove,
 };
 module_platform_driver(tegra210_sfc_driver)
 
-- 
2.43.0

