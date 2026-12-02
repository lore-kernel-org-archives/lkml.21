Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242246;
	b=1McapLKiURatYjJ9byp049geBwE37tVrP4CI3ZVQ7WOUNU/tzWNxjgPxKeugojv4XOc0
	 ut334zfIYMgfU+gqg9RCVYtBAsrgTOraZqoBvv/IQ8Ibvj/oVa3Wr8Mlo57rsdpIcqbaW
	 JGB07laDy5zi60OnTEJ3VCWhppr35s+fKYdH0N8rwk4o1XBdiiyRfOzIeTpGulyXGY0L3
	 7QmcG5T/Z31spjslywO6uBfHOe5bBEhG1Me1VnPjaMfkRzNDGv+w2VZ9w/I/U09n2QG7N
	 YiyAu1O89vVvpQ7EoI3PhnAU40Lt43jwVMdXwSxh9Loj71gWv3gMuvIbsQmrEKlXTjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
	b=KPwd1uliZnoqFuhhenwhSN159Cr6O1icYJn08f7nz5k+B+zZctzLvXyvT9h9xz08vL1x
	 kkVPiZleOlftGtax8zNxuwLaERtE1q5ftLpu7smlKxVzawj4jjMucgWIg2EAEP6wCOWFe
	 Y/9mhtL7Vl1WsPZyx3/s72CzhxaBCLXUOWV+TQpHMCUNOGP4lZuxYJY3Qfst7kugZnPlB
	 z7VvID3L9F18pYeasZm4sMcBbsUI6smxg251INZXF8Zl0lVWXk7UcW5kYdn9ibRnbnzhj
	 50Z1uRBj8ijWzO1OIuUZezoMVT9ZC4p0KBYZi5QalZKVLkZLCTTX2tVUFZHxFInUoaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N89XhZl+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D71606A690
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D71606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N89XhZl+
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b360828905so127654387b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:10:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242240; cv=none;
        d=google.com; s=arc-20260327;
        b=khqW0w0jKK28OnXIOKilAzZwwQaTUSkp5e0ye9+/VFMt8Y32odSGlQhmV9yT0fR5Mu
         xwYhW1Fdbav4yhOFUDobSjMOoKJ+bkgilj2vcaZk7X+OhD0FSyRq7CBtXv1KL6s3EsJx
         IImJ9DHX1h8MJOVa/YF20KAllhlDTWX0T3TtyVBO/CCTHRI6GNMcgHOll0CEgwntLTOJ
         afNFK0YHAcZiBD6Im7ZN9CvsSP2JfcziFf2k32dokKby8GHiVFAjL7sWIV0gHGsdf6qX
         UOrdWZZWdTxHlCYt4kez3r7EMJcKUSPR3q/cktb6AdkpDhX7WuAVanfBioB6gaxd6ley
         wxkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
        fh=SL7y1UM4NCTfYhvlBVWO30mxO6H7ykhi0RR59Rtzdmg=;
        b=Dvc3iq4ZYy7CfYQB7Is/74d8UmBAHkWosRAv48HLSuXV5VhHjcEbHcQ2PZAO2SWZPB
         HU1e7SNdn0275Jjz3eyTVrVGse6DDv0bMIuUAUW52X2ker+v/BwlBe1xa8FKS/CRQu/8
         ngV7yPWxq8T0/AAVgjzQ/yFLVVdvbV539IiVdfeEKkZrmXB/n5XCsv53cMeai61IjR2G
         HuJlwR51Td6iFtBboy0xT+4tpU3O3UQBnbKKd54vf7m09h/rgOfY6hNRBRiSDV4lJwxb
         Vy39J6iaxLawOnleHciy5o7z8SCr5ceSUUkbzGh6/GhDEQD7bi4XkG3uI/pMDxpbULuu
         Y0Hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242240; x=1796847040; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
        b=N89XhZl+ZEvzEyku61kJqPB1miCKwsYebEocFiNU5BnnTDgPXOo+eX4BuvW3jT6wUu
         PH42tIuXhSjcggJrWbSubKqeuBbMrL9y04nOqAA2unkgal3Y4SG8bJcqU2l2AUrQsBpD
         VuVpbTwUUci6T8S6P0tfHLiEczB9R9qabz4dyG7SjpuiBiwjvRXPRiDDHuaQK3Zr9Tqd
         I2miuBJMRYiGdyZhvOM5lZA+6HV7ViMpWuX0IpkUFXCSBfn+C4AUEUYOgyOltMNm/jsT
         3fEpsC/CqBDrJfvp46evV1sXb+0aMDQTpZmg9zDuilDmyeD644Zx3M+IOUYamqkmJuBK
         duJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242240; x=1796847040;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FdfmO/vJP+r/aerxWY2Ubt29rhTQEr8zXLWqFSprRVY=;
        b=XCVERfXosHz1LDWN6k9dpBCsvX5aC2SXhOdcDFLYXQEM/yDM2L4oxBnghpseQQAeJV
         /k3IEjjWpG5RAodamysVTDUnJe/MnvC9potg6pCi/ayaJWRE3PnQAeCEeeYCKnCR8CIK
         WJc9adKvI0F//XRjMH7kNebADJlDIsM1Lf8rGbAVOu7a8iJe6d2+Lc3J9n5gclRWkdok
         LQGX0PgfDusiXODTw9HeLJ9CJap3koD7hzpR4Oy5kOk0vIo0+/CkGsuQ4vSlrdJj+bwr
         LAjXjoACIyOjgalHMAdA6vr+yTBJMsK13NJbwt/DGM70ZXTYv7W2a5LrDDEVDeuA/YoZ
         fx7Q==
X-Forwarded-Encrypted: i=1; AL+hErHh9ZlQ77ZM8VM+jxogaH+hziq/oZ9bka4rAcjWHDyWihVmAV08E+WRkBwFMHRB4M3A6dMS4mDgZXTpwg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FG1+k1EdC0c1G7VAgykg0BZY7HF05oA4jUdlOCLWA7rsNgL/m
	SPWsZog080oux9xIeQa/J/UdnMGXKbfBhIXBjIaysUYpmW1rl4gaBHmSNh6E9BvULlFeA8GDVRZ
	3OgbArpOIW42V2DgBRSB9gCaeOhPLV90mf4xV
X-Gm-Gg: AZFdTZcK0pLwmg1xm6lauJVkMnDjcTE8ulIDbdYyluDOw2eTabVz+magbai3ECex+Ex
	f9zhtT282SNV8rb6CH19CCi3289anJ87W3naGGkzqhoOP8Ot8QlYtR0FG0PrzGKi3PVS3zutuM0
	Rl35oReDEWDtzWvUhy6AFDp2CxQXUcxOjUTmec4W6d4WoRvVX31cwh+s74m0Jmq2r7QSo35tZ3d
	J9PdWMLDwPObZKiw1izURE5VRZx5ymvPo6r1xAMM8UTq4ETKCUK50ZuObkyQ4xq+Lbp5Bbl6JhA
	+XOuktqCUky2FpiQ9DQbCc66O5DHtHMManEwfBHwz5cEGyZfirNcUvvysIpfRaydLUo2dT59w60
	F4kLAM35PYbTcyFbXNR4OlKPsdMp/4dFhuotGpA==
X-Received: by 2002:a05:690c:3343:b0:8b3:4f53:91d3 with SMTP id
 00721157ae682-8b52031ac54mr172925387b3.2.1796242240144; Wed, 02 Dec 2026
 12:10:40 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:10:39 -0600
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
Date: Wed, 2 Dec 2026 14:10:39 -0600
X-Gm-Features: Aa3M54pm7CkDj6OOziAsmLXXRfbWblN0dn1WrOXEsmFI_juAPFWiBo1iyalumlw
Message-ID: <CA+gYdc1AE5_dD+Ybn7uaU-JknhENXW_-uVkQLMbtY26gCqnUFw@mail.gmail.com>
Subject: [PATCH 1/5] ASoC: amd: yc: stop the shared IRQ before tearing down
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
