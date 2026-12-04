Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383448;
	b=2SSHEvARTqW2z+plaDwnoNH27E7RrepT/bHInaLQz//6xiBCPbzJ+ypnMowZd7/swvB4
	 DE5+XlRMTGkLM3WAkd9E9c9geZ4McgMd/haXbG/lzdWWCSkGycEeenp+YPNBMFKJC+rH1
	 eFm0Zo+0jL3dS5qQbL0YwuDH1Gq+X7xasDV8M8pqquWHvQ0mconK6xHjd5KUvINDUwmhf
	 /VoFSnqT5JrdWkNpqpm9Yq78KtKN6UUNIkVobrZUPhX5Rl0athlg+D2SQt/UZpLlx1q4G
	 30vVbgxebSSEi805nEVpDgSQD+gReNrtwfvL8BpL4Hp2aE1ddGCmBTJCQq99r0Uh8kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tIWuB4GuxYwsF9Jul31hfiRSBEb0GKdeTAAEyLXrDwI=;
	b=rh13V2TUcix629WSTYsDPB14D4TBr07r05LROJJ9yAsMw4DNJ2mfHqQhfeePfOcUHi4p
	 APC3XK4/JFaHSPkN93QIUrXH+NKzvqMa2OiZ3K8iJH8MbatBcMTaZZurz0j0xRvPMEy3Z
	 VSME2DCQNxUmAwbA2mwwEdFsAGec5EiGbEr7YOKsyY+sI24HlqJ+XiEBF7Du7n357+3V/
	 TuIKeCuHypfn18cdkm3NOEew7Eb2ZUZblIpUTwOZFBrvnnINl0Ps7bau3Lk2QnNDr3wjb
	 fpuSRPKQr8yberzEk9wmkpYJgW691QN0XpcOsCQ9LKuw9pqa3KH1vXulWbjFBqtx0UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4uvmPAO;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA6B606A693
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA6B606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4uvmPAO
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1121687a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383447; x=1796988247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tIWuB4GuxYwsF9Jul31hfiRSBEb0GKdeTAAEyLXrDwI=;
        b=K4uvmPAOMUfjIW6DUN6QhqwFwrP7IbV1lBvoqNG+xXR6gOqK9FMpnu1i3uHJoquVFf
         p4JVAbi61CikSF6a8XLgdab/5OQYoBEqhOX0MzmTghdxhU0Gz7UMSO+LO7axU+5i/F0U
         w5DuqDWYwYUfh3hMNNosP6A/fwSZ0n05KFMr1EBRpZCpGH8MA3Ydsx2IbqdrtUrfOEG8
         qlhA5CFXWXLp8d67uHF+ms5nAM7mmHrnWHxgX1AS+XcPk8PC5CkB94uUlNhqtjTxBd6S
         qUZomGWTgZyqKIslbOE0umm5KEtNlH78y4O8MAsQN7/YpfHNJuTPgc7qr7G+QbWI+XLL
         1u7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383447; x=1796988247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tIWuB4GuxYwsF9Jul31hfiRSBEb0GKdeTAAEyLXrDwI=;
        b=jCJJM33h6n2U6GKDZSTkliNaAljK+CVQyzXb0AVNNsTFJuUq2Uc/Iy8PjLn9a9pzft
         +DMjESLRKTWkXXH8xre1gD34MeSuq9fZkDn/qRKRSmt5w8aeW+BwhENPYoXT3xfdMTAc
         iDM41d+cyI/lizpPKxLl6jBmmwUEzyvTF0CFUMb+XXV7UX2/Oem6O/JivTrMQPu3g3Vn
         creYXTbbJDLDJKq48CwenXoeRkGYyuUAE1mAn911LeBxdTeEu4Y9KzvOOcF9jg7zg4ow
         f25TEYO+YySDLA63abxnUbzPKsbL6nYSkow5EEYBqt1vsgjZcaNPIUFmtDBZVbCRicxm
         Gmew==
X-Forwarded-Encrypted: i=1; AL+hErFYa0lNbi9UvMPOFA0k5EcOdeME8gWb9hzlN7cKQ+4/16t0zp6S5nV4nRcPgbMT2aokq6rHEO4p1qz00Ao=@vger.kernel.org
X-Gm-Message-State: AB4q+uH02Nffh26HSniAAbs+b/kgr4vZ4NtORgaODxt542fRzCbtr8Ln
	MEZ5pCF+T6+yt4z6J7r39f94atkNYY5JnIs5341Oyb2fTxFqetcY1kGA
X-Gm-Gg: AZFdTZdL+dry+kDFvvIfVh7BzdM/szs4/YKVE9kZYzWYg/IlL9grdxGXYnWSthZ8GQU
	QYoBpbQvzwdqu84cOry7zbDCOruDe8LzXqnZdlUsMxkfzYBs1MT7L/67KQK8LwcymgOMQ87Xurh
	8A+XjkPUQ0XTElu7WSoehOeAvMAE0r1wQU1+lUr6MO5GJbNGuWkofNP0ZSkTVCF0uj7qGkWuv4O
	FbMcm0LsfMiVy12tHcZrwLBjVIVyJWgUQMaL45GEIFc5DGlAXBZItgWAV27ejp51uh4rGLGE/EB
	RzKPe3UqHv7k6jTYDln2rCCPy9xQCxMYOD8r43pXPFVszyojXVK7nXnBOZi/9mSKPCnqBASH+Gd
	DnIOBkpyHhCwFf7AyjgsyBhxOZXPf2GqGvKM7VlfuVm+1K7+I7gCpfqHBY1McFGE5ll5ZskA41u
	lxZXes6Tzg6IdDxlt0uXKMxyMYk/3kBXnjIERYGgeN+PsWc1ZjzCsBUxM+WrUrUb0rjK66yhuHa
	QOXotDxr5luDGxshln/i+A7SRCM4DH7c73iPe1XbJ0/nYu5NIBw1R6MFbkJTomoOEWuFRdSNtfG
	GLu0q0TgTDiGMcwY1TS3uzZdu5m0dVk89QqWzxrImDnnNzLD64DUAczsDxoH80CafpjzX909KbU
	T2T6x/ilhGx1m6hRViCQm/XqwgKyOSjiwP81MjNCJTWcu
X-Received: by 2002:a17:90b:3ccf:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b5e0697cf5mr905343a91.39.1796383446940;
        Fri, 04 Dec 2026 03:24:06 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:24:06 -0800 (PST)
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
Subject: [PATCH 10/11] ASoC: tegra: tegra210_ope: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:19 +0700
Message-ID: <20261204112220.63695-11-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_ope.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_ope.c b/sound/soc/tegra/tegra210_ope.c
index fe7ce939aae0..e753664e388e 100644
--- a/sound/soc/tegra/tegra210_ope.c
+++ b/sound/soc/tegra/tegra210_ope.c
@@ -333,6 +333,10 @@ static int tegra210_ope_probe(struct platform_device *pdev)
 	if (err < 0)
 		return err;
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_ope_cmpnt,
 					      tegra210_ope_dais,
 					      ARRAY_SIZE(tegra210_ope_dais));
@@ -340,16 +344,9 @@ static int tegra210_ope_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register OPE component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_ope_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int tegra210_ope_runtime_suspend(struct device *dev)
 {
 	struct tegra210_ope *ope = dev_get_drvdata(dev);
@@ -405,7 +402,6 @@ static struct platform_driver tegra210_ope_driver = {
 		.pm = pm_ptr(&tegra210_ope_pm_ops),
 	},
 	.probe = tegra210_ope_probe,
-	.remove = tegra210_ope_remove,
 };
 module_platform_driver(tegra210_ope_driver)
 
-- 
2.43.0

