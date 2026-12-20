Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731420;
	b=FcWg2NtuON5qqHJemT9mTP+gLnK42XuOor+Ft2nHYZyFsPIxBYXVk0UFxe+/8SEOkUUC
	 U/wG1QEhcvCLoMaozWHydKwWhPAO7/sLKyOs6UEPsuOzk496pmnkbBSJC2eKKe4pwlWLg
	 iC33eoPyVkkBzOFDYHKc0EXdxdYEeWqnFcbVtVxjUsPQmkjofyl7dG9WikNErOdMYL+fV
	 WUSEf+92I2QgS0tN5aBZ1v74J64BmWGzbbrwmsORoJDRfcKawM2CJt0ExLDJUtPrnOEY8
	 O/zdPXMtHnkNRORl49MAhozZUMhEpMahQuYPsi0B/e0OwnIr7muuSAwdXYv6/YsmVRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type;
	bh=EajhA3y/HXAEjWnyrbMeNJuB3ZdmUDMHrybxtjxkg3M=;
	b=NROdtO45FtkFN7s8snwWO61F1OuSPLDhhaoGLLDKk7+j/Ijw8DIS+QFZz4EctIdjrhkl
	 a7OFKCmw9BVtNDQPzqNUrw40XyicRUh1ygaTRfBA79dLS+R3oLEyMpPsMpQGvvl9rlVC2
	 LZgXwnFHKW85GdCSVUXcDMlUHOfHHcV3NrxcxWjaFNuTyWXgq6SGcbpCv/j+W8PQ1MGvS
	 yOHZdaSb5S+BS0dffKf04lLRZNpcKlmCRN45yPx5/my29KALVdfMBZrSZIt8tLImZlYvO
	 omb3uYMk8v/+S2wkhQsQBUvquidLNgCvUttVMd49Lg/TLuHjGjPK0M1ye8xM0At2iwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlXH6Z2v;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE007606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE007606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlXH6Z2v
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5607159eb85so5891371cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797731419; x=1798336219; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EajhA3y/HXAEjWnyrbMeNJuB3ZdmUDMHrybxtjxkg3M=;
        b=rlXH6Z2vzHB+04pzP9aqf7FaI7Ojfs9wAhC5N1ZF9vi1EBl1+bWf2GRAqqdC4GrFnb
         cFqcLpTaPgKASEzo4HXhErvAuZxCUigBFOrxASva9PgcZ0fjz7WwiWfCJvypbwKZONlu
         KjNTK+rPjtdPtEFlNBK2U15XuBecaZf8xunaKNQhA8px6sVF30WiYfPZkYrq5frjRdyP
         SwXQzwZSnys7cKtborFOifKtREReU4zCCrz9ENUBCkASnqfCv6d5oAYqx7RtPcEf09Zi
         XD+SgnzdSG343vYgd5uQoDOu5mUPAbEfy7p6fHQvdmEBmKJd+J9a4f7Y8TUe6h33zStX
         lzYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797731419; x=1798336219;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EajhA3y/HXAEjWnyrbMeNJuB3ZdmUDMHrybxtjxkg3M=;
        b=ypeYiDWq+9Khe4YgRxBe5e/9BR3WYlAtyjtAIqfLcq0hCElXSivMbNvlJQXNPxMSXl
         A6VgMLJp8nrD+tyDw9RjiNDngr+m202IFx3vHrRSGlQTlKShWv+j1Ir6dSWueYr24wLy
         2FsLIO9DbmICL4TDpo9tq4cogU4iB48totZ5amg2HbkiNMQxf2KWrRqLgZ/kIz4A+Zj3
         EEHQKHsmkJ9GNchfQRqaCdwrfrbI1sL6jEFHs5dxeG4p4vTzOmczCFbUixECRjLRqfSI
         eLu0B7MqfVAcunGAjh+kQ1EsgMaJdlUbmg/B3AqBZkvayhYj/zzxGI2ZM/7jByDmQYqG
         VvHA==
X-Forwarded-Encrypted: i=1; AL+hErF64Ltog1KqyrPEUROBS1t7RPJF5flKkgPnjlWfHMZoVvywLFzpn5oPJqbuNFBP102S4FS4OdWkOsfrmLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7udj9+FMb3uQfo3fsxwoetVH7v8Sw8r85fwX0eSHPbx4x2KJd
	i07kxAW11wNAK85JHeq+L3+6p80roHLEP66l7TLM7kfRq1qHBiZy1ojT
X-Gm-Gg: AZFdTZduEHLH1eWejfp5NCThTvSKmHd9RR63zvFN4XCuYNgrmuVmK6W8mQH7taI8/bK
	w2VFbaO4NkytzS6dwsoo/F0pdPhGvOubZRWmzMNTK7un1N0eDGHbdRIwiwheyUH7tvH3CYmOj2i
	5r93p6BpnV7YBoagRLA34Vc8ZmvxgUHCmmlRQa7mPlQ+6Xk9VJb0auVjbiJrU7Pz3E7BMZApV/E
	9b++5RWiwiWFe1JuQccon3Jh5FXyzyNS9fM5eDV/7frMLzr91Jc6ovEppfP+SCrgyCU9yCNOYId
	Syzi5YI27aIHHn+PTcMSj5lz/3SlDk6xIwYSZ1XRjs0doxZ7uiQtUQ5WNIRF7WDBDhF+oGmcxVL
	67ZjNKHh8aSFIZ0xVNQ7lJhlfX5oo3AjTnKwePq6suxbKvZQc86bzaI1ViHqmFWPZTmQ5qCUPXm
	aRx7JklaCVyM59MycdGVUxCidCR8kGIWq5VYnMwbkYflyS4353ZDXgvbFCtzG2rmzKbGQHnDq0b
	jRtErZgJ2WYnyP52a7O4TP34+yQ4yNqkLM2W3p6rpDi6cWUsPd97aP8w6h/zwsq0kyp0uRJhauC
	kCgWq8Niuy/uv0wF3J6i3ezfS3ZKTwsVrviV3wM7GZgcwOZgzEEnxqujThB4dOWVWbcUJXFSC/Q
	q5KxiohxnwF5/lbwkaDNHFq4QooT9MxiXD2TqZyxMEcUlZhuumGSwekjqEpOAUg==
X-Received: by 2002:a05:622a:4183:b0:55e:6091:bced with SMTP id d75a77b69052e-5606a5249a1mr52669401cf.33.1797731418544;
        Sat, 19 Dec 2026 17:50:18 -0800 (PST)
Received: from ?IPV6:2607:fb91:1cea:2c43:cafc:d88f:388d:fec7? ([2607:fb91:1cea:2c43:cafc:d88f:388d:fec7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm28250001cf.2.2026.12.19.17.50.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 17:50:17 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <ba1003b8-6232-4fc0-bc55-fdc6918244d7@gmail.com>
Date: Sun, 20 Dec 2026 01:50:16 +0000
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
Subject: Re: [PATCH v4 2/2] kconfig: randconfig: validate KCONFIG_SEED and add
 tests
To: Priyanshu Singh <singhpriyanshu9838@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: "Yann E . MORIN" <yann.morin.1998@free.fr>, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215231615.11165-1-singhpriyanshu9838@gmail.com>
 <20261215231615.11165-3-singhpriyanshu9838@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261215231615.11165-3-singhpriyanshu9838@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------6l0lUfMuvM1RDFSmup8i5wOm"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------6l0lUfMuvM1RDFSmup8i5wOm
Content-Type: multipart/mixed; boundary="------------dKU0F2l47gXWDcCK1T8bebF7";
 protected-headers="v1"; hp="clear"
Message-ID: <ba1003b8-6232-4fc0-bc55-fdc6918244d7@gmail.com>
Date: Sun, 20 Dec 2026 01:50:16 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] kconfig: randconfig: validate KCONFIG_SEED and add
 tests
To: Priyanshu Singh <singhpriyanshu9838@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: "Yann E . MORIN" <yann.morin.1998@free.fr>, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215231615.11165-1-singhpriyanshu9838@gmail.com>
 <20261215231615.11165-3-singhpriyanshu9838@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261215231615.11165-3-singhpriyanshu9838@gmail.com>

--------------dKU0F2l47gXWDcCK1T8bebF7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/15/26 23:16, Priyanshu Singh wrote:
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
> index 11cf158c8b4e..f68a12b44d28 100644
> --- a/scripts/kconfig/conf.c
> +++ b/scripts/kconfig/conf.c
> @@ -92,11 +92,38 @@ static void set_randconfig_seed(void)
> =20
>  	env =3D getenv("KCONFIG_SEED");
>  	if (env && *env) {
> +		char *p =3D env;
>  		char *endp;
> +		unsigned long long val;
> +		bool warned =3D false;
> +
> +		while (isspace((unsigned char)*p))
> +			p++;
> +
> +		errno =3D 0;
> +		val =3D strtoull(p, &endp, 0);
> +		if (errno =3D=3D ERANGE)
> +			endp =3D p;
> +
> +		if (p !=3D env || !isdigit((unsigned char)*p) || *endp !=3D '\0' ||
> +		    val > UINT_MAX) {
> +			fprintf(stderr,
> +				"warning: KCONFIG_SEED has malformed format\n");
> +			warned =3D true;
> +		}
> =20
> -		seed =3D strtoull(env, &endp, 0);
> -		if (*endp =3D=3D '\0')
> -			seed_set =3D true;
> +		if (*p !=3D '-' && endp !=3D p) {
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
> =20
>  	if (!seed_set) {
> diff --git a/scripts/kconfig/tests/randconfig_seed/Kconfig b/scripts/kc=
onfig/tests/randconfig_seed/Kconfig
> new file mode 100644
> index 000000000000..28d5cb225b04
> --- /dev/null
> +++ b/scripts/kconfig/tests/randconfig_seed/Kconfig
> @@ -0,0 +1,44 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +config MODULES
> +	bool
> +	default y
> +	modules
> +
> +config BOOL1
> +	bool "Bool 1"
> +
> +config BOOL2
> +	bool "Bool 2"
> +
> +config BOOL3
> +	bool "Bool 3"
> +
> +config BOOL4
> +	bool "Bool 4"
> +
> +config TRI1
> +	tristate "Tristate 1"
> +
> +config TRI2
> +	tristate "Tristate 2"
> +
> +config TRI3
> +	tristate "Tristate 3"
> +
> +config TRI4
> +	tristate "Tristate 4"
> +
> +choice
> +	prompt "Choice"
> +
> +config CHOICE_A
> +	bool "Choice A"
> +
> +config CHOICE_B
> +	bool "Choice B"
> +
> +config CHOICE_C
> +	bool "Choice C"
> +
> +endchoice
> diff --git a/scripts/kconfig/tests/randconfig_seed/__init__.py b/script=
s/kconfig/tests/randconfig_seed/__init__.py
> new file mode 100644
> index 000000000000..0ac59ead8bde
> --- /dev/null
> +++ b/scripts/kconfig/tests/randconfig_seed/__init__.py
> @@ -0,0 +1,98 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +"""Validate KCONFIG_SEED handling in randconfig."""
> +
> +import time
> +
> +
> +def test_valid(conf):
> +    groups =3D [
> +        ('0x0', ['0', '00', '0x0']),
> +        ('0x2A', ['42', '052', '0x2a', '0X2A']),
> +        ('0x80000000', ['2147483648', '020000000000', '0x80000000']),
> +        ('0xFFFFFFFF', ['4294967295', '037777777777', '0xffffffff']),
> +    ]
> +    for expected_hex, seeds in groups:
> +        expected_cfg =3D None
> +        for seed in seeds:
> +            ctx =3D 'seed=3D{!r}'.format(seed)
> +            assert conf._run_conf('--randconfig',
> +                                  extra_env=3D{'KCONFIG_SEED': seed}) =
=3D=3D 0, ctx
> +            assert conf.stderr =3D=3D '', ctx
> +            assert 'KCONFIG_SEED=3D{}\n'.format(expected_hex) in conf.=
stdout, ctx
> +            if expected_cfg is None:
> +                expected_cfg =3D conf.config
> +            else:
> +                assert conf.config =3D=3D expected_cfg, ctx
> +
> +
> +def test_malformed_preserves_config(conf):
> +    pairs =3D [
> +        (' 42', '42'), ('42 ', '42'), (' \t0x2a ', '0x2a'),
> +        ('+0', '0'), ('+42', '42'),
> +        ('4294967296', '0x0'), ('0x10000002a', '0x2a'),
> +        ('18446744073709551615', '0xffffffff'),
> +    ]
> +    for bad, good in pairs:
> +        ctx =3D 'bad=3D{!r}, good=3D{!r}'.format(bad, good)
> +        assert conf._run_conf('--randconfig',
> +                              extra_env=3D{'KCONFIG_SEED': bad}) =3D=3D=
 0, ctx
> +        assert 'warning: KCONFIG_SEED has malformed format' in conf.st=
derr, ctx
> +        assert conf.stderr.count('warning:') =3D=3D 1, ctx
> +        bad_out, bad_cfg =3D conf.stdout, conf.config
> +
> +        assert conf._run_conf('--randconfig',
> +                              extra_env=3D{'KCONFIG_SEED': good}) =3D=3D=
 0, ctx
> +        assert 'warning:' not in conf.stderr, ctx
> +        assert conf.stdout =3D=3D bad_out, ctx
> +        assert conf.config =3D=3D bad_cfg, ctx
> +
> +
> +def test_malformed_falls_back_to_clock(conf):
> +    targets =3D [
> +        ('-0', '0x0'), ('-1', '0xFFFFFFFF'), (' -1 ', '0xFFFFFFFF'),
> +        ('-4294967296', '0x0'), ('invalid', '0x0'), (' ', '0x0'),
> +        ('+', '0x0'), ('0x', '0x0'), ('08', '0x0'), ('42foo', '0x2A'),=

> +        ('10 20', '0xA'), ('18446744073709551616', '0xFFFFFFFF'),
> +    ]
> +    for seed, forbidden in targets:
> +        forbidden_line =3D 'KCONFIG_SEED=3D{}\n'.format(forbidden)
> +        ctx =3D 'seed=3D{!r}'.format(seed)
> +        for _ in range(3):
> +            assert conf._run_conf('--randconfig',
> +                                  extra_env=3D{'KCONFIG_SEED': seed}) =
=3D=3D 0, ctx
> +            assert ('warning: KCONFIG_SEED has malformed format' in
> +                    conf.stderr), ctx
> +            assert conf.stderr.count('warning:') =3D=3D 1, ctx
> +            assert 'KCONFIG_SEED=3D0x' in conf.stdout, ctx
> +            if forbidden_line not in conf.stdout:
> +                break
> +            time.sleep(0.002)
> +        else:
> +            assert False, 'seed=3D{!r} stuck at {!r}'.format(seed, for=
bidden)
> +
> +
> +def test_werror(conf):
> +    seeds =3D [
> +        ('', 0), ('42', 0), ('invalid', 1), ('42 ', 1),
> +        ('+42', 1), ('-1', 1), ('4294967296', 1), ('184467440737095516=
16', 1),
> +    ]
> +    for seed, status in seeds:
> +        for werror in ['', '0', '1']:
> +            ctx =3D 'seed=3D{!r}, werror=3D{!r}'.format(seed, werror)
> +            assert conf._run_conf('--randconfig', extra_env=3D{
> +                'KCONFIG_SEED': seed,
> +                'KCONFIG_WERROR': werror,
> +            }) =3D=3D status, ctx
> +            if status:
> +                assert ('warning: KCONFIG_SEED has malformed format' i=
n
> +                        conf.stderr), ctx
> +                assert conf.stderr.count('warning:') =3D=3D 1, ctx
> +            else:
> +                assert 'warning:' not in conf.stderr, ctx
> +
> +
> +def test_unset_and_empty(conf):
> +    for env in [{}, {'KCONFIG_SEED': ''}]:
> +        assert conf._run_conf('--randconfig', extra_env=3Denv) =3D=3D =
0, repr(env)
> +        assert 'warning:' not in conf.stderr, repr(env)
> +        assert 'KCONFIG_SEED=3D0x' in conf.stdout, repr(env)
> -- 2.53.0
>=20

Looks better, thanks!

Note: we should refactor the runner, these tests, and the
randconfig_probability tests to eliminate the direct _run_conf() calls
as Nicolas did some months ago in commit 34f3b447600b ("kconfig: tests:
{old,save}defconfig: Forward dynamic keyword arguments").

Tested-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Julian Braha <julianbraha@gmail.com>


--------------dKU0F2l47gXWDcCK1T8bebF7--

--------------6l0lUfMuvM1RDFSmup8i5wOm
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCayc0WAUDAAAAAAAKCRDElYPCBXNxIFx9
AQC2LmVYNQ4hc2GI6RlcIWSESUOPAuuhkJwQ+1UG2ZM4vwEAzaDwJwksym4G777uOp3SeeC1akbB
EZqAIs8FAOYNJAk=
=zFsa
-----END PGP SIGNATURE-----

--------------6l0lUfMuvM1RDFSmup8i5wOm--
