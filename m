Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186398;
	b=hcIKFYYJfdNyztV0godOMrWkTLiV7NBs2T3l4E4l3iNlwPEKnIJxpxIdjDaU3PGYbtp7
	 Mdt3aqhLftwxloaU3+MuMWl0Q6l2eRoA9x0ir1N0GPt5i/QPEytkUhay+2TEZzgy34WpD
	 h6M3rF7e4UIw167+S/RXQ98CzyW5cbc5bU/pHuOI7450l2NgLO4ETqVy3AISXHwHXE2JY
	 +exP2/n0PprYLVsCj9r5mXmSS4qMUP9R0VQpAaNcpnap9lBrTjxLfuet7sv+VQXMFTSkb
	 jXpKbYcEOZ6+mSUl5oW/9/diQUnhwGNrN1oYZ6gEzflfiNZDtWqP/7HCJ64AgKVcNFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=u7rp6qEFWJODlNWQRRoZ1F6FSXPV7gpnwjTSJS0boC4=;
	b=OfO6xOimanbgD3lAHxVJIrCQcubMOe/P9Zl+JBKJpkyj/2hHH2eyPUreo9In3WB6jGcI
	 INdtWzbz97LPJkNXWrV5zGSzfW5Y0P5Ot5PJNrLQWNWlkTob74eb6BSupa9umunJsTxi9
	 XkqL2xRuct40P57XTXw4/KN8RhpBpjErjSJlELyDbx5p0gMcAemdkwnz0eFiu3Epj92g0
	 /0qQKe+CdNdyJ13ZgbRSKZPESWJPiT8wevJelVTJavEfPtGCuSgvy0JH3Jpc8XgcArn9Q
	 Si4uc7bcbP/xEbOY+MmMw806883Dm+9n/2yLQ7w0FnLujZEo6G6TBgRULnvYK/4v1mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tzYG66fy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E45D606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E45D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tzYG66fy
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b8f6f6b224so29895697b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:13:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798186397; cv=none;
        d=google.com; s=arc-20260327;
        b=eYGxN0QnzzMu5pqbxmfmpOlI5XVqmY0gXn6j+OqGNxd6JsKGyrFae2HrwHa42b6kxa
         LnEbWt8GjNRVHOpNOIwLuuEtNAmrQRFFzYN+kHbeF6G0Y95kIHe1PXxp4XCjov/2BRPG
         1+i6EcAeS75Myyy32TLLcRdyDkEZcf/7msMWWXwnqjHbZLQFhsfBRzOB0asgoVdHj6MR
         GpTWtb7+Rr7kFPtNLTWXwqhpMzN1FLAJ04oJ1tbzlpBv3sx2mrRqnfS5GFcBtEhn4ogM
         iy/m+GyPu0aPywfNpkUf2sQUQpK+W4fZKQyEaHWbU6qGwRSoy5hS/TlP4YfWygImov2c
         2cTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=u7rp6qEFWJODlNWQRRoZ1F6FSXPV7gpnwjTSJS0boC4=;
        fh=dUNV0mJu58PaDksMhKliKxgi0svmJDcWoDmA5vI2ryc=;
        b=YXiBkaleXtF4WfFzq5MdwKdMTcQzzmECfXq6TIUTSr9MD4P21C8NVX0T2NBtwTKKNs
         A0t/KZv0wmCcuUfjhqvOk7nyfZQ+B1RnHgaFioEfIuwQ8F4EPEDq802SmeLewD12v3qU
         GxLD2OwTFS1zTiKuUH+H+gAqFD3m1bXYwbuKGso9jIqoAO7T9gEZaV27Kc+7I9IQ8umE
         TouWJHn4EZmHB2JU/a1u+7pcLXCMYj/YVRmwMiVg+WfNlkWVTKSpih6rJPdeRUvRzjou
         Xccwtrj3GYhoyvb+Yz57RRtrZc9i2nawNeDvfpk34T/1b3CuSoCINb+QqZG0YqoEqoZs
         Y7eA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186397; x=1798791197; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u7rp6qEFWJODlNWQRRoZ1F6FSXPV7gpnwjTSJS0boC4=;
        b=tzYG66fyxIZdKHSx0/BQfbYSgFt/qzbauBb7TUQ6yorNGNcAHj75UvynCMJDgN+Bwp
         BDbrBamOobPgsHseKQ7JWWPN2uUfgxYcncAlBsf2RGP13AoPUGgEDdvRnF72DNZV5YEg
         m+CmcOBhHZ4d7E7bCtvMcXAF9w6AYToNzboHwMEb0Au6SgHEILSM7BSGKOcucdVlI1Cs
         Quzu9+rFo4lZMVG6yryhGr/xp6+iQnAs6uZppFTO1E0MlIul7lK9QyzLS8GxiE6hz62Z
         RgqyHZ9zTrv07RQ/qG7Nv/a6YLWQ4tHqBfAmWjGIRBZufCx/a8OjyFchIOdU3PNfYTh1
         5tEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186397; x=1798791197;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u7rp6qEFWJODlNWQRRoZ1F6FSXPV7gpnwjTSJS0boC4=;
        b=1SI9GH1EIutxAIiNJDW0oYo88EovhzNjpvqqkJD0NatgczBq+CcMih2wXmxjfm/D73
         NvEVZxcQIG6VbV6eOKgkPUp5UGqN5zqO4ht4neWEkMJg74Wb1w+9tumJ9vTCBxsNNa2A
         iz/ZMiVWagqUjwBY1wrK6Z5dH8oUWcFtoq5PB5GEAwlkqPcySFfJlln9lMe0V613Kjud
         iu60uSxKUtAOMNVIumBHjhebgSO+5cZwtGOhu9r5qbL5NQmK9R5Mved1+RTVCh5cOOcw
         T8rKDpl4RZtBrMf6cBqPYb/HX/IV0lx8xijQsxhULYFokGC4o1a5ArnwqXbdgjsULUE4
         HSdA==
X-Forwarded-Encrypted: i=1; AL+hErGqevF7QwzH2LnRTfVn3bFGLiLsqk6XodrDR6qyVQXfYP6xAJUAWFIuKMBzSKsvtL14AT+N4r5yOJsSeQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6L+7M77oG/iYZ2ZMZsHXuvWKndmNTXjgMiLHPrm36ZCfxVonG
	tgLBhgAzC4Ra15tNq6lkBC3eWSkDtaoiC/LIV5ZXgOuSQ8wmGAslj68OnQEu+hpKb0uCfvzDP5u
	1ztyj1jrM/o4m3PyPN+0+Wo/jjdeq5fY=
X-Gm-Gg: AZFdTZes/3zw/xDCLIZRG+pdli+PBeUmHT3T4tRbC03UHgiAwwtZda2Rox+QpZKBQYY
	oxDnEI0rlaiD7De+NVvosh4dTpfUUtyTJjMjc6fJTkVCMl9dpJX0dCKOCepgINIFRqSy0k8M3TW
	5ADrH3d7Nxb35C1nlzxxYd5X/JbuABu3vlMWjrDMtynwTlkUgqR1nXbQZYvNAuCTnA0d0U6EWv9
	bnkqNxzx58d6J/VTclfbHx/IENWN9oHLx0ZCkAjaFUtPRx4UhIHzgaysXDGHRgfSeZOXn0qt/Al
	Rayrxk8ezNEoQ2knwzLDvZWSY4P3gZ+2livyPWT7pLSx22jYjkIi3dqA6fd4LKuXidTa+EUbrLS
	wbbmgE3lP+t9VOPUs4RHOaJEIgQsaVavSNVM3UzA6mXO1iXHnSPzJbktdQRA=
X-Received: by 2002:a05:690c:800e:20b0:8b3:56bc:497b with SMTP id
 00721157ae682-8b9191397ecmr21352887b3.16.1798186397171; Fri, 25 Dec 2026
 00:13:17 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 00:13:16 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
References: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 00:13:16 -0800
X-Gm-Features: Aa3M54q07WhGMAdS6OpXLwUlklYKq7yQwr6e0M_lksVNaTwQAjWLpmjS1iFHIoE
Message-ID: <CA+gYdc02O1Zzzf6XUOkpRFOjvbGGgudLhWDkK3-NAfKD_MhRFQ@mail.gmail.com>
Subject: [PATCH v6 3/5] ASoC: amd: yc: ask the firmware once about the ACP
 DMIC path
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

The machine driver used to evaluate _WOV on its own, after the PCI
driver had already initialized the block.  Have the PCI driver run the
check once during probe and hand the resulting flag to the machine
device through platform data, following the convention used by the
other ACP platform drivers.

The machine driver now only reads the flag, so _WOV is evaluated once
per boot and the two drivers cannot reach different conclusions.

No functional change.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/acp6x-mach.c   |  5 ++---
 sound/soc/amd/yc/acp6x-quirks.c |  1 -
 sound/soc/amd/yc/pci-acp6x.c    | 10 ++++++++++
 3 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index d5dca8bc36ba..e8d1ab2eae2d 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -11,7 +11,6 @@
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <linux/io.h>
-#include <linux/pci.h>

 #include "acp6x.h"

@@ -46,11 +45,11 @@ static struct snd_soc_card acp6x_card = {

 static int acp6x_probe(struct platform_device *pdev)
 {
-	struct pci_dev *pci = to_pci_dev(pdev->dev.parent);
+	const bool *dmic = pdev->dev.platform_data;
 	struct snd_soc_card *card = &acp6x_card;
 	int ret;

-	if (!snd_acp6x_platform_has_dmic(pci))
+	if (!dmic || !*dmic)
 		return -ENODEV;

 	platform_set_drvdata(pdev, card);
diff --git a/sound/soc/amd/yc/acp6x-quirks.c b/sound/soc/amd/yc/acp6x-quirks.c
index 8fe8675221b2..0849df36aea9 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -906,4 +906,3 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)

 	return !!dmi_first_match(yc_acp_quirk_table);
 }
-EXPORT_SYMBOL_GPL(snd_acp6x_platform_has_dmic);
diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index 499273784f97..943ab3e304fb 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -20,6 +20,7 @@ struct acp6x_dev_data {
 	void __iomem *acp6x_base;
 	struct resource *res;
 	bool acp6x_audio_mode;
+	bool dmic;
 	struct platform_device *pdev[ACP6x_DEVS];
 };

@@ -158,6 +159,7 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 	int val = 0x00;
 	u32 addr;
 	unsigned int irqflags, flag;
+	bool has_dmic;
 	int ret;

 	irqflags = IRQF_SHARED;
@@ -177,6 +179,8 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		dev_dbg(&pci->dev, "acp6x pci device not found\n");
 		return -ENODEV;
 	}
+	has_dmic = snd_acp6x_platform_has_dmic(pci);
+
 	if (pci_enable_device(pci)) {
 		dev_err(&pci->dev, "pci_enable_device failed\n");
 		return -ENODEV;
@@ -201,6 +205,7 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		ret = -ENOMEM;
 		goto release_regions;
 	}
+	adata->dmic = has_dmic;
 	pci_set_master(pci);
 	pci_set_drvdata(pci, adata);
 	ret = acp6x_init(adata->acp6x_base);
@@ -255,6 +260,11 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		pdevinfo[2].name = "acp_yc_mach";
 		pdevinfo[2].id = 0;
 		pdevinfo[2].parent = &pci->dev;
+		/* The flag lives as long as the PCI device, which outlives the
+		 * platform devices unregistered in ->remove().
+		 */
+		pdevinfo[2].data = &adata->dmic;
+		pdevinfo[2].size_data = sizeof(adata->dmic);

 		for (index = 0; index < ACP6x_DEVS; index++) {
 			adata->pdev[index] =
-- 
2.98.0
