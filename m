Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012310;
	b=ykh3j0ih2NoGCxOFG1gQSbVyNKDv1A5q/t1HzAkQnn3tZQelfnsxQI3Jbuvdza/P+vCV
	 /BJ8kCzM/BEJtbgYSjpTod63ZuWSbkufJ1Q8V9S/wyoIA+vTdeOj/GJKOhbTsXUdBUemb
	 XoeL1DBmHOXLa1s7AyzkDNkMPlfdMeGdVNrrZzYOAOocnstbWEYZihh37XZ3254/plDm/
	 RuEqhS9O9D+9ugMV/HeYGcHnJs9SE/vSYa+dGPeQIM7Jylv32hMNODt/l7uENSu4NPJrO
	 W0R2Sp4BZnyzzk9VfDchLvL7l/sDYXeo1g4In4fyyAqtXUcve9vozKE9+5ugdyoQXEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type;
	bh=Chv5JSGNwFfgyFohrvee4NdFYQXCHpnLzvb5gd3LjeI=;
	b=yOTkGRzmuMQEzf/RJEWUdh0PTc+WwiuCT+PJA+Xy3n3f2MTJnSlKoIKPgfyewbZ4rbux
	 cBSbIhcB/gNO3VQkkkmLEqtqA1MxBv8n9sBFid6FT3vyLv3xDGpVYk/FGg3NBw1htJZ9Y
	 lZnu9TPd5MMT3k6FzTI8jl4G16UK8nQ2WEvTALs3TMkRpdSv/+dM89HUmQYUiDrRpY1uw
	 vwZpgtCOw/o+7WzhqI872CaXRZ8hnab+JaQKfVYmuoC7AqMFicRMCn3IOyIdBw3c+XtgJ
	 rS6WXy5H6iVZytkgnLHoqVOduF8WxUxOq/hrwAWWOtBKV1aBgkcGZEvsywHXWdVN9cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iA4+zAcZ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DBC606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iA4+zAcZ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so8876315e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012309; x=1797617109; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Chv5JSGNwFfgyFohrvee4NdFYQXCHpnLzvb5gd3LjeI=;
        b=iA4+zAcZdyM8WLlXip0GnGRb1MfVSKU0uX2eQ7ZS1obFzXIkcX9FvgSYECmREqcthz
         YPbs5iGfXzRrNK0IvhKM2EcfQES8SfhIUdFeANbqsmfaDcM8wEMkfeU1BzdQN+GSTZvQ
         /2HEkubDQwRM8bXTmPe3JurwWyQ1kh49svfcBQuKk/7amleGJHtarvnZUc9R4W5aaHFu
         HprHlEaCWzKZvJKuMn2s8APuC2NJOwnVwA7LbJ9WNzIpUn/vsvxgwM41roqYNzoTKJVy
         G2HFnIFJW872bLsrL75/933EMTlCqK4Qdyyl8F1kU/aRoODeoxZJet94nyDUnTaanhVC
         /Htg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012309; x=1797617109;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Chv5JSGNwFfgyFohrvee4NdFYQXCHpnLzvb5gd3LjeI=;
        b=OzDUwUf+de0Cil7CluMZWCvCQwA2Yxj9Uun+vIoV1RZGmXJVAcSj9cBQNdhSXSHSV+
         pmhgaP7ueq/91UEJ3XYkMkoSxz2IxFcivFZviGEvKoFKtk9RPP8mo/bLkz37vhA8eDU4
         BidfdeT6e16H5rJ88sweXIjsG+EaTG8QnIDFQIkGzYs24g7cfSVybVP57ZpBZ01XcHqR
         Zqm9pIwHyH8jfIHd5vC3HlacM6dTG6vRijGBdTGPp7paf8Y5erGiOg6gkDvxRKHmohBM
         lTWDUItPRP0MBahUA0QTVd0efUgG7PKVQwqLIJxxmR9VJpx32Qqrs+RcNG3ynTu+uf5S
         JWGg==
X-Forwarded-Encrypted: i=1; AL+hErFs847kq02UqsZ/lN1Cx+AOQP005VWOMz6CMvbuH6nBqyh5wbprfzd+nRHQ3QgTNjlQRyWUsH6b/GgDFxY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BmP0ax5M2carIbJUMJK01ztguJTxK2rQZFGGontlF0IV1vin6
	xMVoYpNmnlsqJ4xbpPxfz2Rj/B51ePVzkOdVNAUp4jafk8ZN1AArnA5k
X-Gm-Gg: AZFdTZfs6wA28Wj9k4MZUOLjviAREUj4FLOQYPXg4gqEEhXQx9+qk5GltWSJb4aULrI
	9vPSrUuUylEqndWpmcvYxlGAcsyvC6qCij5G+K9eYNZYyl2PSeFAggeCFn7ITzf4Jst1C60n+eR
	Nr3+1Sg55+uayIIbEEacTpJMNIIX1a0dtJkJHtHfXYK3lGrUE5/QvnpQ0eh2ayr5VkwYXTv1fgA
	j9HI/5uJXaa+R8qDCJN3PgXS8Rjf9K/aJKX8K4FaokrqBBDNoTUTx/MjKONR1sXJLf7cTuasCm9
	5qLDpOlX/nirofLAhjLNaz6C+/7KnSLwTWN/Wd96e/Oe1zWyRrb82iK/yLNe1l5giwLj8ZZvXBO
	d9F6tmRohexoivL28nl/3aArvHLR6qpAKQd4fBVho/hSE4LMr+Xi8sQkE1PURZXwuMeBK27YnIi
	ZqLhkVYp7hQn4KzwleMgy+uuRgNuTp7XlIAhJ5ZRSD5MdYoyvowGIqsk5DMyJpmBv/V0c6bxi2g
	cACugnbeB3JP/iwkQRKI0GPb0dHTmSdeZk00Y0HWqIAolawU+/rDjeH9hVfpvv2j9ai/j6MHaFA
	yfK2DTS8UfHqMajkTb8ANbd82hTDo7lzxzxUItm6MZFGcMWuHEnQsbvKIV3aq9qCTfsv7gjlDE5
	KGaPY7nKQBRYOlOJ435cHmw==
X-Received: by 2002:a05:600c:4ed0:b0:4bc:1ec2:10b3 with SMTP id 5b1f17b1804b1-4bc27baaeebmr70359825e9.22.1797012308558;
        Fri, 11 Dec 2026 10:05:08 -0800 (PST)
Received: from [10.128.10.232] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm72276235e9.9.2026.12.11.10.05.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:05:06 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <b15381fe-3bdb-4ae1-8231-58b35a0e7bce@gmail.com>
Date: Fri, 11 Dec 2026 18:05:05 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] kconfig: randconfig: validate KCONFIG_SEED and add
 tests
To: Priyanshu Singh <singhpriyanshu9838@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: "Yann E . MORIN" <yann.morin.1998@free.fr>, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209072251.349171-1-singhpriyanshu9838@gmail.com>
 <20261209072251.349171-3-singhpriyanshu9838@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261209072251.349171-3-singhpriyanshu9838@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------3NxZFx2iOT48BlrvcDShwVfV"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------3NxZFx2iOT48BlrvcDShwVfV
Content-Type: multipart/mixed; boundary="------------nlXz831LKgl5X7uDXj6hi0nd";
 protected-headers="v1"; hp="clear"
Message-ID: <b15381fe-3bdb-4ae1-8231-58b35a0e7bce@gmail.com>
Date: Fri, 11 Dec 2026 18:05:05 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] kconfig: randconfig: validate KCONFIG_SEED and add
 tests
To: Priyanshu Singh <singhpriyanshu9838@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: "Yann E . MORIN" <yann.morin.1998@free.fr>, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209072251.349171-1-singhpriyanshu9838@gmail.com>
 <20261209072251.349171-3-singhpriyanshu9838@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261209072251.349171-3-singhpriyanshu9838@gmail.com>

--------------nlXz831LKgl5X7uDXj6hi0nd
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/9/26 07:22, Priyanshu Singh wrote:
> set_randconfig_seed() uses strtoull() without validating where parsing
> stops or checking errno, so non-canonical or invalid inputs such as
> trailing whitespace or garbage strings silently fall back to a
> time-based seed with exit status 0, bypassing KCONFIG_WERROR, while
> leading whitespace, signs, and > UINT_MAX values pass silently.
>=20
> Emit "warning: KCONFIG_SEED has malformed format" when KCONFIG_SEED
> deviates from a canonical unsigned 32-bit integer:
> - leading or trailing whitespace
> - negative values or an explicit '+' sign
> - values exceeding UINT_MAX or overflowing unsigned long long (ERANGE)
> - unparseable input or trailing non-whitespace characters
>=20
> erange captures errno =3D=3D ERANGE right after strtoull() because
> fprintf(stderr, ...) in the warning branch can overwrite errno (for
> example with EBADF when stderr is closed) before the second if checks
> errno !=3D ERANGE.

Thank you for adding the explanation of why you changed this, but I was
actually hoping that you could revert this change from v2.

See below for a suggestion

>=20
> When KCONFIG_WERROR is set, exit with status 1 before writing .config.
> When KCONFIG_WERROR is unset, consume trailing whitespace and preserve
> modulo 2^32 conversion for non-negative parseable 64-bit integers
> (including leading/trailing whitespace, explicit '+', and values
> exceeding UINT_MAX), while falling back to gettimeofday() on negative
> values, unparseable input, or ERANGE overflow.
>=20
> Add regression tests under scripts/kconfig/tests/randconfig_seed/.
>=20
> Signed-off-by: Priyanshu Singh <singhpriyanshu9838@gmail.com>
> ---
>  scripts/kconfig/conf.c                        | 33 ++++++-
>  scripts/kconfig/tests/randconfig_seed/Kconfig | 44 +++++++++
>  .../kconfig/tests/randconfig_seed/__init__.py | 98 +++++++++++++++++++=

>  3 files changed, 172 insertions(+), 3 deletions(-)
>  create mode 100644 scripts/kconfig/tests/randconfig_seed/Kconfig
>  create mode 100644 scripts/kconfig/tests/randconfig_seed/__init__.py
>=20
> diff --git a/scripts/kconfig/conf.c b/scripts/kconfig/conf.c
> index 11cf158c8b4e..d80a24e76f67 100644
> --- a/scripts/kconfig/conf.c
> +++ b/scripts/kconfig/conf.c
> @@ -92,11 +92,38 @@ static void set_randconfig_seed(void)
> =20
>  	env =3D getenv("KCONFIG_SEED");
>  	if (env && *env) {
> +		const char *p =3D env;
>  		char *endp;
> +		unsigned long long val;
> +		bool erange;
> +		bool warned =3D false;
> +
> +		while (isspace((unsigned char)*p))
> +			p++;
> +
> +		errno =3D 0;
> +		val =3D strtoull(p, &endp, 0);
> +		erange =3D errno =3D=3D ERANGE;


If you just replace this 'erange =3D errno =3D=3D ERANGE' with:

    if (errno =3D=3D ERANGE)
        endp =3D p;

then we can skip checking the trailing whitespace because we already
encountered the overflow, and your later check:

    *endp =3D=3D '\0'

will catch this too.

Also, you'll need to remove the 'const' from the declaration of 'p'
since 'endp' isn't.

> +
> +		if (p !=3D env || !isdigit((unsigned char)*p) || *endp !=3D '\0' ||
> +		    erange || val > UINT_MAX) {

then you can remove this 'erange' check

> +			fprintf(stderr,
> +				"warning: KCONFIG_SEED has malformed format\n");
> +			warned =3D true;
> +		}
> =20
> -		seed =3D strtoull(env, &endp, 0);
> -		if (*endp =3D=3D '\0')
> -			seed_set =3D true;
> +		if (*p !=3D '-' && endp !=3D p && !erange) {

and the 'erange' check here becomes unnecessary too, so you can remove
the 'erange' variable entirely

> +			while (isspace((unsigned char)*endp))
> +				endp++;
> +
> +			if (*endp =3D=3D '\0') {
> +				seed =3D val;
> +				seed_set =3D true;
> +			}
> +		}
> +
> +		if (warned && getenv("KCONFIG_WERROR"))
> +			exit(1);
>  	}
- Julian Braha

--------------nlXz831LKgl5X7uDXj6hi0nd--

--------------3NxZFx2iOT48BlrvcDShwVfV
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxw7UQUDAAAAAAAKCRDElYPCBXNxIFI6
APsG0TIjXUADko5lYAyfNPtaEt+yLmbLjhJzHBLotSfZtgEAjpbg5YFa8MVNL8tDUqKMHR10m9kt
ln2b9V4/zIi6cQg=
=TDnR
-----END PGP SIGNATURE-----

--------------3NxZFx2iOT48BlrvcDShwVfV--
