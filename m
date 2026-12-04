Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383048;
	b=lSKAkiN5mImk1grBatXJtURWe+vuLcVrMpKm3uL+bec1z3WjqntzFlY5clvSyVHScp9Y
	 taI313QEFajOol291037j5fY48W15MNCKbCz1qzYR3KmzdP0nxTeBFKu5LDpuOZGQp651
	 4aFy/cQFvNOXLOvIt21OUTrv7QeMTqEzAgG8ZrT362Z8YuLfKMAVA5HINcsuqyTxvAK7B
	 Xhd+T4GlW3h1JOU3W8Obc7MS8jqBa3j34DvwVmdtLA81v1e7max3a72BtCCRJLv9DQyYn
	 NsEcaqAWuUbH31xRy0re48rPbh7leoh48vxXJ3fMYoM5BXSgiBrIECPre0WDLbmAnhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4wSB4q+uPoWNe5jcwQvisMmqO346Luut2oeI7AF4gIw=;
	b=Dpx4uq+JCxu3OoYfJdh8VaPnTu8UE43Xg4SQmXisCKACgqXGENG+kGoSmPipN5ToNn5P
	 nbBY/B6pZgSARHApndHeTXCuy8e3bRoXfb1AWI4ZBsfID56zP6Gy4SKT64pEwE+8ZiKjK
	 WxqMcudD6pXeArTsG76HXJrqxQB/tS6gwNQhXLlSo+lSz/LyDvWX2PDL9WnExq9IfcePF
	 KnS4Um89o+mpfgp2fioASOtCuZv+j71xNiqb/1h89oy/kpCl6dcnrqLJ8aBKnGhk/+DGH
	 LEMH3+vg5x0fZwjAPPZlBcln6eXxOlDrNqMaQjwGKa88oH0WZphnD0BFdZrWzFAXOjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsV62l1K;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B2F606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B2F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsV62l1K
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so489142a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383047; x=1796987847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4wSB4q+uPoWNe5jcwQvisMmqO346Luut2oeI7AF4gIw=;
        b=VsV62l1KuGyPBGccYd+ACf6StpqrCX91GcM5CM3wbdluG69mD55Wvc5vZy5vcaFnw5
         pzgROpVnthVrU1QbQcBQSMCOw29s5hFdN6kBgS4rVBoryqjk0akzSVrc0PmiOu4HQqwI
         B8DUJpuKksN7JuWFfveA7tZWUiDfqOExkV2MacIzkIE1OVX6+SZnK/VjOHxgiNVvmuD4
         9qGaNOLG7KZc4vo9y641rjVaBuFU080psHWDSPb6c3YXRrkbAYmVYUPRvk+Jwu3HD0aB
         1LVy37t/3B62WRwfofeiyAb6nwXhw5s1tnRkWl74RbU56NjuN7Un+YORNCXrUu9zT0MR
         tG9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383047; x=1796987847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4wSB4q+uPoWNe5jcwQvisMmqO346Luut2oeI7AF4gIw=;
        b=bG1KQxR/njy8RYULd0tWMTVcQpyfgBOQdoDvlxAjaTgRGdSu0sSLsxR2rSFv8fqYan
         nanyIyyKbRHOnI2DC91aWXa/aPnIY07YuYPEpO87/M7WpCuVB2+615pTuxffB1JJYbRV
         kvUMgisCuEVdf1dtWYr6ZzYyL7qC9yYjy1XZNcgugtqdizolB6/2bex+RaPMpTfljOD8
         T1VxTY5Al6KwA35xUVvJHnTQZTZqCa/QWPekELmGP3tzWm5FWXzy5CCJP7c9iaS64vWy
         thTJjhsly0ojLHawhYYDlq4s+qwd6pam6mku43g+xhzARvJ+C0kw/gdkft4g8N85TwOA
         HWHA==
X-Forwarded-Encrypted: i=1; AL+hErGpb1g/QMFn8CDjGG8m3wuCk/1n5jFu9RrlXmpeIsDWNJdgSpC5+lEjknK019GckbwuIlbM/8PFMVL31s8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIrSE8tTmv0IYSk82XI7N8T/vKM7EnBr22WvKXBBkqqToZttF8
	kuEwcE0nr2c13YkEy8b958Gz3acZgtrlusPBgo0o9hSmnrm1QpdvuyOz
X-Gm-Gg: AZFdTZcBMIsSfir3V1VayFxCKmUqAukMWxGTjpy3YDvD3by5cFprNPWw7YccoSeThS7
	iFMxrgvg6Arfz/wvgsLGEa+Rw368Vx+PawwXOebsUrj5xInrLPDRyzKFGHmIIWOvC2mUGB4bmtW
	c7NEtFm4ASMfvnF3yzYKRMBTy6obq/g9nkJUGkPIdEClensAOz+y6gg9b6VQc6E6NPcxMDBVAel
	J74QskKpcgvKWpaNMzmjp7KwOWnFRYVFLmy83QpEZGv6xYIRU9tjFECqZHLRw1RlOl2JurYt6DZ
	/iaezwk/NvAwK30YY4rM8FuavRp5+oJGMfgmjqVBl/410Oj8eFtVzLEv5L4i6Gz+Xzz1gCbdaBm
	9WqgcMf1bLIsbQZ1goIUVZa/pSN3AtuPdipIOw36/wI/jNwJrnvR8BOa1GK0lWBQWUeKDXI1V8H
	X1P/pRXw/iCEXdKJtZXchDCSaNlKjQ7ZK0tOFFBXsyhc28Ta2uuKGWeOn+8iLIEL4eiSK8HVCxs
	qafgE8tTNHPeFWQDmPw5ulozUvTLkE4LE0TfVIkEJkxtmCEDiGnGE2AM+YOQTj8H+jurOwdjY+3
	s21CuZYumm2c6sxy6SFqnN2mGZH/tbgdueh0mYkRQJp0ZpCF8lORekXWA/QZiBZzI3qj6zfmw+T
	7dPbtVPYswIemcqNA6ybwdXXKrEfHeCS6CZ8+Eqw0DBMT
X-Received: by 2002:a17:90b:5306:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b5e060052dmr1377295a91.12.1796383047405;
        Fri, 04 Dec 2026 03:17:27 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:27 -0800 (PST)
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
Subject: [PATCH v2 6/9] ASoC: amd: renoir: Preserve probe error codes
Date: Fri,  4 Dec 2026 18:16:41 +0700
Message-ID: <20261204111644.63432-7-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204111644.63432-1-phucduc.bui@gmail.com>
References: <20261204111644.63432-1-phucduc.bui@gmail.com>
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
 sound/soc/amd/renoir/acp3x-pdm-dma.c | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/sound/soc/amd/renoir/acp3x-pdm-dma.c b/sound/soc/amd/renoir/acp3x-pdm-dma.c
index 84ee9b931858..148b7e1f2c61 100644
--- a/sound/soc/amd/renoir/acp3x-pdm-dma.c
+++ b/sound/soc/amd/renoir/acp3x-pdm-dma.c
@@ -433,21 +433,12 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 
 	status = devm_request_irq(&pdev->dev, adata->pdm_irq, pdm_irq_handler,
 				  irqflags, "ACP_PDM_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP PDM IRQ request failed\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp_pdm_component,
-						 &acp_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
-
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp_pdm_component,
+					       &acp_pdm_dai_driver, 1);
 }
 
 static int acp_pdm_resume(struct device *dev)
-- 
2.43.0

