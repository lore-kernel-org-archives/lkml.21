Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728492;
	b=X1b7jcPBcjb1pOG3RiOoGAuT+VAkPtTzFSDX6BK7Sh4k60MOAt63o8k98jD/MdzWXy7v
	 o1zxdMig3hYdmnG9Nk/THIKrE4tHI7QgFfAR8bRJs4d3Z7Zp6HhpunGBH5wyn05H/xC+o
	 nKPZfCM5Aqr1PCI6z5uBexB3pAo+J2Frf08dcEW34XUHHa8juTeYPgD5lPBjxbnkWxv9z
	 UntU3hNf1CKzz3+PUXfQZbYiviW8nBEtSAf29sY8Sq4EvKx6+ouepS21dPqHqhxSsZ/1b
	 mYZlHJFrJ7qrGA52oKiEO3K7UPpLkIOb+V4XyYvriNbJ4faDuP13SFrfE2rzE8rkB4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n31JRcp5kN6BvrzP9kucdmZMvrv2KtSt86DSKSnZBRQ=;
	b=elIKdKkvvsYf9BEz/L2bfPXAuqze+2iFQiTyGgc4xGCMEWPWhkWuy0AuiK3u+ldt7cny
	 fCkWX4/UU3aTruKnL/WMOPPY2SKF/Lw5lpFc8L+yRUMfOcK2mC7gdxhY0t2yI8htklasG
	 QDzDj5qB+7qN7AlFkLp9E9sScyF4/vO+bGiwv309aKrp8H3lsMtP5PgX4mzhYW49gtcfV
	 FUmKM6i2xFblyDTx0bSI991WOCPy3+bGMdEoa9VnX2DCVCSrNfBR7d1eCSJoFAxjKKPD9
	 2SgaWgc8NZrdNsnk+JiosJh6jyIwStpyu644aLdrF5/S6A6L6SU5uOMeDa50abgxnRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MP6iw+E1;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF0C606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF0C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MP6iw+E1
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f05bc71e01so27502625ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728490; x=1797333290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n31JRcp5kN6BvrzP9kucdmZMvrv2KtSt86DSKSnZBRQ=;
        b=MP6iw+E1/w4I7GeiCWhLhO9kvfBoBcoRB1ySNO/eRhD1ByfPnw9AP/QX0Lrn0ClJJP
         70hYdvRO59tV7E44B17OxCuioyjyU1s41x1PVxMiDpKxtKlrX8+0RXS2WbR3uPntbt2p
         0y9W6qTceQOFGnrR8G3cWl+VAmb96dDSMyGzlMlbZ2aMA8AltjWEFpvQozbD7NwTCLi9
         3JV7oQQ1aZrR/82fVH+5M1o/x5aN3B4sprk5pchQGufcQP7S8HjDBZEleUvb2KSff5wD
         ddWkdbFb7ek7M0y/ebnztZydU4ySE65LaqajodWrvFoKUVRIcniH1NcuTZICB3MkxRIo
         IJ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728490; x=1797333290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n31JRcp5kN6BvrzP9kucdmZMvrv2KtSt86DSKSnZBRQ=;
        b=XKxE4oYuBEgZLsxNUdq5E8LAc7erO5GA65GbX4nIr7NY6r9juDlv4sZK57bQ4y80zp
         I7FvxtmOfkaMjFzWUPVXZtQsTqrFXB0bA+y4kPglxWm+dqWJ/0VI3rMtkkeS2q2E9/Y8
         vEan0i9deicGsFi+mHYaQncZas76pwlWninR7rUk+oTEOhkthbXhjPz+lS6mV3ODAEuB
         1U3BR+V8gDH56Vca8cNQQsml9b6cQpqSagivV9rj0iorPt7NyrFwZOKqYtoEVBfLBdXt
         RjdHFYj3lFVseLLFM33mqIpenfjzDY0uKGA0+ikGyOxUwwg9yLrhl8HTbn30U8EjXZ9C
         M2ww==
X-Forwarded-Encrypted: i=1; AL+hErEOkKrPz2L8vsOL/pp7RsY6ZlVc/VLq+Lnb9Vbvs44vK/c56crqpuk1waXG9ltyPUln9uBO08iXM8n7pfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTTxoqrFRMM0J/he8KEfzCldxd9Q3N3R7e580A9LTtzL4o6yW1
	6g3feYrTKepq+dNTnfG1P21E+8rSh+SAQKActGrByYNy1V5j0AVgt1Oc
X-Gm-Gg: AZFdTZfh1j2WQ0rvYEsme8DbNMdA/2vyFAtf+do/Lgcf0OkviS/NMrcnehOIeaolbzd
	2FdLgwLqpeAOZmwZ/3W5LzaMOxBA0qxlQgdtbbZcDAZ7xqxjVYuGnSHq3qBVlXUPQkeO7fP8VMx
	Df4du7JqGY+AzNrlrwXNo81n8TraxLipdV8mXC5HVgC5Y9CJKgAYOIfY0kbxR0EGY9XEvjW/cp3
	uM9oeFkAIkgIcylcVl+hBEUSoZq/tJhu492CcOSozIca85MI/wLRGK4SPI+Uj6iHOT1sZ774bi2
	Pm2J5+/b8/gs/4r3ewRCptISGD2vHSJNlxUtPqBcFxHMcufzhY4CfQiEtPEoEuH2H0RUvQt4aEZ
	LLwJo91EQ3SnAKZRbI49XsjzW025cmM7GASlT+lGIsAqeOdcunDl1+vDRBpuVR6RePoZXWBZ0jd
	AlKBcLc6i2Oh6kcvm2IeCBVOcmFBTa1Hk1vOE13Rba2etyt1l43LcQsOTKQdZYqAGGEBVmHumZl
	RDipoltcHsGKLsEIId+VymmQCF3XXY4qUDjMj+b4eW56gsEUnrdoS3O57T1gFF5jGlS8K1ddIv3
	IkoY1fa2A1sktSUqDkl+2ubY/CPaXlW1APKuz5ROGrX9RPpm0Szq98EHLbS4+DUjH/Z8P2eUcl3
	KeOQ2mF5A9umTD6LBxlaA2NmKNB4CMHOyS0A2kv+nCv6L
X-Received: by 2002:a17:902:e849:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f1ba1a329cmr143983685ad.35.1796728490613;
        Tue, 08 Dec 2026 03:14:50 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:50 -0800 (PST)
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
Subject: [PATCH v3 06/10] ASoC: amd: renoir: Preserve probe error codes
Date: Tue,  8 Dec 2026 18:14:05 +0700
Message-ID: <20261208111409.59054-7-phucduc.bui@gmail.com>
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

Also remove redundant error messages and simplify the probe
function's return path.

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

