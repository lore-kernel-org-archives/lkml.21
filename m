Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798821221;
	b=jM84nbf27ENtuDSm4in8AwQWVsWucMUWiGe9zFkbjWEdZ7C8+fkH/C9tmkKpJzGkDV/7
	 mYvwAVw1GMnqKx0djJ2EVaZihtWGtEbfjm5MnA3EFvvZcOB0DHYErrqzlZ+K0LLZlyeSI
	 PiiZImDWs+ID/KdZJM9MHSbtgZxzZU4xhehSg94igir6kZAhi55RWemxEAtt5BrNItmb5
	 tmK43lbyZRJed1QJhVz0OrRfVYK4Xs3TyLA7NYgRxD7SSuUvhnyapTG6gG86RAhh8itor
	 RxeI1NfNtc94/QAg06fqOElK7q0qAZnw4WoLJ01vBYme/0AeFNb64Fo1ZknbMJCKy2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=NTUXSFlM6Ydeh17/7HmfHF7shNR3kbrA4hpEaM7ox6k=;
	b=hXMSctWNTuc5k0kdWh92WWnhO6O4nFbyDrYDDbRkoCg+duj4sEd+/2dBEHxroFh6Z0Rm
	 JUuJd+F49Nt3ta7dn7Etz+3vtH1r6Qyjt8xLLB3md0R6hkv4Qq7op3Av5EkYEMu0EC+74
	 5MtVdIswD2m11H148RWjBZQIF72Ca1WpWKJmp0+o+8Cv0zg6dr/yZN5GGPUNtpKd/LF2a
	 c24cK3GsdMvJs9bG93ofK28QhYwDcxGmceVXgV6ZcGERQOetK2vzIhbSjA5DzNQG9cQ+i
	 5sC+n04nisiiY231utflswWETGg4FGLHs9RKIFrquSOgfvhTWIPzmryFn9Oe0SvQORQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/iZjG02";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB42606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 16:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB42606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/iZjG02
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso5685575f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 08:33:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798821219; cv=none;
        d=google.com; s=arc-20260327;
        b=hqPB6g4Y10g3w0i+63ENja5B1bkXvpwCGQi9Din16xRdaBqKLIMq3PDYebrw9Y9ah3
         pJBK2uPxf2iOcm0eRBQZCXj9TzPmt7O72LycVqxBvQ1TPe1oQUuGKWo6edAX7phEjcIO
         9u7xtf1t0+FOsTSe57rwwAycPyxzO0C27PUqFhIdn/Rfi+U2gSRT8i/SdNafxfRqe7hZ
         s/Wmmh4DHOSrtuW0aiU6Nkxdf5Yy4XmHf1YxysIFV4C0dYZnOqkTQl2VqHcgVoCJtSVB
         DdUvLZtPFIV6k+dizFiTR0r+nJltSIIqWGbEwNr2YKrfdUYyGiL2kqQMlzzh7dkztemg
         d9Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=NTUXSFlM6Ydeh17/7HmfHF7shNR3kbrA4hpEaM7ox6k=;
        fh=26zUsWar3IzssbrW4A/Es5isLTXGorhT+Cl2KQb5AuE=;
        b=P2zzTZe2NPl54lX45x3gsvWXULwXI5fQLLQYnR7Yu8KRCM3hZLSww3hHjAM9gTzKk+
         HlGJVQ2FZmhcRH+MAK3Z3LAwcYdevXpJ/rwTV71qTKNU3JtAAVKDaYiB3uEtJQyhQjIX
         J3zWKQ9cMq8ypKQ1zgGiuasfxWhrmL7VCHCC5kv0GQe+9E3ff166HNqSXwjKJg9PkVAj
         iv8FRAqrH5Q6r4x9GDWhi+wMnS4MeryrXpbhPBHIYZ7jMUsPBQfVR67xk+cMAhYm5GKr
         Dh2t37PM94P3LMd6hpr4XWMs2UfkVTSeGSi+vZxea+Qxgjrt23MvdMXhhsKLvEQIz47U
         z/GA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821219; x=1799426019; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NTUXSFlM6Ydeh17/7HmfHF7shNR3kbrA4hpEaM7ox6k=;
        b=k/iZjG02oOugMPNw39ja2A3Z86mNcJsEfAAHbN+LoblCOIBDbQHZM50icwSPyIS9pX
         GUwoVTnk8nvL9proxtl+0v4lsxwuPCDxr+FNkubdAoiD2y0QJGIQQQKodLHb3laEwEyF
         Qg2vrk/q4RRhI50EQ3K1oEo6FV6iqfKd3Npukmf8hpSy/IiX5vfl8yEl/yokC0rZNao5
         jIXzGEtSA6kNKWK2uBW4vfpSm8+rEJdwRSJVghyWMm74y9I8hjV3mxPsQASS11H6HDCT
         qSe4C1+0wLYcStloYkAcWPW14/AkNifjhbVKVfKotDm7yede026Ge71gSECDuml4+v4K
         /V/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821219; x=1799426019;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NTUXSFlM6Ydeh17/7HmfHF7shNR3kbrA4hpEaM7ox6k=;
        b=GgYYjl/jmGqv2D5YTs7X+dMJi4Tlu0EUt6WYn5RAts+6kcIFPHlZabGcPWmk47PZM4
         OM1uYbohbEvzA0L3TF9UuaGC67Mw9RKL2OQ5tpYRTkP9MJqeSqFoybcrNDYldp/lYKzz
         i0sqcSjOVqEbD+w4i2oT0lAliK1XlbFzyVJXSYoHauODuKiFI3VmD1g9ZXRJ5wf5gTu3
         C21ps8GRtJ7oR2H+I4EP8H5QuQ+M6jBxBJdAfW9nYfeLVtI1gE/N8LQbMQa7vaJ3QmmA
         rETvuejaYMBab91OduR5VhkC1l76xhwyq8djaraSdPNVJx1gqz2PDrYfUZYHJrMzOixv
         EGHQ==
X-Forwarded-Encrypted: i=1; AL+hErEXIhPLZ7/0xBeEp3N0Hdw55SpRKDtYFdUs2fdwfHp+PBV945X4nmZE7EsC6embVUqrtLhrCAXPIeXwSKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjUxfLp6aOT4xPGKplmx13NyoXjL3oMJRlZl1a3F9mn4D4f4rz
	RFoq73FE5KleHkn0tjEUemE3A0J2rARIB4lLMJFnwfTtRWhEJZF1dfczs0LA451j8AaAmGtmNcJ
	42oAaGdm+0BZfvbhLRHnny2ZMMcqnZ6w=
X-Gm-Gg: AZFdTZeRM1VyXla5+PqMFftdichiSN+tFdQaGuhABsDoXnJdia7spOg4VI19x0RiEN1
	IxEoARzXzRFBKse3/9rWPXabnjJ4QGGR7YL4eJ/WjEJQanPNRGGGaIUDXw28dfvFiQ78XBHCcqQ
	+uiPQOjIrKmmhnWDbhlVydVDbJPjmbQRaB5A9KUolC1Ak/9aCB93VqLnkmablPydUl8BbI2XMtZ
	9x1eO8Fxp9nx6PJh4WMaxeAVScl8KemHsmKsjSQxU+UT1VFyXeiKAlQP5qU/A6mlA2VF/IVyAIC
	CC2UGIdas2CkAAVdrtMGkG1MRiONNljLIkI+pl/qFG21WE9rCzLlkp4Q3DXBXLsrxFRNPmVkuOq
	+7l2b+n6UT+E2xqcAf139LCVWgg8E+Ua+gNrXs467Cjr+MmendfGEy2mtjiRYWAyPNER9ikqcIS
	vs0OemgYceRfo0kA==
X-Received: by 2002:a05:6000:2002:b0:4f1:4fab:1c56 with SMTP id
 ffacd0b85a97d-4f14fab2089mr39529695f8f.21.1798821218846; Fri, 01 Jan 2027
 08:33:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Fatih Karatay <karatayy61@gmail.com>
Date: Fri, 1 Jan 2027 19:33:27 +0300
X-Gm-Features: Aa3M54p4XKLyOwYgoTlL02uLwQtdNODw30pOyl2SGitHCx6mA2bMt3UgXc0w7-w
Message-ID: <CAAuFm2K8ZCas5+Oy6N07bAHsiodh6pzbLdDJyogUxjCMX6i=Cg@mail.gmail.com>
Subject: Re: [PATCH v2] ALSA: hda/conexant: Fix speaker and headphone on
 Huawei MateBook 16s
To: christophm30@gmail.com
Cc: tiwai@suse.com, perex@perex.cz, xiedada@xiedada.net, qbarabanov@gmail.com, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[In reply to https://lore.kernel.org/linux-sound/20261217194131.6491-1-christophm30@gmail.com/
]

Hi Christoph,

I tested your v2 on my MateBook 16s (CREF-XX, BIOS 1.25, PCI SSID
19e5:3e5f, codec SSID 19e5:3281) and it works.

Setup: Fedora 45, kernel 7.3.11, SOF driver, PipeWire 1.6.12 with the
ALSA UCM profile (Auto-Mute Mode off).  I built the 7.3.11 conexant
driver as an out-of-tree module, with the MateBook 14 fixup
(b57f5571a3e8) and your patch applied.

These all played from the expected output only:

- boot without a headphone, and boot with one plugged in
- plugging and unplugging the headphone
- selecting the speaker while the headphone is plugged in, and going
  back to the headphone
- starting playback again after 30 seconds of silence, with and without
  the headphone
- suspend/resume (s2idle), with and without the headphone

The connection select of pin 0x16, GPIO1 and the EAPD of pin 0x17 in
/proc/asound matched your description in each of these cases.

I did not test snd_hda_intel or a 7.4 kernel.

Tested-by: Fatih Karatay <karatayy61@gmail.com>

I did the listening tests myself.  The test script and this mail were
written with the help of an AI assistant (Claude).

Thanks,
Fatih
