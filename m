Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798295019;
	b=2fo3uqvyaMGpq/TGhCpFd7yeyGHfqvOOdET4iIKW0JlwS8tg1MjE7CaMgxL09+oh+mcH
	 MqU0F6K9+O4VkZpyGXbH+A3Se2dXlfeOkYq8TWFWTDiGsD6txIxj6uDo0KsgVr4JWGuDB
	 IKALZuEyXS6imMakPRrWRvOs2aCa5q9ZyxhB3YauAc9MCIhV+YfSjz6z53i15CzNVQQS/
	 JGtUjWK8DgFfCLdqIRX/TkULvtlx9TDbo9kVN46pewgTRvSYzQSIgAsdyt6mdFlKZqxNC
	 +yybpUVHW6uaw5OsCCl+C5ND3R5iOkTnO3sU2eipM1aowI3079vXhJ6rsVoj2OUu5+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=51I7PeVd3lTTWJWg0kMOSdxOrTnGXzUAMn7ghngXkFc=;
	b=WMKpsaHnd1tmqKTXAc8Vdhi90QMt6ZmrHKCamrsRqSfFwYebjxitapYW1PPZCCSdOCry
	 6d7nDE/LRZwWfXHVfd8pCofXIRAb2b0VjJiCwQX+EHVF4N7LNB1tQVgXK3qJgS5hwjGTi
	 ItNafA+tVD94jiUCSK8lAGDLCEt8jWPzyhTCo0nYnAtbimE9hFVBfQGeHv8gATDOPc0sj
	 i1AOMyT7849R7aY29dVTdzQPHDDhlGUhxM6pVgPwRWB9qA9wihUbs7WdDQUtIzMqXKwSx
	 7sZYn3+dKSFj51B6nBt4Yjyplcp41ClS/eVF8wPFhkoYRkYKoBJ03c2adDjcyta57OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diEiRs1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA78606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diEiRs1p
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8ed09eaa3so34131907b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:23:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798295018; cv=none;
        d=google.com; s=arc-20260327;
        b=jFvnn9bS6SC3GwlW7sNImgNGY3Cdr2fVXqMVtpK7vqhf0/7hUl5ZErbXP1WIst2F7W
         yLKZzjB516yavlyw8HjlgD8gz68LsAFNwnIYjeuGr41GV9oTwTyqXJfAWf4wG8lltfYj
         BNlHEZqCsBvXzGF6HclvK1DJt0en6UtDpFcmZmeWzmd/AkVtHQjLTL8uBQdbE653FIU3
         ToDevX1XwgV3aGYFbw92tR7xctdn/+TYRoAXoLc4f0XpTxLLSPd7pKA2gWphLoxqHZu2
         FReFUAGPNepAIF53Y8WH4ZQpc+hGrKGK998a/w9RNyAFAmp9OpX9dpduEcszEi3TjNdI
         tGFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=51I7PeVd3lTTWJWg0kMOSdxOrTnGXzUAMn7ghngXkFc=;
        fh=HJToewgCsloHgcw826sOBX7IZW8Mb3gM8+3bZZDSNtU=;
        b=WeGmSFAhT7/GtXiXfv0rSr3eEuIAHpEygzWU9iLJKqGTTw+GPjeSu12Ct9JLXlAxyU
         4R4mCC2znr3mwYTWuHMS3sA9fVrRscaI4ajv5lnaXO2pfrI9DMRTFMdFnLTVqx1KiuUd
         concKL27GLGaYeA3i21fW7CaKvJDYdmv2oz5UgDkMAV77JqXymmaTaGWZe2uOGgYKZjh
         vOD/FfFU8GOipFj3jiiSBiBbw+HdsUIzeZFJWj/nxYvwhO6ET5/zr8YH335AHgDUBPqZ
         aJHGO4Af6zvngaaBgMrZLQnek20g7KXNjUy8tdPMxYBqSfaO0y8lm4/s/xRrFsQRdExH
         4BDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798295017; x=1798899817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=51I7PeVd3lTTWJWg0kMOSdxOrTnGXzUAMn7ghngXkFc=;
        b=diEiRs1pcalZH1F3tAC5S5aDlv4PZazbTbAyzF3IckVynHbKVOXe6mxtEzGQbmFzZm
         Lb5qb0rWd/TsRIq6UKB0+7Y4IfQDEQDvInXp5hrFN+yVgHeHKmy2yTqupneNPuIjhJ00
         vKzRFNPcOL5sSvzzh60Qw7anRsoThDmM6JF8G8SVXFxmsEd6sROAPc5ymFvZ3VdXIHN/
         6K9aqhhx3XGgCBkoy0tcObC/SaFltEs429VOQlSpBNj/DFn/yCtko3OE2h3toDd3XQF/
         iUiyO+v2RuzO0UVKEC5VcpwobJCi5vtE5RCPK2qzxWrgM3uKhj3LyfM2QvYT79eeVOK0
         4ljA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295018; x=1798899818;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=51I7PeVd3lTTWJWg0kMOSdxOrTnGXzUAMn7ghngXkFc=;
        b=yiq04vF8M+QF/bzkTXkg66eq82ep7mke782b855KsursqQBQmEX1DFq45c9/vbyHgr
         rj8bRC0OYkksO6gzhowID09eSO9UADUR5PFaB3nVtYHb2B40GMFIoSo/nobNmc64s8go
         99vFTzmR8ecAJq2LUtCTq9VS95HvP2AvOeBcY6KCiZW4px/GuG8N0lM2XrButwQv7yFI
         AoqlY8x4GULRbXDL/5F8Nk96nMoptsESyvGqWa65fklbfwgKQVxvWaXWtYjpYpVyI4YR
         zHyiBtBBil+kLKj3sn2+to1oVlC7Ny1gyX5dPLWwgVHYxEgxK8SiUqqxrBzRhupO+vKs
         4D4Q==
X-Forwarded-Encrypted: i=1; AL+hErHM6vPRqHAvPEys7l3Qen/KknDz0idDxmuXucCZwEJEzoBY3zQegyM8Ole6ch4aYK4femBLRdGAMQfUITE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsC49+vTl6uKhTtJN5Y9pXc9wdED1O2KjpB0sxr8T+QVGRqkki
	nt7GrIvlxFGwO4YP5WPENzxglJTOZ9XCpnbDqeBnwGUDppf7ixIR4djdObN6qZnm9MFnOVj5nlx
	tq0lxcbWbYvjk1sTTEUFEZY/BBVg2XcU=
X-Gm-Gg: AZFdTZch5xfZ3A6n9Qn8rFPUinY0NUPsWeU4oLFpRXokiqZkOkQMaSiTKr911yUZdm4
	MENMnO3+rzbLnQ5cN2v+d7jGHsrQ66BbLorRy6u3oPqE5adrnRO+2iQdu6/frRSQIVdDurpb52f
	8ZHNDifio9y7B9hRUdj3JD0CifM9S0F6FmKP8HshMuSVgQEJJBcGcIGE6Q96q9+rE8gDUuh6yKv
	w3z+2kHGgRexBSuqxxMwoK2T3RQdrolPJw0sZ+zh6NMXfFoa4INa+J5E8tOJa25kqK9++IXb/2F
	fa2oLOqQHDbmN+D2PLBEHpKGPAOzCUZy6qPnXeeQqdN1rHG/pLoJsWG698B2uB/wPqNe6eu1V53
	9KUmgwtGNYd3cuwsYIqF+mKjVZAykbZ/a/CFYXMHldO1cOBsY1pF4GXmj6sQ77NSXOMLQVQIONb
	K0pJ5sit0K2LVlCRKI9oKMNT+wk3SzCP97nT63gYw2+hgpiSi/SuiWbqNjeaUsK+BX5Rvdt9N23
	PlVXagIyktb8C3nVdyV1XEpMdIyc+hkz/j0h2V4tOXnuS4N9ULsmio=
X-Received: by 2002:a05:690c:a211:20b0:8b8:ff13:ff with SMTP id
 00721157ae682-8b91938381emr29464387b3.44.1798295017652; Sat, 26 Dec 2026
 06:23:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225135352.78621-1-bishnuneup4ne@gmail.com>
 <20261225205848.4282d3ba@pumpkin> <ay-1iDYbM44SpT19@google.com>
In-Reply-To: <ay-1iDYbM44SpT19@google.com>
From: Bishnu Neupane <bishnuneup4ne@gmail.com>
Date: Sat, 26 Dec 2026 20:08:26 +0545
X-Gm-Features: Aa3M54ohdSSmgPZFOUSyL7eJ8b2zT-qTfrgT933J91PvL__1vVMOCRxJqbewj48
Message-ID: <CAPMkEqYAD88ACuMao1Pz2DZgFbhnPiPJKXzFwg=aUOTMHPbr2A@mail.gmail.com>
Subject: Re: [PATCH v2] lib/math: handle x < 2 in slow_is_prime_number()
To: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: David Laight <david.laight.linux@gmail.com>, akpm@linux-foundation.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David, Kuan-Wei,

Thanks for the feedback.

I agree with Kuan-Wei: since the prime-number API is only used by the
drm selftests and its own KUnit test, there's no need to optimize the
slow path here. I'd like to keep this patch minimal and focused on
returning false for x < 2.

David, if the optimization is ever revisited, I think the untested
version has some correctness issues: it returns false for 5, 7, 11 and
every other prime above 3, because x / y >=3D y is already false at y =3D 5=
,
so the loop never runs; and the "return x !=3D y" in the divisor branch
returns true for composites like 25, 35 and 49. I compared it against
brute force for inputs 0..99 and it disagrees on many values. The simple
trial-division loop seems fine for this use case.

Unless there are other comments, the v2 patch as sent is unchanged.

Regards,
Bishnu Neupane

On Sat, Dec 26, 2026 at 6:24=E2=80=AFPM Kuan-Wei Chiu <visitorckw@gmail.com=
> wrote:
>
> Hi David,
>
> On Fri, Dec 25, 2026 at 08:58:48PM +0000, David Laight wrote:
> > On Fri, 25 Dec 2026 19:38:52 +0545
> > Bishnu Neupane <bishnuneup4ne@gmail.com> wrote:
> >
> > > slow_is_prime_number(1) currently returns true: int_sqrt(1) is 1, the
> > > trial-division loop does not run, and the final check sees y =3D=3D 1=
.
> > >
> > > Return false for inputs smaller than 2 before computing the square ro=
ot,
> > > matching the definition of a prime number as an integer greater than =
1.
> > >
> > > The public is_prime_number() and next_prime_number() API serves small
> > > values from the cached bitmap and only enters the slow paths for
> > > x >=3D p->sz or x >=3D p->last, so this is not reachable through thos=
e
> > > interfaces.  It is a correctness cleanup of the helper; extend the KU=
nit
> > > test loop to cover inputs below 2.
> >
> > How about (untested):
> > static bool nothing_like_as_slow_prime_number(unsigned long x)
> > {
> >       unsigned long y;
> >
> >       if (x <=3D 3)
> >               return x >=3D 2;
> >       if (!(x % 2) || !(x % 3))
> >               return false;
> >       for (y =3D 5; x / y >=3D y; y +=3D 4) {
> >               if (!(x % y))
> >                       return x !=3D y;
> >               y +=3D 2;
> >               if (!(x % y))
> >                       return x !=3D y;
> >       }
> >       return false;
> > }
> >
> > You can ignore multiples of 5 the same way, I think the sequence is
> > 2 4 2 4 2 4 6 2 6 4 2 4 2 4 6 2 6 ...
> > but the gain diminishes a lot with each prime you ignore.
> > Starting with the low numbers has to be better, you only need to check
> > the primes and they are much denser near the bottom.
> >
> If the prime number API were used in any real use cases or hot paths,
> I think this would definitely be worth considering. However, AFAICS it
> is currently only used by drm selftests and its own kunit test, so I
> wonder if we really need to optimize its performance.
>
> Regards,
> Kuan-Wei
