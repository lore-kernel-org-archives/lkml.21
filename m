Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798291443;
	b=m7bxoc/+RpYUokF7vmzQfnX19KJR3r8LgAskvs9B3WZx5UsCkIbeB6BxgaxuwLSI2Wnh
	 5t8rKuRY/QO0riT2vKotEC1X6IGDt+vqs9LYmDuBxfQ+j0Ry/spRt5qIZlvFr3Eq55Joq
	 LhplcyJWZ48pFLICSCq+ALqPdcsK3oRaAPIj7HlUeRS7tImUDEmNSCsn5DyJkVT2Jy2yq
	 eFvAr5gJeMhzqB5l93haxYxJGLcBjjJoWmH8HvcOYiF/3k3jby26eh8LzIYtu3uQMNqSb
	 OA7HqkLVoHKPYzBhsqRL29/UuJIvBt/4YrDZVip/i4jSV1dviXBLK/slr29aCauQGWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K+VH+Ot+3S5QxRGDeFgfXSXba3g7719cPv89Fj9TRfg=;
	b=CNhkI88Por3/JXec/XgprgZxLDZtFCP5l9QM9C2w2lVkqTjBTbr6qz/ZzJZ5PPa1Hl1k
	 aLLPcmI8o1/PQI7/l8wKtPkQhnpEHS3JhsK21hSX/4LhRr2jjiyU1UNjKZjnFcq6xnatB
	 PNp20GrmfDmHx3AvUZk+0vNgYCHQ1e331IdqcEAAcrSQAwcvvAddUSA+0lp88LAHWCVH2
	 kUVDKZ4WgT1czLQBea5rTef/HAlzHiWPeFMp9zRx7+3vLjdoMdJhQf9wFki3A8PjIK/mC
	 3Ejn4zBqLiEMW3z0NwJeE3fkXB7/0KMiiAXqkjUsRp0vlLAwjR493DQXfoZYOsNWzCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zx2c4.com;
	spf=pass smtp.mailfrom=zx2c4.com;
	dkim=pass header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20261015.g header.b=YEWdDT49;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58184606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58184606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20261015.g header.b=YEWdDT49
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c598e30a5a8so571387766b.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:24:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798291440; cv=none;
        d=google.com; s=arc-20260327;
        b=idIytSY2Sj86wQOmc/myuqDNtPl+RTvkcpnJT4JI/GyRr1l/qWmUWpxPKagJBU65HM
         kY7Xvt/1dNTYtAeD6H+ElbRGKECOejz8vLCfkZK3WLkyXC3HQ7qSwUl9ZSH7txMQqO58
         lppI6bgELjYJ1U7FOfxVF3prmOppXe7MqLy4KZ4oO/D97fsCoK4IDdhwjI3LyA1x+pZA
         s42Jyzpbf4EEcrGeOD+wJ2hP21zL3VO/AgRjsAYiQjj6QXHrxrnw414NDLCuM2vjUPS4
         +Nd9mp1iFhU5bMKIwt9+GDwvnz2OMScVC9dmClmED/nhlIP1Vg6EcK7CUlODui7xit5d
         RGcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K+VH+Ot+3S5QxRGDeFgfXSXba3g7719cPv89Fj9TRfg=;
        fh=DdIE8ikBaCgSGzpDFdjpKJI793v5if/XZFYNcfv+xD4=;
        b=DXY1FKX43xDOGOs2wFQMkqfSRIoz7ApUUkqSQroyLyxgNKPFbCNvIB2q7THwBnfqYK
         kdgu3CygpQcHth+86WNftCkgZ3vcZw1L65iVuf5yuAJglZ4bTaYVCRvj635BASqEGgmr
         pjKGGxuW5J0Ku8C81JuJ5OdyAr3zLsxucn7wpWdFCWxsi4M6TrtdDuF6FGr/z95WlnyI
         ULortYJFuMl3Q1tu15MCPU39uv+C52r2K/WkTLb9WqswiUrRyFsLzDfczPp+BEgghdup
         gLcv03tGy3+XPCu+Y+q5SufTpAzHc+WFONGzvGuDfclG3QXvFfIukF0DTdkNl1GnQGE6
         5hIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=zx2c4.com; s=20261015.g; t=1798291440; x=1798896240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K+VH+Ot+3S5QxRGDeFgfXSXba3g7719cPv89Fj9TRfg=;
        b=YEWdDT49UCkwcqaBcPaGu02AS6lfkv0Ovk+PHniJf+zmLrRswh96oYrr/Rp7a4lTTd
         RtZrZKCB9D7i4LDAAjr5THfBDCcHB9jn4bmC41pjIkVKlr6qvI6TfSpzG7kgO301z+om
         zXA1WlLcFKKdNQdAYYh0ZLsZ3B3OYFaMNBHQPBIlgzDEppbqDjz6/Q1hpT//NOEcfnzC
         fUGRVzBSjI86p6YRiFCheEbKm11tuCGDdftX++Q0OZXiBkr7VDitnrTwXQJkSFU3P8d8
         E8WZvgme+LTAPgTZ7MpEI1pvWWY+U+fmGOm8psy0NN43dP6dcnXRL0d4XFLox3cl/SGW
         APiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291440; x=1798896240;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K+VH+Ot+3S5QxRGDeFgfXSXba3g7719cPv89Fj9TRfg=;
        b=gKMsS7SODY2UDO5/X05GlPBz+zvukSBiDLHF5kN1rUI7JJXoLMIb7vOYU+ezhQL3YK
         sy45NYCzDWKsM6sbZZ9qDt5m/3QESRqc89HTqO8NFcf2tKmaxX9lHzvwCHy9IHHjp2g8
         dpZDOmwswRIofgSbFBN3/GkqRxbExUDhg/tACcNdRojxaurvraFFKQTNZJGV/cyyOwHL
         Ol2aTrz+Dfg4WSkB7/0UtVLO0GblWgscL46CqcDhjvSWswaJNnYm+9lWZCPEQAus3eSQ
         VvMoUwvFhmzr8FgOKLEbYqSshbifw2DZmQP5yOOKu8SvVcoNBTlirMJ44ZbmKKlKx9z4
         vSfw==
X-Forwarded-Encrypted: i=1; AL+hErGCP7jCrtl7QTjiVlc721X50YYkcpAqEJTHeefUMCVRoEb+E99EEJDw+2/qu52q2xSR7NNhJluNAhmBYkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqQ4wdY6/4HLwCTtgwX38DHjTfLCOWj5YSKiq2LdlWNyKpqGFe
	wLbyxIeljyb717k8IsKVaDePrtWhJ5rIpvltdFRmCyvjdkPbNGjj6w7T1c1WvokX5VcXhP5RRlM
	lvkt1qw5xh+w8rJ4KkYSxhTYaf2pl9Eptc+xs/kh37PA=
X-Gm-Gg: AZFdTZc5BXCIyVLkEWjNneg2jtPOPxDxVj4Gx8TacGHjfH5tgWvSBSIheN8ZTilnrUR
	08zuC6BVBKel+Q+eivWENq/+8C4U+rBU2HQorZyyMtqDIa3fa3QOVJVVLld5UajE2/BE4GDmN6d
	FF05OOxW3RwjDrNopKSp4CWbM5lmwyDf/xjwPhZu6iu9LC4XYR5bq0v+gS/1qyu+DiImOJFvnGB
	Bq0zArsMaoyPspb+eeg1h+UobrRBX5VG5VApHLYniViwHH1aed6NDZNz+Xn7Wtve8H18hKuJHtb
	pFQjTcdSIi0Zm9gE9k8jCPvm3FSFB4ezdt9zbQHY5lalsAHEtoGjKyo4f4A6gqZeZDzJJwrJGH1
	7JD4YSgmyh6KoCT7MHIdAh+2g0crz2iq+2zn8kZ7FzW8Xo7WSoQ9z2s13/V+eVy+6yP/D0EZXC7
	EOaziZXSXv4MNthNtzyxNHJc/Fm6v2QLq3LhE302QSMM8IEfxqtu4JClSUU8dsUrnrhTUX4wU=
X-Received: by 2002:a17:907:3f1b:b0:c55:9597:ce0 with SMTP id
 a640c23a62f3a-c59ea7ef535mr928143966b.12.1798291439984; Sat, 26 Dec 2026
 05:23:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260525184403.101818-1-ebiggers@kernel.org> <20260525184403.101818-2-ebiggers@kernel.org>
In-Reply-To: <20260525184403.101818-2-ebiggers@kernel.org>
From: "Jason A. Donenfeld" <jason@zx2c4.com>
Date: Sat, 26 Dec 2026 14:23:49 +0100
X-Gm-Features: Aa3M54qQ-ySOtVr1Lu-jEyrEBgjCKZP_14OflzCmO9jSMsIUVakGXHlaTnCHV28
Message-ID: <CAHmME9oit+i61W3tJpWL9VZ04i9kz=xLBJMLLBvHdX1M2pFNuQ@mail.gmail.com>
Subject: Re: [PATCH 1/5] lib/crypto: mlkem: Add ML-KEM-768 and ML-KEM-1024 support
To: Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Eric,

On Mon, May 25, 2026 at 8:46=E2=80=AFPM Eric Biggers <ebiggers@kernel.org> =
wrote:
> ML-KEM is a "post-quantum" key encapsulation mechanism that is specified
> in FIPS 203 and is based on CRYSTALS-Kyber.

Thanks for this implementation. I've been working with it, and in
general it seems pretty clean and nice. When it's merging time for my
stuff, I suppose we'll coordinate merging this too.

It looks like this implementation is pretty close to the specification
documents. It's rather nice in that sense -- algorithm-by-algorithm,
easy to follow, etc. I was wondering about the performance side of
things, whether you've compared to this to other implementations, and
whether you've investigated optimized implementations yet. Are there
other representations that make it possible to implement this more
efficiently? And so forth. If not, I'll probably look into that sooner
or later.

Also, it looks like this requires heap memory to run. This seems
likely pretty unavoidable, or only avoidable at a cost we wouldn't
want to pay. So we have three options for this:

- kmalloc_obj - what you've chosen now
- kmem_cache
- percpu pre-allocated

Do you have any thoughts on that decision? I may wind up doing
something similar for my super optimized IFMA P-521 implementation
I've been working on, so I figure it's good to talk about this so that
things are done uniformly.

Jason
