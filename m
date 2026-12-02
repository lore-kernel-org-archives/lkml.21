Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242250;
	b=2CWR/QTHh0okyzK6ujkUi4ozU1XTVPnxRSNN1lRUOuZW5dVF+pH+WaD1QhpIsK0jYNUv
	 7yjy6sG90duBmU/0rytyAcRP944qQOnqpIUUG0LBA9m8btznP2nEeK7ekR541U3lH+M6z
	 Uirgm0hidQ800nWc3FsOVspSePg8M3ktU5fWoOqtW/xzQgch2/DcrNkbvEUurLbuPRK+6
	 gWLrsqVEO+tLAiDyXGWP7yH1TXWw1/AGlg0b1qW/khi3B7tzIl5wGlhWDNuBxobYIU7Dd
	 pj2gMUd9qEdXrrYFlDIdU79NyCvDiDiTWFihR40FuH4akGo4865m3ApRBN69FqZiGfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tC5SXTNQbIU5RYr2OAfeEzN92ta/GEFqRGolJ1hGRto=;
	b=HqFioT5bSwrZd1c2+ATC9uMWJ2ovadPZJoA0XOOJPYOeypZTU0N2VgvHCmAA4VsiAiAR
	 SSgTtCFBvkS9MVa/E4hl3nl/e3NG+CxBewNPQTp8yKfIFJWWwym8oAAhdsCN3DDMtRbPh
	 f9KxblS19w7Ymd7V9DbU4sv8TlsHA7uv07jIozH6WDM10Ksq2znvGI8PkJgc0u/NLwGGC
	 5kzen23XzJ9IGo2xQNQ1mKWW2YxYRQs5LEZ3UkTSBUVHnTxOINt7MixaYfEsci2CPeMW/
	 Rk+ogZClf/SjIHWSrUEMT2Us5MJo0bGv7qkZVIgxBeJF6ilLvYxp/GlGNuvJWtH6pwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Au8WMuZk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A845B606A69B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A845B606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Au8WMuZk
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4c2da74c0so89137967b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:10:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242249; cv=none;
        d=google.com; s=arc-20260327;
        b=AhHiXt7RvJC60/T3CZTjOnHSLI79h2sp9j1ouAQbzs7ZcgHtJjmgffompu0p19Igj3
         gnlm81lJ7B6vj2XR03dTdxcnkhNi6F8PpBNGyIedzUBEqkEZMmpxxiLuQPx2u1Yv+rE3
         nZNmIDIVbVnPKW9hURy5jDfoEFpGYGrzKU5+9cezrJs46e0kVXDECkG3wKJzPg0JgkgP
         Z6BjDoi1QBw7nz7qg8dikGgJsw3xDfnj8Hcv92T/gMwgss+oXt+/1z3EHZEZPhXOwOFe
         jWZ7h/hwDTDqmaCe8X/UTD4qhRoW+pPCGhQ5/a9NziEb02KOzK96HhmnU54utj6VL6FU
         L11g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=tC5SXTNQbIU5RYr2OAfeEzN92ta/GEFqRGolJ1hGRto=;
        fh=e4MwU+BFhXy0H3Yugbfq9XeZiJIJLb0MC1AGusd4lzU=;
        b=TNjSZ1HFxpnMdPKboIyIS3oaBIsIfkTnnak7lk3YGtU4oTtPNDTQXwmAoBbPuk7zeW
         3i9JBstJCEkdZseauoU8euaSk+iHsIiJTW6cCC/RYrA4lv5sJaiR7JxZS4LqrX5hMKAr
         uZJcbdI8wPJfY44ldwz/coPQE3mFFJt9EZIDXW4+31RiuWzNebPlEazN6Tl4cCpL6Nde
         3i0J7qf4ylITvmFFylkpNPxc7JbGaI1hAgR09M+SVdngSivthwsio3gQ5MdpllMvEAvN
         Bb0U+OiuUc/piXzKWM3FgjXE0Ubj/HXJ3PzlTo8qyh8v48xDiwuly6/7Krq0OGPEM+3r
         Z63g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242249; x=1796847049; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tC5SXTNQbIU5RYr2OAfeEzN92ta/GEFqRGolJ1hGRto=;
        b=Au8WMuZk20J9TVSKEK+lLYUNxCjANNWx3ozPUt5p82uLBA+Kg8kcdkJtjSxxxxiCy+
         LCPgv45TweGDX9dOY0Kbp6K6GmvnrQzL69FYXOf33t4+wz7XSoOxWuMAFWlTd5YRLTlr
         HRVbF6VvS+ADfM26LLPV7ie/PPVBM8yalATUh8fsznkpiB8eu7clklUYI6ZNAH4XRz9C
         j0OU4qRC6wuTjK56wZVGvZMEyJnF/TTZXjChgOlTvo5VXjs49TfFgEG5rTzTaO/+A9to
         RSPTgJQL9ZVTsl5+NwpANiG9H3LQDba7bgwDJoXd6flj4MCtcQFiPuM3VyT9i1o1804e
         DrjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242249; x=1796847049;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tC5SXTNQbIU5RYr2OAfeEzN92ta/GEFqRGolJ1hGRto=;
        b=raYLnMdlogA0+j3bT3z+n+07ayc5UIgF6PKYJAhZELFfdCl9R8MvGAEAs3gQa61G3I
         D+vdaIPs13Lq8nqP/UlmsqxTxEruwqPpmKXlIGQGFqVqCmMJi9JoKZvjJQA3cMtGNRur
         AaWHos0eInQ64LNwXVzSuGNG2eFreF2EEssguYnVX7bHOwL2zvhxxwL1GeiHJpnK9X2O
         Ilfr1C5RbC9TZ5omDACMGP69xfWolWaa1QhrLU+tpTnPdwvdxN02bRoi4ImVV09V+OFW
         oKvEip/LffVJO9pxD7auCobZao28V9jJymdD4u8uTxpHBv2d0S+LK86kr2zG9EWAUW22
         p4Hw==
X-Forwarded-Encrypted: i=1; AL+hErFdLwyKjZ/EgOlzQhfu0eCRg+4n1lNuSAYMNqE0DhALeoNR34YLDn5QVDWJU65tdfRuhiFoY64hNwXW5Ys=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hfA+iVUqL1OfMSkdGLo/zPinw5bpk5kKGvG7Pr20Xxgxq+X0i
	AgV7b1eSm0eLRc9VSiPMNTJz0B18YYfd4bi/Cf2NiTnQb8oG2LC9NvanM8NzyIFQNWQCbvKVmeJ
	dbx6GjKzfwL+1/88PxgML1YfRIfbsszs=
X-Gm-Gg: AZFdTZfRpXSqt39OWqvzBqlKpreRcZQgxazpwpzLL63uC0lB4B6BjJbmaSoq5xB2KJV
	/iLqmAd70YsmtUa0+2fCEIsCeqv5fwyj2trjahvvDpWkKOqw31Qq2s/g/qykgWwvuhPnx80rhy5
	1jK0eoYxO1RTLZ801KhIxkZm0zVXXJl7GYhXHfSxZrICNNyzk5bo0KTvUy2LZfkOXv5APqXDcSY
	hHDI+ImmyiUeOPqIqSLN+bWbDkkbWk0w5EkVlwfmOxrhnSLE6ElIlZlq+IMw7ri454hqSDytuwD
	frgmUpoc1mpHdNU7uUpP0iKCf3rY6BCli4rwQcuaBkHtmNPfcV74X12rPLjmJis15zA/SA8sVWd
	oLjXtT5BFFYmZ+QWIoeiJpIvZb9Zi/uPeZiuT
X-Received: by 2002:a05:690c:650c:b0:8b3:37e3:7515 with SMTP id
 00721157ae682-8b52050fe7dmr143349767b3.67.1796242248491; Wed, 02 Dec 2026
 12:10:48 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:10:46 -0600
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
Date: Wed, 2 Dec 2026 14:10:46 -0600
X-Gm-Features: Aa3M54q1Z5RmYuJOskAKvufChZlfvvmoNqKQ1zmaxEAxLx9UkbjeSQ4h4UeMWpM
Message-ID: <CA+gYdc1f2kQTkhwYSee17JCg=Suqj58TH84FhWqrnSbsyvXM9A@mail.gmail.com>
Subject: [PATCH 4/5] ASoC: amd: yc: refuse the ACP function when no DMIC is wired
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
 sound/soc/amd/yc/pci-acp6x.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index 6398c22d938c..c59ff1d3c2e6 100644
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
@@ -370,7 +380,6 @@ static void snd_acp6x_remove(struct pci_dev *pci)
 	int ret, index;

 	adata = pci_get_drvdata(pci);
-
 	/* Stop the shared IRQ before the platform devices it dereferences
 	 * are unregistered.
 	 */
-- 
2.56.1
