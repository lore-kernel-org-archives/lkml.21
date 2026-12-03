Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291189;
	b=VYSktCXY+d2Jo/zArXyC4ypbg51cCIixZaSb0+0jHOcTHV06s1XR5siDPX/w56t/Ep/u
	 3pwhiaSI/8YtbsLtBzb0INYMAVKAR26qQoSvSFpUDiNwit4s6tuR2hEH5Jo2Obq/Le0x+
	 zJwdBWMsEXqOZDqmZ2Zt9B6LOUG4doF6npIjgpNaB+3gUhKuuZx3BFmSVDSfRMSs2WwDX
	 hw7amxeSRplBqDc3gYs79aVGmt/Dcvxyv7/pvPPc3DGaM2cSY8wXr1jOOwrqjW6urcRXv
	 Xq8esPuTfNBAIvMUdFlr214besXtTrt/C8IaO7LJeSbzRgSvSXXbOGRwbfAqrOuDcHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pB3iNcW+15AQDGG7WkkI51qPJNJ5u3ZXjt7HvKPZRyU=;
	b=RmiZ5W2UU7vWVeSZvvC/0r0imDB7bawm0wKB1EMQW27fTdvkq88vO2LupKm4Po3fizjE
	 JOM08/7LKe31OFwACGy5q2GzBZKmHabaQcoH3nhi+Vv5xcFJm9SF6cCUIhwSRaN5aJ95C
	 DNvR85O/nv4E5/i/mFE8qo1nFV3UxbWdHMfolgA4f24kPbRhHhInQtIr7sGbdLPJA/k66
	 vvKq2LnI/nZly/LDJe+zeOtuRT5/UR8EHStASEBkiQ5J4hzlqCuknwLOHZU/QYttbrJYS
	 tiklzC+35t57Zrv1DseuxpomU2WC1zVdGMDbmO6LrGjK307kXa+9e9Zwogmnx8x3oXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+H6q0Il;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C208606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C208606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+H6q0Il
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0918f9e6cso49740445ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291188; x=1796895988; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pB3iNcW+15AQDGG7WkkI51qPJNJ5u3ZXjt7HvKPZRyU=;
        b=r+H6q0IloJ7kVgHRbnYp3iGKfmb35D93haw/zrchHPSWg2nAwoOoBT43dHThsYuQjH
         rfr8BvroPZGJrBtWU7GuyfADlBomcLEmuHiDqxa6Z4IjH5D0hDWaHXOUwH+5//YyNgrz
         KX8I1ctZfXvq98KnTg6J0Oj+89IuseXkGyKdN+Sz77Ht0nh7E9/sVpdUzDOkChstawMw
         s0coSvPuWrAlwL2GYiv7KJGaMhPUNbb2Occ05723ZP19kTgLPkoIKV83pe6SWuvJy8qD
         o7jbvNdRX40ytGoS9zBXGGUEFCj4/Ad+tsTzbPm/KcBU/p+3xoDR29sUopsz2hU8xJLa
         HcRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291188; x=1796895988;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pB3iNcW+15AQDGG7WkkI51qPJNJ5u3ZXjt7HvKPZRyU=;
        b=hRNh4MHIc762DtpyAcgvpwOWfC50oFYY6Yg8IXtclag6WwaWP9jON/gyRxwKcL+mNd
         CCMa+Cn8Pi+FR0uZHx4JLoWwbgWx7/6ct4diSQ5vvueQwYCETDyPC2Cm2KaO4qzABI7k
         1bBKa+JEJ/3nVXJj/TDFJMHKgzTMM9IFoIVrSmqyjHYYez0C2dNIh1HNdMqiy29rIeUo
         lRAPrvFQGNDaECDdp2pPPgcaJoZyHanfIPaoDUthMO+bwW+LhoH97dIdsLaCsB4Kexr7
         WIUlIUULJbir3LW3IOleAmojkGAPduGRFUF1GMi91as6yU0QrYjVrkgekZgEptbo2dQB
         Kykg==
X-Forwarded-Encrypted: i=1; AL+hErGd/NY4rF1U5Kv0Yq/WqVftbNZMCoKveB7k+fwDr53WoqXzSViJsZmStrgwHx1vZAjZnpkzNWYDUFcz62M=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LuPpK7sbeYsi5417RAi8WcLdkefez0LLo3EvkmNn6w6HmndoA
	waYYx9ZEl3trK/uT5d/Smv04fq1MrrIsaxKN9gu18YSxTEicyUfo4h8A
X-Gm-Gg: AZFdTZd2HDve9ZWLfLQraycPUHJZ1DAMKx6JKigtNYw9MLzOW76dlRJEJ2w5/aU9FY9
	uWwPrhTP3czHEWW57dJN9nuDznHu0KMj696otyyXgQ2F3qluKh8FuvNzZHw7TpWDpzEl5Z39TS4
	Y+QAuRDbkn1qF+MZ0jeKy6I+IDnJppjJmVCiNistufS8ZKuuRxX2VR7fycVnwd3GlcymuVUgXuv
	0IaEZQLmaY+iyJ1AT8/4nJgu9QYTq55szJXkcfC3CzoxNEt/8oW0gAtk9Gn06N0wUDeYAKEmROI
	5oaofgi1+TnManii4k1tTn+80BjXfDzzFA6vxYZnjk/hdSsp41krRYU+pAnSBrcnMwzEF3LSX8H
	wCJ+B+YfttK8owJQCqlHekIBv41/HyGt8aJb+0LQ0JSp8OXWboKe3D2GjAJz2KI/jvM7XZ7OmAu
	xQrbs5kA9FlPDJhiJtx3JhSn73G8FQjvYJZ+hZIbl+E5UoEwUtmSXEMuUA41hZrLLvpl9HeWeg+
	zc4daBYXxzHwzWbr/KgLR6ASIZ3QwH0HsMuuQVvtO1xceWdqE7OaLFG/yx3JnKRbq0onTCcw3oF
	SRVOdLnJG19JNd5HVsva7K54HgLjKc7O6kmeEbq8P0CzQLKl+8lE8jgyWXRzVt/PLE0FwabjRPI
	QlFgv0bwYQrsitaSt/GhkbgKYDEjC6LndbVTaiAOxUuEk
X-Received: by 2002:a17:903:b4b:b0:2ed:83f9:bba7 with SMTP id d9443c01a7336-2f03f270ac4mr414056905ad.68.1796291188440;
        Thu, 03 Dec 2026 01:46:28 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14875158a12.20.2026.12.03.01.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:46:28 -0800 (PST)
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
Subject: [PATCH 3/5] ASoC: amd: renoir: Use devm_pm_runtime_enable()
Date: Thu,  3 Dec 2026 16:45:56 +0700
Message-ID: <20261203094558.26423-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203094558.26423-1-phucduc.bui@gmail.com>
References: <20261203094558.26423-1-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the PDM DMA driver to automatically
disable runtime PM when the device is removed.

This allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/renoir/acp3x-pdm-dma.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/sound/soc/amd/renoir/acp3x-pdm-dma.c b/sound/soc/amd/renoir/acp3x-pdm-dma.c
index bea1208f1702..f6e9335d238a 100644
--- a/sound/soc/amd/renoir/acp3x-pdm-dma.c
+++ b/sound/soc/amd/renoir/acp3x-pdm-dma.c
@@ -440,13 +440,8 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_pm_runtime_enable(&pdev->dev);
 }
 
 static int acp_pdm_resume(struct device *dev)
@@ -497,7 +492,6 @@ static const struct dev_pm_ops acp_pdm_pm_ops = {
 
 static struct platform_driver acp_pdm_dma_driver = {
 	.probe = acp_pdm_audio_probe,
-	.remove = acp_pdm_audio_remove,
 	.driver = {
 		.name = "acp_rn_pdm_dma",
 		.pm = &acp_pdm_pm_ops,
-- 
2.43.0

