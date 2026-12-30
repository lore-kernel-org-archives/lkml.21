Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672992;
	b=vhQ4LPv0W7m9f67A4kCGUqzzLLmtJbJ9193Z/mogh529mSL78txZHJan2guuJXdAK5cw
	 fkBd2bMPpvjxcdyCk9oqz4+f+2El+WtgWxJgyKqGlXBSt0QvHfQMLoLjBFHEL56OzUMKc
	 MRzCo3Zm2veiNr1pX2b6BsleCEMa/RoQNzq8l6etdlqsqPAZp/yfj7WOW1CdHJYKGQqvM
	 5VGWwcUVFwU6xNhPpvVL698VjVRGKAougqogwIrrACHvq/wUX2I22wRFKJz8o6YxYGm8y
	 FMrJRxyCRRRQW/wRiVrfph6CZ9o9uAv4nRX79nZsy05acj/HmAuvMJFPq2uH3Z4sGmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xaJJkRJlPok9CQBgkq04f3BIEtVF91njaQ0WX8IrCTY=;
	b=A6GjkpVVFLmvrwRZn/732g+t3lwtgE8H2J/qdqeKGeBszO5AMG2m7xxIUBOo2zyfpZl0
	 E4zMCZC0w8VrWKzfkE4sNq7uQhXtxaOYFQZ9jBY+3c5ob9+EnrtY41xD2pw0BAkPRjleW
	 9cXEn75+QYUQgyVZscYdrHhstoypbzhDUzkN7gW37O2ejbcthFw1kVSLiE6duz6urHk9j
	 scUllp3mY7e5ok6IMsN8eJiLifm7/uFqx3ccAocu49S/6Pd2fVAhUS529TlfENJNTOaJD
	 8B8G8BlT4OOgfhHv5V7djJaLYAzvXab6yCEJGkwjsJooaKnQnNRr1kgSq5xWpo4rbUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLwRRxpd;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCE1606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BCE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLwRRxpd
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1540b4945so2706266f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798672990; x=1799277790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xaJJkRJlPok9CQBgkq04f3BIEtVF91njaQ0WX8IrCTY=;
        b=hLwRRxpdk3yUkCROjN06A/m+4vXdQmE4adVPymI120V+EJbCSlyEpPuX0zlhAGM918
         2fGNi1h6tgzkC4XatQOTsWrvF4OPGK5Jta2h/tWmAq/I2uNoy0gsRrWGFbxInGYx+ieZ
         4zC/Ge1KZwtPdo7IDz//l5eRNe6gpUEs8B1YFVdL7fIbfo/UnExtOvA+pTiYTKKth4qH
         kdf6K/+IjhIKrI+qeXOnnAdDlK4ChmuTyodFk/PmUm6VoziWak0522oEdqdjEIzqD2Pj
         qsIMyimoM3C6QMwFJEQnkg6eiFDTilR6iLxKGysdxosZbpnDe3Gd54ODVZWlxvWIFWnX
         YS4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798672990; x=1799277790;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xaJJkRJlPok9CQBgkq04f3BIEtVF91njaQ0WX8IrCTY=;
        b=Pr30yL6e9+5BduJtjCok9apqFKTnUQys6KjS8FsaGkPulQe0vrpskg12CqhP7FY3BI
         v3KXv2Ook02LRIN0GX4Yze0G5SN3CKAS8e5fu/viN2ib5RdWbDX27dpH64VbwRskKjMv
         ASWoO6lz2Y9kfK6Dj+JA7HHXIo8wRdBEtoTs4lhwDyw0jdtmyZ1HPMozrK6S7dL/8PL6
         QwKwygYm5PxR7HSJHMER21NWTGP9QHUkF0aHsgqBdpvHAIUpFMv5DAxGrKl4A4cV6KR4
         XMv+Rob0D7NAhOB831S4RXz8jasEtNjoyP0v613SjVs0IPJ0KQXBuz1ZOh4fUTXIPBRO
         i7/Q==
X-Forwarded-Encrypted: i=1; AL+hErEAMKDrvKkVpNlKC08GTi0Zj7GwmEc5dSF+7Is0vlBvTsL5cz/Fy1iLYqS2jT4w47iLLPtCegvJR+OVndI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlO1c6wceV3Ym47Kgt2YpkpKdchwM9pfxG5oH+ILhDwQLRhiex
	F+T5vRkZGlGpn1BgVot4SyoPCS67beOSW1+StMIz9sHV2hiJtAapuHYF
X-Gm-Gg: AZFdTZc7GA38Yjeakgu6hNooZLeschnPki0xQftmIUWVH5UXTPG3jIlYnGbVsExkBau
	KZ72DL/M5B7eHQcWsdwqw9anztS65jH0UOwDCLcmjc8g+gjGcexw/Z/AZLynsO97ZCTar26EpZI
	O6JIKfdbmq3e+xFfwidnbV9unfeSMHX+Zj+SkfvRZq1qZ7lvAL4v2MRRmTkSU+OKagvpH4wgdQq
	e2s0SmfsXocfQs2tsqRb4x7L5S2X8/IGukF4PEtAzReuSTndnTPOrhOpDyaHZGJrbKWuwMmuNn9
	tn8Mv9vI6RnPksB0/c3vSv4fdrWp5O6gedfeI5+iI/MgPgSwinLg/Sirk7YXeOx1+2bKOW/v2vn
	TcLWUITx9ejyhPkhY8rwdn4nQqYoUwtjcmummHwQPzVrPthq4KZAdqLlic4o5285voLIPUV3CDQ
	4jpBs0+0rPCHfUaIQBASDp/5rTCM6RvuUdzDQnzvKpJfG2TKtHJqmo4ebaRCjLiuu1oe6/yOUl/
	gR8MpSZakhuV5Hhn2CLOvvF8M9kNrlA1rvepHE5A1pdya09grOdlfqrRIczMhjXyH/eK2hJUuHH
	mlEMFEAU6LVCuCxqpTUkSe7g9H09WJUaa23VyU655zrgoJ3NjpwwSd3gT8FtRFWOzpgp6LF1Ci/
	7j4reQ0Lusxg=
X-Received: by 2002:a05:6000:4203:b0:4f1:5165:ec09 with SMTP id ffacd0b85a97d-4f15165ef47mr33490129f8f.30.1798672990078;
        Wed, 30 Dec 2026 15:23:10 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm7949229f8f.57.2026.12.30.15.23.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:23:09 -0800 (PST)
Date: Wed, 30 Dec 2026 23:23:08 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?= <linux@weissschuh.net>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>, Willy Tarreau <w@1wt.eu>,
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/5] tools/nolibc: reject base 1 in strtol()
Message-ID: <20261230232308.54fc773a@pumpkin>
In-Reply-To: <f19d7646-2242-44b4-ac24-38eb659dee96@message-id.t-8ch.de>
References: <20261230135747.406694-1-danishkhateeb03@gmail.com>
	<20261230135747.406694-3-danishkhateeb03@gmail.com>
	<01c6f84d-4b3c-4822-ba27-86cabddf5482@message-id.t-8ch.de>
	<20261230194131.5193ed64@pumpkin>
	<f19d7646-2242-44b4-ac24-38eb659dee96@message-id.t-8ch.de>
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

On Wed, 30 Dec 2026 23:19:46 +0100
Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:

> On 2026-12-30 19:41:31+0000, David Laight wrote:
> > On Wed, 30 Dec 2026 16:56:47 +0100
> > Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote: =20
> > > On 2026-12-30 07:57:44-0600, Danish Khateeb wrote: =20
> > > > Base 1 is invalid, but strtol() accepts it.
> > > >=20
> > > > Also return directly if the base is invalid. endptr is then no long=
er
> > > > set, which matches glibc and makes the next fix simpler.
> > > >=20
> > > > Suggested-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
> > > > Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> > > > ---
> > > >=20
> > > > Notes:
> > > >     An LLM was used to help with this patch.
> > > >=20
> > > >  tools/include/nolibc/stdlib.h                | 4 ++--
> > > >  tools/testing/selftests/nolibc/nolibc-test.c | 3 ++-
> > > >  2 files changed, 4 insertions(+), 3 deletions(-)
> > > >=20
> > > > diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/s=
tdlib.h
> > > > index cccb8922bde7..1d5f2b000266 100644
> > > > --- a/tools/include/nolibc/stdlib.h
> > > > +++ b/tools/include/nolibc/stdlib.h
> > > > @@ -446,9 +446,9 @@ uintmax_t __strtox(const char *nptr, char **end=
ptr, int base, intmax_t lower_lim
> > > >  	uintmax_t val =3D 0, limit, old_val;
> > > >  	char c;
> > > > =20
> > > > -	if (base < 0 || base > 36) {
> > > > +	if (base < 0 || base =3D=3D 1 || base > 36) {
> > > >  		SET_ERRNO(EINVAL);
> > > > -		goto out;
> > > > +		return 0;
> > > >  	}
> > > > =20
> > > >  	while (isspace(*nptr))
> > > > diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/t=
esting/selftests/nolibc/nolibc-test.c
> > > > index f8f1c30bf5ff..fa605a84737c 100644
> > > > --- a/tools/testing/selftests/nolibc/nolibc-test.c
> > > > +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> > > > @@ -658,7 +658,7 @@ enum strtox_func {
> > > >  static __attribute__((unused))
> > > >  int expect_strtox(int llen, enum strtox_func func, const char *inp=
ut, int base, intmax_t expected, int expected_chars, int expected_errno)
> > > >  {
> > > > -	char *endptr;
> > > > +	char *endptr =3D (char *)input;   =20
> > >=20
> > > This is not explained. I am also not a fan of setting this
> > > unconditionally for all tests. It is only necessary when the base is
> > > invalid.
> > >=20
> > > What about the following? In its own commit.
> > >=20
> > > diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/tes=
ting/selftests/nolibc/nolibc-test.c
> > > index 1ddbe1dd0619..c5819107a055 100644
> > > --- a/tools/testing/selftests/nolibc/nolibc-test.c
> > > +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> > > @@ -673,7 +673,13 @@ int expect_strtox(int llen, enum strtox_func fun=
c, const char *input, int base,
> > >                 return 1;
> > >         }
> > >         actual_errno =3D errno;
> > > -       actual_chars =3D endptr - input;
> > > +
> > > +       if (actual_errno =3D=3D EINVAL) {
> > > +               /* Unsupported base, endptr is not set. */
> > > +               actual_chars =3D expected_chars; =20
> >=20
> > Would it be better to check that endptr hasn't been set?
> > So set it so somewhere 'random' before the test and check it is unchang=
ed. =20
>=20
> It's not required by the standard. So the other libcs used with
> nolibc-test might not do it and we'd need to account for this.

Hmmm....
I've just tried to understand the TOG version of the definition
(https://pubs.opengroup.org/onlinepubs/9799919799/functions/strtoul.html)
As usual it is as clear as mud.
(The cpp version is even less useful.)
EINVAL for an invalid base was added for issue 6, but it looks as though
that change was agreed at about 7:30pm and the restaurant closed at 8pm
(been there...).

The MSVC docs say:
If no conversion can be performed (no valid digits were found or an invalid
base was specified), the value of strSource is stored at the location that's
pointed to by endptr.
(But only mentions ERANGE, not EINVAL.)

It would definitely be safer to set *endptr to the start of the string
when the base is invalid - since most code won't check for an error and
may well blindly dereference it later on.

So unless you think the standard mandates that endptr be unchanged when
the base is invalid I'd continue setting it to the start of the string.

David

>=20
> > David
> >  =20
> > > +       } else {
> > > +               actual_chars =3D endptr - input;
> > > +       }
> > >=20
> > >  =20
> > > >  	int actual_errno, actual_chars;
> > > >  	intmax_t r;   =20
> > >=20
> > > (...) =20

