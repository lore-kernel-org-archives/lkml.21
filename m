Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242637;
	b=HwDqPx1P46YNDplNRiXilRRd4purOJHZFQrjRtbFUKntEj0K4wyevvM6XEAtn9FTPvEY
	 FbqjlsWZe4G4nOILd/iZjlTQHeHYNjYSNqjYCp7R+P2xRWAyzTJGRttmyCWpw1mj44fwy
	 TpgtpgGdCkEE/w347EZr5kIRBNDuFGJLcdDWAuvi5xZmRNUrdA5hsWN4tdATBnBsjn6BC
	 Mmxc4LyN+yra+aW/IfSyvEEKnWpo1pTJVJm1I4cf2oqi+AmgIEuXDxkTCJEBL+9dXMHYZ
	 +tflP8n125ybNdYydiELMHeTdc6k1pOs94E/iwyReN1Z4wd+Gx63hk0AQnH7SEQTZeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
	b=KTzct4JJID/ckPfkilGDOOx4cgdLriXwxSTO8zpERKXVLSDRb9DPswRZ15ovsYae5+38
	 luN8FIo+qlBfT2O9fGUl/zMFOPUc4FLVqBVfj8H+8AMX/5o1pqKBV0MaRfcGuPgFayBsn
	 dFpPYoU/MdVl1SuG+K8JM5dQA8MvRYnMvi5BSw/k21DFefTNzp5cAXKEuFo6o09wFyCjL
	 65zT7d1fLQgaTzbZD/qWCrC50lM+OMk5IKtfdPuOy3DvnUSSapTEGr3Uf8xOqA4z6+sfx
	 BVUah53eIdJmO5L/xKDGrvDEu+KFbbBBvY23mXmD4A7jMZfWD6zkKBuK2xRQA1CR1mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cknSn2uH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA5C606A333
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA5C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cknSn2uH
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4e246acc2so99967787b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:17:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242636; cv=none;
        d=google.com; s=arc-20260327;
        b=YlxT6fI7gVgNr5XN0ymzj8efIAZvn+L7Wby6Sq73P+WjxpnjUNbAyMlcRrmk+EX2mj
         Idm4ogFgRkULmkIVFWSKvcFy4CnL7hb1/HnQ4hhPFSB/BFXSS4vr/6IrdNch8uocgXBJ
         vu+a2sEldP/BToxQMa0LBu555eX+wp4KNH2PORv0BSpBBK2S/IIeIub1qx0vivWJ4XDY
         5NrA3ZKEyyigLLo1bU7zwOoSARE7hGWFdW1wRSHrGmkdHHa+cTNSjaKQKp1Bp8+24daH
         hkJgj6pPkGI9MZxW8Byo4mx7J3AdlifWm2kUv7Q7x0pO8FCHVGcNcZTZJaASdyH4SfSO
         1HAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
        fh=lXfIq5z8J+v1uMSBH7YIs85qRtlnKzphwbgahmuK+KQ=;
        b=VrZL5qn1nFZl+3WOKrCZ7a6sVCMi7MCJtksxH2tobzCVqeX9peinaMa4Tony99OV91
         25XIla46lVv6PM4e8cfKQSdQIW4MBOJoRtSqiWeJUVRgSsMK5B0rlKytOjwqeK9QAktI
         7B/pUj73QGXv4Gf/a+scm8F/pdKqpMRFqLnSN8g/ceqF1Pv6p9/yswArRLDY1CLkDYne
         JNcpAhuIrx6OLFx0agWvRsCDAPvky5GUxsrBty5ZkeAHbvBaAf6SAYQa/P8dFUJplHxf
         HxjI8VRBR9jEkv9EjI6X6eRLdpazx9eHcjTCQF4KtoTc4lujcIXB3mHzdJX/4jo3Fv4K
         nPRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242636; x=1796847436; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
        b=cknSn2uHEL6INsatSm6QJnDxtFtNLohZ1roR6/R5AN+0M5MF3ucPWa4jmoCsCwh0/U
         NpnuUFlh2PhhnUpm0EG/gMk2lzqxBn8TBXhCKEeZBuGbCnQXi7cp2TbDT2FkbmdyCThi
         KeDnKgK3IuAnNs+JWvAafBNDuNZidXFb/MrjdBFYXJx7N0O+uvjQPBE/aCwOVR0VURoG
         MDIpYel5uLCxG5kEN5Ij7222RzeLSCOot4g2zaJ+zv0THFYRXu30UDviUnTLLzNQraIh
         ogRCfJ3uBQop52Ys6KR6OxWUOHhLuaLFd4109rtn4qnTaEEM9YF4gaNYwVObg2GKBz6p
         tnMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242636; x=1796847436;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
        b=j8xekA2SfaM8roycS4uDm4CqaLHREVJcy/OqP7Sra1I6mLNGJ8KYKHiLvIeQ3EHMxQ
         o3ol64i6E+fy94oRkFY/ic7ODJJUV/hi5huFujSVqCqJhxQy/yMd8WFPXDGbI0CaEnyD
         5ZNNZtkE+emMzkmNiJm6t4s3jkrScXu+h2SdQ/LuIbTf4lRl/IHEdy54vthGqc8/2GLc
         iEdac1VVRH1U+Mu150tq6s7hQvkyuIqDQGhkyOUmm3krDQzD2ThSs998IZZQxTRffjFs
         98Dyr9WHKDQ9Z36M571E+hvbXNUiC4wWqb6oNRnxXQ9xhsfKVkt+WNlHltqzHLib1tV6
         s9XQ==
X-Forwarded-Encrypted: i=1; AL+hErExYZVTN9OitE/auDd+tya74dNYMDRKTUxjHQ/uhJOletDo+b4OMNFckmnQ7sfmPHM61wMVGkmpJVGkAqM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Kyn/chkAaQG0DUZCYHmnswyZCYLXfDVcSNUKWQ1foVTF3hhnm
	aXmjVbmjT0v+THtNNlWfOVedPLei5ZFqc5iEW1xsT75vTU4vtC4UtfEEeXDTrVuyyFlNTalOo56
	9kvM/T95tMQYXrVIr4Aa+uTrAbTz24OU=
X-Gm-Gg: AZFdTZd1d96Xg1FMUL9URWshuMnFyfczzYUhdIN2F+Nf2EvXSaCHBKBZwr1ybsTiXd2
	JiGXL+KrlAu1S6NxIyicD4wwTHfw04MOQ2y6/CM1k2qWzUKBQSssnlAFyELRocamUUWx0SnHf4y
	ow9POfmBzViHELas+GtRtiWax2KYsJ+PHyOwuLOf5Os2CdvR0HlsdKD+PcnQ0PK1KBmo8XFVqwV
	aLwZPNG/qWHkxDbw26es9QcCB8GgM0P7GcLcARgoJpsOxhUJnCM3yWmd19DWGDDtoBOU1qX3tyI
	oNZFW37GX+YeiXFU/FuuahWH27wq5Nc5Xg1htKJzrgPsJWnWYDVYHxZvnBmuz2OL4gIX4K1IcLy
	buKXMBfAd29dBEy5rzVD0H3DreMtG82rrEFTPeA==
X-Received: by 2002:a05:690c:d06:b0:8b3:416:b1ae with SMTP id
 00721157ae682-8b52042f3b4mr193332887b3.16.1796242635870; Wed, 02 Dec 2026
 12:17:15 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:17:15 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com>
References: <CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:17:15 -0600
X-Gm-Features: Aa3M54qtGRj8mLvYTcctQXQVkvPtMv0y2nkGi1JO-3G2Nig7v9oLe0rXdvqFJeM
Message-ID: <CA+gYdc2ta-5RCYko5ixE96sDG6Sw6ag6JAFKEg9PrQ+CV9oPLA@mail.gmail.com>
Subject: [PATCH v2 3/5] ASoC: amd: yc: ask the firmware once about the ACP
 DMIC path
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>, MuXian Chen <a18165943161@gmail.com>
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
index 00b086902643..e6c899db2796 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -11,7 +11,6 @@
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <linux/io.h>
-#include <linux/pci.h>

 #include "acp6x.h"

@@ -45,11 +44,11 @@ static struct snd_soc_card acp6x_card = {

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
index 864400c7ff5a..8b9b0338f7db 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -826,4 +826,3 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)

 	return !!dmi_first_match(yc_acp_quirk_table);
 }
-EXPORT_SYMBOL_GPL(snd_acp6x_platform_has_dmic);
diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index 23ee574592cf..6398c22d938c 100644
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
@@ -196,6 +200,7 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		ret = -ENOMEM;
 		goto release_regions;
 	}
+	adata->dmic = has_dmic;
 	pci_set_master(pci);
 	pci_set_drvdata(pci, adata);
 	ret = acp6x_init(adata->acp6x_base);
@@ -252,6 +257,11 @@ static int snd_acp6x_probe(struct pci_dev *pci,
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
