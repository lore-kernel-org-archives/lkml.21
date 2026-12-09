Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823416;
	b=12g62CzDvShMcsE4Tif2AD2l2Nzga1FUDsbLteko+h2VR50yN850aAwYSnr5/lH4kLp0
	 xvSgZM+Hhh35g+abaXK965DBRcn09iiTXFx3sh0B6LeBtcpUVVOGp99S2NniKciVDTV30
	 xoWbHT3PASjCM+mOpOngy++L70Y+yawlyLpTms28O+YDVErc1nFHLXoothGcwIE6hGBnp
	 4b8ypgsYkk43z8F2RIayzxCkn7GLP1uRWOLc9LUi4ye7ezHwoZNJvFkSQvurVgn5MwMqZ
	 f16HUFNc7DzkNfH/OHMwrQXvau0NY1DcWyDsFKnTP8lvebn82S6lQqXYTnV21ddS7Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
	b=EsL8gmhdeja88/vhvdMUFusPNF3ovwxwUb539b5RpWHBlDj7BBp0EJuY2CmYI/rIlmMi
	 iendo+bUhZ7utXqxmcE/CwdGGJQZpt4vrcIcqgfxOvqOfwXjPEfogTpkyqQXdY+g9CCBh
	 pZ67gGgaAPvzajIv2sNZ2VenrKXp5rJe/FRPgIfeEclc1V+2jFwsRazfQBQy06FzwGYMq
	 qqFZrhzGMCVPRpFh7N5hdqbYS//DOcvNi0bE/iOxN6MFN0GTKboJTlhFeVu0as6qXCno5
	 86hkFKhVh5zwAamXuqIsqt2jC4eEAzLyqt3d7tz5/s2NVZ/G77/9qNYbvcP8TC6+y9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgDnLc8q;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE4A606A68B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE4A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgDnLc8q
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385d8a00598so1225192eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823415; x=1797428215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
        b=IgDnLc8qysY4F8ZwfEz4T578XHptRqXp3fvaksvmj02OVh7IWTiT6ZGYtkcBOV8O9c
         wAqY8XsWFKf76U/3cFEGe5+/2fR5gDS+Rewmr2gflW9U91ERQ6e59iz0d+4KhE5cKnYG
         wb0AdZfcuLrBRiePrpsMnx0XAhoOYgkcX0TCX2YPhpX+rMcx3vG3jeVgd2wd0l9akCFj
         4QPeLVbECyXoQwRwzoKNhyfTs0fop8CKsSjCoeWi+mBpBO+JrSH8eQieF+CTeZ5xIDZ7
         /f1UxxUqDm0veeQlgkUO4E5ClOUX9/f7EuW042fXazVzDKC0ZAHpACKqUuEODH6nxa99
         spsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823415; x=1797428215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
        b=mLkR8uE8J5TDTCsqEiX1tEesyMxlnRT96SrKrn3Fg1dk3fMunqaenLcmlZB9+rfWb8
         QmzNYqWgpQvZhhtP2g81ijFp5fgz8hGghP0AIgNfuOLofV+6rlgwSL33AYqERjVzYCNl
         Oszi7t2ffRkbkInM6Hxv4QzBUahEK1WC8/Emuf3s6hJipjy6JGo3kzu7Zhg2dvbM0W8l
         8fG+0+fqoyNsFF1rC3HYfAH2bfcM4HZJWigcwkvRDlkFBUIRPTSM+G5DUEgSlIRmzEM9
         Fm9LVkl4NICQNBi53yPIrT3jMmh+8J6qP4ZMuPgM1OGcoUOoPuqqh42g6HYilaxyy9Yg
         swbA==
X-Forwarded-Encrypted: i=1; AL+hErGAHvZ71fsnxLc0Ooe2kLIuppRpXXS1ARKgSkV7An/nVQKpGgepr55oYwDJ9Y0nA1d9ZfvUH+f8EzR2qEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlbEgdMcFfYHZGKbR+VHqtI5gP1Qpxyn+2+ye1RR7UA6kGovWC
	mQXFt6NFoh6Dn1z42z1tuTbPzIas+qlZ7AGhKgRZj3OHfbWrX7JKQZwW
X-Gm-Gg: AZFdTZdS+K40OmhmN1hcs60pytkHMOXXGPjcn2xXnolNK73zW4g5QZkV9X8k7OraCnq
	6cYGgIoDGN3su/AdJP7EA9mEMWg4k3wAXyX58xPFLNbwbo1/PgXzMAxZ4fkpoYyz0fIgvD48Rip
	5xZ6LKnvIThV/KBtRVSQBNbJZMxQN7B5xrJRsnX8DWFwV0BCYO+9iEFPCZxJxm6pzThMcrvFQQt
	9MR47eX+FTVPP/NQOQPTRogrk0xfTkUmAzoEcZwxEEcdPu5I9lgxvNqnDoBuGq/rrnMdpZ5ECT+
	ndBLX06E8uoUxcW1CaR5NupI+eMozVRiX1n3+GFO1Qrm6+wCcuP4X+ZJnO51poabSGjTEnNUggU
	ZoqYiEmDAfgIiKu5rSFLKYZKraulbeIrdgg8zM7nxZQJo+JPM8m2rJkwIa9Mbv3VF58mBK6GmAz
	ENqa/FSBRG8nhmkmPGhWy4IsWtwLGWQiZiORpNCUCBrzqK4J7f4bYl0ZLxETS/+vN2DP+KfaCk8
	L6GZApyxKRXpUBivNUQuZV0t8Ef8JToCGBhjsZ4wVBcGYImp2jL3Eecz7bKUhTCFz4Ij9+n4cVN
	r69H3tYRDqcOHmMbkB0spuN7NK+BfSp9Y2SYpUweohEO+ac+JfY7MROUHudw+efghwATgqE4XTB
	4w1+kMVbIuEnvL9FQa8RVOtpH9wGslfdDDPSNDreXO3HSd3VZu2/srP3Yj9WRavddMe+EKtN7gd
	Pc
X-Received: by 2002:a05:7300:d10f:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-389bc39c3d3mr2705857eec.33.1796823415415;
        Wed, 09 Dec 2026 05:36:55 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.36.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:36:55 -0800 (PST)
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
Subject: [PATCH v4 02/10] ASoC: amd: ps: Simplify component registration
Date: Wed,  9 Dec 2026 20:36:11 +0700
Message-Id: <20261209133619.1215-3-phucduc.bui@gmail.com>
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

Return the result of devm_snd_soc_register_component() directly
in both PDM and SoundWire DMA probe functions.

This also preserves the original error code in the PDM driver
instead of converting it to -ENODEV.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/ps/ps-pdm-dma.c | 13 +++----------
 sound/soc/amd/ps/ps-sdw-dma.c | 12 +++---------
 2 files changed, 6 insertions(+), 19 deletions(-)

diff --git a/sound/soc/amd/ps/ps-pdm-dma.c b/sound/soc/amd/ps/ps-pdm-dma.c
index 6e2e08c097a0..bb5e79c6f519 100644
--- a/sound/soc/amd/ps/ps-pdm-dma.c
+++ b/sound/soc/amd/ps/ps-pdm-dma.c
@@ -397,16 +397,9 @@ static int acp63_pdm_audio_probe(struct platform_device *pdev)
 	if (status)
 		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp63_pdm_component,
-						 &acp63_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
-
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp63_pdm_component,
+					       &acp63_pdm_dai_driver, 1);
 }
 
 static int acp63_pdm_resume(struct device *dev)
diff --git a/sound/soc/amd/ps/ps-sdw-dma.c b/sound/soc/amd/ps/ps-sdw-dma.c
index 6b78b2d49b12..94f5264d5c89 100644
--- a/sound/soc/amd/ps/ps-sdw-dma.c
+++ b/sound/soc/amd/ps/ps-sdw-dma.c
@@ -681,15 +681,9 @@ static int acp63_sdw_platform_probe(struct platform_device *pdev)
 	if (status)
 		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp63_sdw_component,
-						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register sdw dma component\n");
-		return status;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp63_sdw_component,
+					       NULL, 0);
 }
 
 static int acp63_restore_sdw_dma_config(struct sdw_dma_dev_data *sdw_data)
-- 
2.43.0

