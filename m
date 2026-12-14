Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797282407;
	b=JkajAhM+ajLP176w74p1B5E2vXGAOn+NI1HjA0kdTSFQ0AMD+BAl6ebz3KE7VoCYcLFP
	 r199VmSiBq7f+6+HqvflHJJEI9ol2D1TI4WPVfaTwO9IYaQCbkYT10GgyvJUr545Kc0vt
	 pFJe3I6PwpoRI5i/6TEI1mhCan54AFj5xkYKp2XXh+q66lj86ApoaU8P8upKzD2YaY0s8
	 tArNWK4fpVL1CfIlbuvD3YBQyvt2peaAw3PQKgxaUxt4mlouI2qQCZ9otUwg8wtAjtL6Q
	 kG/LMCTpVRA+EJjoIXcIj8Wy7bRqRIMwFPTYyM4ULAWaxk3iqJ/Gtfa/hiByMnJ6XpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2altbcMPeGqgmb3NuF2VNpAC5a75R1nDzBQnYmrnANg=;
	b=prNAkL2nS0jqwhXhcuvUKXbIUPLbsoOuxO9THv5KQJszMiOojqEN6FDLscS/RGWUVae5
	 5gIXzhy37XMlWFX/BKqqzZZGbNy9obpNSc3mehnA+AnqTjb5EzD+UAGWsvEEpDeaCk/Z/
	 jd+HoeWvN72DWdlddQz2MhClGBA0pY+8ckFhaWBmigJ3KS2g/d/4rXjitozeyY8vmGr2E
	 BEdQyzziwx0hNou0xzyIoNd59nWcSvO6Wky3/qVfoZcm4eSlOJX7lFeynFYpzvaz7AsXi
	 F6+i0OkjpTHiZd6bnB8D5Ak/xRkI4HbN+96xP2HiREa+VnWkG5DPpsRh4yIjE9YyXRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n45rACWl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F79606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F79606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n45rACWl
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c526cd606f0so10416466b.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:06:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797282405; cv=none;
        d=google.com; s=arc-20260327;
        b=CG1rSeTEfj2OrLKwQUmfsSorqCPnTyy1b/YdecgxcRTO+1gXoZRyIMCC5UNtV/C/O2
         FIUS8vL1sluEnxtrel0apgILb6TyqTnfFV0HtrO/4A4mw/hy80EfvwHJI1xgHPMxjEK4
         0p9NdiYTaQLrQUQ5JHUbcYUpcOx5ahf1iifUkF8b5U9ezSP1ILZ13Bn/OHuOSfevTd/E
         AMj5ssDGLpjyqarEtAHSWUhSoxRhgLR9dWlF5XH3PgUwTcY02Y2whz2PgY0nFARA3v7I
         hjVzIFhQa55+oVpgdHOfo+MCxgo9ajS+HkhYa/aFF4I9DqFhaUNx9AePHLnvGFQ8ZkNN
         UV/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=2altbcMPeGqgmb3NuF2VNpAC5a75R1nDzBQnYmrnANg=;
        fh=m2R0m2WUjWf6v9ugasVsLXAPVDVAukUBlem6sEz8Pug=;
        b=QpATOyT2Lyd/lYqXB1dFTWaFKgArsikcAmb0dL6QqFL0IzpTq3AeQG5KLmSd/WOdEs
         sy8bLKU9ebOrC+/Lm14n0SoiHqZBBy4j+GOnn9tuo+Kh07CCbL5wqxAKNynt0gejsrN1
         OFq+cC3Vj2mVOneTz7+Poiiy6P63FioPC/GjXOqOw2vRK6OsyVBGQp/jbQrAmvT7EdFG
         Qb1rzcFH96sIHG5YpJo7Y9ASKhPgQx7inKhspZtfQd+CRR5/U9kaw/Jho5WdSYe+Pzki
         3cv8UaGgn7syj0OUuPgSbzNxCOLEXk0ZhipIppOwqgNhRXs/Sr6I6XRgX6JrviWsZuZZ
         4Dkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282405; x=1797887205; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2altbcMPeGqgmb3NuF2VNpAC5a75R1nDzBQnYmrnANg=;
        b=n45rACWleJYPYE0SlUvzcogeKcXEu9DqG6Xg5uwegKhqvcDrRP8VY31+LmbuarfYRa
         BD9IIdaBBqztPktrmo19bZEZgiZJ2hJWiGxrTJ2dRz38l8c7FkYUNjb7veMjU/6YXHyB
         FC5i6aw042BrPhAPNvIPLKFT37vWS89fYHjUE2zDh3EP1kyg88OekkhAogFz7OR293MK
         48N5iCeww99E8w6w3CbeDNynH2UUlLKfGyEXaCNhBkUY6cITHRgPV2B8Ftz0ezVuYC87
         mTYs0ohJLUPcTwNbBoQbIXdSH8YGy/73GhOpa+hB173UN52SKQYOOd9ewVhpKFdlaLsh
         NNiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282405; x=1797887205;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2altbcMPeGqgmb3NuF2VNpAC5a75R1nDzBQnYmrnANg=;
        b=gHiOrWM3REZWgkpHGz6LATGcd9eUyTmrNl6flI5tI1OQx7w1PXFSDIgzv2Zke4dfR5
         w8sDAtaFGHHOU7FzKl37OR2+4tasqjPk+QW9cZjwmjoa2pVq+45hnyl+P1o6pgj93qxj
         ObbOfPigRpB8H/WDDehojPc9UCoYshZZ8/4g1+eqXJ7hbDBXRSjyuwVdAX563z27bhwS
         8QbcrgXHMFCWHRGyqTMX1BZCYWeegif+4z4b9vEcvSjKnPXfOdvMvSthyzZZzqJOv4Yj
         Hg4/EvvQBzIZ9agQKOQfDSL0Gq+y2NKR9HcYrERJJtgZrkikwNsu+j3xbHru6SyOp0L5
         4Tww==
X-Forwarded-Encrypted: i=1; AL+hErF3WIvH4JOnrU+KM4LoPeZBKraCcLFUVkB2FRzuciIkBdARMRmjUZSWjGrQwtwJNeFbWCScpwnHpjU2EA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVk+2Foj9fDra+zaurJ4oM2BAyxXeyeQy1LtO/kqzETuHk4TtC
	sgZBdsd/Rcc+JWbOvWiJnA7MvWg49g48e1alOZ1H/WKErfwP+uVKE1WcvlckNQKRhgng/G3liZ+
	BVdaGs8+lV3MinUxiqouBAZDphs/Phyo=
X-Gm-Gg: AZFdTZfMNH1XtMX9QRQEI6uUVRiUhzfxmd/r16idLSocdotBWq9oyF+4qkA5zE7sZE2
	s+4oIhep7q+rf4elsitZNWfRmyhYuSa0pUe+JA45WBCOKeqKciaBxo1MIXgMvLepv8gwyDrvmg4
	W5sTJsWw39Xg9jN5oxFqKySDwiaxWQJMGiNwtmcw0++tgpP7j6Gbd1rXfDJTAx4USIXaZcp0euk
	kiZ32R5EGODbYY09hj7mgciqFdnSMyYU/wsq4abuf3pYE1sWGxNZUNQYfmstHiJFAWKE/+vBBtm
	zI9lDEdVYOHD/tE2aJFV4tyEVkKred+1d0WNFzhqH27LSQuJ9zpJVO/3DktPbwA8MQMSkqFAo8F
	5Ei9wdXvZ6ZOPc08id2C14n+JmzQYuq1j4GE=
X-Received: by 2002:a17:907:3d8c:b0:c55:ce7f:e2f7 with SMTP id
 a640c23a62f3a-c55f3853377mr446429766b.13.1797282405109; Mon, 14 Dec 2026
 13:06:45 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 21:06:44 +0000
In-Reply-To: <e8903060-5276-4d5a-9050-4f8e6dee3f24@kernel.org>
References: <CAFvbL31N71EaUp8GLj8YLUyHAEstQvm8m-YkNdQ2=80cwxAR0g@mail.gmail.com>
 <5a7cf04f-170c-4bd2-8597-f4dbd1b17bc5@kernel.org> <CAFvbL30ERBFCh98LXnT6xMw_S82EZQOmMbgYMMj1yaBgV8F=6w@mail.gmail.com>
 <e8903060-5276-4d5a-9050-4f8e6dee3f24@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Davi <daviazevedopessanha@gmail.com>
Date: Mon, 14 Dec 2026 21:06:44 +0000
X-Gm-Features: Aa3M54qiynCKXMDZXL2LagZ4jQpJRy-UJ8a770A8qjjhZYhq5cq5m-p8iiFJwdA
Message-ID: <CAFvbL31cFBrfsoE2RpEVRM4rwx0MyR121H0a0aFrSQ2qVaWr+Q@mail.gmail.com>
Subject: Re: [RFC PATCH] ACPI: x86: Override I2CD status on VAIO VJFE69F11X-B0321H
To: hansg@kernel.org
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, heikki.krogerus@linux.intel.com
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

Thank you for the suggestion.

I had already tried restoring the BIOS defaults earlier today, but I
repeated the procedure following your instructions to make sure.

Unfortunately, the touchpad still does not work under Windows 11.

I also previously tried the BIOS Battery Storage Mode to disconnect
battery power, without success.

The touchpad used to work under a previous Windows installation on
this same notebook.

The requested acpidump is now available in Bugzilla as attachment #2165528:
https://bugzilla.redhat.com/attachment.cgi?id=2165528

Is there anything else you would recommend testing to narrow down the cause?

Thank you for your assistance.

Regards,
Davi

On Mon, 14 Dec 2026 21:50:10 +0100, Hans de Goede <hansg@kernel.org> wrote:
> Hi,
>
> On 14-Dec-26 21:44, Davi wrote:
> > Hi Hans,
> >
> > Thank you for looking into this.
> >
> > I've generated the requested acpidump. It is ready for upload to
> > Bugzilla #2597506.
> >
> > An additional update: the touchpad also fails under Windows 11.
>
> Ah, ok well then the problem is likely broken bios settings.
>
> Sometimes the layout of the bios settings in nvram changes
> after a bios update and the bios updated fails to clear nvram
> making a mess of things.
>
> The fix typically is to enter your bios setup screen (e.g.
> press F1, Del or Esc early during boot) and the select
> "load setup defaults", follow by "save and exit".
>
> If you need secure-boot disabled you may need to re-disable
> secureboot after this and sometimes yoy may also need to
> manually restore the boot order.
>
> Restoring the boot-order may involve needing to boot Fedora
> from a livecd and then run "efibootmgr -c" to re-add
> the Fedora EFI bootmgr entry.
>
> Regards,
>
> Hans
