Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901244;
	b=orGERhBGNjE030JJHyFFXhLB7ta0yGaArKce8kcIMUD4V2AqGOZXm7YmWbL7yEsx9PRB
	 aMWhAJdvY2TtJVoxV16VFruCi8QbFU7a7qQH54Ax/1+BSgaiNtcMwfLWwhRWxXJM8ecnr
	 ix/HX/KTLZDK8cGbEWLAdVvf0lASF5kJTtlj0ilglk6Hgaeup4UvJ7Xn6cBC4N1kUVTSs
	 MCYk4jAYaV+2Sx9HDaoCIAgZGG0oQIIeJ5tyimiOE2KwxPMQGr1MRS9C/63VgfptvjImB
	 YXQ0+On+4B729Vxd2kAPeFsbM77eN3sqV/ETIGc/JlkwjtAbVC6T9bFmqzXKEgzzBGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901244;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding;
	bh=zW9tMt5M+qxnE77tGCuEwyf+c6iwW87XcsuW/o+C2n8=;
	b=0KMO8RqTDIbsmxHc8aFjpvGaQjd7VziJWP/WnW8neSxC6vMnHUa2OfYeA+R7xbBZH9cg
	 M2ErCHqB1H5YZzWNYRtW4D18yLQ/ijLzRKLd/B332TVYzOS+U1gnFDbLkBcxLWhdu6UNp
	 LaXbM4Ny4bQ+xZ8VtLGsUhN36oFGi5l5PqQfwRT/R58JpOhbZMEhf0FMVHK4mCJ+muwrd
	 +IR8YIRNjFtwecP3sklkNCkIbPfRvS9HGw1q21puLur98Y53v9ZZ06IxXRIM/aejoIHFW
	 PLR7nr8E8v3HvzuaVNo2D29E5vPazBzYBKnNmInzevGsUPAyg+jsMy+w1+M3duxEaJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Sc/6Vn2C";
	arc=none smtp.remote-ip=91.218.175.124
Received: from mta0.migadu.com (out-124.mta0.migadu.com [91.218.175.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C8F606A6A5
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C8F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Sc/6Vn2C
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zW9tMt5M+qxnE77tGCuEwyf+c6iwW87XcsuW/o+C2n8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797901239; v=1; x=1798506039;
 b=Sc/6Vn2CAHHU5lFAT6L857q616OjTTe1kKRZRylA4ckvB6yUfOamTc6GtoQB1oNCH7B9q2Li
 2IhPFgJMDzuonoEuQwBdmuII4NEuRB1zO32MzWIcVF8eQiSdx6kToyhYnih1wrIVFK00YFx6V3k
 aY1nIYrl5Zv9kPPkKnJZxpn4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 18ca1038f88488c2;
	Tue, 22 Dec 2026 01:00:38 +0000
X-Mizu-Trace-ID: 18ca1038f88488c2
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=2497c6430adaeeea26cd6ee5548fb8e7eb91a8e21200e6bb58b70dc060b6;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 21 Dec 2026 22:00:26 -0300
Message-Id: <DNQUSL5VTM1C.RJPCQ2OUGLPL@linux.dev>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Shuah Khan" <skhan@linuxfoundation.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 0/3] docs: translations: pt_BR: improve formatting
 and wording
From: "Daniel Pereira" <daniel.pereira@linux.dev>
To: "Lucas Adryell Ramalho" <lucasadramalho@gmail.com>
In-Reply-To: <cover.1797880598.git.lucasadramalho@gmail.com>
References: <cover.1797880598.git.lucasadramalho@gmail.com>
Content-Transfer-Encoding: 8bit

--2497c6430adaeeea26cd6ee5548fb8e7eb91a8e21200e6bb58b70dc060b6
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon, Dec 21, 2026 at 07:45:18PM -0300, Lucas Adryell Ramalho wrote:
> This series wraps long lines in five guides, uses sentence case in
> Brazilian Portuguese headings and restores two missing negations in
> the backporting guide.

Thanks, Lucas. I agree with the changes.

Reviewed-by: Daniel Pereira <daniel.pereira@linux.dev>

Thanks,
Daniel

--2497c6430adaeeea26cd6ee5548fb8e7eb91a8e21200e6bb58b70dc060b6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE0pV0SgpuaEtg7BiSbAWK7sy8enwFAmspy6oACgkQbAWK7sy8
enzTGA/7BiXkyk9bH2Tr8sodPdd+K4CzDUwkh406FBOuSR5yQP1YKOHkajk/N+0i
m/RkYa5AzcKgmD53iNzEYGpyI3ALPMn0x2Pi3SIVrTG1733UVv1lFlLwuJgnodol
WY5fCBkQ2Nerz5/viuvS5W6GGzD3vpMvIggRy5W3Xa200ME1bujIqcEoPwhoTKnu
wxhR7FoglBQpb1081AsVREsXmv/6zx0qjE63zYepFkuOxAfELMOwHAwQT2lH2DdB
Ma/N3J17gnBUTN0YavU/+h/wLVEEgte34Yxr2Tl2zIcKllG+Ww5lxzMU4z018HyR
T706At3/KqfStME+psETyah5YgKzT5tNWZpXLfkDy/GjDXRF6XZUulVS/mgMTPi0
Q6E14aS5euQ6QUEj5RglkRHfjqoAgDWZ1r2QN6zI5j0L1MxdabGvE2uoHxBXqrOq
X6MASfFngUrczj6xKMb7jL+e+weyfZSf7BkDplGmkg72uxY4hAyZrhCp1vzxYoX9
8PGjZ3AjZNgEmbP3LRUzfKdpSRx6YFYHlrmoxsE1R2cMUKF3RQ9rtu7XMLJbXV3p
nYNbzFU9vYN2meFzXNKoYoO7zsnIL3Cpiya9sd8d+eVSF0UbEUCT+v4rF5SMmvhS
lrHc6ItWtC1kfcyVasfn3k5NBfCEr9V1Y0NkZNubbU9DiWWknZs=
=BApf
-----END PGP SIGNATURE-----

--2497c6430adaeeea26cd6ee5548fb8e7eb91a8e21200e6bb58b70dc060b6--
