Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823430;
	b=cJJEevhEuZ6P2ZAHlSXGbIIzLOq1PlT6CHzRpaFv6T8nFkBVY2+pbOGDtdbZIKHBee0Z
	 0Ah3kxv+HADn5vwAXK8QFQEvP109MZDzH6rfoEsHzsiflyke+PgapJiqDRwpxoaI6Pu74
	 xBaqUqYmHOTiXs3+L+ln8ifF9WlgL97Y8x8T53U8Fa51yOEI8rxb/nloVkvOEsWg64HhB
	 UHb478nKb6D08psI2v2CqCbOciyxqrI22MAkxYr6wHrdvhAaUkuHG+OUlmb2eCLeT2+89
	 aFnSPp7D6Q9xeVPKgQefIDnjjupn0WaUvmCCdWk9H8Yc24DrlGgVUbIpfBqJ+Q6AQ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/jnqAgroke0FN9mZNznN8lozlgul3BvOw9AnxGY2N6k=;
	b=eSdPMCkIb7L6BR1yfXFJCF9dvu77x79cjopBy2Rm81KLd6GLTUsocY3IuROpg7aCJyON
	 j31s11mzfeSN/v4EwGqaCSZN1cLnV4YLQQhGjH9uIr0bwbQayaXzAKJSRQOzl+bpuN/bc
	 PSWJSWkcZ3pZlapZapHlUH3cA9Z0Tmq8CUZVQuN0G2x7gX5Dnrr8Hs5HQ/a2U/QEDvKwG
	 w9Tdxo4sRqDMtQdTL2sQjVaHWirq+0HmQ91dEWRDilc6mYy+95zvpGn7jXykGLwJ0tnAL
	 R7zeFf32GIw0CcSep2l/I22T/iJ/gKGHB0OsZBBYerO0Ejh5td8h4TTblJ3H+uO7JgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQf35LAA;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510E3606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 510E3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQf35LAA
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386d1859e1cso863073eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823430; x=1797428230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/jnqAgroke0FN9mZNznN8lozlgul3BvOw9AnxGY2N6k=;
        b=rQf35LAAyouiMg9gLWnk1nKjjAbiG0gdK2lcmQ1NErVnfegBDCkJgD/IjAR+HyjO2J
         DuK6NnUtS1/Oezk2q6bniOtUZahgRYQrweyn1eueBKW/LundKl01MLjuSKBsm2b6eUV9
         Dpe6ipYsjvwiQDutkhfaqstKw8lrvyvMWUlSoQJrUh0GT6HPVTS0WdiwGjKJvR4/U2G1
         dnxyrUNDawv4TSAyIEe1ehYDLkuCoZAX6SDKqL9yr65HuJuYrgAJoicVqh/YdvNKngiG
         9t3VNkIefIoJWcfyjEYKiejGLIv+Fz5BJVx3GPfnZWbBztN155I0MAwTUV5h77pH/LOj
         OQoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823430; x=1797428230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/jnqAgroke0FN9mZNznN8lozlgul3BvOw9AnxGY2N6k=;
        b=V3QdwmyOhC0h4hWtTzO0iXcKs+/TAEespbbMew6zVpHXE/vOI0G69poW9/E3U+KAq+
         nVvxa9XnRgDmYZ7RgiifXfy/VH6iLyL6hoCzJ8QiqbrXymUAXxDLb30sxt0jPWx9g4Z2
         LfZrHfVu8qUeIq12iNHfC4dvnNfCwPjCzsK+wKyuKiLpOqHBXBWQviG1xL/LqQTuAxtF
         VjrhCb0GmCC04p1l7RRh7k0hjycMDCnQSKyM8x0x4Nh2r6nNOD+Wcf4Wr4MwtNtTXMoE
         EvVTTxqX7CyTqJv6ROtaOvZdRTVcVyHOnIlXI32GTLzsmT3dFJAf1SxE4/u6XvHIm9y4
         Yp7A==
X-Forwarded-Encrypted: i=1; AL+hErEKxzdcsqgkr55VJ7VxkGNwMPgn55nRAkN5nBFCG4BeNIk4pP9gXPVl5Vada4gpdnwKPN8ky4Xj+SubhpU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj7gFT1OgaNIRSQCx7xJdSFhrLbEGw2OkNejl1ERIX2Vb26cTj
	NNgSV9sdLXajwT9oHj5cD4ktxrwDWxKPZspCcsFFy3zSKdFjugZWM6oe
X-Gm-Gg: AZFdTZebUrPjzQWxwl9es2GzMKo/24tquqXqJ6RHviApbi0U/63kfDFXmZ+w0o6hcOR
	w++MW6IN2yMjQBQf87eJ82BrBk2xEcoykrvpshPzwCCzTD1bYar11qKlwFfuL1CQmHic2pOtBLB
	qe3DW2/VVGsQ38nGkOOhbdSRnnOGp7IWLxVCn00YB4RwhoUxTCtR3JKxREsdc3HXiSlEelA1RDl
	5v+v2NjtBBA+tg4GMBgge+xCSdAtWzJbvbNVU6Gj1d1ESrqzF8NWaYv1Uln3UGKOis7oSlwufRq
	EBX8mFdtrV87sT9tg0IWmqY1PCHvIY4EvBLOqVowv2NoSKB1LLe0zJdug5bMtHYD6A4mwBcQY/I
	oCmXB2jFmILlKpdbe1rgO27ePlfn6xBS62vmt4DUQMWvQXPK3nyvH5ok1G1GYHqeRXPe+u29aiC
	Kkd3MaInzV3/8/qFa8YFmWA6UAdOIuIoXBDL3xLyZv97jVFtrOI+IudaeTUSUEPIYVYlYmJULdg
	IWHDtqYPGJ6Lk/kJtKRug2QndPwIC3ZbLE6Q0bG1V4FM/HNScr3bahjODUd0310AwvPfZDYo51A
	vdBlGRo2kWuDZH931oQaMZA+3f2uztRvoS40mIv5ITOZa12H03RIQedoQ3qn8vOcI4EXBObFWmH
	JtKZyv3/BJUxaSZ8MEUWdmW2hYjC2ieTWMZD47dCGdi85SBfLNckbPd7R4tqyfrBjIG1PBi3qKD
	EX
X-Received: by 2002:a05:7301:1889:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-389bc330378mr2437178eec.4.1796823429577;
        Wed, 09 Dec 2026 05:37:09 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.37.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:09 -0800 (PST)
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
Subject: [PATCH v4 04/10] ASoC: amd: raven: Preserve probe error codes
Date: Wed,  9 Dec 2026 20:36:13 +0700
Message-Id: <20261209133619.1215-5-phucduc.bui@gmail.com>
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

Return the original error codes from devm_request_irq() and
devm_snd_soc_register_component() instead of converting them
to -ENODEV.

Remove the redundant error messages.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/raven/acp3x-pcm-dma.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 8000506c9698..2183480112ed 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -422,16 +422,13 @@ static int acp3x_audio_probe(struct platform_device *pdev)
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
 
 	return 0;
 }
-- 
2.43.0

