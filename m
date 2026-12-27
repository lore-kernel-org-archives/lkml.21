Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383164;
	b=4CRylneRDpkmEvRMIQTmnEpAmQASYvYJKElrvWxr2qp1iUyP7rrqFebDGW2nB0LlarJe
	 QH9uRK4zlONQYI1cHPYpyPGTUvcaxTmfUV3ytmgXhECBrr+s/oDbm5BX+qZ36FKIHld/Q
	 52lnIFtD3yqjXOG8iMXj453wHagJ4erjAqtpNvgdSh0AW2z7uOwals7c4UzsZtkXUdfHb
	 FpP/6uMiuUQRVDNsBvSjQ9sVfhimZtQJ3fOPCaxHZLdbRvvpJNU538mNEtCVThaxtsQwc
	 kFAG1UAKFTj6K6AR2igR3pZOdmjpwDp9od9SIrN50mSqGLFxF4cbl7MsN5jiXR+LiAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8NtY3gGTe36Wz6JV9HsMlGcWwzrtYF+QzDGzxTHYSJ4=;
	b=Hs/3ruXs4bqJGmSa0uT5JNdkIXfMBPSPpHRzvbmPmR0p+LIFyXMx97AGUP4+lCGiI66g
	 5E++o8+BzFzNJbCMO6QMqA+XrIM1qLRnlecaxoSILELlqq3sw0MNk6X7kPr4wg0drvpfk
	 ebHtigtDqpP71eJZ8kBGc7CGCmVHdgiMawcBIBueyL67wAAErdZmhWdoo6JOsfNXJ3JIP
	 QdNyvuqnRiRL4KII9rgbuD9UlffJYx4TL11kd3XjgtBiKzMsGoaoWgLnOYjGe65338Xmz
	 AWw9bPJFJS0XuuB2sNeYl5vyq2BRxmxEaAssgdJQnobfhfsczjvLOY1KkBND/CBWb8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRsltyeE;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202D5606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRsltyeE
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so33221045e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383162; x=1798987962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8NtY3gGTe36Wz6JV9HsMlGcWwzrtYF+QzDGzxTHYSJ4=;
        b=mRsltyeEXCZGPKQe7YIaDjHyQLZiDs15doLZ60uuEfZ3eFncPlZ3otOxOzwk7b0mmJ
         Txoi5jD8P7dXZ4VQyjroQLMlbPfhoSat1YXPe5XxkT+HJkhQVR6YYWMenwEFLOV331eT
         wZMu6LMwOpYTfUtcY0QexZ9nzf+Vd8TVWYjxjwRNjmfV7uH2IxD3cRnXClnXulEm0qGv
         abTJ2o0YzOaYsz9lL8PjJ+t7sNGA5llamqdHBVTr0FKpgLMx0ahdFYjx3pwIplSPuxos
         5Fu5oJQwtiTxUxhL4ajJB/366oeavpeqXRyAqAJV3syxKasgThW1AxxAwoe2X9L2gmUv
         6MxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383162; x=1798987962;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8NtY3gGTe36Wz6JV9HsMlGcWwzrtYF+QzDGzxTHYSJ4=;
        b=BUsF3h7R4mcfSwSqPYG2J5O9fH5KgOciNopz/0VwXNARyLEPqhf+o82FYSX3CkHe7v
         UKp6eHEvYI8BhYwiVXmz9+VWeOKjmCIRUiFWjOABi3SJwpalFvnuDobNekZqrJG+HmT0
         XqMJWJZK2NAqAdte3BjDtDhqRinnrvEIEPfJDZuc6FGDDpV6u/riCZgkmeZCiYZM+yz4
         l059DMqMsUGjoY32D7wKmLMKxRqyUZw56ooaHd6To7VRkYmPdYgSGCNkmxOocueyHawt
         SbU766SifhJD8HKAuBb7dVxm7nKER2O4lPPJmruUki+I/crzbHRyCIE5krPH4hC3DVVh
         AjhQ==
X-Forwarded-Encrypted: i=1; AL+hErFlsdG53RiZZAS7EKAossEdEdVX9dMTNX0BrKmCsN/ponE+NxZ2KwLy27LmzQHU9BEh+aAbfWXK0YKPbIk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNIZR5MoeY92a2536ZCim17sqIShUS0Ar/ldLeMzIw5/VmUZEY
	JYvnzOF8RlFBSM1OFsLuhv7+tjyR6+vv0sBn/9DBs2U7y2BUfcxb+VqSCTjCzgpw
X-Gm-Gg: AZFdTZdp47HxkKF5ZV88N72I4tlvuOjTSKmuJhXwdknE9GcuBzohnpsRh4Cqt8NLsG2
	+qxlJ2Z8ZRH5CKmfh5pX6BPHFAKtJEQwNOvm6XyA7iBvJHPHPtOpg6MhpGSaNiylfz4e67u+zf1
	cwkRxPgN4wRr1lMM1orjoqRfPzFPo5kKsCICTJCHBLnJeloxD36PxbrwMBalUl6eA+WgQ4MSkxt
	WI9mlyS69BhgGxT136NTtE9f27CM99hkLPyEThbsbwhw8Pge/KRdiEajqxXOB7shFDJybPSSD0Y
	c+ut1OU84DvDNl1XkWUTA8mgkcLubsYUQA3EelBnYu1XjOaR6vFFYa3ZIxcVan+NXbfkQs/pMRb
	g4EzfQpS+wSLf2qH+iILc+9Vo3v4y6ccRbLv1xRucUBbbZcTmoAHIM+jb9HIQgjjYM7Py+RruUL
	KGK4Szhh1zvqUf0YVDEqoxgfUt9pTFPd9Eo0jWth0TyrX0bOgFKBaiti+tqQoMK9t/eiGjbgOYM
	hcqlfR+hXk7EwYND7+TklJKrp4FatNIEc4i8rRJ8mgzVRhGk48N46hADDp82M12A9a+tuAWbi00
	MGNMAKoKIAqC4oKFWfrn2Nd017mh+XA48TykgCehasFXuPCT7uW/PTmmtMcQPGzGCg6eJuvqTKS
	PJYlQdBxes0c=
X-Received: by 2002:a05:600c:3ba6:b0:4bd:c0f3:c058 with SMTP id 5b1f17b1804b1-4bdcf8a3aa7mr259448415e9.18.1798383162296;
        Sun, 27 Dec 2026 06:52:42 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm35388053f8f.8.2026.12.27.06.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:52:42 -0800 (PST)
Date: Sun, 27 Dec 2026 14:52:40 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?= <linux@weissschuh.net>
Cc: Willy Tarreau <w@1wt.eu>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tools/nolibc: fix the multiplication overflow check in
 strol()
Message-ID: <20261227145240.10a197ca@pumpkin>
In-Reply-To: <f8a2e0ca-49da-45b0-bed5-be453e14a4ae@message-id.t-8ch.de>
References: <20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net>
	<20261220075925.47b4482f@pumpkin>
	<f8a2e0ca-49da-45b0-bed5-be453e14a4ae@message-id.t-8ch.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sun, 27 Dec 2026 13:59:39 +0100
Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:

> On 2026-12-20 07:59:25+0000, David Laight wrote:
> > On Sat, 19 Dec 2026 15:05:05 +0100
> > Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:
> >  =20
> > > The 'val < old_val' overflow check does not properly handle
> > > multiplication overflows. Depending on the multiplied value, the
> > > overflowed value can still be larger then the previous one.
> > >=20
> > > Switch to explicit overflow checking functions.
> > >=20
> > > clang for sparc64 emits a libcall for __builtin_mul_overflow().
> > > Add a helper performing an explicit multiplication overflow check.
> > >=20
> > > Also update the testcase to use such a pathological value. =20
> >=20
> > I think you should test decimal values near 2**64.
> > That is 18446744073709551611 (ULONG_MAX), 18446744073709551612
> > (ULONG_MAX + 1) and 1844674407370955120 for the sparc64 code.
> > There may be worse examples in other bases.
> >=20
> > I think it is enough to add the check:
> > 	if ((u32)(val >> 56) * base >=3D 0x100)
> > 		overflow =3D 1;
> > to the original code.
> > The multiply can exceed 2**64 by at most ((1 << 56) - 1) * base
> > so if it would wrap adding that plus the digit will always generate a
> > smaller value that the original one. =20
>=20
> This is still only an approximation because it truncates the lower bits,
> which might be the part which leads to the actual overflow.
> We can't err on either side of the estimation, it needs to be an exact
> check.

Indeed, but the amount of the overflow is small and is picked up by
the check after adding the next digit.
While the 'builtin_add_overflow' check can use the carry flag, the
multiply one almost certainly has to generate the double-length product.
(although it can 'or' together all the high words).

This is what I meant:
                old_val =3D val;
                if ((unsigned int)(val >> 56) * base >=3D 0x100)
                        overflow =3D 1;
                val *=3D base;
                val +=3D c;

                if (val > limit || val < old_val)
                        overflow =3D 1;

Seems to be ok.
It is a lot smaller than the code gcc generates for sparc64
using __builtin_mul_overflow().
The same is going to be true for all 32bit arch as well.

I didn't get the corner case correct though.
You want the values just above 2**64/(base - 1)*base.
The existing code gets 20496382304121724017 wrong in base 10.

David

>=20
> > I don't think there is any point having two versions of the code. =20
>=20
> The __builtin_mul_overflow() is the only actual version.
> The code generation by clang on SPARC64 is just buggy. Especially as it
> works on SPARC32. But I'll see if I can coax clang to do the right thing.
>=20
>=20
> (...)

