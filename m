Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242246;
	b=XyNd8E4LabBPpTtDraKxF25urv7GVDKx5UyZWpvaJFp83ofn8b1D2DN0ERciYzmAwsWr
	 1G03K9bbriG8pAoe4Hs2Yp3arEwfXs6yApYvGLgyG1xNopdcAzLUTeKWcEoVu7UM4CXJi
	 IRT6/Vyav0ZfCsdixlxlhl1HLKa3umX1+SKjLzJKAkI+hoScm4aiZZbwqBRcQ98hun91U
	 i/p7wBsC2qbuuNUOWTgF0nlWDbfqpkPhmtwjw4zdhw8+obkNNZBIKwpIN/0dZ2ZB7ju8L
	 dlM/bee1XnlnyLx9cyKuVy2xEIvBKLMg4vT8G4KPfc9WxoA/+hzCrx7D40ioGDVi7ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
	b=rWAi2zhzQX6T0Fqtx3l+pUPQoUUQ/OUdfx6aVoKjWrlfrmTjaXuw0fYGEN/gOjHwW8A9
	 Ye2anZUoz2uznUaTM++rqYOKSZLbujbEP/GUMd5yV22hWx6qlw2zVwL1rWe5AmJGioegA
	 6A1X4kS7+vGtomgKEsjw6tC/9kxkWgJlvpK2CA6h71aCc2ELxR3IzVbc9glwAmvb8mYpk
	 HaAz17IY5IwotvQqyR73PQfTPrTEPW4wDd75INlo3e2onkmP9db3GssRaYEiWdF8g4SS/
	 Bw0xdzYQyFW8K1Sr1Sig7+TKTPjFhT0JBhLvuyrpOLEyCOK4rWb8KPMWzyoAkUYZzAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fow3dmox;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7795606A685
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7795606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fow3dmox
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67dabd38cdfso14321855d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:10:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242245; cv=none;
        d=google.com; s=arc-20260327;
        b=TGE0J6o5mY6nfhGhTqZNuPyxPTuFySAGbbSuXO5i6ACjrANH8PdQpZ7jTjkQHkad1p
         0wG3mykdIyCXOr7Hsdfpfl4OHxyw6ImjeyiBvBKietRfsJcKegOAiE45HDjUMMPInm6R
         /yxHP+hpDoDJ8Og9ynmvyKKfRZHOKvmFlSuwGnQzg+CFdWTYOG8Do+Y320y/wgrOjCip
         aT4UEr2Q0e1nUF0h/yodOA6t76kG7DYQFEPE1jY2rXaPduCX/1Z6jEjOUPy5OYiXugS+
         GbWdisiuTAEw/frJHFMs4nfrCKmp7AUf4Hlog64tI/lOvXrt3kxfKLZ8CHkg0tIllU/m
         BzlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
        fh=xUBg33Jpb4SAmdTdJPugIMttjg2WVDhKy7WxTRzuP4Y=;
        b=ksLkILX6LHKkwwYzBLO7XtqVXkfp0vPC4geWYoC6Lh32vnYZnOXfeuQBcy64ASF4UC
         HlE6GVkMGxBWz3ButHhScDnT945j8zPx4a2nuVkmUDEOLKXP4LJ+RidWDRxNX2ai/pW9
         oUrn6ZsgE733LSegXRy0bu5y9FitTO94drbjhvL4AMB5LkqO+Ggf63+sv46zRYYtIoMB
         yBhEalLQa0G/4BguVwQDGjwQiKmkvNJxGzJWizjfT8YwyZ1dBa8Z6mMnSrUuvp5D+vwd
         GE+uX1uivqAPdun64Cev0GzHCMTgE0lT6I8Xk2R8jXgj6m72dUTTZt8NeJDeam+GA4wm
         PYzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242245; x=1796847045; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
        b=Fow3dmoxE+9nBkgzar3bD1c06DZPSou/UqLh/E16UDTp/dEtqi+MB7qbREmko4XplC
         aJK48yKgPT4h+041LTPiryWf4sFRpEYAVe8LF6r5pWY4PvcJ7i1V1h6li96/bqu1BrUi
         gUl/55/G377EHCpsHA+/bpofLTPDQMGl/imFEX8imEvVaUo7yyUCT5BP6iBgh2dScgZM
         lOEBgNN8aD3R59ySRvk/AuHfrCZhR9QGc6NE9nF9IS/MK5a73Hk1RT0tJugZSZ/P9Y2M
         H20TGfNErph6eAcyQ7fDL8+Ym6zp7bwrVgF/ulgLOpmM56iuZO5tlFQz7q6tlLmrvcGc
         z7OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242245; x=1796847045;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
        b=QIRuMxD87m5CXmWlNQj1qEy8oD7ScDtzdqvPjI6UB8HpOy/U47zvRxQxB0gmo+nrjg
         mOcFuL29Ssbjsh/uv+r466xeT++E37qsW/cfW9o+RIEWpNgnlSTHY/M/Z+8alz0s//6t
         H2EB9XxV3P+BgiGMSxVyAPwpfVtRvtHzH6e+D/jRvwH+2hgfPt1D8BRk0Rn6On+GODVn
         RmilQBf0hW5+8844NVBnaT2Ly1Xu7VnICROtz2ONwrd99utmczJCoXwJYGkRFbrZX9Ad
         6fOe1iOtq+a7dKFEYmGhOi9vzPEVamn4wW0adaEWAlCT8G0kAkXjdi2UlPAbL4Zgu7EK
         Ohrg==
X-Forwarded-Encrypted: i=1; AL+hErE/LgjlF56SA9yhF/T1fMPdaYYiniWvZg81SCtqPnlWjn6Ur5LFcPkWdlB2XOhWT492nt/+30Qdift6m5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NNlU2ajdzjajoTc869YNbuGfXDVQPCPoKSQ7sPMNVgAZjs0VB
	rQ4PU43ODdM9lEkcz5lios0tibAWEvF/I+raoIRmotAxGmuNTfbeHWTwb2F22Qz2mvw0jKOp/9y
	qUI+DVqzbk9ejR2ji5oWH5T66hVPrgOQ=
X-Gm-Gg: AZFdTZdVJjee1t8cPhi5wa0FLNuEzEp6VKjhCo8t4skIH43aZWCWYnYzqvMuD7z3sEN
	2zcBlvfLtxJrLVoG6QvsBgv59sT/4m6BUb7QyGrYFT+x70RwhD+3Jw35fFBvZMa77/gteiepQe+
	FRTHw2yA3GZScOUBiECKnwYSX+IQ8dCu4jPdC+1t2XHB8ex2GQsXi3yP/iloB2FSpUMr8M2hFBO
	muhjdTFpXDaDkiIvJ6RITfSviQhoa8z6w1ZkKrxq4O+233jPCcwxJKKQL8TN6sKGPjczQUI2HF1
	cSbWIhIj5YrFt7UfWJFPDTPpv66RVv3UekeMk2oY4G0kOo4TRDMgaBm/F9wXn+b6e78n2GQLuKJ
	HBXQpqDtl07VfVZ6VbwjyAi+wZbjCjuxgsi8k
X-Received: by 2002:a05:690c:3707:b0:8b4:e17f:f7f3 with SMTP id
 00721157ae682-8b52045732fmr211852137b3.22.1796242244815; Wed, 02 Dec 2026
 12:10:44 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:10:44 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202201035.40454-1-a18165943161@gmail.com>
References: <20261202201035.40454-1-a18165943161@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:10:44 -0600
X-Gm-Features: Aa3M54p9wJJs_U98jH77Ka7kj7jRxUffJT6zvWHDa7TbxzgETLjFdfwI-UJ9ZDs
Message-ID: <CA+gYdc3PhBYak45wzv28sEWQasPaCzZ1yjnE+8DObYh385TVMA@mail.gmail.com>
Subject: [PATCH 3/5] ASoC: amd: yc: ask the firmware once about the ACP DMIC path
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
