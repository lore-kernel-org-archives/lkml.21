Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186376;
	b=CTv8IPy5fRfXvbkzLGvRnEYIY0TVAKHo/UI8wFKnO2urVlebv+q7MnKMk8EGW9CqkjyJ
	 X5L/NcfvaPssBvHR/9a54CC0sZdDXZTiMONjDkM6ZKU0n2CL+XdhnXZG9t5s36OTLbNSZ
	 55zNipbXCA59LS3Bpxtgu0hEIIj+lyQJ1sI8xCDjgnd2sGoLNJ5DsA0b39KhCVWLbCB6v
	 bFTcAP2EGXT9cF39OzwfATDydg00qYOcSIJPibch23ridnJtlToPtCqd/UiQDzNrK5C7o
	 iGt+7u3qcZStwI3PNzFjOXWqJNksnR6yisSb4zq7tEDgu9d8GBV2ySBDt3bkDWIew+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Cdh9uJwsnnTLKkLSWi+BdCpPqb5PW68l6SfeRmqLhaA=;
	b=QL/qDO/8O5Ciesu/RYu9rXkHWVT7wYc2BuSMr4T/1R8avwBgI7IitDhgj/VHdArVK+HN
	 XudOEPZo1QcF69/RRJMgNrAoprHdHjMFXKXi43ZblXI8VzNnkFHPEC3TK9PrOel9ZRbWn
	 tHaTqqry9nYosmFMLap8qRqWJmD+19bppUUUk1oB2y0DmFPoqP1NfgysFh2Tqu1qh73hl
	 XuSzOEae+lgHrcXZ+f6AmDNc0cerpQI3aWMo+4SBLZwERLVayyLIouxWoHDvNqWz/5tiL
	 Ve6SWwenMwxLsui9IKhnpsdpktPswoDLgwyqcTGqqF0gIjY60rvev8NZxu6AnhkCyIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MmXCIHhU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F80A606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F80A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MmXCIHhU
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b7d25a7276so26898177b3.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:12:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798186375; cv=none;
        d=google.com; s=arc-20260327;
        b=k6FnUZjg564Zz/tz+JhgEs/oVa99nv0+eTDBirXyvFTz5t4qqnzaG/Ol23Km3MT1j2
         5TCBq1Zhy7XaO0AQKeDTPEYd1UwS+tWR8xAWTGuqS7cdOQM+oauLXOAUJqu+plSfzVu9
         UJ5Hh06KeBvMQry7aaUDqEXxpk8zBzQK6cYYQSUSxFikPL79luBbKrjwSUOlHEPKs/LS
         5uFHUv9bDXBt5Ml2xqFSiAit1y+2iWIlnuT0QJSTNCjeiDSUNHClQEI4MDU80oH7Ub6K
         +mBb7Q5hLOsNvPrtFZd3RH+iNAXHCDIjZJAcI4ykjtsPuYacyw5THz2O5HZbPOFGDzHT
         3Vyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Cdh9uJwsnnTLKkLSWi+BdCpPqb5PW68l6SfeRmqLhaA=;
        fh=abRW7PIlXZOt7+UkrN3c9Pr0Wa8SlyoASR6AmtNu7LU=;
        b=CAYHD669fhgLTSzqpcXHF1npyXIPpiJt6XLBekx16i06NdXnWZCJmmY1a+UrcxB5Aa
         /MIbPORkkcGAmfMHzFdYb3i+lVcwaRvquWvRabxa/QxuF4HdrEQQupM/VU7CqcRIbt9F
         sO7z0MCAppN5/no3hTs8QNA9x4pj2DA4IoC4prGUlJfxzM0QeTAvZxlHbBWCHLGRGT8m
         vm72O3yHldShOTnp0xIGfssolWDUP12vs7azzAcN/LgEgnoN9VReEiRr3caYY20q21bJ
         0F9KsLo94LDC0VTL+4jzgxsaW1vymkNU2JBhEWZ4fBqmqHoBAQt4Mjpyt35ywZyzmt76
         WqzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186375; x=1798791175; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cdh9uJwsnnTLKkLSWi+BdCpPqb5PW68l6SfeRmqLhaA=;
        b=MmXCIHhUVI1G7LECh6Aru+sVjuq6D9z9uoXi6dgl36VZkbZgr2m9DDt1KBUd4S+aNN
         KjiF69dMPL/tLPFt8O1VdRnTxddxSLNm2+SA9vebZuAilsRVR293MaWqpp6MX+8mLv3j
         V/p85CVfxHv91vpW+n1QjWWl1cp5vX53nAonQOMotPGRlRzutxEe1DVPltMlF2y+BuWA
         lQ0vfJeXkCCu7towFBI1QWHeD9Vvwckiq/vKPhXyJTQBp8+i3dwmpS5HefzzcEggzhCt
         BRj49YCTzq79ZhfbZ8/vsLg0zo0/sA9s7gvvzXMgGp8DleF8DXDeBFCD8NiQ8S+WOFtc
         dNJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186375; x=1798791175;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cdh9uJwsnnTLKkLSWi+BdCpPqb5PW68l6SfeRmqLhaA=;
        b=Anz8KVlnyaIXBcp8f5vKzi/PdZRPgex3CcNsFCs2N412QVAtbhwmeHZhLNkcNySjR5
         0tJKH3pW0hgVHx75FujkRIoiGW4yZzaXe6N2saV4Gnd6HO+A1o4LYks4cUyEwe7kQFIk
         wVdXQsIe1FL6B9oCx1Xq/AURjkPF7W7aqoKhiVCYP9Iw9AD5xaRxlayvYifOFAKGvOF1
         GYzFh4FBVJiw7Prn4RMye0oVdEmSdTeqgxnHve/rD+vBz2asfua2B5K3TmjsyV9HFiEb
         A/S7nSrbeXrslv7qoqRTzW5JNe3Hdq8dIzHQhdW5QVS8NxF/THbwmy6/6J/8TjnJ6pO/
         Emxw==
X-Forwarded-Encrypted: i=1; AL+hErHVENwJJAJlcAqeI+Fzxi0ZMwT3eGGkHjXiWT9mDdCIwJvQDdGuFYV5JMOMVjQQGQ+cBC6/BDxNXQza4oo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgsjJbnG0Blc7GaKya9B2VFFMXN63ad5cw/wSLqVRBGCcbsxFA
	itvXzTQ/mnaOnBLqofhWLvXgCEO4p6OVv6HeWURO1CJcEufUZGUWjMZg7RPurIU6G+7lB3E/a4N
	oJ2K2pEDViG3jPkg4EYtcJnLOF1LFf6A=
X-Gm-Gg: AZFdTZdqifSBifhfhx4Lp9/Q8fdKHNFlAI6FPiSUvSN4DP+rCSstniQBsBb5MwW6XIp
	VSGQLr6t0Vu49blhegQhXMMfX06DEk41us5EMdorBl73tsIe+jTi/vg0fyh+kN981fScdfOGuhR
	aJFcVIUxDF+Q9/ZP1GiceEhIMAbcLrhFE1SQLRdliSIiYiyhJKxFo2s8W0W7V25LmSKjGNXSOXJ
	rF8GuMS6usyo9UhdndnyMkPJfqCvkY2iqquQJi7bys1QbY4QJ+aqNIdIT3cfaayVJeRTXdUg1NU
	NOloDhmnuFrFTVKWNLWy9ol9HRr1kdb1VaxcoDnjkrPufA7Y3sqOLJlIOPcEYc38bReylVX6XKn
	uc2Fckc336xSrclWgyWm0Bwqbydpu1TXW1VKbUPcMK+OJGkknmVq01XYWkXo=
X-Received: by 2002:a05:690c:60a:b0:8b9:318f:b0d6 with SMTP id
 00721157ae682-8b9318fb647mr15587487b3.33.1798186375533; Fri, 25 Dec 2026
 00:12:55 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 00:12:54 -0800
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
Date: Fri, 25 Dec 2026 00:12:54 -0800
X-Gm-Features: Aa3M54rQDrTkaXLifoMDB7tHdBCd-QlhZGOy4JBd-KsVQCfQvaVZ0bCXcwDLF54
Message-ID: <CA+gYdc2sfChkUq2+D6V+gJLEemPS38iA+YE8gjO+AiBwB164bQ@mail.gmail.com>
Subject: [PATCH v6 1/5] ASoC: amd: yc: stop the shared IRQ before tearing down
 platform devices
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

The IRQ handler dereferences adata->pdev[0], which is freed by
platform_device_unregister().  Mask the block's interrupts before the
platform devices are unregistered so that no new interrupt can be raised
while they are being torn down; the IRQ action itself stays owned by
devres and is released during the normal unwind.

The defensive !yc_pdm_data check is kept for a platform device whose
probe failed and left the drvdata unset, but it must clear the
write-1-to-clear status bit before returning: the line is
level-triggered, and leaving the bit latched re-fires the handler until
the IRQ is disabled.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index baf2baeb9952..499273784f97 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -133,6 +133,14 @@ static irqreturn_t acp6x_irq_handler(int irq, void *dev_id)
 	val = acp6x_readl(adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
 	if (val & BIT(PDM_DMA_STAT)) {
 		yc_pdm_data = dev_get_drvdata(&adata->pdev[0]->dev);
+		if (!yc_pdm_data) {
+			/* Level-triggered: clear the latched status or the
+			 * line stays asserted and re-fires immediately.
+			 */
+			acp6x_writel(BIT(PDM_DMA_STAT),
+				     adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
+			return IRQ_HANDLED;
+		}
 		acp6x_writel(BIT(PDM_DMA_STAT), adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
 		if (yc_pdm_data->capture_stream)
 			snd_pcm_period_elapsed(yc_pdm_data->capture_stream);
@@ -355,6 +363,13 @@ static void snd_acp6x_remove(struct pci_dev *pci)
 	int ret, index;

 	adata = pci_get_drvdata(pci);
+
+	/* Mask the block's interrupts before the platform devices they
+	 * dereference are unregistered; the IRQ action itself is owned by
+	 * devres and is released during the normal unwind.
+	 */
+	acp6x_disable_interrupts(adata->acp6x_base);
+
 	if (adata->acp6x_audio_mode == ACP6x_PDM_MODE) {
 		for (index = 0; index < ACP6x_DEVS; index++)
 			platform_device_unregister(adata->pdev[index]);
-- 
2.98.0
