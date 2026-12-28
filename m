Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500405;
	b=ympZ5lBXzcL/eqJtlc8CdeSxw9MX7Owpn2575tpn0sszz7fHx8EKkzfR1j3vY9nQ+rwO
	 9+geTLSvXJQlEIgZQN/Oi4jSuau9tjMQo1CbVttdbF7T1xJTpmaSLfcVUks7xTqlF4ixm
	 532Xcki32oxrn0uqIh5OJ+P1Nv2YAo2Fy6A6+Qz/kpCLX74w+wTBwWvbn6DdM04mxJkRI
	 qABa4WgacmdkLlcEnEv97CRe/cnUdzlY4zuVvBnCE/s0P5Jri7cRclVpVQ2j+UgBr7KMf
	 VR2FOJ1PIp9tQI4r3u+Rr2pSMaOWq00MPl7ppCtku9TBhvViWVZPQq46l1z2UEyjw2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500405;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=MM6nCWDlQ/RxQBerOmL86C9r7VoazDB9vJavw/HMECE=;
	b=ow00h+cyIyC5251A/CREbMC47LTDGgXoAa1MiJvUxxe8MfuVWBvRUz0aJUafDeC8Hgd+
	 woPj6j7l/Zx3dwFGjEZI657B5c1cYWKs87XTinUwHd6uaWwuu2NaOgZvfLTW44Oi+armL
	 y3h1O27VNyQDWdOUPL8OfWr8fGvOFhfNLPy+pcCWcAadAxhXBLccDjadfCB78vhvc1dW0
	 dPzv7zNrBpYZ0jN4hjaWKu12U8xgeFyC3FScBZqsG+MfARCGuMM3pV9hQF1yfhuOJlmgU
	 RfJTWA8qzYTLOkW/tbRIlCeaqDBAymlNvMBP0QA/sS0l86EUfA8Bc1gwUVlV/wVc8qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CPZwbN50;
	arc=none smtp.remote-ip=95.215.58.112
Received: from out-112.mta1.migadu.com (out-112.mta1.migadu.com [95.215.58.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A715A606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A715A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CPZwbN50
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MM6nCWDlQ/RxQBerOmL86C9r7VoazDB9vJavw/HMECE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798500401; v=1; x=1799105201;
 b=CPZwbN50RwMIqZQ6K4zJVQ8HG8zs8eqmSBIFMrWh0pXBX2xnFsEIx+JFkq+H8nmM9nDnBCHo
 waHX40uRjf8DimhxQdTsZ8vedzXygKK74yiBaqwYXhdMc1um9NDf7vjY7XGzW71N9RBe1LiWIPv
 oEXg+S3PeGQzrrWnZnl0/DTM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 27b6b0225b14b2b7;
	Mon, 28 Dec 2026 23:26:41 +0000
X-Mizu-Trace-ID: 27b6b0225b14b2b7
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
 boundary=4709329e6471d1e32ab7214907908fabd4c002ada3a45d6ed22ae994d014;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 28 Dec 2026 20:26:34 -0300
Message-Id: <DNWR6IZO1IKQ.1RUCOE5IPFRF0@linux.dev>
Cc: <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3] docs: pt_BR: Translate admin-guide/cpu-load.rst
From: "Daniel Pereira" <daniel.pereira@linux.dev>
To: "Lucas Adryell Ramalho" <lucasadramalho@gmail.com>,
 <efraimvander64@gmail.com>, <corbet@lwn.net>
X-Mailer: aerc 0.22.0
References: <20261225175743.50073-1-efraimvander64@gmail.com>
 <20261228231906.10891-1-lucasadramalho@gmail.com>
In-Reply-To: <20261228231906.10891-1-lucasadramalho@gmail.com>

--4709329e6471d1e32ab7214907908fabd4c002ada3a45d6ed22ae994d014
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 28, 2026 at 8:19 PM -03, Lucas Adryell Ramalho wrote:

Hi Lucas
>
> I tested the patch on docs-next by building(using make htmldocs) the HTML
> documentation and running checkpatch. The translated page
> was generated successfully, and checkpatch reported no errors.

Thanks for testing, this will help me a lot with the review.

> I did not review the translation itself.
>
One request for next time: please always reply to patches in plain text
and keep the history, quoting each part and answering right below it, as
I am doing in this message.

Thanks,
Daniel



--4709329e6471d1e32ab7214907908fabd4c002ada3a45d6ed22ae994d014
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE0pV0SgpuaEtg7BiSbAWK7sy8enwFAmsy8CoACgkQbAWK7sy8
enxYFg/+J3PUHkRVCW79yL1V8PhmVK/U+1YBPQid78mdPvZrqwC2ufHFX2qZsO+T
zY4q69v1FuDYgGMAyBhsfLIc3nW9d8jzID6HJRh5QR6c7+ChRlQqYwNyp0kvlUrN
OdYLYkL6lYfcO7sWGm9G5PzmGAMgrsmmv0HHlltVcEyb/msfXkALanZgte2aFCkg
XD6ULHC8R4Ax3VTj65uZFPk3K0TtglmD+koXG7fkjzDUAqPZE8tPi1NsMwe5iHRu
u0xKYgoCS4i11HgesxrrSGo6qmthuw3NSbbv+bz3J13yPI8npBZABQuVnJjs6LKG
XDfqU2IKikm/gE8hfXji6O3kneI6hUuBo5mGeMwDdiQ+ONuUZRT7p36P4dELY3SF
qHv6EGD/zevXJ5z24TOXxTAiQX03vWXKEPUywvuWBT8egh+6qui4IoPDD4FIu9M4
pey3oSjlcQ6xgUColwS74+0JvME6deoSfEjKw2mt2clXWGQYuMNCKY++FUQqyAy2
0e57f01/9ZuysFky0jPCs5vxbwT/o+URhzFFXEUMfJPeXctW2CXTDPSJSVW+qSj3
ZKUX5b7XeUwqouyKyR7LyZhNoMTF3FE/akOvTSzXDrPeer4iUZjBfSG96A56bwIa
J3lJuECPNzm7EJoYuq8pa3cYKT2SYhaCGBpMXOBUvgDVL5Sp25w=
=Nodj
-----END PGP SIGNATURE-----

--4709329e6471d1e32ab7214907908fabd4c002ada3a45d6ed22ae994d014--
