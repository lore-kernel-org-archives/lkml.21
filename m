Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364149;
	b=1WBhfHezQUx2dUulD60PRkuWlpvDafyFkZ84Ofn+DQytQ6uaVoUKPedhNM0fD7uK6Hn4
	 vND2zJ3AZzJrMh5QtD/0yvKzRQJYF6VgSmrVBesqSKJimhAaS+RlqA9CnPVycg8OuVqS4
	 yTmg0k2oQjCrYsE5hFoI+1Vi16z4/9oct5AtRPyJ1wM0BZbuBknEOb4BO8iE4sptUxb9N
	 24xZm9HAlcONdnj6YRYWCtb4Ba3l+24CSSRusIMpKQD16KA8nh5dg8M7erNdDo441/VNC
	 jO300+oE0s4vOHcVR+JkDVS7Om1LiAZiJWapNBLij+aoIBMiohBqOLS80ZejX25Yg0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1GTPpiFuNMdaJOdHeGMxsrxSN9keVIkRKvymjSyia5o=;
	b=N8U9a6Ks9OJ4GgS1UFafpfE33TBANs7zwFxLX/E/NBvOqadJA9j5bMKPZ9aAIBmJ+6jb
	 Nal7/GfzemyNxYPekTWohO9L8MT+ekVfOgpXGoagzmWGgv2Ha+lRO2LicRjrrBTJ3UNqw
	 TRni2EN1/OiyImku4fV3zKfiZjogy4m62uqs8e66PyP5vlbU27umfp9SElSD6lf1pdgqr
	 3RqIe89CXMITxAX2Mi8CP2B5XiWjUqkjLZRfsrohyEua9GotASzpiHDFu9wPzpGv0w0y9
	 swikEUwn1JA/3nQjBfCSkhWUMY7IgS0d8WQ275UrsC7wbRpjl6LTN7JmhfuQ0b2Vi+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=em1FKWG6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC328606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC328606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=em1FKWG6
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b502b9b702so3118197b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:02:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364148; cv=none;
        d=google.com; s=arc-20260327;
        b=OzCT4Hqk7B18u0sPSL0zFRmELEK81nBxJXCl6fOHP3BuKezc8nKuIt3BzkBd7J6KuB
         eG5EWoJ+TWuSLOOy34KfMYiihwWHlP1SvYo1kqDXxwIsZan00gDhGYaxclTWuyhvQ7r5
         H5/Dq4Wh+J6KAomwRs4UOnNdDotGwZQL1EGu0/hf7VOh1LzmBkCzZpvOqKxmtX38jlLg
         SW0ublWP4oz3vrLu6TgYdS6eSzq6MvlE2si9laroUTHf/dUDCHjrUkzCIPR45U0Nw7Ot
         JC8o6bqLD3FmPmrw1RrVN+//Tt0PXgFOEwE/hICWwJ4W50A/qiS//oFYTmTkhNCwWxi9
         Dd1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=1GTPpiFuNMdaJOdHeGMxsrxSN9keVIkRKvymjSyia5o=;
        fh=rxVgDZ0QzeNZFziAUS/RjlAffU7mDRfaqgWeuWnWAao=;
        b=rBrlwG3J2uLUpAbHnwXDd3K0BHuUBEL630Jiqd5Qg3VScCDSyxYCSwbE4aAjdh6x/Q
         yYO9P0lsoSJNmrArFrmVqaI44xFX+o8rZ0KczvBwaICGhHs3tkyI0epalUBKPOPnbJrS
         WGb5fg1kcutHuVsAdVePWxB9ngx5WUuXCCiszDIWgSWpJ3Jj9FOs8MD7XWw1sf+JLHjS
         2SHrjylmYrKNrMIW5YGgr9faUPSAwzx2VBdjD3UjldY3rA/8TyuY6kfkBTHsy0d0YfkH
         ovqYLjH4xf45fRNY/ij+uJ+T5qszH+4UlCPA7Wzeckptc7laHjOZisKxs/J/c3TEyyDV
         3ZoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364148; x=1796968948; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1GTPpiFuNMdaJOdHeGMxsrxSN9keVIkRKvymjSyia5o=;
        b=em1FKWG6NDjR3HSa2mTcP1PjnTFkAKRWgmPAoWPaD8n+cNxI9pyAAccyGekrPsnand
         CzT+oCew/3rTFHYsikxE6V2uTlNvTYZXFPHE4VfToJ8go9yw1Z1u7jzisrS2zsFZkA50
         /IluR7VK0zQiiHHjNMgkWe3PJAyk9NpEcFkZ+HBd6AZuY7RyHAvNkVX9kTrgmmm4rNbg
         f1q2ggrZScnGcb1tTNVDMmkQLuUWnMcH62z/I/m3lBFYYsMhcB/pBqRzWa8z6eLz6rDU
         nFjOt5Hukb4KLsAxq8YmMuWSUl1FoYRAr//cENaQ271RI3r7nHdEYfhltkWkI0QrJVQF
         XQsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364148; x=1796968948;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GTPpiFuNMdaJOdHeGMxsrxSN9keVIkRKvymjSyia5o=;
        b=vXT1cX3s//u/DED8hMta+18AcmWkKyPxma2xQcnMgJugrtRVLD+gz5/0M39i4ZDXin
         ZL4A5+1/P4+FlCUZG9E4SdlcB8BklL8bCmS2HlAjw6LvvhBWNYkE/ur/6p8/aGxZAlmb
         fVEyvgERBRpRjABGL3OwjT7fOc0D+x6ZL3GI2qcVfgRIsbEoy9VuVG3jzjOwux+6KqdA
         zx3U8cLL1Lp2dq4NQV9fif5PjLKE2a1VRzm/UnzyYynZR1RdwIk7walZ8SQU0VO8rQQ+
         L/kNjJrvuFpDcBhZ11wnLbM4R7/amFteTJVHZjRPUH7Q5Ix7l8c+HmYtJJeariEQMVgY
         EDig==
X-Forwarded-Encrypted: i=1; AL+hErHr29+RRTuO3Ek5Q8sypCJI4o+B3K7apstuyzmSg3AswaJOa6vKvJcJlKsN/J6577vG8ZWG2vwgGSjVUAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnUGhjnUdbt9F9hY8jF82JaAeD0eQ3DUetvCzFMLU3B4bun4It
	6/daKYSLwhKRZIMJAJ3b3gNknCzo5UFEByOsOnbt8OHv35GQvXt9gLyMjBEj9fWSBwVNSYcTYCZ
	HqqRNdPLsSK3Smp8tgVJiE4VDYIS78hU=
X-Gm-Gg: AZFdTZdNpbCyiRS2PDAG37yBbnNEGW6gmk/FIYO/jEkeOws+CVslDOdpsgA+7uyR4k4
	ZID04LE4tT9zBAcvFC0nRAnquUh86sLHlfSrJDLfO3HzToVyLw0FMdZrut+quGb9YhPiAHhftQl
	iOWFcxb7Xzdva7OoUllNnbLNs/Nhahb2ROd2GvL2k67Yv7BxiIBi6Pi91dNEENo97XqmqD0n6wO
	sFK+7zHGWZSGO59zTKw9N9BpXCph+FPBFueIfGErSafXc2aFBSVrBJvjnz26r/xFIigQGwUo0fI
	LPVy7ovVZs3O3wXsENd96n5W2Vy4cs6fBbOU6OavMrRaIX/x7CvN/2pSHbw4eZyjt14gzZaBPrp
	pKgExKkKqijsVpvEZ+49lV6xcjiUAMy7KCp7OR1C55a5fTByVtCS9Gb0=
X-Received: by 2002:a05:690e:408a:b0:67d:c7c7:f904 with SMTP id
 956f58d0204a3-67f6a40ba99mr623247d50.14.1796364148034; Thu, 03 Dec 2026
 22:02:28 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 22:02:27 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
References: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 22:02:27 -0800
X-Gm-Features: Aa3M54oUeCLW_1n6GSszwpSlnbBO8r0Ab_l9RmWM8bC-a4d2TShKRBqlMbEYXjo
Message-ID: <CA+gYdc21GSwJVXWnvuvzEo0OEp78+x26iotF7uAA7-bQUgX1rw@mail.gmail.com>
Subject: [PATCH v5 3/5] ASoC: amd: yc: ask the firmware once about the ACP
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
2.56.1
