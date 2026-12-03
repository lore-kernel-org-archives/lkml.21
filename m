Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300011;
	b=an6pGmjoTI7tX89GY6PeOT1rKxJ3bF64NrkpG5WHWpAOMFADURupSJ2KiE4lNAsBS+V6
	 3BSbOYgI+Y3SROUeM3cuCThTqwBsHFJbzPf6KTs1Dt6x3binHD2lVsb32pkScPERQgH0x
	 YVPYgal/qs53aYJBgBHrngWsnBFM4jjuWg2JOQHLN561t4KaMZn/kns05PMqUtgiRJx2U
	 HpAhjQrO8cyPkWpeR6DLzSjdmwmtu8lpYVC3IOugB3EyaaWDS5i2j6Qiqdi1S60XF7nxO
	 rufe6QLVB/ObN1/Uq8DhD5CceA88TzWPfxRq3M2I2zT7EkCUrn3fJ2hw/bq6BLzdAsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8B/F5Qnauy2jAhDk5T6q2c4nVqmsIz+w3+UstszNx5U=;
	b=1hlsa/Ccbf9e/Vko2p+doX+pLbNo94WNb6J0u1qjWRsUgEW295MA9dbHm6mddh3jcbK7
	 2o+cFc6b+/R36qWZKBJ3afYZBKPHXH7BrP47o2/3C2JD/ItBBJVi664aWYN/Adr/gpLvN
	 AEDyKS2Ze/4OYTokw2/dNmlUZUq3foRrBQxI4POOUFFzTA6zWi+avWH+BsM29AhaxDKwb
	 v9fdsUYhkKe1VOqH1oQ4zR5EgHEgq13ujwSAfiYJXie1qAIZdEqHyM3U29PMdW+PPuT2P
	 EoM+PvNg620tc2iZUcZoLn2H3Ze7GdhiP9Vyo9CMdZpi/UKGvCXeiXHFzgQNVtMOthg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+OPQg2f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676AD606B1DE
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 676AD606B1DE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+OPQg2f
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5f67966adso5331447b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:13:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796300010; cv=none;
        d=google.com; s=arc-20260327;
        b=CNruN5kmaS56GkTd7Ss3D+K+LFdG+PWy/4T1RDEWE1EY+odvtKGrU8pMpMnLQhPwb4
         rkdekVeLKVqH+Usg/J6RKA4d5TnBsJdKTeYIH/gbTK1LkdzNR8NHBBSoOX/34j+DfeCQ
         ego9Qba92Oy4i9RjauNiQWJ9te2gBZJEomjprKR+2YGWCv2W6JHZr0q8znugU8nDb7QS
         DqZ/fFClQ74rFlBk3f3KVkt7DbYYhyjNFWvaGM8kID2YTnHyY+EK2N/G/kjMH809zg/x
         n1hW88s2l1OQDllsFd3AheYwTdYZ3usUfon4WN44e/5PUltlAnPyCVCXh+NctreuKFMc
         +rOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=8B/F5Qnauy2jAhDk5T6q2c4nVqmsIz+w3+UstszNx5U=;
        fh=h2tj8/PnKZIp7BJoWlzFAXtOBjdtblg87l/k7RafzeM=;
        b=MXnjw9HIf1jb9chn70I3oXXKE+fVziHTcTfPgV0SXeZVYezflF2faK+x4nOmvWcQjK
         bRqkvNogL8ZtBwhHlwnelTeD57R8O6HuHz2Wqc3YVox01XvP9lF7Tb/iCpIIsgYCfEdi
         d60rW8nFzOpKF2hf31TFyAOMWn69zAsKmhAHspbOavBUZGWKdIa/Dj5JrFK7fzgCCMeN
         imq/WtXvGHi22qMKHYDcJ/JSWeYzfhlJG0Qfr5t+cbaHiZWGoFmzJPH4GMDTty7cbQqZ
         Gibc/QjI/Uq58QymDe8VMkgybja2VPJeKUFLJiKFQgK6K4cNyyi3yqbVb96M0hGOYO8C
         7wbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300010; x=1796904810; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8B/F5Qnauy2jAhDk5T6q2c4nVqmsIz+w3+UstszNx5U=;
        b=p+OPQg2fceS7hO3eNo1b6rrApZMeKLSBONVVRZgcPyXfqI9U5tmQY7SXtBNIaM748V
         Jr0YnEby8lEchA62fqllTJGv1WOSojZkRbHKZ0DXroOPVKN+LrHD8SYLlgXh/Jh6hgzZ
         Atm9dOR10l+1ziIWh1myqOQN6766nPu+q3PXyJeVo8jIll2r/twNDoTN/dq0cg2wrLwF
         xtjSLKvkwjoseBxFxv20T7pgcOD3JE+i7PuXYl1Gv49m+uaGDCFiexAD0qs7NQn3NhYR
         VWXDda6S5dkjtg1xQitQEMmrP2MXOW/hyLDimkAWlEgVWiUfx4csVqX5odVvJlyiyEnA
         4IJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300010; x=1796904810;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8B/F5Qnauy2jAhDk5T6q2c4nVqmsIz+w3+UstszNx5U=;
        b=m8w4iZKbZR9A5FNtvXJ2cfRtRR+gySXpIVM2PqYdZUpdeYxILjQ4Scbn8YLTe67i79
         B+3DK8mE0Dc1stIEBg5LloMKC+1EAezFxABgMdynWAClo9wLCsKFykMa3mRSKA6u5rlQ
         2NQ/+nfM3PrU1BR9MY3qxYMp0T4NV019MlZaMtqSZ+rMpL7+dhEPHpi5NOzPBcf9vP/Q
         VxlH5Os/EicL9/JUfHUoDPSVehVUKLZGJxiph/j/wWAlo3PcrHce08OGFNCOZegxMfZ9
         n/IvQkET5xBIoL1Imu2jAh8kgLpd35sV9dS5w7ui1gxji1E49yMfh5cPbiihLBTLkLdO
         f1Sw==
X-Forwarded-Encrypted: i=1; AL+hErGYgxxFhWg1yKzy3MholDkvf6ryPVjG1xxQp/qyfG4S5YotktcCJcB6cz5fiYOb25BHuuA09WCxaHEJH3o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lIsqP5Ixvok5vRuy06x4Gs0FsX4Ie0xptjzBjccjGEya9FKKq
	D+NYDovCZxn/7K3HnJ3zMbKEY2lOCox11IKoVMX+LwMN1A7zMO0wj3E3fhJvVUPVSl5eq3Pg0Bl
	LFZ8tAjYT6mrY5W/qmeERtLp+YLKj8tA=
X-Gm-Gg: AZFdTZdWBFIMwmtcXW7UX7PiDccilCjEgfLqsBD0NVIjOGWH0wX0NvHSTvctYTOyiBl
	cC9IavaQaOSVbHrs3tDQszqgP94r1nMfz71jEgtpD3kmkrs/2ZuqbGPWHT50k0kZjz5AdnKgwCg
	mFvvbtR/2Jf9BuLaZ6fY5KHyWuuimzTecI3PEsFGB+oCL4xwq36hu+rYTPHbY5gt/z3jdGZ6wIR
	q9vy6Aq5rcxa1VaWrAty/Q/LEn/NgLvFM8ru73Yd+ZKtduuXlx88XEOm0MkivWGRgdeTSEx1Rku
	3ws6yxkQWwDjEtzGUp5Bs8HWIzjUzZeglfn3JYJZ/OT81ee4DJerqfFAxz01BJVhstayM0E/WvV
	8P+kZSm5PVttYG1FADIlejfuFiJTHE9PbeXRo
X-Received: by 2002:a05:690e:128b:b0:675:5d66:765f with SMTP id
 956f58d0204a3-67df43d0935mr19973248d50.28.1796300010438; Thu, 03 Dec 2026
 04:13:30 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 04:13:30 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
References: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 04:13:30 -0800
X-Gm-Features: Aa3M54oA1u-wdRjaIXwncTjRpqscV_F_pfGyRM07L1epo4nuSLPldmJPsiQ-My8
Message-ID: <CA+gYdc39uGJyXDomY1M0r10a4CGApsx__r-Wx33M-kfFWVA1aQ@mail.gmail.com>
Subject: [PATCH v3 3/5] ASoC: amd: yc: ask the firmware once about the ACP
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
index d5dca8b..e8d1ab2 100644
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
index 04c07eb..d6df3b8 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -869,4 +869,3 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)

 	return !!dmi_first_match(yc_acp_quirk_table);
 }
-EXPORT_SYMBOL_GPL(snd_acp6x_platform_has_dmic);
diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index a961e38..c987f6c 100644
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
