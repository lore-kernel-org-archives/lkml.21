Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728482;
	b=nAAtWhk1g0qhlHOmwmQUCU8MurQhKNypIoILkOKc3VlYNjBXWt/GMeEnigprRMMJrbZh
	 +HX2zwBCMGnIaedOer01hX8taq8LyqoZbzT8Nz8+TqmcjXQLCiOt1R89yzWIGxvPeOU5+
	 bzi+7lxNR2UMVFDiBIRWFykc0cCd9tWB6VPDp/nFQgnjEYGqLnGAKv/lGsfC5lAZwzKGq
	 ejo7nVluwdDu8FT00PnuroOsQNG/DJ4MBGcpAuwAli8zP4s2saDmFk9LcV6W7HA4et63v
	 XaR2lWufNmSn5mIbEgTRixO0R5rMEnVpZ6OUSg3BPZw+i1sDWewtGFzBqhZCcU8nbyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LgPFH2WaFVr7fOulZJXyXI+KPi3wUlB/PHGlXjUgDcM=;
	b=McEwiZcOJvRSThkbHDEBArnW/yCsN7vAirWeg2NEYKEeqPqMruMADZCpC7c4aX+/AKr3
	 dO050vkuUUA0Dn4Iodd/0v0lFd3q9z02RyJ/TuyW0BjnUUGeAAGh9QkioOaZtbLPOd67b
	 QX8aTQMdOscw9m1k485YY7A/MGX5hwIo2OCmC0L1j3thumqicEt7vLf+X6GZy17+u2gn9
	 he7U050uJ869BMFnoRCEsLBD3B2L1340m8zgtPOXqXst9bzYnlr+sih55LxSsS5vQQiXp
	 SDiFsh70DZFiE00rBCCLfhIXKGwYz6CY4r5ccHJDrxDXYn/hIx+vbr45IXaBJpgn9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmBXTTBO;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84784606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84784606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmBXTTBO
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0414c1062so26176165ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728482; x=1797333282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgPFH2WaFVr7fOulZJXyXI+KPi3wUlB/PHGlXjUgDcM=;
        b=AmBXTTBOfNb1/BvMZplgU5TEWj1jHc6f7JZMfGHh86Yu9J1WqHkbmsqqi1WUE0e9QS
         f3pHIFH2nCKvpj1LlAcofuhccapfoKNtkIgcM2tCBRDO/lm0ON19SdueI4IaABifsJi5
         tW9Xw4srxi6EjhrbxBZ8hYdCEP1GejS+a7+/2DAd2pNpP/S1cnBrgGzqOosaHZR5SH9C
         TD+5dRUMVFUlGaX/N6gm1iTAKUa4EZ218NWyBONNF73SH9M/g85A1MQ5KT91xiNUbUIO
         /Q1jTKF4ATh/5JT0xglgomXZ/CmtXIadE++rgMtSZYmN4opuNqXmHXfBjRgxV9qgLBhj
         5A4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728482; x=1797333282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LgPFH2WaFVr7fOulZJXyXI+KPi3wUlB/PHGlXjUgDcM=;
        b=nQZTLbU+f7uZ+LmdWP85NB9z2J6IxDa2Y42P/6QMR4lg8XqHfQs/4WrTzGSfz5WV14
         If8XlapmR0GBE2hrX/BpZ1JZ+Gv3H9+h3JdArtCXQQShI8l67hf17hl1N/0RrhNUbkkV
         G40029kGDF34HAvhbgu5hgVvqzbLAPGwjrsXl9FGMw7zxQ92AzHdVQ8mQfRFCjf45kUF
         s8Ue1WnPOFITSsd4pdLIcZ++/nYg9pzXA86EcpbmHKthMnIq59U5h6ZJ8wORtT6Rhpzs
         VQw9QeN9Qj2FLFufCyV29thfFZan8wO0YvSf+eWK/onEn01Kqhkv8mtbN6aJh9eQaHRU
         sg1A==
X-Forwarded-Encrypted: i=1; AL+hErElDcHEQARD4jsKG9KCvHU2q9M+c4Lrtla0b3aiRY8KXlnkPZq4jT9LRLdb7/W2hg8AA3nC6ln+xdB+z8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOhutG/XqoSHB/LMXxdmZp2PMgp7ax3GdEKwjMNFXJltWezMan
	R1Ov7ur05QdEuWD1aH4efz/nTfF7aeGmplScLWl3Y25EVUgo3XHkpXlQ
X-Gm-Gg: AZFdTZcqooAlVc67nBAzth90U9VPYaQPWk7enlddZBbsuJ72ky1M8y+eUM9Fp5ShhZn
	wrluaeZY1+LFGx3vAMqMN75egwXDr0dPrjIg2CybP1x+wKQ9vT3klNjapi6BaTTNtEZ/P5cY3UB
	Zl9hJR4/g2ZoBGZdvJNG/ATT7LHWk7Sg4ZV5KEBgL/JxEiWpw/CL/PpLaQyuUqFBz/FsZqkJi2c
	00CbVa9Yl6cwqY8Zh9M5/IuKyL3dYYopbCKghUNBL94TEzxi3QFG654lUxau982/d7otwC+3PDY
	S88kcac2XBiSJ868F5E2QFD0+1p/+IOLQmpxyfLvi+IPpEapwU6bTugSeQi4+3C223l4yCsgcPT
	Ah3OfWhQb3yo+/ZQNVa7uM/ghw6W/9Vj0Dh05AwobGC4h057AJSVqIe8CDUyVo7sK1pfUad257L
	SODtGXIsaQxzFt+46WkE5pqvParlWVJOMLvAupnC+MVQ3ooEvj+KUoK0kkCbmckzSTLEt0xTnd+
	8ZKXlUTOOGHBF7e1OI4eY1+dFQaBLWELCv/Y5/M+UieADzmJUCIqssyYgk0VQ+pG0jBmJqaYSai
	XKClGe2SQPyDSFp5B8llPOaPkudOcJX1NCdNzcQVof9PmtHXFXvBQz25mIsVCIhO2rbwpt1d/QF
	NQkzYQTI9ASB1/3+JoZeFUaqNVuVs8wVavCJBWMcrHMZc
X-Received: by 2002:a17:902:e546:b0:2ea:19bc:2fe2 with SMTP id d9443c01a7336-2f1ba00a4b6mr134916655ad.10.1796728481803;
        Tue, 08 Dec 2026 03:14:41 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:41 -0800 (PST)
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
Subject: [PATCH v3 04/10] ASoC: amd: raven: Preserve probe error codes
Date: Tue,  8 Dec 2026 18:14:03 +0700
Message-ID: <20261208111409.59054-5-phucduc.bui@gmail.com>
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

Return the original error codes from devm_request_irq() and
devm_snd_soc_register_component() instead of converting them
to -ENODEV.

Remove the redundant error messages.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/raven/acp3x-pcm-dma.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index b397559143bc..65a0022fbca7 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -420,16 +420,13 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp3x_i2s_component,
 						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
+
 	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
 				  irqflags, "ACP3x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP3x I2S IRQ request failed\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
 
 	rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
 
-- 
2.43.0

