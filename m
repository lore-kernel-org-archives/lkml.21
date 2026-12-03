Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322629;
	b=FI/lMACffSO3tyjS0bdbBRyjMh1Xw/O8xQ35AYJvkCtFQKKlzyR81rQwnhVgfM6GMOrY
	 9YxJ0SQn6OhG2Ef2llvxhjTUPj+VOF1Kc8j0SYlgNXovLqk2/DteoaxzaXMeMXapp7tEi
	 4r+1EpcXsCinlhLbKAK+baGso2DAHGkJ/qyuSXHbco6FXvMFjH/Wb22IUDsnjopAtLqxV
	 S+zLdMqGTk/OtW5jyCHb+X43G8W82nuDnNdeGI3GfT/pfDZm6HnusZbhb9pVIskS+Jnqn
	 IOIhO16pirYT1O+HJ7sYRBjPEAF124VHeWoGi5G6j4KV+Mp2mlMOg67iVFD8zi6rmgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VRniahpWLgifpWyQOKpOxVA+jk4AzRxmJ1ht3Pg4e3I=;
	b=pjwFHw9sGHIjByqhXHARj5IIGHgMSsPtteN8oXt5xrO16hGzhuiXsQTQ9UyQig8DK0E1
	 iPEkX3RN4kwHOLHSUcJUhtED+MYWda08Bqnsh6ABaMDULQzA2hfjuXavWSi1pgMtHas+z
	 woP/CdnQrL8SP6G/APPkNXDTa9TrgAbx4r28xJDjM/sH7f9egcHySterym+Yh9HuqjTUQ
	 rl/i6BIgHWjJOBbecdZmzpC3SoVlXOgNjr3Y7FquL+H47/nMBqeCdm67BtTjA/CslCzSO
	 SRab9nUZSNCT+p+JMo36CiJ81m2jHGOXCpVr3uMkm1jFKJoi0fEDfUC1qZr/t5kFH8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/kHj2s6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9456606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9456606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/kHj2s6
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-677d35fd1d2so94930d50.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:30:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322628; cv=none;
        d=google.com; s=arc-20260327;
        b=gSjW3nSia02ohGCKVbmMjh3IbrvfrJg6INtvQ8/gl0X9x5iR1YR7QI3bTzj1X8i8tY
         0iDQOpR0Lez7906cx0e5pIDuFjcZs4WfsJ4IUdgrcPZXMlYOZQPT9b614oxULihvHsTd
         8FOA7Ht9PRc7+XJmFLuUSx9AIuz0pHQJYV0uAgJGEYcDBM216q/TmNLSbheQzd7zRpzS
         O1lJThnUBwVRGASZKcyjQ6P6NgmYGd6mDrUajuulbo/uS3hrWT+rqheVt9TjaPo43kv0
         0yredXkMrVWL0t4xRQvXi+pKcIZuSzN2O7jup0X7/6tb/tzeRIY+Ux7USj3EP6wXM5i+
         ZkhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=VRniahpWLgifpWyQOKpOxVA+jk4AzRxmJ1ht3Pg4e3I=;
        fh=Ivx5p/o2Ez91sk8hpu4yULwwOJEm4KxUL8UoGC1DXRM=;
        b=gfrCsNjlDbDhpKKEVZKiwsW7xTkDgirPndIVGlAoj2mExx9UaF5EYL+tTOioBJTBOP
         +cwXC4s1nGtAjqdHA4dEBymbuBkk7ixuTXGsbU1d1EP64j0FWwU7rmP9Mt3s+M7MlNb6
         qp5FATYXrf0VVW19fFr6Jw4ci7G3xTKRxHr/kQYJJSxgFFn6XqYLm1+Vgz4qbkFQgkG9
         kdIKE93DuO3T6ou8PIViJDh9IUwF8ZGYTtr4HTDy5/OGHt8GytwstC7s5c5mHoWLevic
         lfSb0GsMdiazh3nNE3f0pskgkqHRgsE9RZmpljUwmP+9IaOay0NScdkgVtWOzMOPFV0T
         uzFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322628; x=1796927428; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRniahpWLgifpWyQOKpOxVA+jk4AzRxmJ1ht3Pg4e3I=;
        b=b/kHj2s6c8P9u9cWG9+0AtHT7+KVvn5HPOTjDrFP6dGuWu0gpotdnrlK0e5oeWc8KE
         Tfi6x0oWdI5HPhRByL1RXXGJaRKIXb63TVClb+OYxhmKMRHK2NsuLsuMeWWTJjh/fHQZ
         STw18uYJSjVk9bhhN7UvfkTkH5Q8sKM7y/edrj5U+bb83X17YxMaq/4Lr9IEQl/MFvyx
         1aOf6qCbKvhvFwU5Rt7JR7b3VWbbkti9athWlp57MxK+TS+4/Lffdqq1RBP0Yo9IX2du
         elMXtBZcAPBnd06HA5EaK4lrWJsxs2fSCNnn8wfyd4G4naqX1BcZSqO6tMr88Tza4+LG
         sBsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322628; x=1796927428;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRniahpWLgifpWyQOKpOxVA+jk4AzRxmJ1ht3Pg4e3I=;
        b=HjZPfINyuEqXtTuq9gbEfScqlLrBVUmXq96gB0xBP+g40T4SqBRZSdhEvPum+WG5c+
         B02K1f04H0uJxOnncsGTvDIlcPC3qndrOOeAPW4oL91+Z+HIxYqcW1FQOpszMtgFiSMR
         Hj8rkybV4dI/opcVMjJVFP309lBxrX0wyLfyuV6WKQH4tuk8hAJph8WsZh3UT6980nxs
         odeRJt24l3Rj37jQ/7APHJEUd1SkT2rtuc+dAZnfoyfLWfKTQxDgyBp0NTvvlRTU1HVK
         XHqm9QnfJXK4Y6EoymXic9gcohRcno4NEHP6tAOgwjmLIRdUBk36zwVc0fQl6TcnP/Lr
         ZxVA==
X-Forwarded-Encrypted: i=1; AL+hErEdqk5RUmG1kcTKghJGDr98B7WHkuLLS0M+EcvLxZvOgU6HlHFGkOet04umWDBIcc9ge2TOkbCGv+0PAYc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tlFEZtYNbt5es68sPc0ZhrCaAw6jbKZvAw/PNFwsyfbTpFv5J
	k9Jv0cIbL7yYWyaYCzpXy4/BcuqW5ZIx/aeiUN1Tk8sokP8E0smrtXtKQkjHnM3yyV3/2/1DEDy
	0Afs805SU8Cnfp0DiERT+lcxt45toSYY=
X-Gm-Gg: AZFdTZc1/7SYX6j6KMg6Wy4IZIChYpSDh43W9FyXFJI0IpfelRxdg59V0XiF46heaXi
	NAgh7tIeOuekD5J5nlEnQGDOA7VuoAKRqz3J4gVHyrnl/oEIGEfW7/3tl5qackphjBTqPASoEgj
	/hOUbBt1vHUzgWiVW/bHjXR2Rl9WNs7Wql5dcrGsUIcE8eSR7kRgL53T7CotAaq+3oeukFscLyq
	F7glCKWPNp6OoEVs8uX5wn6QWip0/W22SiGw+x7ZO1EmzNOSanjnKKQ7fT0w7fkRs7fvZD8RRtx
	GU4LF5UITiHo4YVI+QNECgrnl0SApb1+UDcNANzn7KZ2Y6eL/Omj9dAec76X/xaNkg1nLjtPc2Q
	+cA7dIc2XK/tqOCMTJqGt1rPliVhSMEo7tkGlRqhQn0pGdup8o7FSTf8=
X-Received: by 2002:a05:690e:128f:b0:67d:c8a9:c607 with SMTP id
 956f58d0204a3-67df447fee9mr18206827d50.58.1796322627772; Thu, 03 Dec 2026
 10:30:27 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 12:30:27 -0600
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
Date: Thu, 3 Dec 2026 12:30:27 -0600
X-Gm-Features: Aa3M54qHqatWPr8ckQoaQTdYLApOpq7po2u4EkTL9bVFyEuLMRXK_HL3puIi6I8
Message-ID: <CA+gYdc3DYp8VYtro_XTCP+C8ps_+r=Gguo5bWahj_Rpi1cmM6Q@mail.gmail.com>
Subject: [PATCH v4 1/5] ASoC: amd: yc: stop the shared IRQ before tearing down
 platform devices
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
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
index baf2baeb9952..a961e38c25ef 100644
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
@@ -355,6 +357,13 @@ static void snd_acp6x_remove(struct pci_dev *pci)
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
