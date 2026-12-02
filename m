Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796210942;
	b=y939sFz9o14G2mcUMi7Js3nIiTH4lZbo4YL9Bxog9OZoVIJmUYoWx+rVSwgqU8b7gGUL
	 QR5sc6luCwIU9/u+IPf/KHgMcn4S+9FeWc3u/Nm3A4s0FRIok0CaQHn4rQXQtUgx1yPOW
	 PQ0VYyQ9HHp4I9TaDpqjN5SLTPE3wfN0lQBVt3VZTK+C/aeSPFrh38ZfeqUakAaWOxIwP
	 Ugx7d4LZK1jwcdY4kdVv86QrbkJivwujPzDn7Jt9GLW3WvcxSbyyhCzP9dXzTTitwgYZT
	 TAMEduOZ/yEgV2A1TlQPypQHG01FCukb9OXljoFoxf43LPwx+SKqR9Nk1Q2dVyioguQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
	b=0F8wjOlex0P8Me1UDHsyxV1w7SnVt+QFXGsr27JlfNzE0kc1/OqOrFbtX47C/M3MsUYi
	 zU14I1fuNB8OKZV2McMKld6Y4PZiAPq+rAUYJBxCb4ZzulcOOyd2d3j2bPHUqvc8ImGLD
	 W1TI8kcc2IwXx+vhtea9sUd0n8RP5dX72y57TLFfSDKqJJVCLDOoS1HzNcRRVLyuiRplZ
	 DA8+jh/xCtxwNaPRnTVl42QZZaOiK8sNiAb80asiCvEZbKSxyIzm4IyghQzopchjcgUMb
	 ZDiJtQLWzAbIzC33a9lqw+8wcQVHfmJ5FkGls5YdfTI3Sm+syXYmXTzFtdxIUBziqLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAph8sC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2001F606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2001F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAph8sC5
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db8985419so3050199d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:29:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796210941; cv=none;
        d=google.com; s=arc-20260327;
        b=SxyfzIpmO9HQ/wM27z5KD5azHJ8oSVg7gDG1rHaw9ufbkcr5+oLSL0hGX3o/hz3v5w
         H0wdyOIDKLjR5HlxvWEVtrtcDqMxyMlvwqcAli0JFgdkybrPC0nCFKCDLQxMDNAoeOGY
         coYxb080gnq50lfFnbQZyIK4f3aR6XI5GdcMZTOelZUItxa3Ea2DSqFl6dQsXaw0+QhU
         rd2uCSWUUcnBmnz0VUWMILTHeKHRwkurIkLRSvXB8hk3QuNY/8NaH8/PZ6dqGHChJMGg
         sTlJDRn9Arwc7KzNScb10FEBXPAMUeHizZoVKSUj73cDPaqwOD5YORn4XeEjGt8YzlcR
         /JKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
        fh=aX6ShifvYImprquE5VIxvLR4C6Zgy0RZODuY6W65qsk=;
        b=hKO0KBbkAXIb8q57uDwXGv8ora0ZlATaABfdW8DOHcIEDFyj8a3PrcIZzcbd6t8J2k
         WysIE1BX5+clsPuMy/HKms0zTZ/NxI/JkSpPKKUWeugj2gBuTri50OwO6gZMDxtV2tT4
         oMghzlonXRY9EjhN5AABk2C4Y9XW1GKacLrdYM1pWHsFWDxcB5fyUtN6PeomhVPkBGah
         Hjb0I7iiFcBrgyNWssjS29F7LpiySGFMHWIrr97jbFhy04saaLJbHsHOTaiv/9x+HWsw
         68gRypkyyAs/EYZwd8+DP/hYM3mtWe4AGURHtTw5wvWEX0kl0s0VncowRxUdO7t6U+Q3
         p/Kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210941; x=1796815741; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
        b=RAph8sC5tJdwEalm24eon0y92DL8fVLmE8jN9bDUQ7OkxU6xtJxjhDTT0d6rY7sLYR
         lpR4FWytBcaXcDOIvxe+dcTwBvj7r4Ap8+FAnjW8MGDmYcXYdg6+iEJ+NOD1CrSM4fdB
         rCqHdt5LZl3+jg2095G9WS3ecsbbdVxcNfcuU3jHsYxqopDi1utE6buPBE1GiBiyvPXS
         t0TlSrusi67Rcuka1bIbYxo6m3O1FmnotUstq4t2jVUgiy85fErtOpfLfWRPoeaP9LE/
         pDESagWcSYU/tKR8hrmUpVfv/RQSt5V2BKsBZGBQM0u0c07rgfeJSPqItIDO5KOKMaNn
         BRmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210941; x=1796815741;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
        b=B2O9mANmdBX4CwzeGUpFdba2nM7MmmfenHPIOAMjlAdxGJtu6Udk2bWDoujI7rTpk8
         6d6YR4FO5H4XityKRc/uYgoblHAh3C+zr3XQ8IOGnNO0Xk279jZl8tbLGx+kspKSaP3y
         YZFPunArsIVE/VaQXJWUPJ9GNLv5KWgNJeSvwxJtrnagF+B2uuFt1CVzXJPd3HfhUI6l
         owoqwgfg4ZuO/OXKH4+rgR05oUiAkaMCTLpWuELzZWLmlcwkcV+przTSOxN3NJ665+Cv
         nwKS8SD7nHwYJSALcIIuT4sFKzVNE1D34+2ZzmMmBD/bxH7QaqPv0RJKbmgR+32pny1l
         08Bw==
X-Forwarded-Encrypted: i=1; AL+hErGLnk1LFoaVbSp5C0SPmoETNoT4yXRVIRlAkw/+VOrrMNZqz121vXLp12NNKcMJXUbYiI69cUhsihUqLVk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/USHajg/fdbXBcjOCr6fV3/dAYzfh7Tn4mR5292ZTDsanHA/t8
	eZCn7j3BDbIwbhQ/zZD3d3vJpAcaBm/MV0Lo+vVsbFrsFie6Ek4rdVRfO+cM74q8XPv8NOxiMVX
	WjPQ5Hic6KEc+yLvy5FRKNIVezM8dtyQ=
X-Gm-Gg: AZFdTZeb/2tTo9/My2ReEhqzleoWB45g/CEmWG/1Kk5bW1iKW7yEVhgQs2DKFZU15Dd
	vIOY5DDZNvCSQcGT0cKHCiUMBDTGL/5YapA+sY6gU9s2mUfPEXYSf2wClfdPIWJjZANubIx2xKR
	qWXEHtBnRNA7ntY3RKESiBnop8hdeRmaXRgEQVDK7bsDvO5mad31OuZRNFPLSufBKneHi8nG6M5
	iG/++rAu/GDvmwNnhys6A+i4cUjypwmJ/c4XIvIS03Z6cNusSqBHlCIHf6/xhaqHljypPYBXe/I
	yu2LQN11JGVix3KxK2MrGN+CsasocmWiydm5gJ5EEPdAMaZ9NJcDbGwQSq+h/iBkzGL5kd9DfE2
	uA/6gzdIMfl2Yz4BztASSljZjc/N9Lk39mN+6LjqsRLBPPH5lx0V+TnriukRIb8v7dC6BugVPb2
	5Cd1ATp14Z2RG2E7Z/8Xs3CBV5yOrNONFrEktPZpkBwLUwRX+nzxEw
X-Received: by 2002:a05:690e:1187:b0:67d:b7ed:26cb with SMTP id
 956f58d0204a3-67df44c5c8amr20042737d50.84.1796210941008; Wed, 02 Dec 2026
 03:29:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-4-robimarko@gmail.com>
 <b20bc8cf-3e9a-4de8-95c4-28e2d78a36a0@kernel.org>
In-Reply-To: <b20bc8cf-3e9a-4de8-95c4-28e2d78a36a0@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Wed, 2 Dec 2026 12:28:49 +0100
X-Gm-Features: Aa3M54oDz4TCF9JQLW0aoC4trF4aMS0ugg-ZzINV5lG-9SvVYdPmoVRHrTnBFbs
Message-ID: <CAOX2RU5jVu1zge0UtE_pmVoTY=HTSXoWDZC5HeoA02OxcR4iPg@mail.gmail.com>
Subject: Re: [PATCH 3/7] pmdomain: qcom: cpr4: add IPQ8074 APSS support
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
	ilia.lin@kernel.org, rafael@kernel.org, viresh.kumar@linaro.org, 
	ulfh@kernel.org, lgirdwood@gmail.com, broonie@kernel.org, 
	angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2 Dec 2026 at 12:19, Krzysztof Kozlowski <krzk@kernel.org> wrote:
>
> On 01/12/2026 22:34, Robert Marko wrote:
> > Add IPQ8074 APSS fuse corner data, ring oscillator scaling factors,
> > and voltage limits to the CPRv4 driver. Select AC or HK CPU OPPs from
> > the SoC ID and provide the IPQ8074 array power mux operations needed
> > when the supply crosses its voltage threshold.
> >
> > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > ---
> >  drivers/pmdomain/qcom/Kconfig |   5 +-
> >  drivers/pmdomain/qcom/cpr4.c  | 120 ++++++++++++++++++++++++++++++++++
> >  2 files changed, 123 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
> > index 7a38fca694e6..37cb042add1d 100644
> > --- a/drivers/pmdomain/qcom/Kconfig
> > +++ b/drivers/pmdomain/qcom/Kconfig
> > @@ -25,12 +25,13 @@ config QCOM_CPR4
> >       depends on PM
> >       depends on NVMEM
> >       depends on REGULATOR
> > +     depends on QCOM_SMEM
> >       select REGMAP
> >       select PM_OPP
> >       select PM_GENERIC_DOMAINS
> >       help
> > -       Say Y here to enable CPRv4 voltage control on supported
> > -       Qualcomm SoCs. The controller uses ring oscillator measurements to
>
> I do not understand this change. You just added these lines.
>
> ...
>
> >  static const struct of_device_id cpr4_match_table[] = {
> > +     { .compatible = "qcom,ipq8074-cpr4", .data = &ipq8074_cpr_desc },
> >       { }
>
> Neither this. So previous patch had empty table? What is the point of an
> empty table? How previous commit could be a functional solution?

Yes, the CPRv4 driver commit itself is not functional.
Initially, the CPRv4 commit and IPQ8074 were one commit, but I wanted
to preserve AngeloGioacchino-s authorship
so I split them.

Though now I see how its confusing, I am open to any ideas on how to
handle this.

Regards,
Robert
>
>
> Best regards,
> Krzysztof
