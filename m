Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798492496;
	b=xq2GIog0KzJbqJjDUmvKUuNdslX5M2KxTxzYwBdPkE/flUTWIyY0y+V5jR106NpYzsMB
	 J5ZQ6/VxQ2yyddCvyDdOmJ5SQfMmbhXG1hG1/fvXvLxgLvpJxZIvR917Pa6Xs0LvfvUfG
	 SYdqRAKfBs9nhivgorqv8pCU30JHi8uCRtI6r+sCE/qtcBBIuxiRmVAgJcgkihEXxo8mf
	 mQnNHbERrjFJzEsmdC8KnNQopsMpGa+kYA3ISiIcHDVGiGVl8/wpTR2UKdlt7doYqx9cL
	 i1/Cq4RrYcJZ45ylmKjvo1KpVU72RpwtEQ165kQppBl27ePQfj3s0UfbsecWIOzOp4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
	b=2ElbjR4ccmCTF3qDqbn5CIbvE0cXjA4yVnI1+dvE1QK3tpLT2fBg5wy5dXKrUWiuPwvB
	 ETfp2XweHrynSSAlZR6iuCeec+wHUowwNxT6+NqzAnDcuGTX0zZ6XpoBsUErKPp60Qeug
	 0lo0Mvi3EBZJrg2r/QnN5zxdZ1dSK9uZ/le7IqhZH4Zczuu6kposN88eZRnLD0cBsu2Cy
	 shWzB/XAAzCeBzFOx86fUYNR92J9hACrNrVsdIfCw39jEkIa018LdlnZlDm2nA0mVfz5X
	 wXJpCm+LX3DTOtnW0fKrm6bsXsbHIk9AHrUbU/Nm4e0ZYzq4cdmXm3sXwQSMllCCbrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndMfEqah;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5D9606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D5D9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndMfEqah
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ffcf1681so7444047c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:14:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798492495; cv=none;
        d=google.com; s=arc-20260327;
        b=NRmPtBo+pqBdDhvnrUODRVVf9vItXZMgP/wfiURA4NoUYLv83MVGrgYqFT76Y1K/qk
         e5R7DEUpvDWTrNio3m9xcRC7qogTaP/6NqDwrwi5ccKReJTEI1grsXqijaNbKrHB/8Dc
         Ba2U1QV9G4CI1OARE2d9ENhlgoT34DmvO/2UFVbf/zzZwRJRo3dvPP7oNsh4IMabSoqS
         ehaDYtrkxXdq7+JPOok1AEbvXRrdrnOgsGP0ZyCYfWzrrNLdzod/d4Kq/DxftgB6BjI5
         zPhMHT8XSUtofjveb8zMfPaEizSMwy7pZsawSqsMAc0a45VFRrnnWnQ6X+iynLefGuDJ
         rJ6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
        fh=/I/5EW695MoWegL8h6LiQO+bWVbNSnaPV/OjfDToJPI=;
        b=XkhIeetbnpbxK2a1NUmjjwUK08vRRGcE46K0pxo+mxka9b3jDXy/nTqI0Gp2Nv/uwN
         iGxrFQggP16orzbsVh97oH9HX80ekJ9up+nzDFAM4GJlQAe+2H/+Gu1W39kP+GWLZM99
         uM/5u/mQ+EK5C8oIz6S4TRA/MZ3bPRuTI/odp6B0MruwEl910UjCTlB1V3WtNvOaDFDR
         dBYAUC+ESnl5dUAkA4WL/ViZ3bSZTcNn7V55DVZlLIY5Z4uFKxx7QD23iXujY/S8Kq5d
         ua0RPFfUsk+HH8WI49FasN5+1dMoSCJqeeW8Ktq+4LFykpYjuSF0gbv4TgY+K+Zdgz+w
         3img==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492495; x=1799097295; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
        b=ndMfEqahkKIkE0ISOgMwpgdneJYkDv1BxPyKwpD2pmymabLZ2DPjH+ZE59NVXzvNea
         t9JhHT2dbBXIgwXlyvpl5JuSy3fBA086PAdHgOOAyiPNFokv2TMAV4MrglX7S3MmpKXi
         2o9gcDBOs/cThD/WWr3NB9no69mTvLa++t0ffcgDhUeiD88lJsMb/pVUeXYtRk5VB702
         DqhROnsPlcArcZ05fTfWSjy/3UqNAv/iGyNmFhBlvFa3zS6Hm/rjz4z2toGr3yjdJe2C
         aW2a4dWGLyG0wcuYIzPIX3XM+8oUGXxLkcMFS7oaM+xIJwuu5NV1K/oQk3ixCiAbNOFS
         D+Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492495; x=1799097295;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
        b=BsJ/ttse4mM4Nmsk00bxjQQJoPwWGEVv6jWuUIYqPP6a/unHHeXLzQB6noibQwJ9R3
         Ssn+s9KWzebH2XhEK3ISSrlOSSKukpCGHO4O6cPetLGYMLNRX/6FAjupYla22nXdOSj2
         cPndmny3WuvFWpsDaT1kXozn5v9MDL9oT4T8Obuc0kYdpVKN9pTk+Z1OMelbd88HGyg4
         APWTQzwBRnSGx0UQri8rXzRQQuS2i5q3Q3CR5UyAYjdTyTHpC4A6I/8ks0SM5KgsoOGg
         QoPardpU74NoDi6nqjrmvQ9Dn7L++wZ6C2gIxjLLQqhKS/9pM/X1uHjzh6IsLbHAJ0as
         jWZg==
X-Forwarded-Encrypted: i=1; AL+hErHgZzFR/kGLkLzVsyPKCZv2gRaUT/rym1nmHlozQsRlZfDWAk0kwkbYt24q/hJC1Ayld/WAz+xs95kZKA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6MT7Niz8MSzkOElCjY8wbldWXPa1JB2ooaChvnADVDcGs1fUG
	w+S6QxGXH071RJZLlrBFpsGQiWyaDwjWPftZvhK+GKHw7DiVsu89+0VqudKCbngHykWZZag8ozl
	8iXts+QdE/zYQLIQCJZtwDSDjwzv7yTQ=
X-Gm-Gg: AZFdTZdm+bJRvCVoj7JPywmA6LAYTXnSIRAxPfUVlWRJSgb6rfZqA5rszciMH3pulfG
	1+hL1XwZiLtiZRyyWes1ZwkhHsbbipI2Jk0T/fm0I/gNwpMwxwl+EmRL7LjvTHuruYxoXOd4LDs
	M7FxfPjzZk9e98Y6jlynpglyboOp+tB9tcHmhN31MmGMt1WV5mpOkbPd9wC/w/1JtTh3CXsz10D
	MZc/Jdle6ZS5mMqaGf6M79HjajSGx9sR7gBufQDhPPwUasSgUkG8uvS+43gZjzdkTX7G8T5CGrC
	s8veIaIv72c1jYrdxlx1h/QD3rmsfSBfv7wpex6pYafULwQA199ggfE3uttLloryoQgXaTo/2vA
	HeeUmnq9WlqJxycY0DmzfVnJlOJEfXKID9AVp9eQaMfOlU4TbeOlb0JDMa+az9Se/vq5oYa8dmV
	KjbtAPJhkSVumVqooi
X-Received: by 2002:a05:701b:4507:10b0:1d3:2ab2:25c with SMTP id
 a92af1059eb24-1d32ab2060fmr11297850c88.32.1798492495287; Mon, 28 Dec 2026
 13:14:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221235545.25251-1-piotr.beska.dev@gmail.com> <bc42878a-204c-40b7-a191-7e8169ae185c@gmx.de>
In-Reply-To: <bc42878a-204c-40b7-a191-7e8169ae185c@gmx.de>
From: =?UTF-8?B?UGlvdHIgQmXFm2th?= <piotr.beska.dev@gmail.com>
Date: Mon, 28 Dec 2026 22:14:42 +0100
X-Gm-Features: Aa3M54pWpxeQGt58FNXAkRIhnPs4cglIwjtJIUnbGGev8VEiSf2RprrNQYcbkI8
Message-ID: <CACcsy5xg4NwmOmasQTwyD_iBe-WGMmvHct0KJfDhgqr0rCZ2-w@mail.gmail.com>
Subject: Re: [PATCH 0/1] i2c: piix4: Fix SMBus race with ACPI firmware on AMD X870/X870E
To: Armin Wolf <W_Armin@gmx.de>
Cc: andi.shyti@kernel.org, jdelvare@suse.com, linux-i2c@vger.kernel.org, 
	linux@roeck-us.net, matthew.bettencourt@gmail.com, rafael@kernel.org, 
	Shyam-sundar.S-k@amd.com, linux-hwmon@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Armin,

thanks for looking at this.

> IMHO the whole ACPI mutex idea is _very_ fragile, as the scope and name of
> those mutexes should be considered implementation-specific, as they might
> change even between BIOS versions.

Agreed, nothing guarantees those names. But:

- They have been stable so far. \M408 plus \M409/\M410 with the same
  argument counts are in all 134 public dumps that carry this CPM
  library (several vendors, AM4 to AM5, several years), and unchanged
  between the two ASUS X870E Extreme BIOS versions I compared (1605,
  1715).
- If a future BIOS renames them, the check fails and piix4 behaves
  exactly as it does today. Nothing gets worse; that board just doesn't
  get the protection.

For v2 I'm also going to narrow it down to the boards that actually
have the problem. The DISCUSB4 code only shows up with an ASMedia
ASM4242 USB4 controller:

- loaded on X870/X870E, ASUS ROG Strix B850-E, Gigabyte B650E AORUS PRO
  X USB4 and ASUS Pro WS WRX90E-SAGE SE (boot logs);
- absent on boards without USB4;
- absent on X670E boards with Intel JHL8540 USB4, which use a different
  CPM table (CPMTBASL) whose power methods don't touch the SMBus at all
  (decompiled from the ASUS Crosshair X670E Hero BIOS).

So v2 only takes the mutex when \_SB.M625 (CpmSendDUSB4Command, part
of the DISCUSB4 code) is present as well. Every other AMD system stays
untouched.

> AFAIK this issue should also exist on Windows when 3rd party system monitoring
> tools are being used. Can you contact the manufacturer of your device and ask
> if they can try to fix this with a BIOS update?

On Windows the same race should be possible, but much less likely:
monitoring tools poll at runtime and usually pause around suspend,
while on Linux spd5118 touches MR11 in exactly the suspend window in
which _PS0 runs (8 of 12 cycles here). That may be why it went
unnoticed.

I'll report it to ASRock and AMD. The same CPM library already has an
SMBus routine that waits for the bus to be free (M47A,
CpmSmbusExecutor); the GPIO expander path just doesn't use it. Still,
boards in the field will keep running current BIOSes for years.

> That being said, i suspect that the vendor has a secondary firmware interface
> for performing SMBus transactions. Can you share the output of acpidump?

Here it is (BIOS 4.70, xz-compressed acpidump output):

  https://drive.google.com/file/d/1oFgTVE28QhprWTVuVTY1jywp4vQLvBw5/view?usp=sharing

I went through it again. The only WMI device is \AOD (PNP0C14, from
AMD's "AOD" SSDT, method GUID 95F20B61-3D44-41F8-87E1-03CBF94C4E8F).
Its methods mostly return buffers prepared by the firmware; one of them
(AM05) is a generic SMI mailbox that writes to port 0xB2, and the
tables don't show what SMM does with it. No WMI method or _DSM reaches
the CPM SMBus helpers (M409/M410/M47A) or \M408, and there are no
static SMBus or GenericSerialBus regions.

So the only AML touching the SMBus is CPM's CpmRead/WriteSmbusByte,
reached from power management: GPP8 _PS0/_PS3 (DISCUSB4) and, as a
code path, PWRS._ON/_OFF of the chipset (GPP7) downstream devices via
M4F1. In my traces (30 suspend cycles) every firmware access came from
GPP8.

Thanks,
Piotr
