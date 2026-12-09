Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833070;
	b=zd+48hab8D/JIkDMZ9PsMiXffNea5iAD9bU1Ib3HK/cCcacKV2h273u8ktuEuHHJAIDT
	 ix3jv6EROG4tmplLEV43reWfbZgM92wCryvApETpqK4kWbjk0tnHOGM2xNFl8yMs8MzAJ
	 EDOtdzNFYEXfQzNJhyyiKuQiCPMoMIH/N5y5Z0mdFYUohr4mXjoXY55xjF3wjhutIFurX
	 PGtGV27Ia9d2L5hkAwHWNMSjQMC8nV4JEtJfkENDx8/zAZpFr7HzobyPByCsH61yoiMq8
	 0qWCoJ5QWSc6MKy4feoN6y2BJTHBFhul5D3UWqM3+yVN7Fc6ybtpJ8pi6nN3lTJQ3sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ecNl8ydUh/LQ8c+c88VvZhvSDsXdcS6+lPjnLDp/uKA=;
	b=wZbHEF0UBYq+4B2Bty3RhlYpRaNiSpHXttyeQeFKu4JujVG0XlCfQRxSlxbld0goutA8
	 PKsEIUM3FS/LZT5NN/Lw+n7PuFCk5IXbXcCq4PqfOpem2+Bossjo2WualSlQgcyR3zwvn
	 MEsHHC8pBXg4bEsvH/PKwc7vh0XWe+/5dbNhoahVITtRKWVOFsVFH1z5ws5LudLNo1tYq
	 j2kWyrKV1SClWv036mFD7+gKbDJ6CPp52xH0Omo7QSUymsCPm/h8VZeaR8fS/sCLKZQ8Q
	 1Incn1XaC0yQrGUuDE9cCuOQSF4yQ93kbXhqlREkku6JTE7/v3CESPNOBqzHnJy+nGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=m4UqgEzI;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9D9606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C9D9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=m4UqgEzI
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e47347279so650789f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796833068; x=1797437868; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecNl8ydUh/LQ8c+c88VvZhvSDsXdcS6+lPjnLDp/uKA=;
        b=m4UqgEzIcXtSJ1yyJRw4T3xsPoUtl583Z+kPjMAHwNcbY+VwoSxfYF+9W9wjSAftlA
         d/Z/KcVtbeeyarQ4h20TZEobGlB9er0TklYITfGtb6Hz7RD6To4/i0x90d7Sito0kDla
         +CbqR2XKX2oxejdxgSEnODKvcTHG/TZ8r/MRiZEo0TVHzNWIkWWC2yHX5NoZZXY7l7HQ
         z5k6QOEoh+6eQkhnfuxBcuK8er477Vq4lGL4e4dN8Jly5kGB5owi+s5qGXxA9vwT72v6
         10+Qd7eEMvVOTQSNwhQshl48mr8YjTEt8+0mRVAMxpIfeiBcIFy++zn7QZd3iHd35Irs
         l+uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833068; x=1797437868;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecNl8ydUh/LQ8c+c88VvZhvSDsXdcS6+lPjnLDp/uKA=;
        b=n4u6Y8uhX7f3/dUIEqPddOZevitB6Q00xphosiXeOnJzvlYuaAcm3FzueKpN1PfdZE
         VFxJmT/Q/QB1fOh8WZZFBuD5n4Z8N6+PTx4N0+g+gIRpxWjuXliTvR7HNB3ZefvR4CpN
         eYltnuW5Tvyu6dX26UW14gj+s8z7rHOsjhGzQNPzoxgog4uMjhl5NjCxm1O2dtcYheC6
         ODMDitweI2r7Wa8k8IXjF9nYXBNc79+gornA0SkRJGwrgDY5AaN069lxPwFbhBljxWQK
         RBJfuRCHhu0GKVmRyTvEzlJj7Ck3SZdCXxrQyv3bX1C81XZ/i8I/Ss4O2xlQWkR47fU2
         L3fg==
X-Forwarded-Encrypted: i=1; AL+hErGc5C9IRGmXaDvRa4/wMnp6d/9LcmuVVgtHhCVz2tQ34aYxBNEMPnCZJCerJRE6nMXZh6gwkFDUe4R+kN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZp+VwFJg+z2JpTUC/KoI/ch0EmeXuODi3rVk+InvACHfUjm9n
	4OWS7ukrVt+MHo22wAoiffgNFbwIImMiYkQqnNkHGUAzaPzjh9TMTcKV9hchP8GZq6g=
X-Gm-Gg: AZFdTZcMXVWspNm0DD1gZjBayQ9AvXpSryxY3KhboDPjiIXwxAtqs6T5/rTawJYAZ87
	HyGv9MWiLKQqRb+2XPQGQt5zbLJbF4jByA0Vxy9hu/09LiKSYKQrZVHDHG7O7JtUrxzZnPMTYou
	0+eCHIEgOWU97DPk6apel0s1oJuJdPEize/ZfHiXcGD2xhkcXXe5yGilWy84wZnwPcyNHI25pUS
	5Xv675B1iCsN8UPxnQhRFn+t9q4M6lHEMTHPAWdRidiYdc8EEuxViUM8zcS6+u5zqdRawZFsJds
	LQKiCs/7DzEvl2Duiw5Vpj+hnZj5CScuEzVlmeF4gN0dXvaXvuFjkCR3IBlAFU2wjY0C8PpDWww
	1kCMKeDxa8an5ZSfcCooxh2k4Fo6Lsbh1W6+AEAt+SHu2cKIc7eIaInNjO2u1e6hc3zRcq4g4Di
	TfS8AXJKs0dPvso8UmBRAEecGX0kKpaaioEENNFSLfEFlpsBKsYx2/w5vuC09o75mSkXaA64kym
	U1B87/cl6BvIvg/lpkHYZMMIITYmAlXjfbUQppT4yM9REKd5yA9EXanm5WaEHnkx8r5cPpphSDi
	hjxuy78KxUPuP13gHyZiy+xfdNDpvqikS+knWppHhsCOUMtQyAgoKihS6NN4EBXCHk0gQRVl1TN
	Hnvg8GY0syCYzvWXcgYoEgEGCawIOHuuv+ZwI
X-Received: by 2002:a05:6000:dcf:b0:4bf:2f91:dc71 with SMTP id ffacd0b85a97d-4e048f4228bmr4482161f8f.42.1796833067679;
        Wed, 09 Dec 2026 08:17:47 -0800 (PST)
Received: from localhost (p200300f65f125a08f083d174e4a0da1d.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:f083:d174:e4a0:da1d])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e02885b26bsm6988523f8f.28.2026.12.09.08.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:17:46 -0800 (PST)
Date: Wed, 9 Dec 2026 17:17:45 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	"Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, Frank Li <Frank.li@oss.nxp.com>, 
	Kieran Bingham <kieran.bingham@ideasonboard.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Herve Codina <herve.codina@bootlin.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Leonardo Costa <leonardo.costa@toradex.com>, 
	Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, stable@vger.kernel.org
Subject: Re: [PATCH v4 1/8] of: base: Fix stack overflow in
 of_parse_phandle_with_args_map()
Message-ID: <axl-59moaRErEDiw@monoceros>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="gr2cxohxegmsud2c"
Content-Disposition: inline
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>


--gr2cxohxegmsud2c
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 1/8] of: base: Fix stack overflow in
 of_parse_phandle_with_args_map()
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 11:24:16AM +0100, Ernest Van Hoecke wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>=20
> of_parse_phandle_with_args_map() reads the #<stem>-cells property of the
> provider referenced by the consumer into list_size. It then copies that
> many cells of the consumer's specifier from out_args->args[] into the
> on-stack initial_match_array[]. Both arrays hold MAX_PHANDLE_ARGS cells,
> but list_size is never checked against that limit. A malformed
> Devicetree with a larger cell count therefore makes the copy read past
> out_args->args[] and write past initial_match_array[].
>=20
> Reject a cell count larger than initial_match_array[], as is already
> done for each provider selected by a <stem>-map entry.
>=20
> A plain reference to such a provider, without a map, now also fails.
> Previously it succeeded with the specifier truncated to MAX_PHANDLE_ARGS
> cells by __of_parse_phandle_with_args().
>=20
> Fixes: bd6f2fd5a1d5 ("of: Support parsing phandle argument lists through =
a nexus node")
> Suggested-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
> Link: https://lore.kernel.org/all/aq1CSswlo57jZpMH@monoceros/
> Cc: stable@vger.kernel.org
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

That was a great suggestion :-)

Reviewed-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Best regards
Uwe

--gr2cxohxegmsud2c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZfycACgkQj4D7WH0S
/k4zIwgAsKIQljVcqjw1OLN+TqEc6O3eTyWR7+rsEdAho+4Kt1NU2FEIbiph5Hrk
To2rD9/ETrKavHnfcn7ajmocT+cyAgc1zta3MYV5V0NVvRkDPp/rgyqaRMqbHpiP
whY414V+RHCAWxg7+l0i+gzPN1stUm1pRPkdfDusvjyM5JdqAS/5Arunoq0o2Oii
nzf1Aqg+N90qDa/9hTxycvTFyy3hyLHQPol+AUrUO0Dg0Wt3mv8D9vxId1xxHhde
EIKboVI0cc7CAhIR477C1SkpZuxMw0rGgrKo6bxyN+WQMeJpXzrS39LJMZjl7VH9
6a+TtpBFC5yIZLbGGNDhfFPFECbdrg==
=f9Za
-----END PGP SIGNATURE-----

--gr2cxohxegmsud2c--
