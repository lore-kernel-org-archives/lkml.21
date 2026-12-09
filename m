Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823457;
	b=HEgIxU2pEYvagCRPwWS09zEriReiRkA3WNfkhPSj0i9jMb0SW/yZdEGHMLxc00Vtillv
	 IwTigeNiw+r/u+/vDtkGe4zWcIdCG0KtUp7+Qw8LjPYrfA3z0PuRkv2dmgRIdIyU9Lr7S
	 wZ6O/chJPD+/ECCo6y1qF2PvWVmwlrcv6aOKFxEsE5+e2hSgFeXLnluw3dYz+d/sveb7P
	 hClFI2QgwbmF6zO0Mia/nNdNfuS92/rH7wn8EcDEvXQfozyceKcW2d/5diR9mpGR2J/CE
	 FZ7Gb8B5Tps6v8/bTVTtDj1PW2NCX5NPCHrvN0hIZC3bMdrc4/gDcyrwBdXMg7UxWGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jsc5cQpefQ9qJN8vhcqmXKeYoNUGJ6X+pYx1uUcJJW4=;
	b=So/hg6UIVjpphkD6moAuGnzq1UFW/5qG/hRY+HlIoyHdKwDraH0NXAgarUkl4qCHCSwO
	 R1UocPB1HEVMtFbcXXBM1z6Wyny/RamCqm6lW54FpmLK0KmB+sH8mkmdFI6944FAeEZSf
	 0guelBeeaUmWRccA4FoKKRYXMpL/1IbXFwI7BTtEf9LrNCE+6lLBiGxWPnuZJzV7kEJSg
	 Oy2t13ywGMzcWuN7d7RAyydaXBkdz7/+ERPsp/iNe15h7l6cVtFDwTfQuj2D8GySft/So
	 DxIcGjrnzhCgSDg+cMYaV01KNZdEArTXtWbhKq9H9vcxSiXpubsD1HhzTqoNT9jDBVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8+cn2Pr;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A47606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A47606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8+cn2Pr
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1304588c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823456; x=1797428256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsc5cQpefQ9qJN8vhcqmXKeYoNUGJ6X+pYx1uUcJJW4=;
        b=f8+cn2PrPMoCt35q/1Kulmn4+GhB7cFKiFgVFLb/TUPAsv/dwLyJt16ujWTlGaB+5B
         OU2sTgVRozu6G8QAcQbnOWLi6c+ZS8kZjb7qT0bUe04+6ZefkBVNATL6ZqL3aKVmVQE8
         dpIS/w32XraHglLyc6LMfR8KvxkMg2k/u71JmQQNZWtup0OGWUbCIsFmKSxMCaEh6GM0
         hrNdBZKJMQW2ps0doOie1wnWX8LbxUSOEvi6d2jtfNwdC5Qr0iydd4uc7lao0EK7JAFs
         FPOqEpVVY+eCnIju6IQBXpBI2CHvJDApQziqznJSFjs65QNAwNGLLj/KD2efrEohyT2R
         orkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823456; x=1797428256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jsc5cQpefQ9qJN8vhcqmXKeYoNUGJ6X+pYx1uUcJJW4=;
        b=p81GwTFK9FW7f8/YR7NiEFLXlMidUHyT4vXV42zuycmrPRfL4wPv49BlFpf/sr3iGS
         Wmej44YMVnpBruv42QZpZuSoNMuvLIJxViCfeWc5rV8wBjtBkGdxtKOo2xSdClXgkoEJ
         vs9sWhJHr9/A+c+xvouSrirJaikierDKJ599LBXv0/IX5eHLHUNLH9YbM2Ni0BIm/w3w
         iAwyWErmBHAB8lLO+gu570IvE3YoXslP1iaPTWIRpSde0t35EpBcdELKL5lSYiB1lazN
         owVmpjYPRamZjbsDlvIAV4I5cq7epzWWAKV4Nb18bZg4rjbWOwmXxWMQE5S1vXup/duE
         eBeA==
X-Forwarded-Encrypted: i=1; AL+hErEVYK4khk4NI+pyVSgzVQm9e3IBiWuHhbY8WSwJXE0feMxyEKYLfgPgoTn0ChuDVOgquo1Q98NSfrQS1EA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEboyK730Qg51PW3nLXqPwd85d5wkeEUXQEFzJqIxev2Rx/M4jW
	zL4BnKZgZ+Y9KnSFY0ucqKfWWjYvoonLnxYBQoV+VWJ3tR4oXb65O7Jw
X-Gm-Gg: AZFdTZfNAgdJRT0ctw6bzxakmm8sKAs/NYHMkjvN1QdOrwuPa5DfvriHSZ25EWWZHtO
	O4uQRe7XEL6XObLxRdvpykG4FTEpQKMrdOrgDcFx53gl5eCt4hQ7HGB6PcJaYnMKJJXIeOYH1N+
	pBLEMblZVzwQmQGM6e8aRpk5ZovFmOhAzvIUoPZ72q5ebPB++e6lpMtuhzT64m5mliS18thU/Va
	8eBviCkFEjV/1cHTZXFprOGjBFtaXa4fBvtIrDdIFGN+olp2fOF5QpOiJwO7iqfegMWqczh0kLC
	lw4sKUG1O3bzO3TwEPbGp5Df+MZXZ9REmL9wOL2mLtAb9w7BKxv2kXXYSPqcrR9xcPqokP2bm98
	2Q93f4KlfHIxDsSd2Hv2mUOTPEGszN0j5i1sE5/9MZf18pvB3wEY8ZPb5Mun9m5DCH2YO9dQuZa
	C6rfBe3Rn1yReGEsZqZ2dGWfsiE/hTzzggw1IWzw1c+GHp1zL+bN1NfhjBaib4p30/q8BxZRXyj
	5hq17UZXXnJCt+W289rORjbhCfUBCiCWLQDO7ih0f9zpUprnK/1fRCIEzEZ3PuizFJPtcHrJa8B
	fs6XtGzLyM7++H0BDBiHJMzCE+vt0xeOJnJU+NVoZiuXzIFIWm0xMS8iPZ2/bj1qfpKThbX0Vg4
	wFClf2QEzRQWfgY1YqdYzYt3n3bFzH6JhXbVSusYbRblfHNqFUhXk/sc4xQfJh1xHHtwv/R2klk
	YD
X-Received: by 2002:a05:693c:2207:10b0:386:5adb:ac25 with SMTP id 5a478bee46e88-389bc59e4eemr2617385eec.22.1796823456543;
        Wed, 09 Dec 2026 05:37:36 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.37.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:36 -0800 (PST)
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
Subject: [PATCH v4 08/10] ASoC: amd: vangogh: Remove redundant error messages
Date: Wed,  9 Dec 2026 20:36:17 +0700
Message-Id: <20261209133619.1215-9-phucduc.bui@gmail.com>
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

The errors are already reported deeper in the call chain,
so additional dev_err() calls are unnecessary.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index df708da12cd5..de0b561941f6 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -414,16 +414,13 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp5x_i2s_component,
 						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
+	if (status)
 		return status;
-	}
+
 	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
 				  irqflags, "ACP5x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP5x I2S IRQ request failed\n");
+	if (status)
 		return status;
-	}
 
 	return 0;
 }
-- 
2.43.0

