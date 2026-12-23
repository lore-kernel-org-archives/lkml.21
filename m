Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024244;
	b=pGaTyefcg93wASQ9o3gf9FaH7WRd8uRoSsfLNNxmTvne3QHFaCLYDnnHNU2vO79bk0J9
	 LRetaqrk7MwvCj2AzsLCzc1GemMHywtyDDw8P5ARAIR4w7+kgyjhzePcaVTrt5ICnvStH
	 vobyhZcCEAyIGwdCROuPGy5t+gmhO7Jjp7hpcP+6963emnjWdF9DtjqxOn2V0sYa8Mh8d
	 6yYRFoha+QjHh4ILU+mf0+nW+e55W+3e+5Pcf1L1Mrosa/rfj3PGSlMrJ1zfiyJorqXCs
	 2WpcsThef8wS0WCZ6n8Ews1PsizNQewQF1U3GwIuHJY4FmOqJGP7pngPVW9p09ZOFkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=agPi+e+B+eoTx/72FQNaUVN0+L/JEJsgTDq/J3mTmjs=;
	b=ql0TwkuTedK/p9ta0dXPlNp6cWkSxzbc6kUELJXOhBUKDOsSsZNy1hh3QLLjY6jYN9w1
	 2YqFCJ1zlJaByTc3D+2wlRqyFSOSjLqM45loG2kSEBw21vY+d2o6lXX8QwhuAgBUKJPev
	 Sd1JoyVI8ivtJl9L0T7icYQR9frteM3SUaa0oMNf2XJdkp+UFDKk0gbg8GTNQfkhioadJ
	 Mr2GCm2BMs1A5hSIOI986o5LQSuK8jZ1Hh9I1F8mLJBHRcaKq20SfF2M/XdHTWmNz7afO
	 G3t6OdKJvKC4xKDeDswQhmd6SJMpWYe3Te/I7YUs71+HfOjeDtu2AvfFaELBxVjvNTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VX7J5hlh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AF4606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33AF4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VX7J5hlh
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so1723397d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:10:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798024243; cv=none;
        d=google.com; s=arc-20260327;
        b=VeuhIEVtYi5P5TDFRth1JoKNeGLj14eBm3S9fvXJvA4UplYxPOftHoHKNv5LpMyRNr
         XGKPrLH4XD8teFlmo8xUhNLuGeBDAGPOHxTt9uzOtsRb6gaskkOs0MypoDWo61Mn2itr
         FsNFgrBVgpI5G1eJTaRyaIGVjeScT2LUNsXYuxzG9mcSB/3TX+m3fU4hFv/9Rgk0cDiP
         X577CGhWS7sITfo74nloIl9QyvwOJbF0iruwvv8Z0T2WK/nxZAU/PJuqmk2EsMD0D1ms
         9DPBWqjw6Ibmt7RWyieuenyaFqaw1G99rlye+qkogbz+uAM46M8LeKRxD7ZplWQgVMwc
         9qIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=agPi+e+B+eoTx/72FQNaUVN0+L/JEJsgTDq/J3mTmjs=;
        fh=M2FSAx4T5jleLBBVt6z0N1zzCITqajqNkwNQGXsGvmQ=;
        b=fhCeIzY8ZOZOEEuueEr60V5PfArvfplzxJ8jhkASYl/66WCgeDRzIXVmMWiRgqGPC0
         0vnOW5/xj4QZJwdHmI2U5x88LCoDngTyt/ZSzZEkvbYnAa+BfgBXIBGOdxSik/QXbNcA
         AjiKI6gbM+5IzOzwezbBuZugoHOTNhL5/0aH88YExnbSXPI8vpIO4o49SDQrJafH3laC
         sTWe2LrrbM4Eubhi/qZWq2jJmJUX77+2QRYCV5SldeD1hUaXhJQZIwTMOp9bn7gWoqc1
         uKaEO0ueUo/3it32GLURvDP+JYPs8qeyd+a2HXGp4et4cOaznKmIvjzsrLWaSeaFBZ2z
         FTXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024243; x=1798629043; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=agPi+e+B+eoTx/72FQNaUVN0+L/JEJsgTDq/J3mTmjs=;
        b=VX7J5hlh/cLMAsqKjlgJdlvztzs8pOj8bTxWkaZnuo+RkluUbsVRi+uVbBekCjVx3N
         msIrRXjomh4enNRb8+s5Bx+sF/iknkRey7beBMNdlFoCsn8x/NWN5T1/I8VZJgD6MF0M
         sv54JdpTvVx9G4+niMhj4TikWvh2oLH0ZQbgwB+xbuiUYBba+VFYOaRrpDsBs/572NZ/
         jPTVdd+uZyllKcYlkoxyKcvJEev/SvyoyN1xrsDMSfydUg2C0hNk5CWCW2bv8UlVPPQU
         lfxVu4OsVVfGnaxkBEqgqTd6ftD0KWP/+Uw47hFepUL33KOQMyxK8QkA/tm6Sf8KdtFP
         EBvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024243; x=1798629043;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agPi+e+B+eoTx/72FQNaUVN0+L/JEJsgTDq/J3mTmjs=;
        b=B9ieUzJNF9Sm5gXEwHp/0uzg4GHJyqo+fvMs6LEwEhvB5mAgWV+rspoPJVEBsmDdQo
         yjnUJq8w2eLUwjHEtjCH+UNkd7+9+LOSy+Lg5xLCXBRAKjyyzqSK74HoSusmX3y64f/l
         K1L5K70ig3u9XyKIs7Z9gni3xC7sgCTkBUk+Zg+naFcYU7Hlp1JruHNERe9G1Re5haGN
         R/gzv3AD5OCSh9KlP0TcPQW+SwT41+54IYOsEaqfDRORrAuqfTGSW9nf0sCA5G6pEXoY
         O7PRQ6sLzXQo9XagE6wBQjowgHFgCNVwhh4KNaXvvAyrDaWdf+K2LfbIAzTCiZXPoDHU
         RmMQ==
X-Forwarded-Encrypted: i=1; AL+hErGo1E4n/0eWwo5WDhzshvvILMKPjwqV54IMICaQlyoIhvamA5dbq2p2C6nZBeJ2aPI2vKp7phRK4vg/UsQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/VZ3Ptl9ljcOOSoEcePxVqHlt0qunuCaeA6Qr+qnYLF1LaZYp
	QqbkyinsSQJyvfRheAEhprbDyE+pNHflsbxTwD18qqaGSqHsB6yB0wcWPnnRfBtw3eW8enbP2Pp
	sS7N88A6cDSzaXuW56cniPOq11MPpo5Q=
X-Gm-Gg: AZFdTZel+FuZAQ4adwBYtz3oJZlifKHnKDcSQ54IDfgcv5L1eTB6IjhdBj5pyn/qdXx
	xgBJeTLUNkffvcvedDf3AEiDmdlKkB7y+O+EQsY02uQmuBZnZMJzFGDw/25iL1cIXFwqTR2of/P
	MwltZdnvvxdQWtzrQ7pV7JRBLkhy5YKm4qDzImnUjHx5P0w94/a2XFChgQYmR6/sTF8duS4HOeZ
	kNXXXMdW+xdXFe5Z4ye3n+sT6QgaRxeaVpqewnAdb1DhbfAYbb+8OPwQAleN/dL8YMuivGDdw2D
	RGy0wgQzbU0gbTifZVYCatdJ9SdZPC4XpOCHn8A2ZyncEaAyZAqxhN/AXMBIf0HDSVb1eXcvbkB
	MdEMELVm36im5CpGm94vNnnGkLVPGnMAWF8DxL/DSRERYS5e57wyEdLx34Xw=
X-Received: by 2002:a05:690e:12c4:b0:680:4750:92a with SMTP id
 956f58d0204a3-6820eb6e4e3mr1324886d50.24.1798024243079; Wed, 23 Dec 2026
 03:10:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222134959.2148853-1-moharaka@gmail.com> <ayqTLX6ZwHcLCDZ8@ashevche-desk.local>
In-Reply-To: <ayqTLX6ZwHcLCDZ8@ashevche-desk.local>
From: Karaoui Mohamed <moharaka@gmail.com>
Date: Wed, 23 Dec 2026 12:10:30 +0100
X-Gm-Features: Aa3M54pBfq6uL17bNgw1z6y4MYil8Ge7v5hn7KgvAh41OpSXqUAftKri5QNJPec
Message-ID: <CAEEuMqeL+huQsGMnxye7z-qvdd6uS_YhvSdUJu30mn-Gw4AOBw@mail.gmail.com>
Subject: Re: [PATCH] fs/nls: annotate wchar_t stores in put_utf16()
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: jack@suse.cz, brauner@kernel.org, W_Armin@gmx.de, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 4:11=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Tue, Dec 22, 2026 at 02:49:59PM +0100, Mohamed Lamine Karaoui wrote:
> > put_utf16() stores the result of __cpu_to_le16()/__cpu_to_be16()
> > into a wchar_t, which is a plain integer type, so sparse reports:
> >
> >   fs/nls/nls_base.c:127:20: warning: incorrect type in assignment (diff=
erent base types)
> >   fs/nls/nls_base.c:130:20: warning: incorrect type in assignment (diff=
erent base types)
> >
> > Add __force casts to document that the wire-endian value is
> > intentionally stored in a wchar_t. No functional change.
>
> ...
>
> >       case UTF16_LITTLE_ENDIAN:
> > -             *s =3D __cpu_to_le16(c);
> > +             *s =3D (__force wchar_t)__cpu_to_le16(c);
> >               break;
> >       case UTF16_BIG_ENDIAN:
> > -             *s =3D __cpu_to_be16(c);
> > +             *s =3D (__force wchar_t)__cpu_to_be16(c);
> >               break;
>
> Hmm... Why do we use __ versions of the byteorder macros?

As far as I can tell they come from the original put_utf16()
(commit 0720a06a7518), I kept them to keep this change minimal.
The unprefixed cpu_to_le16()/cpu_to_be16() (and le16_to_cpu()/
be16_to_cpu() in get_utf16()) are the usual in-kernel names, so I am
happy to switch to them.

>
> (It's not directly related to your patch, but just an observation that mi=
ght
>  need some clarifications.)
>
> Also with this, interestingly to have get_utf16() returning unsigned long
> instead of wchar_t.

Agreed. put_utf16() takes an unsigned and stores a wchar_t through
its pointer argument, so for get_utf16() to be symmetric it should
take a wchar_t and return an unsigned.

Would you prefer a v2 series (1: use the unprefixed helpers, 2:
annotate with __force, 3: make the get_utf16() types consistent), or
should I keep this patch as is and send the rest as a follow-up?

>
> --
> With Best Regards,
> Andy Shevchenko
>
>
