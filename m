Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394975;
	b=ARyr8UEXn/LrFw40TTKs70y/CMtlYObQ2af/zvROqVODj9pVRpoi67WOrk2SDfD9cHFe
	 mjgLeARC3dvPicUuDO0UAV+4VAlcvAq4dCPe29vHFr8FJqgzR4b+fFlleaRN5rvrMr5vp
	 qFUporOBxF81zH5K10rYlbD4R5OtyX/A6nPub2vslrEMMcBjSGnj0c/fMLPdkdb/R0Phj
	 gX3GN3D9ulQjSU2s5P2+QPqbfsRxYAku8aY8WS/NwuqA+YkXj+tfaenlgnAMLhNSPYpk6
	 zLtFV5j5/qLh7xWPwOEsqr1S8mU9QGjMAaIKARp4mMVcUtyH4vmBy8h9u4vrTX45uyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9LwH/I4mmM595Ly/yxpsDn+s+k1/CmFhHDLZRwJdOuw=;
	b=Htrlo8xMaj5ilpteY42n7/i2VXf3K8tVorduLcmGnpl6EDwYUeGbkS4vWdo7McQ2xdsV
	 BjyRxuePrdIxmPc71JiJYf5bCV1IRFMIUNzWVsLVIUjwNqDafz6rjjpX0M0n++reE1Nom
	 h/ogmLHp0junzgEdiqiaVWeZOPRZZ0yPzuBCCtf1uhVHkFIhRJN9hZhyurYi/Acl7HsCQ
	 R3ovPsy4MTg4Gu2ThJ1g96UstOUyyI8xrl7m2c8wwxVWvfvwhBXIFzIenGyxmUWOwhaI2
	 b+1XVefpbsGPu+3IFnT3XSa8n9kZggaEN8MYkWVcFjjY/tiW07SlAJUk0ttGzD1dHIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XmAD/iV0";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A3F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XmAD/iV0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so38437665e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394973; x=1798999773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9LwH/I4mmM595Ly/yxpsDn+s+k1/CmFhHDLZRwJdOuw=;
        b=XmAD/iV02o+uPPXPpx2verREJzaS4j7E5Az6+1DrzAOE/MhEZ6Hac6dorkNm0fSmw/
         VMVg6dIY2WHvOXIIH2hb6PjyHMOrDO802XxS6x9FkOlyOXYdi7ZgyjLEF70IjHSnbIPW
         YDfXq6GSDGCS/6z7jGWPm+zbfUahUoebWUWRSG1fRv30l3HERy2tPaugl0LtcHQfBAOs
         vavPqy+E5KAFvXBv2Olgx+9pTwL7cDMifPz+gQWhPctsSPBQ72Ue956kPP7StDzU3akn
         fifIr0EpauCAHi5yDU/Cw7Y24jPVHx1JG1SZPDF7uJ2Am1oHKJwTbCUtCayvnmFbJ9pl
         FrBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394973; x=1798999773;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9LwH/I4mmM595Ly/yxpsDn+s+k1/CmFhHDLZRwJdOuw=;
        b=DER4jc19t9dGsVKQv+y3tNhszAdnmzKwuMpBsyFwqTD0Rz3vYQrZqxfjRPnigHjp9E
         RhRBPGj4+Aj1YLkfI2QkfcgHOr/2wZK7SAlnoA7s9h4ol9U+wKX/Rdw3rTe+ha4c4OuK
         1W+2QqolHDoEzAYCHAh5Ur7fq5UENqpV4OsDg2bZ+X6LqZJzK6NDK6sxBcwSU47435wk
         mBoyAsXM5vnmhAdr/RquMBKlRJ2ElnemhHQEjfIe74iJJRzLdMKh8aMpiUg6b6IZP8WR
         QPoXcoL+AevGmT5oKMvKd799bD6WfRLi+3kzinwaXnLtuTeEAriZZuoj+f9elzgLFHeq
         e9pg==
X-Forwarded-Encrypted: i=1; AL+hErEcc2tz/2emV3LZwvNOyQs3RJY8JuLwF6cPxC1TkwqicyPcbYi8CrY1sDvb+6dd7eTRMHu5euTZGqjBdAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT6EB1PT0LdX/Ts9udP0AGe5E5lqMeGBI8TFfLtFkeCtJlwnDs
	sJZNAgR43q+2xOONJL2g0n5yXk6kMSg4AP7eI41j9RR4ADLzXh9SCehC
X-Gm-Gg: AZFdTZcz/7S9o9i81lXHmPwf8BF/DJ9BhQJbRen2yZoOruy3NBL570Dh28QXamnOf7T
	uVP8Uk9s2wmj1+osUy3QqYWR/RESWngcKsxhjg5TR3Ua+NqWz/AEhBHhT2IuvnvKQ7zoVeq2y58
	u6fWoaQGjP7r6BGCbuE3U3mCnE2uWcJYtqXDR6X5o3szqHmoJ+ytn8OxAheJN50UxcvNgPi85Il
	aTaP1dfAl3qjZze04JnxxsBh4uuAMdfWk5nm3wfbUkNvnMKkel4bNFJzFvi38ohIOVeCDPz0pWK
	IHQuKoruV3CWzopYZHx57PGcudJnsIdm+DJxZxjRha9b6FZXjKA/L0sJ+jBKfJoVBPws9WrZVro
	upEgsk94kOm4dV43OkCg4hSnQZrJmngY3v7T3kZu7tKXWYtahxJrcRxvEiLC+ovZXBSTVF+wCo8
	EBou+y5Lyqvpv1v/0/GTZn+ViO/t/jjxWJWz7vLfhVp9sQUfB7Lc9tXQ8NYDee0SNkBEwnqS7ox
	k+yYKfRy207tEbjFvWSVt9DTkmVQq6hGFnMzysl3DWZk9QOAY74A8N8l/Xm+HMpgdDdO8HyR6rp
	R+RhvG3CFz6wUgXVsPkVE9oxi9XohlNwPPQJoZXwiJ2ZmEpYPLX85dRI+d8TF/n565nAWOOEb7i
	FaGhbSjHWnic=
X-Received: by 2002:a05:600c:4ed2:b0:4bd:acdd:b37e with SMTP id 5b1f17b1804b1-4bdcf8c6ademr276075645e9.35.1798394972760;
        Sun, 27 Dec 2026 10:09:32 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm410274035e9.1.2026.12.27.10.09.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:09:32 -0800 (PST)
Date: Sun, 27 Dec 2026 18:09:31 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?= <linux@weissschuh.net>
Cc: Willy Tarreau <w@1wt.eu>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tools/nolibc: fix the multiplication overflow check in
 strol()
Message-ID: <20261227180931.34a4f8b2@pumpkin>
In-Reply-To: <87fb5240-b099-4a70-b3f9-85b2ad8c8696@message-id.t-8ch.de>
References: <20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net>
	<20261220075925.47b4482f@pumpkin>
	<f8a2e0ca-49da-45b0-bed5-be453e14a4ae@message-id.t-8ch.de>
	<20261227145240.10a197ca@pumpkin>
	<87fb5240-b099-4a70-b3f9-85b2ad8c8696@message-id.t-8ch.de>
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

On Sun, 27 Dec 2026 17:41:31 +0100
Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:

> On 2026-12-27 14:52:40+0000, David Laight wrote:
> > On Sun, 27 Dec 2026 13:59:39 +0100
> > Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:
> >  =20
> > > On 2026-12-20 07:59:25+0000, David Laight wrote: =20
> > > > On Sat, 19 Dec 2026 15:05:05 +0100
> > > > Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:
> > > >    =20
> > > > > The 'val < old_val' overflow check does not properly handle
> > > > > multiplication overflows. Depending on the multiplied value, the
> > > > > overflowed value can still be larger then the previous one.
> > > > >=20
> > > > > Switch to explicit overflow checking functions.
> > > > >=20
> > > > > clang for sparc64 emits a libcall for __builtin_mul_overflow().
> > > > > Add a helper performing an explicit multiplication overflow check.
> > > > >=20
> > > > > Also update the testcase to use such a pathological value.   =20
> > > >=20
> > > > I think you should test decimal values near 2**64.
> > > > That is 18446744073709551611 (ULONG_MAX), 18446744073709551612
> > > > (ULONG_MAX + 1) and 1844674407370955120 for the sparc64 code.
> > > > There may be worse examples in other bases.
> > > >=20
> > > > I think it is enough to add the check:
> > > > 	if ((u32)(val >> 56) * base >=3D 0x100)
> > > > 		overflow =3D 1;
> > > > to the original code.
> > > > The multiply can exceed 2**64 by at most ((1 << 56) - 1) * base
> > > > so if it would wrap adding that plus the digit will always generate=
 a
> > > > smaller value that the original one.   =20
> > >=20
> > > This is still only an approximation because it truncates the lower bi=
ts,
> > > which might be the part which leads to the actual overflow.
> > > We can't err on either side of the estimation, it needs to be an exact
> > > check. =20
> >=20
> > Indeed, but the amount of the overflow is small and is picked up by
> > the check after adding the next digit.
> > While the 'builtin_add_overflow' check can use the carry flag, the
> > multiply one almost certainly has to generate the double-length product.
> > (although it can 'or' together all the high words).
> >=20
> > This is what I meant:
> >                 old_val =3D val;
> >                 if ((unsigned int)(val >> 56) * base >=3D 0x100)
> >                         overflow =3D 1;
> >                 val *=3D base;
> >                 val +=3D c;
> >=20
> >                 if (val > limit || val < old_val)
> >                         overflow =3D 1;
> >=20
> > Seems to be ok. =20
>=20
> That doesn't work for strtoll("4100000000000", NULL, 36);

I wanted to make the shift as big as possible to make the literal (0x100)
small.
My thought was that it depended on the base, but the max depends
on the square of the base.
Since 36**2 is 1296 you can shift by (64 - 12) and compare against 1 << 12.
As in:
                if ((unsigned int)(val >> (64 - 12)) * base >=3D (1u << 12))
                        overflow =3D 1;
OTOH you could shift 48/16 bits, eg as:
		if (((unsigned int)(val >> (64 - 16)) * base) >> 16)

(if intmax_t isn't 64 bits other things will break...)

>=20
> FYI I am happy to delay this until after you are back from vacation.

I am back, just still tired from driving 500 miles (800km) yesterday.

> There is no hurry here, especially as we are in the middle of the merge
> window and Danish's patches for the same code are also under discussion.

There is also the question of how conformant this code really needs to be
for error cases given the use of the nolibc code.

Of course, if you intend the the code to be used for more than kernel testi=
ng,
then fixing the error paths makes more sense.
But that requires better support for multi-file programs :-)
=20
>=20
> > It is a lot smaller than the code gcc generates for sparc64
> > using __builtin_mul_overflow().
> > The same is going to be true for all 32bit arch as well. =20
>=20
> As there are a not so many possible bases we can also just have static
> constants. The compiler can even calculate them.
>=20
> static const uintmax_t multiplication_limits[] =3D {
> 	[2] =3D UINTMAX_MAX / 2,
> 	[3] =3D UINTMAX_MAX / 3,
> 	[4] =3D UINTMAX_MAX / 4,
> 	...
> };
>=20
> (Or with a macro)
>=20
> That would be a ~300 byte lookup table. Better than an equivalent
> switch-case block.

Yes, I did think of that version.
I also bet that the only bases that ever get used are 10, 16 and
possibly 8.
And most of the time 8 is used it is a mistake!

>=20
> > I didn't get the corner case correct though.
> > You want the values just above 2**64/(base - 1)*base.
> > The existing code gets 20496382304121724017 wrong in base 10.
> >=20
> > David
> >  =20
> > >  =20
> > > > I don't think there is any point having two versions of the code.  =
 =20
> > >=20
> > > The __builtin_mul_overflow() is the only actual version.
> > > The code generation by clang on SPARC64 is just buggy. Especially as =
it
> > > works on SPARC32. But I'll see if I can coax clang to do the right th=
ing.

Hmmm... godbolt doesn't have a clang sparc compiler and I've not got the
cross compiler downloaded.
But if it gets it wrong here then all the places that use
__builtin_mul_overflow() are likely to be buggy.
(I also think that most of them should have 'sanity bound checks' much
earlier to avoid vary large values that don't overflow causing grief.)

David

> > >=20
> > >=20
> > > (...) =20

