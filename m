Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242640;
	b=tW/QTkphQnrTYkE+AYx87cqRwJXhp62vNbjLznBe44vlNINiFZlPKjCHm3CTnb8vw18K
	 xKcqQus3TgT+ZEFdAsJR7tb9n3LD9fl6Jcgdf+6rShOdHHV5Bs2ggw1zm46J0DsacQrXh
	 HPdq4kNA5ObBkV2Q/Mnxi2s92IGp/k+8k8bkuS6C6CPP4ZZINGn1xP0azHbcUfygJXpnV
	 +qg1aoQlZNLusSaCqpS0Fsy9FqSDzgnQU7wOc2YVCOb/CrNKhfeka5ssSZxXIvFPms7Xf
	 qcho9X66b++co/S6Z6qm1aD3AGrJHvKU6Mon5GG9YzPO1PDkLKo/yPkaEQkEvtdeCZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Fp9KTdoSTD9QnJhApU6Cn3Tc1NYrfkVHyb/OqWrZJG4=;
	b=40KxPFmeDSIPEd6nRbRMnVUR9X9shVYHmovUMsER6io+NrDz4/Brb3FsWk7JS9SnbY66
	 Fn3e/B7v+DQ4FVhxEsaj4je4kwV12sKqi50yO4sZXzpgLvG/YVU4o9ZrXe0gwsl8dlVUF
	 OVnsc33Jr9NJ48xt/+G8J4AAkFRg4Lus74V/ngGzsF768/b3cmh1gWhdrHalA5lebE9AJ
	 lXsWSa/0U3mJRwCq4zGNM6L93MrAOCtEbIu4c8SyW7Ce8ffbY/fsPEfyusRPGBqBADJgE
	 eVvbuFrHsl3Qv9NgFRdJnzj29OIe86kOJ58AIxqkpWKxrt2aV/CmwVdkQhu/apvxwVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwuHjgFY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F022E606A682
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F022E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwuHjgFY
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b30cbfa628so100533067b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:17:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242639; cv=none;
        d=google.com; s=arc-20260327;
        b=jSW+4WYmYpcwmiyvT1RnWr5d3DIrYfgl93aLWpk2vLdB/JqY80cvbASRHWOwcb1Jac
         S6hVtQzTufKpsErQGrgXy8y3mjoIgxks4fqTaX0TD8vuGpso4M54GBI88j5qel0Ztt2d
         ncU6ZpqLE9ywdm1a04oH1eh02avSJi3Jx3Z26HaBU3EakihZVHCbuB1gqtwom+AE78N0
         Y1WBFzGUU3ZhgfEncCAd46A3CkZcT9pfypvIg60J2FseQNYWlmRxd545S2xET3J4n+PM
         z7FgEDU/ujgv3kG6BZ29ITW07ZEQhGrncy5/7ZG4OKIK+ExF0Qr2ThjQQUFYVCq6aedj
         qXlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Fp9KTdoSTD9QnJhApU6Cn3Tc1NYrfkVHyb/OqWrZJG4=;
        fh=WeMZbNZB8j3Nu5ByVSExePfHbh05yaQZxr6wUAtVW0E=;
        b=sQrhLB3GghbXRKo8aSe/njloTdTPdBFAHdVbo5usi49GgU8erKTjK6hcO0A0Y76DiM
         y1jZEMF71uZzDmvim1RnvgEHes/BPw3xTPpS1OiFkgyxeWNW3CT4tIpVReh3h5j4HFlc
         E0KlrsZGj1jOA8teEjRJ5573khqUj06JGeKj73Vbchdb/6+arm/DXGQhs394fhWH02Ff
         sv8XnaIu5CNzGwovZ0RTaBsi9w0eKaaU3aQGVZj6FLN1X6ql864x7bw1mXBl71BH3gRM
         VR5KZw8aJNsyOBk7zbr0NzEha8n4jA0i3zsEjEXrMO3nTyMwsmvd7m4ao/+WcHoonaPY
         rXQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242639; x=1796847439; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fp9KTdoSTD9QnJhApU6Cn3Tc1NYrfkVHyb/OqWrZJG4=;
        b=hwuHjgFYQgDAEQgxhvMpM0jA95czyvZBisZgC/OQ1KkNVeQjDIgoqHcCDwOHwlvkG9
         JVdkvoK+ldC74Wu3LfRoqAkmsx30HKgOtXl5wivi9aVOpljTZ1EuL8ECs0a9+0SNagam
         QorYsbN/K84occW1KEuShr3STPHRUUrECa0fU8tx3ojzOR6gNzhzHwKHDsNVrvLnurD8
         yeJ2At2vcH1VkFz48NmMb7AZWB1i8C5u/KN9RVM7i85Gy34LFQT1obQBRPbSYuBbLJFi
         kI3ti4A1M5sjQBkcEjiC39G7Jd3yzZ2UdulGOm5Ln8JwzY4BbEbBEjgo80IYa14zoPFX
         6Z2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242639; x=1796847439;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fp9KTdoSTD9QnJhApU6Cn3Tc1NYrfkVHyb/OqWrZJG4=;
        b=Y2D2Qpd1hnTYnuFZeVdSLtYV/HZm7uN2ba1dhYyfUKE1eNC/WJHQcNXEp10Gi3MdqP
         Mukzl7W9LlinaVm2KJCjh1DtK21s3b15PLcUA2o6bR2LItcuIm+vM4nWm4nO6XhgPf3b
         hNAUH2DGkJa/j7//4GMn/7ukDh3G61ZoLRhV/wgkFVtjM1/Ayi2tpf5m+oxb5gybbitx
         FwXCEhGtlkdK/5lQL0nImhP2ReZOqXC8cUAm7lav95WvO4/bTaPAEF6M9CIksWg39/u+
         y0YhoHaXCS6RMAAQSgGBWryAgZY3JjmNN5pDi+iKFw32o74wQ23v1G7sOwnKp/ieT0Ci
         JhPA==
X-Forwarded-Encrypted: i=1; AL+hErGb/SL0Ra+VIePAj1N1XNmqGf8IT5QWcaQz6lYcdgHq7db/8Nd2UpWA7su5njsAzJSQD1gm5WPoZQ0E6zA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5jkMPn2PemdEX5X9M6EblwI1U8dd0Ib4BSjvDjhf8QYtqyu8A
	FD6XeEfSsPqt/7mszk8IQRxWuLT8qgaezxDuL8Z/eiUdVImdbthN2xRcZWRKzovJMalZPFP4bW+
	12CSwuT/etcPLqYtI8in/gLiblXk3b7c=
X-Gm-Gg: AZFdTZe5NvanCcibjTWqvoRKSHrrSViMWblTyjX2gk7qyVE8i1TXDGx+B8JbF/XUZZc
	J/VgV096UN8/belVrSv8N/GgaXh0SNyVj+Hq4yrJCuzZrenTYC2SWMFr7tq66/KYQlMtCwp8sth
	NNqrF3Fg0npWKsh9bceKJbHL57TT7BIZ51AVxgeGpXpDq/ldnuVWkHY7sZRzys1M5ru6gddfNQV
	wPX+QjkeCcqM+LhvTsGXHasAvjfV6vtYhmWZ6cYrk9czcm8pYAGF4d8zHDS4R3qllUhgrjzsYf5
	2NiFFDCeThHzcai6+YjzDupxhuM5zdEPYBsoZe0lACv2NFxpfA8YZoiRv3RdhWVAUK32sbGt3vm
	rCFBAsOE7+1Rlk5nqeGduDD4GEbwhXTKyyDhr
X-Received: by 2002:a05:690c:6e89:b0:8b4:c615:62fa with SMTP id
 00721157ae682-8b52051c963mr169863347b3.61.1796242638973; Wed, 02 Dec 2026
 12:17:18 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:17:17 -0600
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
Date: Wed, 2 Dec 2026 14:17:17 -0600
X-Gm-Features: Aa3M54qPqB8Md1tjUiK1ZbYnpGbh76Mc-cBsgUhPn7bAGhmwaeejJ7reL6RGLIk
Message-ID: <CA+gYdc2omaR1ajhfNyRq-2izzhN2_AxEFq6rJ2VmJ7M6rS+J9w@mail.gmail.com>
Subject: [PATCH v2 4/5] ASoC: amd: yc: refuse the ACP function when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>, MuXian Chen <a18165943161@gmail.com>
Content-Type: text/plain; charset="UTF-8"

An ACP6x function is present on every Yellow Carp platform, including
boards where nothing is wired behind it: no DMIC array, no I2S codec
and no SoundWire peripheral.  Firmware does not say so.  The ACPI node
carries no consumer description, and the _WOV method on some boards is
a template that unconditionally returns 1, so the driver cannot tell
"present" from "used".

Binding the function on such a board has no upside and a real cost: the
probe path runs acp6x_init() and the runtime suspend path then gates the
audio clock (ACP_CLKMUX_SEL = 0) in acp6x_deinit().  The ACP block
shares that clock domain with the HDA controller on the same PCI
segment, and HDA can end up with

  snd_hda_intel 0000:06:00.6: CORB reset timeout#2, CORBRP = 65535

sometimes without recovering.  This is the regression analysed in the
work item below.

Refuse the device instead, so that nothing is enabled, mapped or
initialized and no register in the shared clock domain is written.  The
PCI core suspends the function after the failed probe, which leaves it
in the state firmware configured.  Boards in the list keep binding and
registering the DMIC card as before.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/5529
Tested on a MECHREVO JIAOLONG (rev 0x62): two s2idle cycles, no CORB
errors, onboard HDA and playback unaffected.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index 6398c22d938c..e2075f7e771b 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -174,6 +174,16 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		return -ENODEV;
 	}
 	has_dmic = snd_acp6x_platform_has_dmic(pci);
+	if (!has_dmic) {
+		/*
+		 * Nothing consumes the ACP on this board: no DMIC array, no
+		 * I2S codec, no SoundWire peripheral.  Binding the function
+		 * would only invite acp6x_init() and the shared clock gating
+		 * in acp6x_deinit(), so decline the device instead.
+		 */
+		dev_info(&pci->dev, "no ACP consumer, not binding\n");
+		return -ENODEV;
+	}

 	if (pci_enable_device(pci)) {
 		dev_err(&pci->dev, "pci_enable_device failed\n");
-- 
2.56.1
