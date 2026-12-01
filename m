Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148430;
	b=m7qusV5TQ19gAfL3C+lm9y3I8JVeQ9C5tS+kzaGMv8V4oKPRUTe/gqRVsa2FCViMEdeb
	 BxYV9OwL+OS/VD5edG+m3VLbPy+E1NpMXFRO1nTCGRZTOSAuJf6f9wOJIuqGh+e6aX5ET
	 KsoyqsUWpeKUI6BvsvDJLj0r5iT/UMq6rz/5dZXMB6ioTEqhNGlVrMfypZQS8RMR6uNjD
	 oXA7wQT4Sb3Z7SgtvSrRjIKjKgJp29MLM5cRYnI/XWyMv+f7KQoBYDE1+AWp0wsisij9k
	 ehRk5C7wq59oUM2pWwPQkqTlOv3tLBRGVD2ESk7UfyEA9nVGopkhECuPxMmKfSw1JAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type;
	bh=QShVZZVSk+stnTtFHF0zVd2pps7dae+SuOd8nQnGFV8=;
	b=WCiDKW3+w8AajbPVWK7QoMv5rgFnT4SnjlO3Ax/tIYavJdPT0CbVbSxkupll6/xrinx2
	 OlhJwA85xDJ6GKyAVqGbWQYdCuIOPfC42MnYrbdH19caLuB8nb+0u4ESer/nIQveQ+w/x
	 AIQf8r2pMkTjTagGRJSgZXndKyPRNfp4LxK7GA7AN/VjUW05cr5RQKRBx0T2FK2BkGlR9
	 zhxLVSTGPXWao/AbctCvJRNocIdZUq0efglBiX1C5n0cpt1eu4FrZikQjhnRVXPAkqGhR
	 LxYR4ppD1UZNPAFUyrfmjSdBXULu1edUTujdT8/OHDzEaMWe545s6pgXMvuUSiduW7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikRuho4z;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B08606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B08606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikRuho4z
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso6468795e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796148429; x=1796753229; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QShVZZVSk+stnTtFHF0zVd2pps7dae+SuOd8nQnGFV8=;
        b=ikRuho4ztiZEcdvRshGVTvlsVy0EDhr6FiruVAZDPgGs86wGfRTYOZJaQgMZ/3BOer
         oTThMUKdsHcbbooFNw4lx25uQE+AgEeN+fYtWrJmLAE2pT51+PMBva/Jvv05H77hESGR
         rrpQ6/oAUGcZOIqlPReSXjr2T1DdpPNlMRB6PZlN9a1xSpp3O7T+dIdOEThnLMmszbbK
         BdOYG7K8AWrCViClqO8dfUvmtN1OKyfsyLbVnnDLBhFZw4uM+u8goPxPob7CR8HxEUXB
         1GUpdiVEjw4X26whrEaCHk9LxTEX4S1w2eBsWVmvwdYNe2SNs90g6DYsfkbDURtFwPgb
         7dog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796148429; x=1796753229;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QShVZZVSk+stnTtFHF0zVd2pps7dae+SuOd8nQnGFV8=;
        b=2Wp0Z1ORQznjgUiscafOsUvD2MhWxtMX2YUzGiW4hFsE3xcFLqjDAzZltGhHlGNIm8
         DQ6whOp1WAKtSzwgLfHHr6eUI1gDVKXHduIz/GPGwjSnBzeCCgTF+QAsMMRFu87npEJt
         JdWiYBi2WhZTmI5iQumw1DzQJy8byBhp6aC14yEyiIzpDVSQTfP+7xR40RfCqIT8DDkI
         9+VW7wq9JlRa/nhTQDCFooerLcaPFcB3MrhMiBaW1Gc8DXp246lPYfWSroe4QtgPotuF
         IWDW7mAxGZjW61tMc7xQkry19CzpgPLTZwry7l1oWKZxLlEXmmJXhCmrnNUAo7Z8oxBj
         TY0g==
X-Forwarded-Encrypted: i=1; AL+hErFRil5FS0z/mnTSApDHOVUeu6EvFHkN52t40qmLkjl4EhS8FSR19xSf17uHHlWfQfIM9b2nBCl0i3FE/Fc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xlkDoFOHZNOTL28RTusRdxnorgGC7eeDMvdoDHpTuAeWPIufv
	s/OzusfMvkzgku9b2NHS7IXmA/7/T78SVdMrm2/InrZPNiT8NWMy6Sw0
X-Gm-Gg: AZFdTZe6wK/EsjSx7j+IfATVoV9Y5kX3K1VgFfZD0AEhKzgjFGAFHAS68eCnKSxkMaV
	2nDlcBXijtbvG+K+6fQLJb4Y0kJSEOPKk88Wmo3gb1xPC3SJhi+HZCCXncyXz8VCxsSIecGnyO0
	UWd6/B0Owak4d+W3ZtA779HxdU2N76lPPmPXTSEUVO5hqf0rpc6Lo58M9UPrbV5PJMCronK//v4
	1F/ufoRZKaF5f031C1qXYUeleRu0C69vDAPgabokJ4K1RXNBurAZkgi6ahPaAZjZymERo3dimZL
	yBztiqa96Sk7Rbl5FiL8tAn0KrCfRLoCkx5wq5WPBv8jik+hiJ6itltIoGbMao4WaddluAQ3NDi
	rJ7Ia9g5TIzJ8tzEfA5L3ED74Pq+tgOXgucwW0oUHL2YM7yc5gbptWFHAiFNAXZjx3PCfRTJpsr
	8Nv6FKp7AYql6vj/e4XEIPUCNdx4DLnr1ik92uOdrQPgtwZ8bVsZ+wd9WbIPHwPwhBxTGyUClJQ
	vY6INACcRy5zy1mUG0qin2LnBL8CAZcXTxzIrWutkfpgHUv/veOQ0NKyMnvWC2iX6MZhsjwd/Nd
	2PvDSjD048KeO5KB8UyFBnVgEkGnfg3cg1zvT9uc2vsn9k0Hcg==
X-Received: by 2002:a05:600c:1d0a:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bb8880ef6amr804452285e9.14.1796148428898;
        Tue, 01 Dec 2026 10:07:08 -0800 (PST)
Received: from [172.15.174.73] ([62.28.7.213])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm628354325e9.3.2026.12.01.10.07.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:07:08 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <204d6653-fdbe-448b-8c47-747cc82a52a5@gmail.com>
Date: Tue, 1 Dec 2026 18:06:52 +0000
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
Subject: Re: [PATCH 2/2] scripts/config: print string values literally with
 --state
To: Daniel Syauqi <syauqicode@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796024119.git.syauqicode@gmail.com>
 <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------sgGeH2IKu3Q0RUSih6xMb4tO"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------sgGeH2IKu3Q0RUSih6xMb4tO
Content-Type: multipart/mixed; boundary="------------K6pesRgXSGDCyAqKtZDR8ypl";
 protected-headers="v1"; hp="clear"
Message-ID: <204d6653-fdbe-448b-8c47-747cc82a52a5@gmail.com>
Date: Tue, 1 Dec 2026 18:06:52 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] scripts/config: print string values literally with
 --state
To: Daniel Syauqi <syauqicode@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796024119.git.syauqicode@gmail.com>
 <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>

--------------K6pesRgXSGDCyAqKtZDR8ypl
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11/30/26 07:52, Daniel Syauqi wrote:
> With CONFIG_LOCALVERSION=3D"-n", querying --state LOCALVERSION exits

Again, this example is quite contrived.

> successfully without printing any bytes. Bash's echo interprets the
> decoded string as an option. Values such as "-e" yield only a newline.
>=20
> Use printf with a fixed format so that each query produces the value
> followed by a newline, including when multiple queries are chained.
>=20
> Fixes: d6686da814c8 ("scripts/config: properly report and set string op=
tions")

I don't think improvements in input validation warrants a Fixes tag.

> Signed-off-by: Daniel Syauqi <syauqicode@gmail.com>
> ---
>  scripts/config | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/scripts/config b/scripts/config
> index ba66b681d..143dae061 100755
> --- a/scripts/config
> +++ b/scripts/config
> @@ -214,7 +214,7 @@ while [ "$1" !=3D "" ] ; do
>  				V=3D"${V/%\"/}"
>  				V=3D"${V//\\\"/\"}"
>  				V=3D"${V//\\\\/\\}"
> -				echo "${V}"
> +				printf '%s\n' "$V"
>  			fi
>  		fi
>  		;;
>=20

Tested-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Julian Braha <julianbraha@gmail.com>

--------------K6pesRgXSGDCyAqKtZDR8ypl--

--------------sgGeH2IKu3Q0RUSih6xMb4tO
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaw8MvAUDAAAAAAAKCRDElYPCBXNxIAU8
AQCRfVk9jnv5izGyji32qVsF4XFWzM/oIFkjIV0c7/nZTQEAyh5DWpP51lNxbwNfefjrAHJDlri1
WnmmQBxUziXbYQ8=
=1+Y6
-----END PGP SIGNATURE-----

--------------sgGeH2IKu3Q0RUSih6xMb4tO--
