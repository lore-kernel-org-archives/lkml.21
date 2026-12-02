Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242632;
	b=V4AJ4JnvqZ7ZHwyeIi9sE+o6os+CwKSeZcdRrsKi8UAqUo+kUJtSNVis8M8s1vIw9HFP
	 3Iqd0vLk/7FEgQcCnXOPd66kouQR2xeUW3W+jos1KU+c30695/4hohcLDt01/yS7qcUig
	 /3KJ5Au83CcnUxrqpYxU1tNV40+GBDNwaGdBTJ+3YBKsmpk+wn045Ga64ZkzL56f2ZAm+
	 5dJWOrSsBSIxePFl3p18mjDDMgElX3ELlIIA/UATzSedKY2SaUejQO44nIznu+Tep6LJP
	 FB9dNgjrFOyiHFavHlmrVLZSGHOy0lYPSrD8ydsYzb155teEZEff3vAvlhTy4x416AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
	b=x7HjAFJlyN3WefIcuDgk5/DhX/RyblUEuhnpcbq7BBbDqcQmbIHaQxhY88iKZiPYjyV8
	 fym3MAx+UtMSMUuWcMRZMeQmbEP+icn9ft45Pfq6zizJycoG/Pmv5MhQ5Jaz38s9vkyKZ
	 0Ai6lnRSsqrKntWQJa1zDjJlhJCOlSHd3XHPgX6DZbxerOzMXefYSQOvYnfN5p0bXnd/4
	 /tSbJfGoMiYVS3dB2AySyjeqxhqNRlC3rcdsnHLOjc95X6JNQFN0yTvQyZJkzTzd9ug45
	 Ib4wQAiMDni2ub8PIAg9BHVinbSglmMKz9DhLf1+7Tw8l7KXeAbwAaWxg0OrAf1QnrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HiZ4OaUD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EC1606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54EC1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HiZ4OaUD
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b0dba37a7fso116280557b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:17:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242631; cv=none;
        d=google.com; s=arc-20260327;
        b=pqoioEqLpbYqMf7jTX/Nz0zwlAZmLkvaN30lxvy5q0vNAHImdYQ1OOUfrSCwtiSFqC
         XMnlznfiKJZ0y39yLqLa6l7f+qUmAD8TVjlKAvahCrAxbZfhXSqSlxhbOgmzwWzI6DGF
         cEQ0wh5/svR3gG48qPq9UMw3OauG1W4IeWBYSiEOOXqotPJUgyaoh3X4Go2liU3T7oZ5
         58m9bv4NziiIaGY2lzE8xKHFB80HL7KguuNJh01oJPWmQ6fO13qbkwbNg2FineKIGM6S
         gDf/EUWIaJFHpv1Yh3OGgmBzMSjQjGxBQadbCQ+xI8hS+ECA0WflfYhBoeN+5IDD4Bnl
         vtPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
        fh=X3ajMKv5jS4/bVU2LWHcwDJzT0GPo9DJKBMO+n8ed0E=;
        b=RHMHsXNeyKmHkXSUUlBUT5xtx66Jlik12yRq1yFLQWd+JTIckOtt/mEI/Evgz41IPQ
         Aa7q3I5XlZcsjrn57v5BSHUYhpmcVOk2ylO5JZKmKjWrkzjFoUgwQrXblH4PV6fpqIFd
         09j12XGiazPR5HO5zO4zqlaY3vTQKndIAuk4AgceKU+uyl8IK+CPvVqFnesoksJM4XEw
         T19h/KrXtm8c9IEo4NAG/W+h/mWVKmkGSI7JWEbkFuSzfMlsq4KO6fMW7rv9W5Bm2RhR
         YsQRGmmCS5jpanOpigVJ/MVcBslchvAM36NkeMLJ+s6qlVdwSgNqy6glKsqluAnAdzNi
         k90g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242631; x=1796847431; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
        b=HiZ4OaUDALL+bDoqCngBJk8diU5i7SmcMrhVNIqYRpSwj2R1xbAxAIDC2JNzw2oMsJ
         2qFQO2Mave7MenMnqBHuPD8HykLIGE02Bj/xbzVCH308rBlt9ch/T0NX00vx1an9CFqw
         ASARDqpwqkcB24dBn10WnAF+l3feCTkRAMDN1adyjIiCzhzu8lnFfGrc2EwHBGccoYqT
         lAOVBylB3lBFD/e+SKu1cPcMXNZmQaDIcYeEiC6zfAXUm6eT2csuXej5TcEwdy5MRgtS
         0FV+ZIFfEQl0bkboLCu6IUfSU0bhLv3zpbx3ccI1+ZQuaZd/ROXVMgK9ScXkZFFBNKdn
         myLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242631; x=1796847431;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
        b=jaBCp+nfNKDLJGaUFkmQtS+2dw8Ix+uPA6YfGDOxYgKifs61miCoQJns0hNDXl5uV6
         8T6GVblbIcJst/GYfy1opaX1XlPSohzC+vET+E213GGuQ1Huz4yletF3oYypf2MR/fhe
         8pEN7hxKXt8oCJVgE6PclO0qZw4fnLzvrIkgoPwIknf4qwi2ry8uvooLIv/GTmFjDWpx
         HqOJtx3urRexuY1Ki3ackz2HXQLy/54S31MT622f5j9gRvzDqjO5HyV+XJLGFeTx94nx
         KgJENmJHiRpzgvBhgqqouD/7BK2o61rKr98H+iWWA99uxGAS6lEEjPzoQTxaY/24QsV/
         1RUw==
X-Forwarded-Encrypted: i=1; AL+hErG1yC6e7qCZGiWCFNlAXftd+sEtk0sMDj4bNRVcldx7mivwmkirzAeXuix2Njr82B3aVMupaCe5LxDvnD4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zyzDHxT1k43ZDlWnTYEVSyC9KRwdHKyjVb3Fo2klciT1VkpCC
	N6rSU2UY3LJqyBaklG4xn9X1qQagYsSJxvU3w/kIixpXSeLTqp0TmqvxrKAILZlqJ7f0vrV4kys
	DqI5Hdc//gOdsdrwgAIohSDyVOLhkXZA=
X-Gm-Gg: AZFdTZdNkbu6WyoLWzs3CYOwIEQ+/uCtZmtiFpEcjPmiduSTEUK99byORtbHUYxn12w
	ux/vSH9Dseqqyxq4H6Go6vWp4J+DNH+E5HtLJejrx9GANFaOZ5ovZnxQ3xbYlPodytdZTMqauTT
	psmncf/dPb8PxO+NhhJU2blgKMtq16zQugJFyKzv15u+uf9rHZCWF2bFfIl+M+pLUuOQ2YksE7k
	wD2TuK7U1uRzay9Z0TUdH+CC6//iRYHpE0JsWc1jAJNbcT4siamMGKsFbKo0SIB8BIr60dGFFdw
	vjGU48NgC0UhfzEtJZDIuu1W21kgjKousNC5QjE3WYHr11VK/mL848gAgackRVfAb7NcR7XVuB/
	/eTZgd3fOqNLd+U5kq+rV7mdXOTixq8Viwewe
X-Received: by 2002:a05:690e:4191:b0:67d:bc89:2ff8 with SMTP id
 956f58d0204a3-67df448b3f7mr15131739d50.89.1796242631116; Wed, 02 Dec 2026
 12:17:11 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:17:10 -0600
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
Date: Wed, 2 Dec 2026 14:17:10 -0600
X-Gm-Features: Aa3M54r0FL6FgAJJTQ4GpjO0skGDuh5THGuHDvZKo_QELB6pP4d6rwmR5unfqy8
Message-ID: <CA+gYdc25bC1ZgzK1=x_mtxsPOMEjg1_BYcAMTWxcESuewGb8Xg@mail.gmail.com>
Subject: [PATCH v2 1/5] ASoC: amd: yc: stop the shared IRQ before tearing down
 platform devices
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>, MuXian Chen <a18165943161@gmail.com>
Content-Type: text/plain; charset="UTF-8"

The IRQ handler dereferences adata->pdev[0], which is freed by
platform_device_unregister().  The IRQ is released only afterwards via
devres, so a spurious interrupt in that window dereferences freed
memory:

  BUG: kernel NULL pointer dereference, address: 0x10
  RIP: acp6x_irq_handler

Disable the interrupts and release the IRQ before unregistering the
platform devices, and return IRQ_NONE if the drvdata has already been
cleared.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index bacbfc55c598..23ee574592cf 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -133,6 +133,8 @@ static irqreturn_t acp6x_irq_handler(int irq, void *dev_id)
 	val = acp6x_readl(adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
 	if (val & BIT(PDM_DMA_STAT)) {
 		yc_pdm_data = dev_get_drvdata(&adata->pdev[0]->dev);
+		if (!yc_pdm_data)
+			return IRQ_NONE;
 		acp6x_writel(BIT(PDM_DMA_STAT), adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
 		if (yc_pdm_data->capture_stream)
 			snd_pcm_period_elapsed(yc_pdm_data->capture_stream);
@@ -358,6 +360,13 @@ static void snd_acp6x_remove(struct pci_dev *pci)
 	int ret, index;

 	adata = pci_get_drvdata(pci);
+
+	/* Stop the shared IRQ before the platform devices it dereferences
+	 * are unregistered.
+	 */
+	acp6x_disable_interrupts(adata->acp6x_base);
+	devm_free_irq(&pci->dev, pci->irq, adata);
+
 	if (adata->acp6x_audio_mode == ACP6x_PDM_MODE) {
 		for (index = 0; index < ACP6x_DEVS; index++)
 			platform_device_unregister(adata->pdev[index]);
-- 
2.56.1
