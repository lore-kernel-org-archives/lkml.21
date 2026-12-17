Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505746;
	b=MIuc+aTCG+hauz+6LBa2IGG4YPp0rFSTz50/ra8/WrgUHcHqcqaEDZaoBD0B9s8JW9fA
	 ff8nfNUTGp4MrYmkpsgmLlpHHWKLVx83EVNR4Rnvxp8j+1gdMHsk2KsYcIJn0Ah9tVZ/9
	 HSZX40s40+KOywnoqL9lgLtevybWzc0H4RKVkbtLQ85gwcG4cbUuJ1+GRk9BvI42oCag+
	 nH5gSfo7iHN7z1XzzNFV3ocJvlxQTQ66mBeMwfImmEse9UtPL7fzbWe6wQv8OdYIOVee5
	 9fl0pFYuUVlF9wC2ItssugdsxxLydY1TGXFKrImih6P6eubTU5HyN196hLMRRhXTkpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wPzX0PsGsrf+QHgPbCjQpNh9Q6fsk812j23wcXY30AM=;
	b=l9jSwccye/UsLYHwDQpwZZeV7zkEzZdFOf2A/hzswnwS84/8oUFy7y4V5SuDxzGCM16m
	 0Qy6gb1oTwm+/3j8ncu8OVBGESM6n3W1TqvUPC7vdDuSZ3BGba6y+tleUd4kLxZlBKnjN
	 FDvCbG7ZjHDEjDVugHfdDsZTm0ktzvxALU/GHx4mffqmy720ps0UVqKlAIl75WpxvhwkS
	 Cpv2fEPlRO97tmrmBUD+7Nfm1+u9aIdrmJ8fTOVmWZuF8OCwqafj2bIwIHnmU47NFL/Iv
	 zvNDs+3v9B1oFVzPfux4dg31bRx5fof+r21SAJIMBzfGlb41C9HeqYlLDqldxd0Wczg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LOw1JxC3;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89817606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89817606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LOw1JxC3
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so4256355e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797505745; x=1798110545; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wPzX0PsGsrf+QHgPbCjQpNh9Q6fsk812j23wcXY30AM=;
        b=LOw1JxC3RlR4GCqoOT3ZYd2clzhL5HcpSJx+ecb/Yvh3iGPaCVx+8/lJPM11dHzPy6
         L2PKDsjglbpGo5ph4SCIz4unTav0TR+h3Iguupc7GRM0G2n7EXoQjHZ6b/MclKdcnDjQ
         wJo17X5Cui8Fx4wSLq0xO5pKKYu6yqiqt95MXG7g/Qu90V4acNCzO2M8mb2YV3Ggakpc
         aQoRt7jnIQNk+bMjNN4uB5gcMOUnC+/JZxb+mCLIQn/LcuqnjoEiTOnrHznFhD1AMSgj
         OrnTvK0BSyk3z9xXFZ24ma/vKUBuxHA/lHy/YLduzLMY8GfFFQYvVpneLzkHsGAav1Bw
         DOOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505745; x=1798110545;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wPzX0PsGsrf+QHgPbCjQpNh9Q6fsk812j23wcXY30AM=;
        b=gn6F+uIPaJ7pelT18OztVCcJ33B+qEPncxEqjPHuspI9GLUuFaxyB/kJxiLh3JZskA
         5AY8C+iy3ImvKxVDneOHuaG5Cg8xnnQ1ef6i8veM12GL3h7OxjdYWj5D42sJKsMcYgEp
         Iw2RmxXTJrYyZCm4AdrapQBvGbU5SKnqAvgLQsfF/aqDV2gVsNxDC3Pa9LeNfktPwoFL
         ccsciIygLZkp2ZNC8JlcU1lQKUa29mRGTHPWkrKR7Be4PDGQ2yfgKzJX17VUOlt9TirA
         793lLoTLEpcp/jw7LxG9nIJeN5ah0cSg836ZuxncfxEKqSV9g6UrrtMBOIOOH0SNJZtC
         gygw==
X-Forwarded-Encrypted: i=1; AL+hErEnNONZh1ZuYBF2Y9GLy6Gqvo799Gb026aM5DcnBwNGRAfwGZ6E9T3xKeWUMX1mewLlkdxtTq5ANkdVeqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxFraQ7HaYVF1XxCw1lIISv0qwAvqEpheUTNOsqFgz+SYkkAD3
	65e+uUM3O1zKDp9vQHNmsfmukhXfXmF+ghwc7LvDFaIwqQRLNLkN+QnwbV/bbsfB1eU=
X-Gm-Gg: AZFdTZd57ke0XbkXNoTKQ4QuB1JwklCy5Uxw1uy2Wby27FRWHUG/Ro4U3SBoAS0wc4m
	VltGEuZw8zBzDpsTBvudXXgcYKNlDiMQ+xEcigTaxw8H61nwz4xuRQwKqOuU5shwbef6BR6/nM4
	F60JyOQfBkRMFFGkf6Cx2ZCYdMDELq2yudHlA1LDHeoqgG2yWcB19hpnCSQ6ljYyn2qkiRFHuXy
	Sj5lRO7vamMFv6LyjIdlYx8DhKqBMsOIMXKBaW+/5P7+hs0oa9pVREOMMFkq0aUYBgYmQm4ycyg
	PijXVHXkPUnLfzsPYwYwxSkLzMLJ9DERxtGeYOVrGDMfejHbTOi4gslB3SI4oRW/UTVA4u9QOV1
	dgIH7kBrDFHQg7XXAdyt9wuViSc7m4wsYIcjEldQv7Co58jEeuGNKgJgcLHnMkNXZYKYkeMgxxL
	Wc7JwAVA4n1Zd6faasf+7HzF58LO556wWA8IRCn/R0jenAvrjrsl/+7mi/ZKGUSnnx1m06ZoLSW
	ED4bPBlrYOtxWZUg9SFcqfS/qtPEqSKReSj/xfgXF7fZFr82QKPwWyKyJqF4nFHYPZFCzCsj8dz
	+0XEUheaKd2Rml2cH3xMJiWCNqjGUCoFpB/L6ofET6Fg1jXQlzLMJdC05QNk4L4zuy6mMuEXG17
	iaVobfKVXRsYhuOMk/Nh1U+6CazQQCeeB6nNY7g==
X-Received: by 2002:a05:600c:37c9:b0:4bc:3a74:5cda with SMTP id 5b1f17b1804b1-4bd9e0b0e15mr24309985e9.10.1797505744854;
        Thu, 17 Dec 2026 03:09:04 -0800 (PST)
Received: from localhost (p200300f65f125a08b4975bf55e8fe523.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:b497:5bf5:5e8f:e523])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e75a6sm11389026f8f.52.2026.12.17.03.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:09:04 -0800 (PST)
Date: Thu, 17 Dec 2026 12:09:01 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Linux Next Mailing List <linux-next@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, regressions@lists.linux.dev, Arnd Bergmann <arnd@arndb.de>, 
	Thomas Huth <thuth@redhat.com>, Daniel Palmer <daniel@0x0f.com>, Mark Brown <broonie@kernel.org>
Subject: Re: [REGRESSION] Re: linux-next: Tree for Dec 16
Message-ID: <ayPCgkfneyw3mUrc@monoceros>
References: <ayK0NugVhE9_u9Vt@sirena.org.uk>
 <ayLK_VgvwdSZITco@monoceros>
 <0449b3f3-0195-4189-9a2e-06edd5c3457a@app.fastmail.com>
 <0209c9a1-30f9-4aa9-8527-748b5dfab110@app.fastmail.com>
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
	protocol="application/pgp-signature"; boundary="z5apuoxurzboqx3w"
Content-Disposition: inline
In-Reply-To: <0209c9a1-30f9-4aa9-8527-748b5dfab110@app.fastmail.com>


--z5apuoxurzboqx3w
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [REGRESSION] Re: linux-next: Tree for Dec 16
MIME-Version: 1.0

Hello Geert,

On Thu, Dec 17, 2026 at 09:07:31AM +0100, Geert Uytterhoeven wrote:
> On Wed, Dec 16, 2026, at 20:26, Geert Uytterhoeven wrote:
> > On Wed, Dec 16, 2026, at 18:44, Uwe Kleine-K=F6nig wrote:
> >> next-20261216 fails to build ARCH=3Dm68k allmodconfig. The culprit is
>    ^^^^^^^^^^^^^
> >>
> >> fafe6f4bfbb5 ("m68k: Add helpers to read and write the 68060's PCR")
> >>
> >> (from
> >> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/geert/linux-m68=
k.git=20
> >> for-next
> >> )
> >>
> >> conflicting with
> >>
> >> 625b37748a14 ("treewide: Stop defining __ASSEMBLY__ for assembler file=
s")
> >>
> >> (from
> >> https://git.kernel.org/pub/scm/linux/kernel/git/arnd/asm-generic master
> >> ). The first introduces a new section protected by `__ASSEMBLY__` and =
the
> >> second (together with it's parent) is changing `__ASSEMBLY__` to
> >> `__ASSEMBLER__`.
> >
> > Thanks for your report!
> >
> >> This can be fixed by using `__ASSEMBLER__` in the m68k tree without
> >> further coordination (as this is provided by the toolchain and doesn't
> >> rely on changes from Arnd's tree).
> >
> > I believe I have already fixed that yesterday?
>=20
> I double checked: commit fafe6f4bfbb5 is not present in next-20261216,
> but in earlier releases (up to next-20261215)>
> In next-20261216, it was replaced by commit 7a858fda92cad89a, which
> does use __ASSEMBLER__.
> M68k/allmodconfig builds fine for me in next-20261216.

Indeed, I was on next-20261215 and in good faith believed to be on
=2E..16.

Sorry for the noise
Uwe

--z5apuoxurzboqx3w
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsjwsoACgkQj4D7WH0S
/k4X/wf/eLcOs0Wx0yHM+VKgJXD2V8EmpH5Tc8eEQJdd9xSasiykoPz3B7ujLKFl
83PaMhzklv+RGeskFWoQa1IbRIo0FCox9Rs3kX8hpADnnBQYaI8Pq7lKThijVzez
gum/uK+e2VhBR4aXgWKAvHDDt409/BbO8I7k+njvSYuYpDq2GeSuOSp2r5wlLYJK
bnMXYmTE6zyZUs9QhOV6NfNAwF0qBU027/LsuXP0Cmt5/4tMCZYkC4AU0Ze47Hr3
fFLjK61I6VQENNRmmgqQqRnpnPeIOV20F29lThmq4+2khZfkGgIP1O9uPZW+FkcX
9bcWleDu0+m8dr/l32oosibYPBvxNw==
=tSRD
-----END PGP SIGNATURE-----

--z5apuoxurzboqx3w--
