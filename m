Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210966;
	b=Y7eKUYDLCyDkw/z/N9Es400/1gB/qZWdP0NhU7fEBJvQ1WLEIZ6sBQAqK5ZeFpazYt4s
	 1Z74ynmi/qyz4rzlQZKix8Q7uQgtSRJ2P3bUPrqK43wLXODee3ZzgHeTge7s/LzvirmhG
	 hEgxE/w8ZlpUFW2SrOdc1w2yH0MP6vDSiiBXm9yaOqRhfxYGv23lEZr6Bu6R1s3tXsUPK
	 XlzhEd0DGc948Y4sXdaeMEDijP5ppt5pNMallHoGRmSxbo46fedxWCrFJQP/Uih++wnSv
	 H2RugMHfVw7m1wIaT2tjD6pt7UoNfhS9g7QnxZmofsM7TjNUo0wgVQgMOLf0SyEardA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cKDkMlZ2x1XU7Ye7rhheqGA7Jz9RH6t+PXgzPGaX+Ac=;
	b=Hgodunb1EjteH4IMhEc8qOrBqjK0koeVeSq/5fkuHI04R4Adhwm8b0XaVqviPfIS5VN3
	 Rm/uzJQLbQwzimoojyjqPwf6ii1hV+ys4xqQDwKuDPa2ZHKsdltlentl/El6WZ1sAV7Wj
	 xJyxxsE7ONz1U4bUwUDy/26cheu7Es+OjbX/1ssg5U+3jvBIyDgM4SVCP1dk3vKL5APa5
	 i4bDWpj2SzMQXK18yczAZUpV/xB4hTHkvEuwZiab9B5P/De/EvXlFoYXzKqKd8xwNViAD
	 O0Tod/TmflSRNlPq/6E9/ulxJA/QOSCeOt7ASAk9aaJWdriAwheh8PMVe3A6n6EsFZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BSOYUGrt;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDF1606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BSOYUGrt
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so118376675e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210965; x=1796815765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cKDkMlZ2x1XU7Ye7rhheqGA7Jz9RH6t+PXgzPGaX+Ac=;
        b=BSOYUGrtW9ZXW1CjA4xxX0z4L64iop5gIe2kOC2dZLA0xwoPBlFuTyikAGXhjIzGx4
         jFHiKqwDq3T1h4SYDR+INGu2jNo+5Ef3mH9Q47atZ1rhCBh690Zn7ahUTkmj3LVEcC7l
         51zO58qcVaEcloA7u7xjd5OpV5gM0+iluAS8qyVOO8QH/Msur/XBEQv0h6lEmMTu2eeB
         9xEn4C0yV5OJ1NxnP2ciF8KTccpmpizvD8OJNF2FNB0uixmiTuKv2GmVsukXjObhnNiG
         Pd7RMsmM4ux1ifF79PONIbDFayv+O4R0MoI0IKfws9dmF97B8H5rl1BpohItKkWZGAFM
         9HzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210965; x=1796815765;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cKDkMlZ2x1XU7Ye7rhheqGA7Jz9RH6t+PXgzPGaX+Ac=;
        b=KkvcVB99nKxwgErjpgBiXKlSHS8vIdxF9Mea+lXJJvmsVBcIOVXFtzbrc7i6Z34YHY
         ld4vjs1UaeI28uyzMitXgNess+JPYbc8bEtOEtC/J77CSDkAcP3NmwXYerXdz+OHCBeK
         lUETayAqfckubkxeXRE3FaofrtV6ITIcMcKeRExCE54hcV0Yfr7Zh7c6bsZ6olHigs8S
         JKd8ZRf31q/dVYdYFxy7dO7shRvurD/6EXzQuMR2ajChxWe9jLXb9cbRjEWhemaEq7x0
         WqhvsGpcwXOYrH1GqS/CpnnsG7dRzT++Rhm0ZO3hM1kgHg5yCaQ/Gw5AVAeCwo9Igw04
         fSWQ==
X-Forwarded-Encrypted: i=1; AL+hErHjf5DXCmB79IlEu6O3hzeUTyP6ffLKqO7LFU7ajHdCcLTMcPiEKEbTY88owXgEYowbNnCmfOx5Vf+GoEU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/V8S9P5oCNxB5bR9zN3KYExVnKc4fLypanRDC24YlUEARh1acr
	56rwyyB6u2lsC0vBkCOakyCWGNRWLbFPukDzFeS6/g1i5uasAPQlZaNuvNfVRQJK
X-Gm-Gg: AZFdTZdTx4CbnzfL2/TTc0B86BB+aOM5HBR4k1fdS7VoctPcQxXlyAy+l9FWJKPmCju
	9fGa+CeXxZ/HZCxwuxx0tAoB0SkwnpOJjbCxNRIUkMEldhZp1MztY/FfarD86MSPKZ5oswLXPNk
	ha9LWSa8UJuXLabANJn/0YE05CXYhEA3tIpyJULMbq6sCs7NHM/TONSex+PsfRT/xj5OZHz/uQ8
	QErTjzAu0PEHXuRLuf93EO8VWoNNSU4MSE8vpHH/OIHRLOgUYZRpD87yZVNbDQVZIlB//oyyXoY
	WYCZhVjpHhJbZ/TvvEODoaF2Pte+ZSs/rscFXkNMACgzemrHiTLMbG2M9or4DP0bqVZBxxm5UvJ
	BD/p/iU7+wqkNLsLUtbesjiPyru+fkJ7QHrbZAYmJ29GyjIEk8VDInrmAkNLM3O2ckIBec2svEm
	mEWV78Wpb679veWKNqE0ZCJy1uKz1SIz0iUe6HyGVfXSzaBlSIEsIb4Lv4aKTLXDWaFzwpCGiGH
	OpXzcOyPlvYfclKcPKIfhowTcyvpCZKIUfdZPw1OZWBtARtUuHx2PJt10ARFp/+4AvLknW4wZ//
	71EoO6eFXpiNVArhAuDYtA5ay/VxUI1emarkqWeKVwKIiqjqfYH+K9Vt544WJdXu
X-Received: by 2002:a05:600d:18:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bbbe79011fmr224230255e9.12.1796210964608;
        Wed, 02 Dec 2026 03:29:24 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b2c5sm1057474105e9.5.2026.12.02.03.29.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:29:24 -0800 (PST)
Date: Wed, 2 Dec 2026 11:29:23 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?= <linux@weissschuh.net>
Cc: Willy Tarreau <w@1wt.eu>, linux-kernel@vger.kernel.org, Danish Khateeb
 <danishkhateeb03@gmail.com>
Subject: Re: [PATCH v2 2/4] selftests/nolibc: split out the structure member
 compatibility checks
Message-ID: <20261202112923.127f38d2@pumpkin>
In-Reply-To: <20261202-nolibc-fcntl-v2-2-651ff5781baa@weissschuh.net>
References: <20261202-nolibc-fcntl-v2-0-651ff5781baa@weissschuh.net>
	<20261202-nolibc-fcntl-v2-2-651ff5781baa@weissschuh.net>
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

On Wed, 02 Dec 2026 08:29:47 +0100
Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:

> A future test will add more similar tests.
>=20
> Factor out a helper to validate that two structures have compatible
> members.
>=20
> Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
> ---
>  tools/testing/selftests/nolibc/nolibc-test.c | 30 +++++++++++++++++-----=
------
>  1 file changed, 18 insertions(+), 12 deletions(-)
>=20
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing=
/selftests/nolibc/nolibc-test.c
> index a924d53260fd..fce755ffed14 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -58,6 +58,18 @@
>  #define SINT_MAX_OF_TYPE(type) (((type)1 << (sizeof(type) * 8 - 2)) - (t=
ype)1 + ((type)1 << (sizeof(type) * 8 - 2)))
>  #define SINT_MIN_OF_TYPE(type) (-SINT_MAX_OF_TYPE(type) - 1)
> =20
> +#define struct_members_identical(_member, _left, _right) ({				\

Maybe put the member parameter last?
I might have called them (struct_1, struct_2, member).
Those variables don't need protecting with a leading _ ...

> +	bool different =3D false;								\

... but, in theory, that one does.
(Clearly the calls are very limited.)

David

> +											\
> +	different |=3D sizeof((_left)._member) !=3D sizeof((_right)._member);		\
> +	different |=3D offsetof(__typeof__(_left), _member) !=3D				\
> +		     offsetof(__typeof__(_right), _member);				\
> +	different |=3D !__builtin_types_compatible_p(__typeof__((_left)._member=
),		\
> +						   __typeof__((_right)._member));	\
> +											\
> +	!different;									\
> +})
> +
>  /* will be used to test initialization of environ */
>  static char **test_envp;
> =20
> @@ -1903,22 +1915,16 @@ int test_time_types(void)
>  	struct timespec ts;
> =20
>  	if (!__builtin_types_compatible_p(time_t, __kernel_time64_t))
> -		return 1;
> +		return __LINE__;
> =20
>  	if (sizeof(ts) !=3D sizeof(kts))
> -		return 1;
> -
> -	if (!__builtin_types_compatible_p(__typeof__(ts.tv_sec), __typeof__(kts=
.tv_sec)))
> -		return 1;
> -
> -	if (!__builtin_types_compatible_p(__typeof__(ts.tv_nsec), __typeof__(kt=
s.tv_nsec)))
> -		return 1;
> +		return __LINE__;
> =20
> -	if (offsetof(__typeof__(ts), tv_sec) !=3D offsetof(__typeof__(kts), tv_=
sec))
> -		return 1;
> +	if (!struct_members_identical(tv_sec, ts, kts))
> +		return __LINE__;
> =20
> -	if (offsetof(__typeof__(ts), tv_nsec) !=3D offsetof(__typeof__(kts), tv=
_nsec))
> -		return 1;
> +	if (!struct_members_identical(tv_nsec, ts, kts))
> +		return __LINE__;
>  #endif /* NOLIBC */
> =20
>  	return 0;
>=20

