Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796432774;
	b=s/WifozAnX9tfnmpQxb6uxoKMEU2e6fxH1cIKy9I5Yc8LP3FrizSOSe01UPmr0K5UhJu
	 azZS5P2XE+iUMWDZxQZna2VKHxGKGvFDY2pnexYwv63ufsPWOetmznrM1Zzc6huLRyTQO
	 GA94D74aJRm5ZnpmiYTkR6CvQMWXftO1oJJXVknNa5Ejlw3YuwZ7+o1OEk/Qfr9Cyy8Xd
	 YVWexrhtvfq9d+faKKxbTUWEn6sAFMvPMdUfLDkdG3UzVNB1T+2TizK7vrGiV4mo4COYv
	 oPVPcLicNCO3Djb1ovkY7JWi9yR+mE3iAmbxMQwgEtEQQ75lR4YEut0EtsiFGZlOMnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
	b=pAbbvs4gNghok6AjUeMabKHPb3SwRs0/VvRZSRJxGaTMp7X04ws86KbKMceqjG1dT+fe
	 exa7cxmEw91yGZ1bP9iQq8iKFt3OGwOW5I9qIsxCwYWZJVl6LpQKBTweg4KQfel8zNpXU
	 dO1RJIAsawuyF1jFoAEcRvXDzM7/W9ShqfK1XhDcdwJx6Np5pXGvRnT3QVY8cRI1w5eSn
	 udAy3u3nFXQLbGPbt1I6e9mUMFtZ/NApPdzPY3p5ejlHRyuvJPSOSBIXSyb+YSii+Xl+x
	 tY6lstELpK9WtQhKDy5FGAKe2Ybgai6vhs/QVltYJlnnrbWQJMTMyIFfWjOfPI4Q0xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PiroIYdV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E08606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 01:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E08606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PiroIYdV
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b30cbfa628so10265397b3.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 17:06:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796432773; cv=none;
        d=google.com; s=arc-20260327;
        b=ZWzcVYZa2ypydNkp/aaOKHpH1s90SFm6i4ytC4wYpp++5fzaR++V2Z8OvU0o0GAngn
         2rrctoK+w81VrO3jwsr62BVFcl7oLkp4CiFRGd8/IjjMw8SJjkORkCPejKNN0j3HxuRb
         zm7iy6rY1twZkjdlYJwZ4V4F95viKO5tPqDf0l+Y8VTzxaStgw/1ROPHedTBr1/QY8cc
         0YruPhy94JnI6HJFz9bDpL5FTJS6+mFqdZvJVlEI0YR7pckeh3/Rt3WD129bd+Exsnhy
         6BJr2e8LeorvzrT2+UJI8HQib2RKI8WKrKoLsL8QRQ+XLBRVgSDMiiIf7TyZXyr2djQs
         BZrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
        fh=B2IIwCT3ngjizDcK1IL1MbuVjLy5el8pcKa5BD6tpko=;
        b=W12e/P4TSPZVpyX6KQtgkHvWuQaMlDp0jc1nXGSAyuN2n9XJWwguBwjR2Z3HothNul
         xkGmQcyGqDxowQnys0UORxXCwJhq8rhma5Plt8pEY/UWtO/9fIrwyFqCHIcpiJY+YYDc
         5BkK1tn9ErYsNxQ8NeaAkJ8A7Nb3sJmCjGO13jsmgezwtsrOYI+vc1YLCV8WSWFs69Pu
         3HSNz142oJu6l0M+UB9pPjvugofHGEso9zyzWBaWHfKysPK3KfmVvlpy0m2Fo9uJSM18
         koTYnw4W5i2sXdEcu8R0whWVimLaJxRSjEsS/y2sng4WWvJ4bJtGvvi5u6qWNojavnZM
         Jl/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796432773; x=1797037573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
        b=PiroIYdV+HqFc2D50KBm/9VbsCo0ukHusvlDMRWZNAFcDITVARjnFYycaXct4ke4Lq
         tQbLXs5a4OcbqHgVDHxNS6VfcX8G26DOUU6/6jMtl5COFVMw3cVzlk0SyKGDLx8/ES1p
         NH7OecXyWrnC9XeSyymrFU0HpJy7FUzKFbl5rtuyBDtI/LRMnDfHNRdeUtTJkEJ2loJu
         WzGTyw/qNoPP9v18hxVb5BY0dMk6CHIUTyneqIJcYZ7c0vun5Le1cO1ws27XFb/Upho7
         4o1i2sf05ge6AX8uP2e9ByOjRYQ1fDXYYqcroIUFdTbyR8NRIuL4Ru76OEH1YDsCGQKC
         +hVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432773; x=1797037573;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
        b=fhYHkPmikkPM75SDjG0vAk0H+T7+p9q3cvfh95gDq4P0wmB548a4SClQJxYRPJFftH
         yJj4Sv6Lokp6Sgz212VLjt8WdUtu9IDgyqJR4Z9iqT4iUw2RDaJnUX2fnzCBC8Foddfv
         3B8U72uBXU846yGUpuIseT/YWmypfbfG9fISPnE+4i38JdBzQSN5wDdbG2NcIVg5dVb9
         /HoK9bxw8KDMRtIWn+ttZCtIdE1QP+1JH9BeZkxhJjSgJOOWo892lUor143uGsz9RLjq
         9SguaLOmbEReK2MZQU+NEnuXgyoa6kadq+MGEznJZcFozflosIFYbddhmacGpqsIxUnF
         q+mw==
X-Forwarded-Encrypted: i=1; AL+hErGYvBmdbinqM+0Dg+6ORUYEEP3MnSOMEI93NzMDVJUev6wkfrQ6IJw5YlnO9sGoWUxLX5iqDQsuBuqok7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxjqvlx9QLesKNo9SHiCj6aiYc33EsWq+fdCapGWzhB97HAuuv
	1h7plV6gftPzuTjRF75tYcuvXWFgvaja0VPhuCh3ibnxAYmr20M0Z3VpkEEeBi/yot/ay+eGSGz
	TCUreI5B+WIZjWsXtIhhG5rXR1bccZbo=
X-Gm-Gg: AZFdTZfijK6bG7wdcqzdP3m1bV8lepes/aNCJ8JZ2zLxzVnsigw77ZJkY+uPMRez7Io
	6dlW5pNzibr1l2JpzrvRnN1RDTYnZxeI7NLDJF1so1wvxP6kZ8CeCS5dMRxE8rkkWpvAjKYvSKm
	os4EnvzBJfgm1AMHPLIUudUpe8CaOGUpwUtYLmP1QUnUz4/5j2JC1UhPKTUCzL6HGHnJBKIAgN3
	Yq/9opapzDv05af1Fqc3+VazPzbmw1KPCwyEU1gH5E8G8TeeEIsiyWV+w2kBoPWilDj/INUstb4
	15BQgPR+brLEb9b4C+mrm417EAUq/nVsZ3pNnu3IzKBlZgToqS7ApQIUiDr4VRBg0iwByXKYKQ8
	amZ1UPr6BJSK0x6RK1MJ2oPT163ySE7DdR0uO/wI=
X-Received: by 2002:a05:690c:f8b:b0:8b0:a352:f994 with SMTP id
 00721157ae682-8b66065858dmr22444437b3.10.1796432772835; Fri, 04 Dec 2026
 17:06:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127025817.20090-1-prasanth.padarthi10@gmail.com>
 <20261127025817.20090-3-prasanth.padarthi10@gmail.com> <9c7e2c877422850b71221efc3c1316157e563a90.camel@codeconstruct.com.au>
 <CAMFFDGgU2rVreDZp53e8Kviy247omqNJCLTRZrVv03nfCm7-SA@mail.gmail.com> <e92989540519f4c136dae00d8d1d7cdaf1530b5d.camel@codeconstruct.com.au>
In-Reply-To: <e92989540519f4c136dae00d8d1d7cdaf1530b5d.camel@codeconstruct.com.au>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Sat, 5 Dec 2026 06:36:01 +0530
X-Gm-Features: Aa3M54oollGDLR520BAnxs8nzSejBUTNftm3ymYh2jqscmuCdm92VikIFngqMWM
Message-ID: <CAMFFDGjAazObZQp2G1N+RZNNbnRwm3PMxW6_txhh_Mc=8UwMDA@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] nvmem: aspeed: Add read-only AST2600 OTP support
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Neal Liu <neal_liu@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrew,

You=E2=80=99re right that this driver never writes SEC54. I retained the
per-read check because Neal clarified that the register is monotonic
and may be increased by firmware or another privileged agent until ARM
reset.

Our board had SEC54 =3D 0, and we did not induce a protected-read case,
so we do not currently have hardware evidence describing the
controller=E2=80=99s response to such a read.

Neal, can you confirm whether Linux is expected to coexist with
another agent that may increase SEC54 after probe? If not, I can
simplify the driver to rely on the fixed NVMEM keepout and remove the
live check. If such changes are supported, I propose retaining the
conservative per-read check and returning -EACCES before issuing a
command for a sampled protected range.

Regards,
Prasanth

On Fri, Dec 4, 2026 at 11:14=E2=80=AFAM Andrew Jeffery
<andrew@codeconstruct.com.au> wrote:
>
> Hi Prasanth,
>
> On Fri, 2026-12-04 at 07:21 +0530, Prasanth wrote:
> > Hi Andrew,
> >
> > Thanks for the detailed review. I=E2=80=99ll address these points in th=
e next revision.
> > - fix the continuation indentation and unwrap the short bounds check.
> > - use readl_poll_timeout() for idle polling. The 1 =C2=B5s delay will
> > remain only after issuing an OTP command, as required by ASPEED=E2=80=
=99s
> > clarification.
> > - reject odd addresses in the internal pair-read helper. Public reads
> > may still begin at an odd word by selecting the containing even pair.
> > - move offset and length validation into the helper that performs the
> > arithmetic and copying, while preserving zero-length success and
> > overflow-safe bounds checks.
> > - ensure the failure latch is checked before any further controller
> > operation. Probe already stops after the first initialization failure
> > and only performs relock cleanup.
> > - consider the mutex annotations and context-analysis support for
> > state protected by the mutex.
> > - inline the single-use initialization helper if that makes the flow cl=
earer.
> > - use devm_kzalloc_obj() if there is no compatibility concern with the
> > supported kernel baseline.
> >
> > The probe-time NVMEM keepout covers the fixed CONF0 range. Neal
> > confirmed that SEC54 can increase until an ARM reset, including while
> > Linux is running,
> >
>
> Sure, but what actually increases it? Nothing I saw in the driver does
> so.
>
> >  and recommended checking it on each read.
> > https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0FF9AD5=
E80792@KL1PR0601MB3986.apcprd06.prod.outlook.com/
>
> I don't think we should be accounting for it changing outside of the
> driver's control.
>
> > If SEC54 grows after probe and a request falls within the newly
> > protected range, would you prefer the driver to return -EACCES before
> > issuing the read, or rely on the controller=E2=80=99s response?
>
> If we can't rely on the controller's response here I wonder how we rely
> on the controller at all? Can you describe its behaviour when you try
> accessing the secure region?
>
> Andrew
