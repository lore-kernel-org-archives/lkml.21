Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322637;
	b=PmM551eIlsioVtXc1WiUyC5IKUElQpyvD6In6bMBZrSbgPBGFczXZActPPxvQzs81QKk
	 axpK0cUmj6WA7O/V6RYZFc2gvzYcDz5I5+SUIHHpERYLbNuZCalPdZt1MCK+QrWtj4u/Y
	 7it96B3uQi9sPiYbJVJRIK1HctVhpr1itGeiQqRp0miiaSg5Bf84dnWccV9lLxI3jljtz
	 zAGxzi6Dehtgv++b/rTgGnfjRCVzaRi2qX7/UKSZOTYPYr8EZsvcCZNg9vkfdFXvYmvF+
	 kCA7kZP237pDShVxguW1X7VKo9AP62UiFoLFL4hiPa/ZBQhiGcTvgZ4PRIEzOUs2edg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8jHJwurvyoeBxMNi0NR9DaPHbD6+bovLkXX2ZM3MTyQ=;
	b=qsuRc+z5JCnTkj3jtFl+++eIxKktu6fd6gER98glpIXGS75bz92ldv0Wpxq/Oi54lLO5
	 tryJrzRRDVWJ5/wjq/CUiLWRin1ZsjbyB7oZGqK7z14DtRK4FKvaKaSy/GJI81mfs/sRX
	 Oa+COBqfOcagTBnMxov340kl3w3FOYVt/BY5+iTXUpybd+EJkYjuPqEh2+cQEmGhbevWf
	 fyjyNWmtu6LwvA6utQwiTU5y6VmE954RKnIDEIaJVYY8u35FRJgpwM+yvXSIKLGJ/PyIw
	 CQXgykMG3hqfHWltFdDuhk62qc3T+xqcbSbikq5TT7DBvkzm08x7QlD+ssAIATNwsig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+zeP6Vi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10077606A33C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10077606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+zeP6Vi
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso96275d50.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:30:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322636; cv=none;
        d=google.com; s=arc-20260327;
        b=lsOng8YX7P9HSSpGzDoz+IzmfbpFsEZjGjsro6Tx38JMKEYhQ8H8Z3urbvwTeZFcJN
         tgRAUpysEmuBqcztPJO3YPlAuT+l1jH4enZe2iOf9JdOsdp9ltlVjlL9ZoAQkGF75p2X
         R/+H3EP+jfaDnUuvB2zi0KI6oaF1eMGs5lfw/f1BzGqtqcS8lWaePW84MnKRqgP8e+WO
         dq91KioLyActKjA/pqjGLHwhRGvgmVY/pv2RMqJleF2LVla/V07t1VqNIINCE+Jnv+2r
         L4j/WwKseqeHliVG1QMrcCeI0jwYhW3WZf6UQBZI3mW0TE6BsA02kIN5mKrjg/Nskd8S
         W/IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=8jHJwurvyoeBxMNi0NR9DaPHbD6+bovLkXX2ZM3MTyQ=;
        fh=CzPrhZBY7MAHHrEOlvK8qOjwiQe8RbkR0ezLajh25ZQ=;
        b=L+5roiCbjzEo3zMJPiOkrvKU4sJ/OrHb7vwoIxx29/2phYeylBBAxL+3EQXAiaG0UJ
         3Zb0VGVVNAIhHVh6HKZxSXhAc7Sw4fsV6nIJ4+CGLzToMnqmG5oLPahM74UHe7KrZdBY
         Sewguq9ZUkOma3zClfW8Wx7Tfbp78GGnBNP2es/f1h0vlGE1U8QkRQzh0vCDX7fUHKOQ
         CXix+BbjDae/khLaBGnRCmQ9VvPQFsi/ydlWImyCDoASOj6836eJjfgPme3TyklTmO8J
         zaPY0N+yWYL07d1atNERsBfXNp3xH2kpZb+/XcATEdcvokesAUhSVzCDEYaeMNxVt6qp
         KZCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322636; x=1796927436; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8jHJwurvyoeBxMNi0NR9DaPHbD6+bovLkXX2ZM3MTyQ=;
        b=t+zeP6ViyR56ZQTyHig6jVQ9ezZfBG6Pwi0g+b77B++q89lmFUSTVVNRt56IfvqNj9
         2i6JqbFYn8hjgNW8IazsSKJ6AZFcFEaXnQqccDJPG6Z5EHCcRYLNNa/sh5o7dVlwLtVU
         SSJ2HZ2ArMBBFktYRBn7Lk2xBjzSZK4qa1zTD1pKEo5m2fPGrXEEfIwUHWqCXDq5AFlY
         1MUAI/zcWwNHORDonf1IwrBL1sKGKbl08Nbhjch+wbXB3GD8HHD6DvV2hRY4+WEJ25AL
         O9Uk1LYQ51meU34pSGk4r/yebdpKixZyBqJtrJ3uY+vS1/pAgPkkHwr0kNfE3Bbd5HPh
         ddnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322636; x=1796927436;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jHJwurvyoeBxMNi0NR9DaPHbD6+bovLkXX2ZM3MTyQ=;
        b=z9j0MxfDHrUnCcClhPB1szrXTnV6XPF5IEhNiN+Ty+yukxASraoaysPfp86usUjcX6
         4JeGxWt4HRmVVnBQ7m442U6eVwXK+kGMeNzn4Hi+smFpopYnbe+XLU/pjZMzD0w9UJ9j
         B1Z5lOuAeR9QCQCHAGsLBqYmQCSzSO2xDMRITiTgH9ALzhapZTMOWzAjyvWJV18EE8Cq
         8o/1h/doiZ7Ln1NcEvrDg8IPH++E68QfA0qOErnId9EVprWqD/bbLiChR6UksSYoGWbm
         ok7s5UMaMd2I/iyP1w0kv7FUQ9qsQKwaAqHIVfcZa5eWu9ZJMqMDrESize6OZXs6z6Ql
         8qkw==
X-Forwarded-Encrypted: i=1; AL+hErFSypgvlzsSO8lPqUsQUr7qmmA7k/d19Oq6ZyeaQytdFtrKzHzT6B8HGI35MaOTV9cMGyJUi85Ze04SaVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AkNLNOClOuMIs+k8jSNs0tjPP57o38TDLyUMdt1BTeOsKrl8z
	45Ww6uG2rwpb8Y+cQGcQxJCRaDkl7j8RDrRvS+wJMfx/u6qGXDPdoDZXafFHLtl67NNRJs6r/IT
	GE8mtAwFwo8F0K4dHKmX65sKlEtTGjMU=
X-Gm-Gg: AZFdTZf3F9oF/wlRuJKCfR1wuQG6+PGSWEEeseulQ28OBpE5r21q/uG/p7km72pg/Pq
	yGBJzDY8BupJnEZl0gcDymIQNimoqGhH/RjPSm5FhhilPpsy9RprrFHQeBwvWhZ6/o5ZAx3kaTL
	s28ol38g3W832UM6eRVw8yjZDUofCP4lniod0Vv1wViYKlOmBxoEMT7XGJUOnGjFlCGky/zMfvL
	tOXLNHlafBwxMtGb+Mf623cZrqC4bwMq1rERyeaV7u8ZF9AzqB6iYXDOCXILqvHyfl/bnSk0VFC
	6XBMYnZVfaud8jFR5hfTszC8FTKrPiUGD3bJWexPgbk/NDndBKjRGpCm46K/N23GRVr3KfSAix2
	BgWHToJndsYnPL9kVUkKVDJhvonVyStSyGw==
X-Received: by 2002:a05:690e:1449:b0:67d:b6db:e65e with SMTP id
 956f58d0204a3-67df43f32f5mr17333509d50.44.1796322635790; Thu, 03 Dec 2026
 10:30:35 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 12:30:35 -0600
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
References: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 12:30:35 -0600
X-Gm-Features: Aa3M54pDs-kQqNZ82KWg849hsacvkc45SjLAVU1mdQMMGkZ6WcOJqc_gjeMl_rM
Message-ID: <CA+gYdc1xNH9p=jxen09U0EcmK8G5cXnBRLJPAs6=h7pp1txMQg@mail.gmail.com>
Subject: [PATCH v4 3/5] ASoC: amd: yc: ask the firmware once about the ACP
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
index 9c551af43ad7..4fabb38b0427 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -881,4 +881,3 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)

 	return !!dmi_first_match(yc_acp_quirk_table);
 }
-EXPORT_SYMBOL_GPL(snd_acp6x_platform_has_dmic);
diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index a961e38c25ef..c987f6c365af 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -20,6 +20,7 @@ struct acp6x_dev_data {
 	void __iomem *acp6x_base;
 	struct resource *res;
 	bool acp6x_audio_mode;
+	bool dmic;
 	struct platform_device *pdev[ACP6x_DEVS];
 };

@@ -152,6 +153,7 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 	int val = 0x00;
 	u32 addr;
 	unsigned int irqflags, flag;
+	bool has_dmic;
 	int ret;

 	irqflags = IRQF_SHARED;
@@ -171,6 +173,8 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		dev_dbg(&pci->dev, "acp6x pci device not found\n");
 		return -ENODEV;
 	}
+	has_dmic = snd_acp6x_platform_has_dmic(pci);
+
 	if (pci_enable_device(pci)) {
 		dev_err(&pci->dev, "pci_enable_device failed\n");
 		return -ENODEV;
@@ -195,6 +199,7 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		ret = -ENOMEM;
 		goto release_regions;
 	}
+	adata->dmic = has_dmic;
 	pci_set_master(pci);
 	pci_set_drvdata(pci, adata);
 	ret = acp6x_init(adata->acp6x_base);
@@ -249,6 +254,11 @@ static int snd_acp6x_probe(struct pci_dev *pci,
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
2.56.1
