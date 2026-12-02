Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796243031;
	b=zX+ftCO27OeYQosyEEAxUUKhCTEWoflLy68y1L6eu1pc6cDfdaFotf9aN1sY1o73ahgx
	 cuXTpmV8z4j5lyB0jgoKgN8wypUyFsSorsf6tBoiBUxMIbQP70yc+bmL6xslUoJU+J+F1
	 Hu2eGOjGPk3JUAWBlYSq7hcOzEQ9LzlcOpaDObTycl9VANlv2Yv+DkM++BeQMnpka68WD
	 8QZ2w51puNmKIfiwzGQZgafXECglRfR00a0k77fwNVu8bUcw+GaKqgvV+RkJDbNspWMzW
	 5ofFGJ2isAHms/PGHdmUVPCeLtoPz0AN20dgnBftfuYFAtaCLwgUEwF6DGK1XuwZywg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=dvt3RtkxQKF+GmHTBmRH6GDeVtNOPeZ1SNRrk3ZZJgQ=;
	b=MXnUvp+YPhCZMXzwNo/2z0LMcJg3cM02+9fT7j/3WEsdUe/wjh+/tHsTJ3XmTWSkfw1o
	 rsz8sbYe7+wvu1ZpaAiHkjfaqJvw5uN1HInZB3oHp3wYTRM6cHChJsqwMZyzlkSOtipjX
	 wDGDXZaxiHym/GqIAmYipguNfWSg3rDOZa+j+oWznbmMaYTVUuB9v4jPDUjbgWI6r4p2m
	 d3KRhV9HvMkKj59w5IDF3VwOhQEBtqwER7vTMEDJzKb5On954SYitgqIKvAOME+EtMEGA
	 lflIB4ajDeOP8j1mgRmpONA2eHi5boZKmEI2wckLvNaU4vXnoMUHGggCUyCjp7xu3Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxXjJN0w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F06D606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F06D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxXjJN0w
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4e04eda5aso101939267b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:23:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796243030; cv=none;
        d=google.com; s=arc-20260327;
        b=UUPN+zdBmSnKAi836MgfeZlayxxUTcjsiiSe4AER9YIQKVeRz4sVO1g7VbR8gwXFYp
         EreB9TGNwQg57E95jPSPV89/LcvQUx3oL9FTBHWeG2bAZYzc8mQduebdzqyzxWucYSV5
         SzAZCEszjsWPUDa7BSVUpCQpAmMJP5KtqgOdcyDD57+8bdQQjBhlkRPxBXoT/KSTwiZs
         OHguHmNzp1zJI3/NggLJCandOcNkF6RrgJQvZWem1CSlBjNQd6HTAN0aTdLM407LhFG0
         0gH1RhlLyPGa2qZdLwNQJhkfbnLyEyaYg+4cpdtZyyxOOrcAqsnajGqhOKU8Nr8HpPZn
         fgDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=dvt3RtkxQKF+GmHTBmRH6GDeVtNOPeZ1SNRrk3ZZJgQ=;
        fh=DWEHvnknf6DRSvEgS/K5XOefWGNUQ7C9Z1i1/j6l0LY=;
        b=GhKbfub9TPHzOpzmHjF1oQRhuOlvQ2qOtinXkjAFjxSIcF3KTck0yTZJmbUE8sVpnM
         tfLgX22P+anUk+CPLHd0N2qDcLJPjEllpAwU/NL7KfKrUZ2C1a6ELRC/pAsQ9byOKDDh
         CwHy2/u5zGYGsg4uoU5AbhHlWVX+eCzeVDIgN2tmNftUno3HwNSzMlzpd4jUc4XosEs0
         /vY/dxLwsnfWeVH4+bu2mzNSoxxuCFVmSLMgMXEqHiap9ykvi9l25Gb2CfxbHHCIcnFX
         wzF71e64V482AxdL1pU9mqik9WZbJYQZIgYhjyvDBTR//GOQPwPKB2oKN9HEX1rDV4aS
         pzJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243030; x=1796847830; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dvt3RtkxQKF+GmHTBmRH6GDeVtNOPeZ1SNRrk3ZZJgQ=;
        b=bxXjJN0wj51O12tC2/tOX0BqyYhbhEsDSv/JlIuBbvkltC722n8Ej+9AHtsNwrPysm
         aI33CkVEhnDbbvoi6ppFWYvmUl/2nndZ7Xq/UtD4EMa/r+rmG/db7N2617CKf18RkAbf
         07hAgJsNr2vGQZn3XZF08SDctDXwvaDoFtcAqXgz+ZcJaWLM8FJj1p3ApaCnhfncH5Jz
         K78HvN3g1Y1FRy2jH/ohI9hbcW8RO7+yS0Dp6Q9TPNduvZ6XNIjw62pe3dixGpzg84Eg
         L5BvLY73raJRNBMiqXF3zr9cn4XczbTEva+b7dEfqXdLRozSh09IYTUFq7UfZXTBlnU/
         K6Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243030; x=1796847830;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dvt3RtkxQKF+GmHTBmRH6GDeVtNOPeZ1SNRrk3ZZJgQ=;
        b=Ug+RAz2CJhMI29L2QnTYUrHI8DGSKn2ZvZ6CPo/Gtmb1OY+i3+8rRe9gnUhNbRAjRO
         BqjyclT4dhb9dQcv0Bvsn8NILZto7yhmq4vKsbELQSwL6i8VZ9qJT7E0FmgEkWhZDAe3
         Wm7wgbl/MUm9h3gPiFdq2hn187xoQLWQaPiHpPPJB+w0QOiroc1N1XQD6zMTxi/lw/4x
         yVYHO+7VnJzC8zX8XVY07/ZAvyXftlelwK4ZrqRXvScDvl9OWZgw/YK0UUZjDbJfEKAF
         HD0+XWVkZGKT18WMVbKuPWtJy//N9aIJca/y/qzlCIhFV/9C3Kf24kxe2sA2XuYqRc5I
         VzSw==
X-Forwarded-Encrypted: i=1; AL+hErGmO9KU90a5MaoTJpRoEIXAKLtgrjfisTI1n6wpyI6haOwKroMhMnwWxppKIt/aZCIav7QLiM+1bg4XdG4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AUYyItHHhQ8gth8JfKBrnbuh8NNDec8xcpJzWbaUV4fEacLhh
	BfXxThUdgD9szY2w0odvMHFBvaG+tfOBqDpAWOJ3ZoTZ6kuO4zVldBm+TbjoCDWUBzcwKV1GvfV
	KZSNRoJPifjqmjpIN67gSIMeDxLxYkkU=
X-Gm-Gg: AZFdTZdC8jB60xwVkSc/nPiWwKofyigvbh78e/mPh/AmuKjp8zfbemrDn+6NAeAP0Li
	uvGbm+IRzAF+QZ6ISzvO0nOWd4okEyFzvfi1H1vqTPARS8fUth0NtC8T3w8Y0JyeDwaKMikE9Q5
	MqCr2LRZe+I+1uGPrDHPOxOKZOvWTDXZnomknOfj3pT/IkwFNMiIAY0Kc3PEP9OV4PQ7w6qZ5Wp
	WccO0gUBPIqijD0E94aG8AvPAqaWBB3Cz8CHdKNrK5uKD5vrpw+dD076ufMmgties40Cuc+oaPo
	0WaooEx69lG9VxR7UjqKhRuGiZb/dqs/Etj8lZ7uRehgxhK/v+58LMF05bMzFZkO0eSfYxt1g46
	naNFAZD0yxXORN2nT1p3hVqhMPpH6t0eaPEoL
X-Received: by 2002:a05:690c:dc6:b0:8b4:c9b1:ba6b with SMTP id
 00721157ae682-8b52049a0e9mr219018387b3.23.1796243030235; Wed, 02 Dec 2026
 12:23:50 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:23:49 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
In-Reply-To: <ce2dbd65-e3cd-4b22-a3b6-e0bee23341e4@kernel.org>
References: <ce2dbd65-e3cd-4b22-a3b6-e0bee23341e4@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:23:49 -0600
X-Gm-Features: Aa3M54qnRaR1ghZeZrrp-ZnIWp8oqEkdmzM4O30heJEreaohCbbEmKWtiqurzb0
Message-ID: <CA+gYdc02a2XCdQV7E2xTp1prRgEKQ5c5tmtwiLQbePdNk83GUA@mail.gmail.com>
Subject: Re: [PATCH 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Mario Limonciello <superm1@kernel.org>
Cc: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mario,

Thanks for the pointer.  I read f0430838 and checked it on this platform.

The fix is already in the kernel I tested (7.3.6-arch1-2 carries it via
stable: pci_pm_init() calls acpi_pci_set_power_state() and
pci_set_full_power_state() as in the patch).  With it present, the ACP
function 0000:06:00.5 still behaves the same:

- 06:00.5 and 06:00.6 both report NoSoftRst+, so D3hot->D0 does not
  reset them;
- BAR0 stays at 0xfc580000 across pci_enable_device();
- acp6x_init() completes without the PGFSM timeout that a lost BAR
  would cause.

So the BAR-loss path does not look like what we are hitting here.

While checking this I also found that an earlier observation of mine was
wrong: the claim that the ACP block reads 0xffffffff when unused came
from /dev/mem reads.  Those return 0xffffffff for these MMIO ranges
regardless of device state - a known-good HDA register reads the same -
so it should be dropped from the analysis.

The reason the function should not be initialized is not its power
state: nothing consumes it (no consumer in ACPI, _WOV is a template that
always returns 1 on this board, the machine list does not match).
Initializing it and then gating the shared audio clock in acp6x_deinit()
is when HDA reports CORB timeouts.

Note that this v1 thread was delivered split: the submission path
rewrote the cover's Message-ID, so the patches do not thread under it.
I reposted the series as v2:

  https://lore.kernel.org/all/CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com/

Please review v2 instead of this thread.

Thanks,
MuXian
