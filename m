Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383429;
	b=TcykdIrFUl0n9+XCa7BWvA9JKgT7m3mDgrLdtS1Z7lovkEQD8dXTizid/JeEyM2yazgC
	 6iVCMWqhpyt2C9ftv5U0U/8kI5LhiaLeI6H1IKdVyR9z0r1x1scajb3yJzpKDDAfQ21a8
	 wqHaUjkzD2mKaTVWDtZ4fukafJ6tbztGHAjxTuxNqXiHt0b+z7yXAWffXfNuOc0IKapqp
	 ZXd79P63QshjelqHTIAZr+KfIsdPC3jGjqL4sn4v51cvn6+dKo+6YcjmW0bipcAkQMdBB
	 WHdFE2WbMmO6PjaN5D2t6JOGpLYnMtBVFWKHOug10Zwd6Phy3QIHiGIdc3n+Xr/v5fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HGA0zHRqsNvcg4slrIBRoIAmsmgVd2P/DLV+plZ+Au8=;
	b=yp9wOVp7VBVo1XC/RdrUeFlSd3t5Y8NEhFl/8oIkWrBKiuWoL4ZQwFIXI+QLGG9BdEd4
	 nn7xHmOXCoe8YyP3PGzqAgix5Omp7Mv/b+4pvElH7ZOaHEsFB7wYe0ameGQNSY3x43puu
	 Ec8JhtwfKLUn2BVhrSuiAC4wYHA1U1vPmvEhz/cVr16FPsxd6Yt/p67pgk9dsSgvj/18a
	 FBjLU3P9Ovtfn5Qquk+hza9m+3lL0IBI33tp1Kt5AdtTyNA7WHeUY9EEvLw2uH4pmzyk7
	 sYP4Qq+F+Vpt3m+temS9+0DOf+8yvLphI2AjRFdw1gTdlWAHYeubQbTjbmklj4N8h3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azPjM6Nf;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED49760A260B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED49760A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azPjM6Nf
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso15291a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383428; x=1796988228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGA0zHRqsNvcg4slrIBRoIAmsmgVd2P/DLV+plZ+Au8=;
        b=azPjM6NfR1UuPJLdRkQo6eJn/V+gYY1da5rJIuZ8Xq/fTwlFbWcvaSkH0E2PzPpCMT
         VVlg0A04j1DZYACNDzftv2Iye8s6UJ6M+eiNF4M3afZ29J0oZoM66z1v2R09lb9Bw8RI
         uV9EqqXCSwyUDsCkrfW39JTk8mXzqi8FFiumnMKrY9I7luJI4eqmLUjNPFfnGCvvbxV/
         paGJcao77oEaKks8eNcGfjchp9a8lUG9mKDuYq+56fi3x9NM5ccYU4ENn3DxejoItBX7
         6gIhgOyM3uYitleAkiYP5Sa6BeYtM6z0FyO74rXmPupQwDbQ2SCb24FBesTkLlsuCq/Y
         qyiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383428; x=1796988228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HGA0zHRqsNvcg4slrIBRoIAmsmgVd2P/DLV+plZ+Au8=;
        b=QE3Yf9lxlo+aktIZz0jRBZ7Fe9n+7qsyYfQOAXplkY5ABQSytc2c9CZxRi9dwFcuD2
         +V7idxLxzZltl4H3t9RruDudxBvckIAFqcEVKr9y4o1t9Yq3zYT6oTOB5zyrYRZPyx7k
         KDJc425Ncp4sV98MX6H2CmYEcIQ5zbm8rzknmCFrarIfOC8j41E1oaqdQTuLkEaF0jhh
         /lVXL35hLoDxQlwtoyzf4i1VACgdS/wck7vsUM3gPTwkiRk7+gqiYLeRpl7VAZoodmvV
         z5Ozc/kpQtyvzpuh3+ftDNk6qasmGlKAzruKjtdZOP0lSO6NpcdKvREjyfa1s9ryO5ez
         yChQ==
X-Forwarded-Encrypted: i=1; AL+hErGVvrPAwvg88PrudLJrEESF4eUiaa7tISRN/8yR3cK5VwY+/W7xNpFOcsUXo8efl5giz83dXLT6oJDUcQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuGV0PwcyfHWHGCePPWxfmEMeSKRxfNFmug5KszJOBky+p85uO
	HI9D0C8y2Sio1xehSnWBbUvdy2DImyJ6ngicv9cCMZi5q9f2blT1TBsk
X-Gm-Gg: AZFdTZewHU9dWjGHnb0gGQYBUWH/kiS5eJvW05dBxh3wwDQjAAqbMSZt/7r2s3oVkcH
	NvUcP2S3U0eoWbboqfXF6cCCwGhIh1R2xeJLBRAP5BntbHpEjSwhQ9yCG2MDkSwH7oXVq/MN2Vv
	BqANL0Ve+z2OE8KTF3wZ7VWQSj0PVSM0JyyDzewZJCF1uDUXUCRv/fY/ZlDWWbhifnVmWE167M+
	N65pYYB39uZqhrwViE2OJ2ai5/0+j6iD0ExbFGnlUZEtR0oCSYeV9323hLJDNMDHhFXTdx2tXSo
	kIWX/GmntwM5Gq799R3Txh1X8eXzzKqiF/wZI9FQctM4yceGlAxfsHR2wZQnS9JUNgUU7u6Nf6M
	tA2VWmcc2/RRGToYDfQ34gHhAd9WLgCNzaVMIeSH0NStHpvguoHZLYPsmg8l8BwJ8sxCLDbM/xB
	6JSovzOeStJACXHCurCbnx8yxXvc2ZOdHjZEb+Q2U8E/dcsh/o7BT3Q8Phua2CaG2E/SS5cvPVs
	BdXcxBkhWRch8QYUIgXgqTSJJ9RN6KfgwtN2IXdLEk5EX7KLTJrraiPbi3ab4oQsgs9xc7Z8r46
	vnQK27w3ErmVCCxGmCo10GUtP6Woje0m8SglQKQaN5pOLpg38FGrwef3fX90dZPx/dhQwYQ9epW
	k2pMhsThg+/oFRxS2r90DiuVjij+zm/l4a2qk/9x8YhfM
X-Received: by 2002:a17:90b:5483:b0:3b3:c2bf:de33 with SMTP id 98e67ed59e1d1-3b5e06bb84amr1326152a91.40.1796383428124;
        Fri, 04 Dec 2026 03:23:48 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:47 -0800 (PST)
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
Subject: [PATCH 07/11] ASoC: tegra: tegra210_i2s: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:16 +0700
Message-ID: <20261204112220.63695-8-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_i2s.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_i2s.c b/sound/soc/tegra/tegra210_i2s.c
index 72e3cb0ab3c0..d585d6474a36 100644
--- a/sound/soc/tegra/tegra210_i2s.c
+++ b/sound/soc/tegra/tegra210_i2s.c
@@ -1131,6 +1131,10 @@ static int tegra210_i2s_probe(struct platform_device *pdev)
 		tegra210_i2s_dais[id].capture.channels_max = i2s->soc_data->max_ch;
 	}
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, i2s->soc_data->i2s_cmpnt,
 					      tegra210_i2s_dais,
 					      ARRAY_SIZE(tegra210_i2s_dais));
@@ -1138,16 +1142,9 @@ static int tegra210_i2s_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register I2S component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_i2s_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_i2s_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_i2s_runtime_suspend,
 		       tegra210_i2s_runtime_resume, NULL)
@@ -1192,7 +1189,6 @@ static struct platform_driver tegra210_i2s_driver = {
 		.pm = pm_ptr(&tegra210_i2s_pm_ops),
 	},
 	.probe = tegra210_i2s_probe,
-	.remove = tegra210_i2s_remove,
 };
 module_platform_driver(tegra210_i2s_driver)
 
-- 
2.43.0

