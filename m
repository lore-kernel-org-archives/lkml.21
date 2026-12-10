Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903339;
	b=t5ROM/0q+k7ltttdlutJBGJ5LkrFVUr/UGVKt5VzjEVmUv5aT/ciOEYkT+7gMdvNdjdP
	 w9G5ovzK0G/ur072/Qox41zKcO1IQvjoS0PUPDQKaTdWrDfave0aYyf/Mkt38PX5ileKN
	 mioDL/3j5HqjJJhFB3hjFNlv4O2oyIw72NkUIf+W0gbt9da4vbspG7EVMcNIA9yhtTT/t
	 Et+Tl76n1hBc9YHWRTL4wFK6LGSmI9DYfseor2uWKuu3fuMvFKRA3hfUsaOTvy8bwMASB
	 S39L1dTFi3wDuqXUxm/5PB+fSMgKaLMG2rgnLks0mmECAB9Rsyj2idDEJwAcum6Ylug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fM09lEHMvDAGjWw2s9Si7FFVt7oggr+4Ppobex9+NUw=;
	b=YrBEMLfSkUZqBy+tIFRR+I981iR4nadZHnf7DkLkVv/X+rnM/LfJQyBi82ospfAtKNPy
	 m7Io4GrMqbgCQPG62uPZ6/aQD0g+VkiE0EyjFA4vjbQUpAZOoz9diStLhnQYAz4DsvjfQ
	 u4Uj2hkmVpZ1Oaqn5VEVxp/eNr3R6/FrJq3i+T25CO9m4+F6hKLrAXwLhIU0cg4e+xjAs
	 JOOHiUbKrVqsvAu4iRI/4nNgfhYoQgRRHx6/Ga5CUQ9Bil27iNefvI/jwH8fhY1Hkns7I
	 2Fz1UGK7BLe1Z7lJZfatWq7FsuUDNiY3qhQRnN/h9UESB2spVPyDnF+cUh5PkBXgmJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRW6CelU;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8B1606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D8B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRW6CelU
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f037bc348dso17063445ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903338; x=1797508138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fM09lEHMvDAGjWw2s9Si7FFVt7oggr+4Ppobex9+NUw=;
        b=JRW6CelUHLfHydFdcgGIo3cjqzzyWWST9s2MikwIJPdhIBOmP91BSYtwYNBnfyHM5O
         mjh9RxXTghUIIVtSCZiMXkdFOujKfRhvNs0iVRc+PN9VpC7nGwKiEhN/Ok/RC87fO8dz
         owcE/Q74uHgsRwvAyuSPm90HF4F1HhfjqVh4FqIqUGV1YrbD17xISqJDmfZ63uRfE/oe
         fbcLZahy1VNoliY0k+zF8SWwDKcNVPcAg0x5QgFjqL7ZYHyj5Yco9i3tBpnvXn+HgfXB
         ib5l32rNUvrttHkOFCvDfyJ2f523GL3KlhMqHvbMok2obpkU7Ic3XjG982igeCjgDFA4
         trhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903338; x=1797508138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fM09lEHMvDAGjWw2s9Si7FFVt7oggr+4Ppobex9+NUw=;
        b=d7AGw/2H4p2jllr4gn9fsUnOd3zCInas3KFmN6uoPBES1IB2orGcyWXgmKrCqpFzn4
         RoWQescadJHz3mAbUi5lj/33P/j5fr9lJNxaPM4X0A1IEQYUFdWLRLnci+/qO+ofhIY7
         GITl9jUp32LV/Y0/PeJHuCJvn7MBh48svN/LJWx2rlQlmiqyzk8OyKGRqp3/UPqRul/A
         zTKjT3Ovycug9mDDWZg2XjZqDE+dkmyarUAHMeM6xIAwKit+BEXj4PSgxwyPc1RPHknW
         x2gUVUbhEFItLxyYTE9ogKwG3ExT8qQ0cUS0xEaCVsMN/YJVXP3jWPu061ROAucYq1Lz
         ndvQ==
X-Forwarded-Encrypted: i=1; AL+hErHQRIw65qbqfdRSYv4Mx8v327nIFyD+O20ZoCGB7rX7qNK3geKUlvUuCc9wE3Jc8wQzyviFQuppQR9qyg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uET9TB8w8/nP1W19hsjEJWFK3gcTQpG9V1ZNDG95onrl7YQ2Aq3
	LQcLv4aCRGLR7EzR3lNpqBZ9iWlSqXpC+j3njIDU3U+d+pIjnO2yXChe
X-Gm-Gg: AZFdTZeZvWFl2QM7FEqIbM66PQR2JaILNWBqo8RdxZx4IKo0To0hxnah0vaK7rlUNXn
	VciFxpBhYZsdWU5X6xVgQP2xfLjqFREbMmsbWlYxCrqb+MXEAW3HOlu7snM7tPRLO2htV7vGNC7
	FFEvAbXZk+S6i6NJPs1FEGFQPGOBZlYHpZpiVUb0jhHTMyPA9SkOnOxNvfPaPuUdgsGi6hXxFo3
	g2nQcemFIEy1Y8Z6EP+PUX12+b13slh/cyenAQgqE0QpSAcUHGjaBdJw8qu/ZOUObn8/71VGOWg
	x+mlTT6sC+570+k7/Cb4noy7hU3IKEsJ6agd7634aS0HifJqBGaqsSZP3D80mKRmiuA1YBqoYCL
	Xp8OSVjMyIfyiEUTY4iG9RjqV12AM6L2riMW4K0UqXaJIT/pADqxdD1TAkeJW6HMJYIxcg22vhy
	j/osJpi+7ddzzDkQIL8e0W7CbIjL49CBIMZ1ttsTaRZVImH4ITPxstRwjqWyW9esW13bkOHS/Sj
	Di6rkMJtZPb/19LSi2QlpVT/4Od7RHd45GQoydWKxOTUsJwmsvI15kchy/MKaI5DDkv7iA4SGOr
	UqzybHIdQDxHKCiH4/X0kdJCGbuMFpQlxKiCy+qaEnEWfslp2WziSL8ODSRgfvu0TPEXvqaTBU7
	hVJCMvB3XS/C9JVaJuWF/Ld20GBfwEoWfz1D3WXVxDTjA
X-Received: by 2002:a17:903:4b07:b0:2ef:f37c:723 with SMTP id d9443c01a7336-2f42c42f4ffmr53255685ad.9.1796903337648;
        Thu, 10 Dec 2026 03:48:57 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:48:57 -0800 (PST)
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
Subject: [PATCH v5 06/10] ASoC: amd: renoir: Preserve probe error codes
Date: Thu, 10 Dec 2026 18:48:01 +0700
Message-ID: <20261210114805.355101-7-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210114805.355101-1-phucduc.bui@gmail.com>
References: <20261210114805.355101-1-phucduc.bui@gmail.com>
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

Also remove redundant error messages and simplify the probe
function's return path.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/renoir/acp3x-pdm-dma.c | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/sound/soc/amd/renoir/acp3x-pdm-dma.c b/sound/soc/amd/renoir/acp3x-pdm-dma.c
index 7a3e8fa3c191..24601a34467a 100644
--- a/sound/soc/amd/renoir/acp3x-pdm-dma.c
+++ b/sound/soc/amd/renoir/acp3x-pdm-dma.c
@@ -434,19 +434,11 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp_pdm_component,
 						 &acp_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
+	if (status)
+		return status;
 
-		return -ENODEV;
-	}
-	status = devm_request_irq(&pdev->dev, adata->pdm_irq, pdm_irq_handler,
-				  irqflags, "ACP_PDM_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP PDM IRQ request failed\n");
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_request_irq(&pdev->dev, adata->pdm_irq, pdm_irq_handler,
+				irqflags, "ACP_PDM_IRQ", adata);
 }
 
 static int acp_pdm_resume(struct device *dev)
-- 
2.43.0

