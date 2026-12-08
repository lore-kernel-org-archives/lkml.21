Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728474;
	b=hdQDMXTax9s9c0cQ6m4JxtJQWw4ou0eKRzVq8YqaTqVzoA6LL1iTqVj5q2tVpVYkRxS3
	 CN7h5WLiLNyKA4jHGD/dZhn/8w5V85sd70KV935i+JX/C507nhaw2uQ1DDzoZXLwGJ2Gv
	 HGcBNR91mwlWEvCjzVfzuBp0PTBC9l/8ek73AnNdkhxeJmVwKnOF8CCaYrX+H8j7glsFf
	 gE3DYvfn10a8z0UK+lhUfMG21sLHIzpOCr2IBGhxICtjSnjvSymH3z4No4L62oX7SFMa9
	 TEwqDjC2xaeT3SpL0EwkUFxh2T0uQYcMljjTDFmxNSm2cal0JyEwn0EUwMxo+9Ub8XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
	b=nOMrml0fSAVyEnDD/jtDp6uMHh7mCwb/MfX/BtvARgepO8cNHfCtEbJZ2oibe1w0FBba
	 h4kKzqmC4WyODNO0u/aznZetJJGBxgSdywfMqmrYnoZRvfDOLYc8xPgCXEKSSDaTPNhgi
	 G3VDpeuUGehN/GugB6tRcE4nM34d6T0HgmV9iSrjau2TTDhWluc4HBAChxArZ/ncrokYZ
	 lv9o9wcI/iUDLvJ7uuoYp2J/TZKxC9g00dQ47e3PcfuyLHDjPhDdxLCunC/Hc9tY/hJWJ
	 HBf2uuYvF+3+wnhM0OR8I0XRIVA79oTo8+zTPPlzrktzwtCA6/+UfevptWkT14fwWNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VapgdKV8;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1894606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1894606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VapgdKV8
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f02ee04378so38758855ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728473; x=1797333273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
        b=VapgdKV8YSdlRxcwQCfUh0raZuMBjSiXBoZ1GLpBY01RvpzwenAmsHSiAx5u/M2psb
         7ToeOEPxmltg1mnx5Pr4pJiOVVcFLrSKsMkyUAy7Rb5uPKhn6rLYGF+PwDGprcEZH0RJ
         lApj5l9GzHUOKfzqzvrirDVAieCEAISf48F/hoOkT+Sk7KTrFbh+T9cisyOFVeTxgQX9
         q3K9asn92zwSwGther5or+vJCCsKxtSKt57DFVlh3dGEyiov7PF/DfWQ35EFDCbwFHcI
         w0oznXVCEKHIgEsotnaU2OYoVYbsva8cmYMyh8r1J93c44OCzmpa/7qRu0LkLCJ/FABm
         Zaxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728473; x=1797333273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
        b=2lt0AG66YRnm84zpSfpo/la1eqVRM7bf0sfgHVClEbVkih7fNKm+rOGuz/S0z4789s
         3iR6VOBsuRsLbZdjjAPn6zW9YSvvZiFBKMOw1QzhcDbLr0Np670Ch2wjqXhN+ZHOVTiF
         vHa7EQqzyYBjDhF6WLIAnwxtNkG5Orai/IvbMKPIpC3mceBmrczYe8DsVw2EfBnwykrX
         TeLVONi7OIrNma8AvkkSQ2m6tVKoA/so752Cin2x+kF+PSfrmKFrJOGkJmXaBBqq15Z6
         voRV7oUpP/H2rYmxWkR2NR0c+nv1nQUIB0TEq4BTwl0lxHRFFQHcpHJHytVhmhPy0Sv3
         ezWg==
X-Forwarded-Encrypted: i=1; AL+hErGFNK1AjgIGVMrJnidM+19Autdg+aWtoo3Wg9cqTjSVXXAua3cnsM7ZkfaSfUfj+O7AmZdhRL+IZpXMI1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU/qd8W+BgsE31E/ab/scpx1q7fu4xAAKb8JRTnNIKkfTgGYlv
	4RbsmUR3I6LyQ/e6rRlNXzVMuG5hmo1QIoKsfd2fcO9HM5UtqZuS0zhz
X-Gm-Gg: AZFdTZd/F0dYt8DShrD7UAGWc1+8Qh1V86gb/vgdLBki0+tVg4E5BK6XGkdbALDskNx
	7axHpQeFw4Fq6/SsAYM1Kmm/3MhK7P0qjKEPm8WES0uAa3HkvOJgUPlnW1fAObAdavGdi2iGmml
	CFFm89I6zWqmwhrttbNzntYDu1F2xpF+dhz6qxHMkVqbG8VdP0mEscchirAkEryQMpcuC7Cdh04
	UmZpFyBbOkFeQEjcxVQZCWdYAurfmElVnl3iKCZW50XQlEsIv8vul0d9ch5jLqofmIYr4JZ0/kO
	PrUl/pupRqscWfTqCB+4ecundzqYpygT4eX3J5cbYbFgW3E3KydOOHhaiiZV9/9Hs5ob92FQkj2
	9mIMqSKovpR60mERbVEj2ffJmAHWc/jalDAtpRIw6sb3lw4J0i5X8sOgYSIPZKLO0eIfTFHGDhO
	ue293bdLLJkjDdzv+CFFcTxsikvIgTjDWKr5LQi32E3cv7GNBxQpXeyGA3CHHCEkHju5vmqIK/N
	2bNaE0IqsTgeBn9ESnxraqLiI3t+mewk4fUhJwqJcSspjVorDa7wy7qh/LaTSmU3TTZnAZpmHc7
	1XKSGVmCkvPoSPGN80tbUwAiSuHT8dVpG0M/IEmt0ujsJgHHz9zJXaf9lh5wMIyjev42NdmSqix
	DSnzzlt7kdJJaVMu7d/uBbkI8j8qgFNXgZp6ffGYy3/g1
X-Received: by 2002:a17:902:d510:b0:2ef:efae:e8e7 with SMTP id d9443c01a7336-2f1b9bef823mr140108085ad.0.1796728473027;
        Tue, 08 Dec 2026 03:14:33 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:32 -0800 (PST)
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
Subject: [PATCH v3 02/10] ASoC: amd: ps: Simplify component registration
Date: Tue,  8 Dec 2026 18:14:01 +0700
Message-ID: <20261208111409.59054-3-phucduc.bui@gmail.com>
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

