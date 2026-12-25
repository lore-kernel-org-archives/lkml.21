Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186419;
	b=c7oCyrPmof4xHhpd+h6j86H/+tOhI0ITZFE8MqXBhtny2KblK+h8jYZaFIiqxHedj41y
	 vmmFCskvseLeZHGogtOnNzbVSXSjXQNiV+NYZd7G+161F8Mv0Q2AHv7/MWQ2dEIC3zQmH
	 bG9c9T31EHM5jey/vbxUWuyeuQ8HiuNfVRoVueUfEsG2bzYCkz8oALm0DUNrgt83NWHiW
	 7ej3tJMfw7GQb0/ym2gmoRkS31sekmdPo0hIIjOrm1+5MF9ffTwEIOkf8zkS2Oshe9oaN
	 QbVcM58MNUlRI8QISLAgqpyjGvBbR3TtPJtb6h5bypcl92gnDNCj29de/2ue4L155WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5wyugCBpo8w0ar+PrR1dbp4KbGemU1NhiZjdXVk+HOA=;
	b=ThQY9ht8smchvmuuroPP4fMd4ET5Ig+7m4SdOPoBiTjvgwVsrg/dc1PfPCd1AOlp0wur
	 UYaFDC3yBn6I40OGZlz0l3vtkS8/Zw2sIKWAt4ZoOW2fIVFpldDLIBdhm0eedEa7qnwUT
	 69cKwqdemmVUvuyOd3uEODXGMe2km4cOD9kppjLogRCc+Q9nEIEH1Zlf4CZzm6ptU2Atl
	 ec2qSGYsU12w3rYeBE5HalFxyTFqSlVdKOzDDn3HnCetffOhzZR/suQCzo+NJNENInync
	 PZxJxnWUQNTOZQMNnOEqo+Qza1XMzH50Wy6OexCKAz3DzZhYRVxYgM9xGIVoVaFnu5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcpVtoTr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B520F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B520F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcpVtoTr
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b90d6e5074so31754657b3.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:13:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798186418; cv=none;
        d=google.com; s=arc-20260327;
        b=Qdz6IwkbImH2sE6izueFmag55KvV5cK2s+8BtfEXfeJdBrcU1zdEz4fRJmQqwHkSL5
         lRHO1myfsJiR25HqXA55vABIZhxrUn/5L+BfAu6y2ki+hAIRGIyCs9ReQlA4hc2s1HYc
         vjRvN3oLyJVanx5kPFdkwStaZiCZvywyK/zZhOqjbZYsjlVaLH5nA2sxbrT/7uNxqPRW
         uIAsrT8D2/Ihy9yjsM0szML1huKf5N2AkPGmAdz+3W5tJfbEOA0nVVoXYIyVjFjv9MWx
         GZaXGVgMav1dWbuNeJvtkqeLD6quV820SvTgqIDDHkniua1m3iKBanAbgtdCdiYeXGex
         BneQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=5wyugCBpo8w0ar+PrR1dbp4KbGemU1NhiZjdXVk+HOA=;
        fh=18OZcESSrEJGK9LkviPgS+vABVuvc9ZQJXzLXWtXMd0=;
        b=NwRc13QZGJLAoIFkPQHY1HgpY+o8DGMM5u/b7k++GoTmXUMsgWNgXYVCtAfS01qm42
         XWSRYyN6l3XCOW2NbgFEJP13NYl1z4elCy9PhLoMbDKiaa9DtoM9XZmAgzstkSdR3JXt
         /0R23NMoIAB0pmYvzXIlLrv3Q3Q2WmZgN/2lwHyOzRv91t0su7eFYstPKxHdjXBiKGpp
         zaRwr1Sg8U/wg67ry2fIVw28oilSEqzR5BobY7IZYWi3fH3Oe/symzfUUT0Ou4S+yVaS
         fpMlwaErwFGNEbbP/7VbMoC+GAmQWxgqky7m3/r4qBl3uRYkX4fuewaI9nGO9R1DiOrv
         ywrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186418; x=1798791218; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5wyugCBpo8w0ar+PrR1dbp4KbGemU1NhiZjdXVk+HOA=;
        b=VcpVtoTrjFQCAF5k7+jjVviZZTrG/+qmuY2qFqzqP1FskkQRnb+yZztLEe9Br5mqqM
         CBdf2nnNI5TQrVsLm8Aw4+fVmUsRoDIfgkucY/OBgK1eEQ2+fR0P2gvr9lhkNtfJdC1O
         HNdbshTCdRMLjpvUMcV+cbM3Bpzdy48iS7AXc9CoQ1uLbWQG8ebcZXxkbr08IEVXAIOM
         0f59MEqgQBFRPJ0ZMZEEMr/856zS6zDCHmW3sV6ivmuKntfKvKINssyS8bTkyEyPtxDR
         pbgZp4bGTWU3TbWpa3Mt6naRAZFiYXB3NsHBvRkr/kxXr6xdOCDGdCCtr9rittAXjQyl
         xeIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186418; x=1798791218;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5wyugCBpo8w0ar+PrR1dbp4KbGemU1NhiZjdXVk+HOA=;
        b=RBJUuRlEaOJFTB1S4AKwFBGYGzyfR3C9NJTdTdkqsvoM0XkgdapwYjGQR4z6ssj1tj
         hefgU+Mysf+SJeJwEDu7Wdx64jew0DuoQDCCE4yb1osO7AWcRpoHtxvBjzlkpAn5EPl9
         GyvRkeYoRAbb0HvN4nLrvZzkoB09dCOpaAXY78L9WcIIdTW6xzfRdlryczuqee6G9i6E
         fR3yugwbPmQCoYKEbXYXSRGu+WZwz7QmxQPPXJ5KnTeoW414zpFqd8EH5uTuKi+J/3ii
         6Q8iwW6a4XCWtrCXD0V7/SEWctTLcdoeMTEg1IYcCuJAI1SYrEuErkHD3Pt9/hW2C8h4
         vvAA==
X-Forwarded-Encrypted: i=1; AL+hErH7XFrX3iQQhobgsokTU42znAjUdDLEEP2KCYIyu8DkoWCqgmuLCbWMP8meQ5u2cuLe4hK/iIgsdyv5KiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXe7mWe7+muCylPRYblsf2mIAuNCuuhg+4EvnStvsT4bazjcfG
	XiK1K2YuSvWi+6CXsar4ZjNMO/g0XOjANDTyxOZ2kxyDIB99NfBOuSdKLManKoq2AOVwaUaCeru
	XipoTzudcbVlB0h8SPegvADNRQZwXKJo=
X-Gm-Gg: AZFdTZdXqDKyYO1sz25oo0e0gT0dl3kn4f44DR/Kkp2YoXfivhv73LLbc5BOmOIjn6t
	8kUUmDJwt4kTPepYX407Qhz33EYnoffGQ+dvjk5v2P+y4PiTivxiIu/hcjIj77aZysIl+3GaXtl
	6E1+zbiKNivsC1/JsIg7BgkCGhfZFGbJvyfGEc9q7kn4WqXlNQprZbckHefYAEhTQ/vY+OjRXEM
	9iYOqmqs5C89NgAZhjPdtd43gaJUaXaJqqsE9bEvCvzTr1+VgWzitbhxC5ahWlo1e4Zlnplpw1q
	Ym3jaq1+DQ6c7X1rHFUA3Ck0LWSbxPP/r+INufjIM/nQPYBKsHDqjIiuCcTZqdvrwcmz2AFb8bb
	qIuRP+D48X+9NFpGKfdEwLH0UttOPwwAZlt5MnIDvhDJvjsSnRgbjsvxn31E=
X-Received: by 2002:a05:690c:28f:b0:8b8:ffbc:a49e with SMTP id
 00721157ae682-8b9192db873mr31466387b3.92.1798186417848; Fri, 25 Dec 2026
 00:13:37 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 00:13:36 -0800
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
Date: Fri, 25 Dec 2026 00:13:36 -0800
X-Gm-Features: Aa3M54rUXU7sNqd5puzUrBbrZYzpxlNfhWuqlQZxJtIbmNGLD0k5umNafA7wB1A
Message-ID: <CA+gYdc2jyUmcZOuqYWmY4i0HpS-_5kO20LPVCjhWWxCOcEx-Fg@mail.gmail.com>
Subject: [PATCH v6 5/5] ASoC: amd: yc: allow forcing the ACP DMIC decision
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Board detection can be wrong in both directions: a board may wire the
DMIC without being listed, and a listed board may have it disabled in
firmware.  Follow the snd-intel-dspcfg.dsp_driver convention and add a
read-only module parameter so the decision can be overridden from the
kernel command line or modprobe.d:

  snd_pci_acp6x.dmic=0  auto (default)
  snd_pci_acp6x.dmic=1  force the DMIC path on
  snd_pci_acp6x.dmic=2  force it off

The override is applied inside snd_acp6x_platform_has_dmic(), so the
flag handed to the machine driver already reflects it.  Forcing it on
initializes a block that shares its clock domain with HDA; that is the
caller's choice and may break HDA on boards that do not wire it.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/acp6x-quirks.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-quirks.c b/sound/soc/amd/yc/acp6x-quirks.c
index 0849df36aea9..588ce5ebfbb9 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -18,6 +18,17 @@

 #include "acp6x.h"

+enum acp6x_dmic_mode {
+	ACP6X_DMIC_AUTO = 0,
+	ACP6X_DMIC_ON,
+	ACP6X_DMIC_OFF,
+	ACP6X_DMIC_LAST = ACP6X_DMIC_OFF,
+};
+
+static int dmic;
+module_param(dmic, int, 0444);
+MODULE_PARM_DESC(dmic, "Force the ACP DMIC path (0=auto, 1=on, 2=off)");
+
 static const struct dmi_system_id yc_acp_quirk_table[] = {
 	{
 		.matches = {
@@ -894,6 +905,9 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)
 	const union acpi_object *obj;
 	acpi_integer wov;

+	if (dmic > ACP6X_DMIC_AUTO && dmic <= ACP6X_DMIC_LAST)
+		return dmic == ACP6X_DMIC_ON;
+
 	if (!ACPI_HANDLE(&pci->dev) ||
 	    acpi_evaluate_integer(ACPI_HANDLE(&pci->dev), "_WOV", NULL, &wov) ||
 	    !wov)
-- 
2.98.0
