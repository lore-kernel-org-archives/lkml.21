Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364141;
	b=U/4xwzsKNB3/42Xmbf3AvyNsdexiYXl1ZrorA0kciHdzTY+D99AaR/y+04OHVHSaB8rj
	 LsqUXPy19v61zVKzxez23CkXp3u5E5bh81lTXdgH17fTj/sUOkiHFUDOBxxCO7qPixn0t
	 jx7seZa1AQwXGfGAjSz9VN/CxnD82axBMr2eny4N3fVtL2v9sQcqDUx8zwzrPs5ojiWku
	 34KrINMIQ5KcCplzVLJWBF+VHB8Dxlofy4BLfYytUghfuAuAam5/E9zgQf13rAtYEWFh1
	 kjd5pePMVwDmjihl2T17MWw7sQ4r6eKOBNvUgMxTvbVTWQsAT60Dc8RsITfuCmXyQCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2JkvoOPFWEf3INBaZ+0/apK0b4rNjjXVkZGpoSY2KVo=;
	b=SVwR5w/Fe8xLh0HqLCXozPc8z0AyKTMzMYM4uaZM86pUicIJHrj+HE9j38yocmG4mkrL
	 kX5T6QRiGVfVFZCmz5br3l1I78VNU2kok+EZkkG6lOw0O6tJwkTChqKnpBJKcflGapcxG
	 qnfUS533iybT/fiTelOCUIBIdZUyh9B3NjSiOGNCUyjndD8+2assoHCXXwp9/Ino6bJp4
	 cncgp3COq71X59jeD65LwrCtng49b5Prp0zti4NRw0GgMAnCNKNurtIDrpj8ThsKXZXv4
	 uIeR9UZOD/S0h82PyK53IevlqxBit4+073lOEr2Cg3UmszeujBwajQAuNBSTVpfzDpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+kbtisT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF680606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF680606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+kbtisT
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67dabd38cdfso531649d50.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:02:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364140; cv=none;
        d=google.com; s=arc-20260327;
        b=cffA2fk212/x45BhSCl7HV+C7qd4uyDqgHsbIfIni1K0M6wmhQWDMfmzfXc6RpQoVt
         7y8pj8Q4s5/X8+i3O6dtHZXhwuYJ20Y4D679YMTVxt6EL8dCEcKaeqnT/nNkYKWCeL2Z
         C6FQnEAuA5yl+U5qTgdIviqfcP3EY7fVTT3uuurjtZJXa4P5V2O3bKLROI3fFs06vOqb
         EAo5DEaMrgPbM9poG7PJB5kQkhfkhEYA4bKyo8bhb9AOsfdiwkUrtbSyNzogQzFmdKr4
         p+GCv4Sc4nltY6I9LveArDXEP0Vyd0VNxA0bKjcZdSsMc+kxqe3d4eo+Dfdbdl7Nh75I
         Wm3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=2JkvoOPFWEf3INBaZ+0/apK0b4rNjjXVkZGpoSY2KVo=;
        fh=6JOgVcJfO2O2usmFgh5u6iiILP5ElNbHLftTY/CxOLw=;
        b=jXbNro5N4K2R89E4+dhGkMQwbXrWs3Bc6YrbvBmvqKF6jZJj06VPTIqi5+C63miqTC
         Ea5OtqSIQs8sMaJ0QVKhZjG2AqOOoBqyoDN620POEsmAJjWFTIqmaJyHakcnygIezbWn
         +xfNF6DqNpq7NJCv3d2ZdP5TXXHxTzh/DIuMUYD0nhyoeVhanMxBD2y7WjrUTHb7NvQg
         ZVZIV9Lqu1iUow+4qd1RtX349z9Xyt9A4/mnd9eq0Zo1buqZep6koTi9FwAQf0SHyx5h
         nUlfKHmYNwIfBmvPAtDHXoC5tuQDQpAZOcaj6adkpjMlYQm7R4DTfMc0OLc6DOiyrmiT
         Oi2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364140; x=1796968940; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2JkvoOPFWEf3INBaZ+0/apK0b4rNjjXVkZGpoSY2KVo=;
        b=p+kbtisT7j4voxuuY9cCjq3aEFvnI0e4RWGv7vHK4fzf76h5rBf/wBCBe5qyV6r3eO
         8kRUYjyQjgYw1v32+khdL71z1HiV9PE+I3iK6lHw//dnHmZtKj1bxYRU+KP0xJ8+dQI7
         WWSrv1VkuykVf8pmp1wrDU7IbdNXenrHczZQu8jzVePe1Zofx5b1RwdgU3LhMDfks5qB
         HX26u/G9bOKWD9XJJ8ZXQJ8sp9QGRHHyEV953xl2cP69/KfWd8Ws5uf1UQDhWWjOs8db
         GsvrsqXw/8LHLabnVZPJ7b30NXzZTqUfkRVoKUgDoVJt7g4nwFele6fG3jCWga99vke0
         R+Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364140; x=1796968940;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2JkvoOPFWEf3INBaZ+0/apK0b4rNjjXVkZGpoSY2KVo=;
        b=SqhAenOD/qqwX0icVvAPYG/UWG5IAJKP/jHzPnGfEvOz69S10jiB+M0O6VA2eHNnOR
         Wa7KmW63oGcQYvszaCHslE8UEtaHk7SfYNsYaLMwIX3g0QfX38LJqVCIQwMOC32Fwhyc
         yfSglr+EAAKDP4+GoFWHzd1tyXpCpEK/ymTjjHufp5fXb04KwFoiH+S7wK5BCRa5FHXz
         6lSe8kDH22mBQfgWyVDMeEnZ37k66zvjISIxO1egyhfLnRXMT7Z9DpHupcpAjZGhku7u
         jF6LwysZmGL6aKpey0vnHr8AbL7oMGuCkP0RO29dGqdW3IFlwO3b19o4SvjT0SRsa35l
         biwQ==
X-Forwarded-Encrypted: i=1; AL+hErHfnY77977SdLDT/94JvDg8IfMRQUHNhJGoPD+KzaQxNbSzwUKne+MTrYPQ4wW8AZXR/jhwupxakkjBElo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJuH2+PNBQzQi77FCNnSVw15LYAhNpnRBINJnAnQP8O/9jlPNc
	rGZLjflQQg+UyBHfbi7y3R4i/yECjlveML/ZTm6mcUL0cj3aJbYRVfjMo0W8vZ/Dl919Vk7N3TC
	fLH/yCE5P7gPqVeS8JLAdXHR6w6Zeaso=
X-Gm-Gg: AZFdTZdg4mh0JrKNoZHgBXE6HFTwW8g8LSm0AZWpELAw/CsFtBiXikvPLDXY3I7Clqg
	kODdJKVCASH1kaRlQH8MJTak0tJXn/vU8ZF+Lvog5n4MDKjCr+f+bXAdqnmczaDUcIyoZJpCwB0
	a720oIOvyHo7Rnx3eM3uiNT37LjewDkwJFfABOkOccE9v5t4IvuEyv5OwRFgY7HHfwa2fGDtWfb
	W+f9NMT877FDn51OVhywIURqZ+0WlqS4u1CIQC51ej6NZ2YTK5U/NTK56o3TkCVvHUOJp1zjXkX
	Tid+0kLGX+gQv+5wO5X/VVYk6sgeGVl3jme0eBcxc9S2FcTCOe39+Ip6pcy+XkD9XQOhmpR0OBk
	iAzJcYm2geSm5QmQ7OWUicu4Ej2QLph8ybw==
X-Received: by 2002:a05:690e:1094:10b0:67d:bbf9:11e6 with SMTP id
 956f58d0204a3-67f6ec8bb74mr368911d50.60.1796364140057; Thu, 03 Dec 2026
 22:02:20 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 4 Dec 2026 00:02:19 -0600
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
Date: Fri, 4 Dec 2026 00:02:19 -0600
X-Gm-Features: Aa3M54pbHW0Er8EpUwZlbbwEnkpDeo3F7COEAFDnc33LbOKsMbpSngxu3xM18yk
Message-ID: <CA+gYdc1ge7ohrRCrR32WJVqZfH3UjqFt3c4qQiREgPnpRRNVZw@mail.gmail.com>
Subject: [PATCH v5 1/5] ASoC: amd: yc: stop the shared IRQ before tearing down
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
2.56.1
