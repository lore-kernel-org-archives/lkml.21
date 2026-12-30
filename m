Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659695;
	b=Dv7P0bFZAJZssEvsSGN9SJjxFiV1zbdOixOyuGKiX/q8S7n0Bklo7XQEKBFPBWs53KK3
	 dOwwJ+RufcNp5qzUItgQ7QdKFmPaByTohRm+Qe7Ac5kHF/rl0x7uv1HhGtaJPOHpfyDk1
	 ofQp5oQF2WlpaJWJHLqVRew+wupqv/pGEnOQepJhQoqhi1rTdb9nlya2Qi9MTHegE1dM/
	 O2+CrzhNk6c9HZ+A/YKJQzh/ZSQ/rybAHh3SOGYZJln4/yeH57mM1/mMgMSNLJ33Ot0qU
	 +AnWMBGWDKgXhDc0htYlrFnYJROFCoDmJE6ogGI65V3Bk/DqZNWFkO2o9Jxxbp/7SQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+cakLnqpC2+EiF/2l25ge6CZQ0LZm5u9fG6CDqLVnq8=;
	b=ZsBzZaSXp726PlBXHU6Jsan71bCsRSqQ+UJKgC6rOcmWFlgaDUcEdeTI3npTjsnfkdtZ
	 d8FDnMxp7uQDexBatCwI1clFFhyNaRETAGot79ZDClSJPz8FSVb3vxAmeQIxJRd0vIcTU
	 Qn8Vd3ygLQtkkwD3OcWjAz1lqC/hv9ToKRRW1BWd3+ibfc4rvnXDHA2WaxTR72WqUF+1J
	 jkkAAcdR+4LvNk5ds/uv7OFzL+ZcubtUAxlod5gfNu3Rh8b7Ji3ALrX3xZL/XB5JpFGmH
	 S0lamFycyBv8iDJtB52oQHMsSChfiO7HGA/4Nqc2T+KYIWzh2YtM4f34Nf2TCS6QUPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MljJvnjd;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03920606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03920606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MljJvnjd
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so1686289f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659693; x=1799264493; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+cakLnqpC2+EiF/2l25ge6CZQ0LZm5u9fG6CDqLVnq8=;
        b=MljJvnjdNIUZP+Y9GDvyOXJ2wqfXFaZwS0AiB9vnwvmhXHEmiYUonhF6djRteUEaLH
         sCrXTOpBlcRqRAxQpCv4oWgK6r45Mh4C70xnHRzKvWQHHRBysccPa04vA+nj38RycFqC
         wDEcF1BgVFmuFYxBURFi/8pxUXyosQvFcao3l5o3AHnf0/aeO3zZw3sn8gVrLKjq96Tn
         HYXodQ/5HawBajv7JAuHElXp9Vkw+R3X0YEuQ39uYBPIqwb7wletB9l1j8CWy6w+M5dW
         7r2MOglE5G/exFJ1kPvJ8UU/SgJUR1zJMw0uQ2g/v1dbHnHrhkZ7264VPk1aJjYPmf8K
         La/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659693; x=1799264493;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+cakLnqpC2+EiF/2l25ge6CZQ0LZm5u9fG6CDqLVnq8=;
        b=aDFEQ2tva27b7E2Sa4xM3kuaPS+TpQq7UtNN7M7wbDW2gfBsYsLxicbQ2TmtRZSULj
         nxVwyUjOK3xf6Nlb1gjdVWXs53sELVgjJBg2y1PJmCEsQNvH0qD78EHOGWjzJvMOAa/v
         QG0Vi54pOxBbfQIrGSsPWElfu0czJz8N1l6n+T4V0Wyv9m5Q3uJdKR9qOYG4Re0U5MQT
         8klqe1AXO6oJSJ8ZIgXbrmnCdF5EbpquzjPExTFwvuhEDNK7tajjvTps57uFO6PF/i+g
         6NGowg4n1i37hpqwdZelru6S0Xqu7nH5VIDAUpL9wfdORExjtdqNVSGOgUpWvNg7TbR7
         7gGw==
X-Forwarded-Encrypted: i=1; AL+hErF/SmuvuxuiK3bf1fb/YEqoJ3V17FtdX51yESwwYGpXL3RNntAEJwOYCrsS9KkDfsK+b9cCp33EhXU77N8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5A20oRSdE/W6c3uluGprTEd0OtBEHBwmQrZOx6ouE5hOQQvVA
	NqAEslIQjZ1S/JLR11CQL0S3b1hJxQDc3eYTm2vdNPvkETfHguucBU91
X-Gm-Gg: AZFdTZej9fsH+CXiHIq4FPT9h3f6nYThbPJ6yib/+2r4GM0V1a574CFkKaeTaqFycUN
	ukiJMdr1eF9z6i4Rur1C1dvVmAtG3YjJwxywpdpwFAQE4tZKnbRr4hEgOiYo1oE9ZLlzXQQkqcp
	fTg1+iIG0nn+xde1JPNb+imt/eaL5LFW8syEDpJzI8j+8wlZWb5evVFJNN6VDtOW8l8qtkHTh7o
	4z0aP3qJnYIEouEjBIohZ1HRWVgdLiAQYc5ZbsXAQNAptVHxvGC1C0grhxnpWE3SZ6nUXYx4yHY
	xKwaI0qB5EfTPgJEhZUf3Y6He3dsRw9Vkm+CEyyyvxunLHF31XQnC6PPHrw66d4v11yW4sbahKE
	DrgvTv4OM0UAt23SvHt8kw3kO8MS2ugxdPi4+bzts0XGhlVBAV9mH7RtbIrjvXwNXgQ2MRhgdGt
	2+dpR4d0GdAW1/SEBs8CnMLwW/MqjUc+oGiRxktoz67/vL7Zkwi6m7wUuTJ2TZO/37lv5NbInHa
	JOiZj0DVoA9ataxCeiwPviin5Rcwzz0jG2pdGno1RDWwRrUnx1LvxCfN7bGOny+yugSQ7+e7w/7
	ED7GnlsdsGKy4iiaOD2p0JtA9HWJtFd0Y7g4mNCSYDSWe2JT61AIbd1b4yfkGJDl5WE5N5rptW/
	SE1zffsEBRRw=
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr446333205e9.34.1798659693170;
        Wed, 30 Dec 2026 11:41:33 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm534603795e9.4.2026.12.30.11.41.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:41:32 -0800 (PST)
Date: Wed, 30 Dec 2026 19:41:31 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?= <linux@weissschuh.net>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>, Willy Tarreau <w@1wt.eu>,
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/5] tools/nolibc: reject base 1 in strtol()
Message-ID: <20261230194131.5193ed64@pumpkin>
In-Reply-To: <01c6f84d-4b3c-4822-ba27-86cabddf5482@message-id.t-8ch.de>
References: <20261230135747.406694-1-danishkhateeb03@gmail.com>
	<20261230135747.406694-3-danishkhateeb03@gmail.com>
	<01c6f84d-4b3c-4822-ba27-86cabddf5482@message-id.t-8ch.de>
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

On Wed, 30 Dec 2026 16:56:47 +0100
Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:

> On 2026-12-30 07:57:44-0600, Danish Khateeb wrote:
> > Base 1 is invalid, but strtol() accepts it.
> >=20
> > Also return directly if the base is invalid. endptr is then no longer
> > set, which matches glibc and makes the next fix simpler.
> >=20
> > Suggested-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
> > Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> > ---
> >=20
> > Notes:
> >     An LLM was used to help with this patch.
> >=20
> >  tools/include/nolibc/stdlib.h                | 4 ++--
> >  tools/testing/selftests/nolibc/nolibc-test.c | 3 ++-
> >  2 files changed, 4 insertions(+), 3 deletions(-)
> >=20
> > diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdli=
b.h
> > index cccb8922bde7..1d5f2b000266 100644
> > --- a/tools/include/nolibc/stdlib.h
> > +++ b/tools/include/nolibc/stdlib.h
> > @@ -446,9 +446,9 @@ uintmax_t __strtox(const char *nptr, char **endptr,=
 int base, intmax_t lower_lim
> >  	uintmax_t val =3D 0, limit, old_val;
> >  	char c;
> > =20
> > -	if (base < 0 || base > 36) {
> > +	if (base < 0 || base =3D=3D 1 || base > 36) {
> >  		SET_ERRNO(EINVAL);
> > -		goto out;
> > +		return 0;
> >  	}
> > =20
> >  	while (isspace(*nptr))
> > diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testi=
ng/selftests/nolibc/nolibc-test.c
> > index f8f1c30bf5ff..fa605a84737c 100644
> > --- a/tools/testing/selftests/nolibc/nolibc-test.c
> > +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> > @@ -658,7 +658,7 @@ enum strtox_func {
> >  static __attribute__((unused))
> >  int expect_strtox(int llen, enum strtox_func func, const char *input, =
int base, intmax_t expected, int expected_chars, int expected_errno)
> >  {
> > -	char *endptr;
> > +	char *endptr =3D (char *)input; =20
>=20
> This is not explained. I am also not a fan of setting this
> unconditionally for all tests. It is only necessary when the base is
> invalid.
>=20
> What about the following? In its own commit.
>=20
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing=
/selftests/nolibc/nolibc-test.c
> index 1ddbe1dd0619..c5819107a055 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -673,7 +673,13 @@ int expect_strtox(int llen, enum strtox_func func, c=
onst char *input, int base,
>                 return 1;
>         }
>         actual_errno =3D errno;
> -       actual_chars =3D endptr - input;
> +
> +       if (actual_errno =3D=3D EINVAL) {
> +               /* Unsupported base, endptr is not set. */
> +               actual_chars =3D expected_chars;

Would it be better to check that endptr hasn't been set?
So set it so somewhere 'random' before the test and check it is unchanged.

David

> +       } else {
> +               actual_chars =3D endptr - input;
> +       }
>=20
>=20
> >  	int actual_errno, actual_chars;
> >  	intmax_t r; =20
>=20
> (...)

