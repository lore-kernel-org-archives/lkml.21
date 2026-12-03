Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299946;
	b=l7axcLMM4nMnszQvuEEGg68ArgoKFpw1Y7pIWLo48OGA1xcexXKEmpibb28aFENYQyhB
	 bGMThsF1tshULlpZ3xYeHYGarpyv2+3t/WHyn44+o1aLV/6fFNECNjyB1fu0MHekQ8Pbk
	 VzkX2wTrQXDTfbHCYGm7KIyuQN4tK2vmfGNyW7p6xFN9rdaua5IdiqLh9kJui8HJ8s/5i
	 VaWl74veZhAF3ZTM7xxXYMy0xoJA3cdQjO+so/j5EReoLXFN6+GoPU8NkrUh+5SfiO/IU
	 ErDXRhXi0a7gp6McfyFaBCLoN7VTEyVaNm6XxJvXkaM/eNVHUyaiLfS+qboainva0Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rZ0RDYtzvYa8NWkowJDd73OqcjWjEvRXb2r6xDHKn6o=;
	b=32TVXKriDBYbUW/IkuRzpEyjsdTJBaOFU2Hv1MJX/fW/vRwneleKb85M/5RPeJjOoKN7
	 rev8UDHSHeVOQ98gS8r2yRdTS7wyJLUytbgZuzslN/mhhuAfttLRVCTz/1WfU2XdZpTJv
	 Kq62QgWBKeMju8c0SjrwE6QKbEWglrsUEFxFT2zIz4Y4RlJlqJoMWgJKL5pgjAunK5evz
	 kx/8UMm+owDCry9UMzDlcBMdcr9QGDbr6MHQQAOfNvrC82WkCfm2IE6Bn7U9VP+hGkSTY
	 bJP5rb2Cw7xKNfVXrH5N9KHsngc9JLn3IC7e8AKpDQTRTuyZjNbjzJbtOXjh3l4f7ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDfsdvr1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78EA5606A6B2
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78EA5606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDfsdvr1
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4fb5d96b3so13737857b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796299945; cv=none;
        d=google.com; s=arc-20260327;
        b=R/Kro+kUidQccUvvOMd4HapiDjbosQQXQth7c9eZ1fz1i3788vgt3ecDdFClo0NdzY
         38kkCBUhTn9AelPvxIyoTWK39SJErjPqMjjbgQM8aaloLGTqyTXLHedDcOnDUN50cItl
         pR9zKaM2DEg5TIVXXtZWa+uMcSkf43opR3t2c0RevfYngM3pCSHp9UEoiZ6/ZOLIpS82
         4wNvHgXfA8/dFnEqs6N+speFcf+G9sFx5m5H8VlTN5qZcEcSPl5cBgbE2GpHSSJz7HJs
         kKyqofVun5VwRyO+qGcPH43c4XvyORR/fUxht+WyEl1ewfRLH8GEVyW4JcnVYHTsNUmG
         BGkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=rZ0RDYtzvYa8NWkowJDd73OqcjWjEvRXb2r6xDHKn6o=;
        fh=6ef5w7Cd47OpENHsPr23S6EVaUxyZkLjmD/MiKppg9M=;
        b=Fd/CRYD9KREAkgQFtbxpPx5kliL758VTO/fWVBexyaivxN8/EQIKvT7DrX+NKH66qD
         H/KbV2N/BpJDlx0GCCIjVZVf+Gstdzr/3X05VV/tq9BrUHBsyyLBV4SQ8VqVId8Ri1kg
         nxilsJ9cCaBUyELy9YET+QG0kug9gAzaQk0l5evb5fhN3kpsYoztyy5jjdvAI5kDlFBF
         rgJB4e7TvUu/Ku9EYVyNFuaLSJmPvNMM+0TTJ8XoK09dyhTL5i64QXfApNVCWE5nRWAr
         ML3BfVurJQB10YRrbH+h/bAVDDNDxMp6Tmz/uNnVZMxkWWMGenewi6vyymzl6XeHILh4
         z3nQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299945; x=1796904745; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rZ0RDYtzvYa8NWkowJDd73OqcjWjEvRXb2r6xDHKn6o=;
        b=lDfsdvr1rgl2znvqRgTAVEK3aEwDBImtxRqebPy2rYtrAmVy3DOoWYO6Gct/RJoquS
         +oNPN7Pc69nDiotKP4GueIqQrPuMxHMb9EObc/ol9xGpitGqQzWZVK/pSRQcIKp58oHx
         x3kVvVKQJHe+xoODKHnvpNtSNgiOCNrmcinX0VTq/bpoZCSbOKasv79FwY+O55fBABiq
         uv2Ehwnxs7glOJPw/e5lid8kvTv8UKt9zcnsd8+2SypJzMW6MRajojll1+0Iw3eP61Y6
         CQZxUJseLvXh1YwX+dz0EdAI1iMsgK+aA/RGMT3Nk0y8cQPaEXKXcg4yQzKPD+8HBXbC
         Nz+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299945; x=1796904745;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZ0RDYtzvYa8NWkowJDd73OqcjWjEvRXb2r6xDHKn6o=;
        b=ZpqSTXjVZuv+y8hMBdUD5VOWHyMydOiugxKhHY8C50sob8ea7yyTSSANBJmCAAhHIl
         2rmGcUbUWSZdNdOl7kS7e3owjbVtF42mdrXMmJEX0gD9hpGkr5CXiq3b/8ydSaAI5eKN
         xhfRu/GQ54HYteUK7MOyQy41OQkx3SvDeXSIdGHVKiKDc3hb6nG7KW4KTrKR8FzJq/Pf
         g4u6U7EUD2KG3Y2Wa46HUdKbK7R12FAPlm8do41QYQNDuHXYXrQ0rV+VJRSnSgV3bGYY
         Tw/0DPMvXgl2csJV8SCuR5VsW0caCUPFQRWVnai0F4CgfU/gn26uqtWTkFVUlfn4hWLP
         Trkw==
X-Forwarded-Encrypted: i=1; AL+hErFL1AwdmXPQjJk3Notv0p+t9VKt9We/dpNTXDMvEo/1zlYT4q9rGlaYg1SS9xxJX/BirCNLW9tIbh+faXY=@vger.kernel.org
X-Gm-Message-State: APuU4Z89B8RiqHNlraYhoMOGawLffGkxt5cYgKL/qSbH+pCZw4QHqcFC
	ts7cyi5QaTLSCDaAqpS4BbW77Zicu7W+zA1kpkw4+wfm1RrVXVe7FCcfLxyTJBvOvXSYd8PRfW2
	/Bf7e7doc2PobNjv5T0Z28mUPtXzky/A=
X-Gm-Gg: AZFdTZcSdyFWcb9a6LCm1tjPIQrlzO7YaVoNr5HfROhMXNIIzPtjP+uDwyfDOtl8FxW
	LE9/bGVcouogzLjr4TichgukoXU4tk9HrmDnHQRt3eiQ46vh3D+l2MkDUbJGdg2dSY7D5pk2PFB
	2HyHdRnDuuiJmtD//SBw/sTy89Kfv7PFzLgSDqKMwAT8O+vYX4l/Ym4E1sKf4lgAKcDz+XtRD4U
	fMJebnzHKo4xnzPnCyZB/mg47U8wEp+53d3aHCwNsIbxPy6la33T3HVrrvQy3tBrCcVnVgt9ZxU
	llsuovwbWcLZ/m35jq0CoOeCuenPlycSTyp1C8zUO3kWEmFjEluWtQgVkhNfIuzpXIvcbAXtXaC
	6amqNRzcJdmlPbhhWcpGM4nDhAGEskB1sRis8
X-Received: by 2002:a05:690c:6b89:b0:8b4:dba5:f100 with SMTP id
 00721157ae682-8b5f5a775femr9192887b3.10.1796299945393; Thu, 03 Dec 2026
 04:12:25 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 04:12:24 -0800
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
Date: Thu, 3 Dec 2026 04:12:24 -0800
X-Gm-Features: Aa3M54rpmmZH7YpxXTaUyh6eV-4KsggQUNhMFPHmYjeS7w1F9GGpIsDHpNvokwo
Message-ID: <CA+gYdc1maOPzg+wq8tsCwAGHXaEKhdPrH2d+4x8VFyX1ma8YEQ@mail.gmail.com>
Subject: [PATCH v3 1/5] ASoC: amd: yc: stop the shared IRQ before tearing down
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
index baf2bae..a961e38 100644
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
