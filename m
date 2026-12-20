Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753569;
	b=skp3du9cGbgivXg3HehqGTR1C2OOHfYJX7CGJ1WM8CyX1cZgcY1hJ4B/suV/QMsrc+Yu
	 t0saCmwZ2sVOJJR++7qfmRs3CmLPDz5mPL7PzJkz0aSWE7RZ/ln2iUUYzfrqN8S7pnl6V
	 ofv/fLqeKI0mMyy4KlV3eR9p+kSmwEFI1b+Za8dHF9KxBKvj/cs7aBAH+62gGW8CVHtRd
	 W6CWNr62gxjYyNbV/HxAtNXHOq43mjROfwjeXJZNye+0MCNFEdq1LSi1pmonWeSiKLcPY
	 xZ81gaGJOFrvUjnjOHxALRDZWSKgPEOmNGo9JyiYSy0Rmg7TtHP+X2XQCh9QZhrSgaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IfDNeA8Un2qlHptAf9Sr43ItN8IbkDw+bQvIw4EFNQE=;
	b=VIx0dmAvpSbcalOGJu6wPmE5LBeBqeV5Dv+IEugdJG63IPJzFJixeYcb5wYHW4cQxwOl
	 xBjJgTBgV/udHM9mlU0ZGjDX8j1r9GH31qwxY6vetQlpO2WZdr8xT9vJ1EGrKer2k0WcV
	 6hIgkHv2LmvM4VsOqXotYdoraOip+TTZTdf6nD0ap8fHGIswK4IbDyxJ/Si037fxHIPeQ
	 /6xG9vP4PdaAOcq4Mj56G44BjeA9qMpqFHv6YaEwbkcnT34yaZR3lyK/xkbuRc/ubyms+
	 iZ9KZnEgnQ/8myr+u8kzBC1z8WMPei8XUWoiq2gvbd3SaAMJjaWAberMuw0gSoDMZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbdSpE0n;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB9F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbdSpE0n
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so13193395e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797753567; x=1798358367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IfDNeA8Un2qlHptAf9Sr43ItN8IbkDw+bQvIw4EFNQE=;
        b=JbdSpE0nmKHeHUEI/PEeGjP9qhj83e/kRm2wdg/smLyD4Vng4DRm93gucisrsEuyVY
         t0nb01DgvuB/r4jE572XT0K2l3MHcLQE7tCuiegAMI3RIwQiTyNjNc52cR5WTp/omYXa
         aDIBaZQV+gXqXys5JGnNkcriUKqcDMT5l6BJjxwPNPg3aVshskYfs2Y0cJXngQFIoDDC
         BxrQer005do83zbRdY++BWmouDKxdisz5HsgMvRE/UCUPuw2SL2Y2Xtun545OQZ7PBne
         O6OmESslWIJ60N3ucSDbPgPRJdstzrK2W9JIqfe8Fk7hl3Y5ar0DeffcAWrauDKO9p9n
         uZtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797753567; x=1798358367;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IfDNeA8Un2qlHptAf9Sr43ItN8IbkDw+bQvIw4EFNQE=;
        b=idJ/NLhEIW9c8nzE2mtojSZPCtmxaRkHZRxiExjo2B/hNcz19+QFJGqNbgocmYHRMZ
         LHvvzXGDbYS4H5/pgGxuYbvezqh6DbQ30jXFzA7qnO1WC9ROTY++9rn9EanfA2SVxnR+
         u4JZiqEY+k2/OasbgleiLdsXb/SvfaKubvO1L71Zsmc+T0FEuNRbvX3dcfG+0AonRUiO
         7uF0zAUCVfsRBM/IMdIlArQxOz8An3Bg9gLrJ8XuHUDB8Pj5ZoeTOa23CBMrFpwUSpOn
         78mDTNP3NA+hrXQ2R/MZVa5MjTdRX52d5uoxq4Vh79j6/X5msaiKO0Od9fBsfKqSKZvb
         MJbQ==
X-Forwarded-Encrypted: i=1; AL+hErFtIZO7JwcVn0jCJTdEZQ4B+gcYq42u7AutX4k4G6c/BF8PmGqEYs2DMkHnYyf6ZHZUiT/vNNdSDG83uLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEreFa3XeoLXGUDs8rwpH6qTuJxZV14v1IWoy2MczO0EPboqZeb
	zHSxZ0bDguidnu63keWOA9BF9rfhOmEw22cbd78kHWbhISzUSMr2gF4Q
X-Gm-Gg: AZFdTZfjvFbj1E6KhfjwGBb5WP3VBVImgr7kGaP2uqpgseJ+oB2yHsVAhpfLpTjLOSA
	yZVOXvFqqoQBedy6nu+/+0am7Q5/Kfp6YAYKSHFvu/mNjWuzn5ao4Sv5jtfU6uEIiNCkr9CGVVN
	r5wyQkwMixpxFZnPksjarh4lQShDZuB5TkWRUjLzOpL0cdRi5/qgXjp+C/9XtrABG/5sQM8kQ/e
	ts+v85zO4/rsfad9o5wuGCZ0a38CegPEjmZhpUXcRrflC+gCgEy7/Bjf0UUkLGVkjUh7cM9yi/j
	Xn72nULWRW64hHmJEK+Cc8pD+EGAHKp1pCPZDv8jOf9KCOt6SnLcpcjKhuDs1gngfWc9nC0lREw
	QBugtXEXidw0nfJl4abXob/gvBQsNUCYEOQM5rkWW1g5CH5XqFx6J6DFOaeQdhDB9qgk2rU+lnX
	NquyUDkgbwdtxcH2oCyRg5FCACFTOADXV0/QsXMMJ7KQ/ti5D55KkHOCeTZR+XMWsfKw4xyqZgW
	MLXccvKZpiLqhKaXZWoAg2k+pPlbTMvhMFKwn7wVGCCdgTf3sawExsVTLnbEgocUiJMW6cDw8fS
	iWbR5x6i9lFtUOAL/Jt/KXcvoytnA13HkbUkeDoLi5vHNL9Y38zUYTk=
X-Received: by 2002:a05:600c:5248:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdb2575f87mr69887125e9.8.1797753566768;
        Sat, 19 Dec 2026 23:59:26 -0800 (PST)
Received: from pumpkin ([217.38.120.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm115925225e9.0.2026.12.19.23.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 23:59:26 -0800 (PST)
Date: Sun, 20 Dec 2026 07:59:25 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?= <linux@weissschuh.net>
Cc: Willy Tarreau <w@1wt.eu>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tools/nolibc: fix the multiplication overflow check in
 strol()
Message-ID: <20261220075925.47b4482f@pumpkin>
In-Reply-To: <20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net>
References: <20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net>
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

On Sat, 19 Dec 2026 15:05:05 +0100
Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:

> The 'val < old_val' overflow check does not properly handle
> multiplication overflows. Depending on the multiplied value, the
> overflowed value can still be larger then the previous one.
>=20
> Switch to explicit overflow checking functions.
>=20
> clang for sparc64 emits a libcall for __builtin_mul_overflow().
> Add a helper performing an explicit multiplication overflow check.
>=20
> Also update the testcase to use such a pathological value.

I think you should test decimal values near 2**64.
That is 18446744073709551611 (ULONG_MAX), 18446744073709551612
(ULONG_MAX + 1) and 1844674407370955120 for the sparc64 code.
There may be worse examples in other bases.

I think it is enough to add the check:
	if ((u32)(val >> 56) * base >=3D 0x100)
		overflow =3D 1;
to the original code.
The multiply can exceed 2**64 by at most ((1 << 56) - 1) * base
so if it would wrap adding that plus the digit will always generate a
smaller value that the original one.

I don't think there is any point having two versions of the code.

Oh, and the signed range code could be simplified by passing
1 for signed values instead of the low limit.
On detecting the '-', 'limit +=3D signed' has exactly the desired effect.

David

>=20
> Fixes: 0cf24d36bb27 ("tools/nolibc: implement strtol() and friends")
> Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
> ---
>  tools/include/nolibc/stdlib.h                | 28 +++++++++++++++++++++-=
------
>  tools/testing/selftests/nolibc/nolibc-test.c |  2 +-
>  2 files changed, 22 insertions(+), 8 deletions(-)
>=20
> diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
> index cccb8922bde7..08556ce75151 100644
> --- a/tools/include/nolibc/stdlib.h
> +++ b/tools/include/nolibc/stdlib.h
> @@ -438,12 +438,26 @@ char *u64toa(uint64_t in)
>  	return itoa_buffer;
>  }
> =20
> +static __inline__ bool __nolibc_strtox_mul_overflow(uintmax_t val, int b=
ase, uintmax_t *res)
> +{
> +/* Clang emits a __multi3() libcall for __builtin_mul_overflow() here. */
> +#if defined(__sparc__) && defined(__arch64__) && defined(__clang__)
> +	if ((val >> 32) * base >=3D 1ULL << 32)
> +		return true;
> +
> +	*res =3D val * base;
> +	return false;
> +#else
> +	return __builtin_mul_overflow(val, base, res);
> +#endif
> +}
> +
>  static __attribute__((unused))
>  uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t l=
ower_limit, uintmax_t upper_limit)
>  {
>  	const char signed_ =3D lower_limit !=3D 0;
>  	unsigned char neg =3D 0, overflow =3D 0;
> -	uintmax_t val =3D 0, limit, old_val;
> +	uintmax_t val =3D 0, limit;
>  	char c;
> =20
>  	if (base < 0 || base > 36) {
> @@ -493,12 +507,12 @@ uintmax_t __strtox(const char *nptr, char **endptr,=
 int base, intmax_t lower_lim
>  			goto out;
> =20
>  		nptr++;
> -		old_val =3D val;
> -		val *=3D base;
> -		val +=3D c;
> -
> -		if (val > limit || val < old_val)
> -			overflow =3D 1;
> +		if (!overflow)
> +			overflow =3D __nolibc_strtox_mul_overflow(val, base, &val);
> +		if (!overflow)
> +			overflow =3D __builtin_add_overflow(val, c, &val);
> +		if (!overflow)
> +			overflow =3D val > limit;
>  	}
> =20
>  out:
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing=
/selftests/nolibc/nolibc-test.c
> index a924d53260fd..eba074b2cd47 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -2118,7 +2118,7 @@ int run_stdlib(int min, int max)
>  		CASE_TEST(strtol_overflow);         EXPECT_STRTOX(1, strtol, "0x800000=
0000000000", 16, LONG_MAX, -1, ERANGE); break;
>  		CASE_TEST(strtol_underflow);        EXPECT_STRTOX(1, strtol, "-0x80000=
00000000001", 16, LONG_MIN, -1, ERANGE); break;
>  		CASE_TEST(strtoul_negative);        EXPECT_STRTOX(1, strtoul, "-0x1", =
16, ULONG_MAX, 4, 0); break;
> -		CASE_TEST(strtoul_overflow);        EXPECT_STRTOX(1, strtoul, "0x10000=
000000000000", 16, ULONG_MAX, -1, ERANGE); break;
> +		CASE_TEST(strtoul_overflow);        EXPECT_STRTOX(1, strtoul, "0x33333=
333333333333", 16, ULONG_MAX, -1, ERANGE); break;
>  		CASE_TEST(strerror_success);        EXPECT_STREQ(is_nolibc, strerror(0=
), "errno=3D0"); break;
>  		CASE_TEST(strerror_EINVAL);         EXPECT_STREQ(is_nolibc, strerror(E=
INVAL), "errno=3D22"); break;
>  		CASE_TEST(strerror_int_max);        EXPECT_STREQ(is_nolibc, strerror(I=
NT_MAX), "errno=3D2147483647"); break;
>=20
> ---
> base-commit: 7f77437e795bbaed6de60fa8b8bf1290eefaa5c9
> change-id: 20261219-nolibc-strtox-overflow-7235c8d740da
>=20
> Best regards,
> -- =20
> Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
>=20

