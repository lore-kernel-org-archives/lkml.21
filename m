Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564697;
	b=yzB/Qz2rSYEPY+FRvAR2TKQ5gD3KoACqkapc2RWcwe2/dXo4yFrc+bd7vwGoZ4XYqlhE
	 UvgDcornawj82fMVF45w0fHVp6vDJQJMXwQPz86MzxWuEzULtJ26foxg2WQYEBuSBpQwK
	 25o+TAs9vU7e2n8WQJ7SAKSNUIzobPxt51FmLAytrY1XEN4E/PzdkJP+ZHgiFcABmaL8P
	 shgyj8PI/gZ7uJYa+rXXLZH3gCDMj+mSNK6hAp+HKu46jidnZa+iMVcBNmLmhTZ98EFIw
	 01Qdyn+7+XA+/t8J0TSS5GFiCEVVBIj/fehOj+Dlvk0WDaBKuX6UQpGzzd7jb0CPKFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564697;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=YZBGhhXI8Br+7d0pTdZNv1m7gA2nvYsgcDGcpIe9WpA=;
	b=wvx40c+iNAJgzjYyua0t5sXw3yWYfGFh0NuGTnFzLwh4v425psXWhKEEXXIqH5MvF1d5
	 eZ2oBHer3j45Gj6oNgtOC2TC+U91zyCnj9aQBojnulkEfQLwfdyzbMcKAdN5hizxzwukl
	 stHzDzNgEaoDw8dfrNYGba/qOCGGQApklHzg2qrtAckcJIjUUwL97eCrPdmQ2GlbIa4cG
	 IOfRaw+xjJfe9+sMIR8nFqQZ3Ts8PUx4BS0/XwSzQ7woDKLUQfmCKyvqbr9aI3/ESFH8u
	 ZSDphWZx/fmYhnroXcfxiFiozaS45fHhYO4eFTChsTMPAn5vqSxcLwPsctC1FNi2fbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vW4YrN2q;
	arc=none smtp.remote-ip=95.215.58.161
Received: from out-161.mta1.migadu.com (out-161.mta1.migadu.com [95.215.58.161])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC3E606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vW4YrN2q
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lf0CNL1JIfohbHx6ZopV4gsFeZ//SaeeR+6QcOx8Bpw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798564691; v=1; x=1799169491;
 b=vW4YrN2q3ggQ1CSwwnSpU/rSf8CzFEFJN3eGf6YOvez7KVHGS0cCXCrKP99sGEITFoNKJYjs
 T4qctNGk9AJi57iNFqMcFsJq8Y3qlZbvRTo9f6dI0ujGTHRQglqQw3GqiLRCf36YBtJCOzeBALk
 G0ycoGKMG4U7tldGHztvwT90=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 03fd9f13c638a331;
	Tue, 29 Dec 2026 17:18:10 +0000
X-Mizu-Trace-ID: 03fd9f13c638a331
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
 boundary=ead28718e7daf4fde679b12363de2a270f69987579f3a4d8dace286ca19f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 29 Dec 2026 14:18:00 -0300
Message-Id: <DNXDYVR1LFNS.1MJKMH81NW1HP@linux.dev>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Lucas Adryell" <lucasadramalho@gmail.com>
Subject: Re: [PATCH v4] docs: pt_BR: Translate admin-guide/cpu-load.rst
From: "Daniel Pereira" <daniel.pereira@linux.dev>
To: "Efraim E. Vander" <efraimvander64@gmail.com>, "Jonathan Corbet"
 <corbet@lwn.net>
X-Mailer: aerc 0.22.0
References: <20261229153738.64017-1-efraimvander64@gmail.com>
In-Reply-To: <20261229153738.64017-1-efraimvander64@gmail.com>

--ead28718e7daf4fde679b12363de2a270f69987579f3a4d8dace286ca19f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Tue Dec 29, 2026 at 12:37 PM -03, Efraim E. Vander wrote:
> Add the Brazilian Portuguese translation of the CPU load
> documentation.
>
> Update the admin-guide index to include the translated
> document and remove it from the translation TODO list.
>
> Tested-by: Lucas Adryell <lucasadramalho@gmail.com>
> Signed-off-by: Efraim E. Vander <efraimvander64@gmail.com>
> ---
> Changes in v4:
> - Fix the alignment of the right vertical bar in the
>   CPU load diagram.
> - Retain the Tested-by tag from Lucas Adryell.

Looks good now, thanks.

Reviewed-by: Daniel Pereira <daniel.pereira@linux.dev>

--ead28718e7daf4fde679b12363de2a270f69987579f3a4d8dace286ca19f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE0pV0SgpuaEtg7BiSbAWK7sy8enwFAmsz60gACgkQbAWK7sy8
enwHkA/+MijLqGf+h1r1Y7XyKQ8eiv50FY19W0F71POwTTZ3XttqZ5gzZi9ISZgL
TZrDWTOGV8MHJ9tjwPJGjIK83qmTdMtdm4D8VAoXNBdNy7UsDK1gW/3ZSxWmf0x2
jJyGZARwN6zOSt/9wLoJWgPeb4sbTsFaEa3/m73NQh57206MwIPCjLkywEteXtpZ
7YNzUoXPGc0tOpYWoq/fmhJdx7EvJZs6SgAOO7ds9jLPUSqPjVYepLQ/2j0YLHnl
R8skr9o3AU8PVR8XSsOev+rYk33P9vcXPFIsdOgaUUQBxrNVx8TwHzkNV/T+LYeC
fuVbeLINhmPWN2f6mBbjxXoEWeT5/so+u50iWoqajM09sV/dqkKQvG4+cyp7eW5g
2voEkHFVEaAj8Rf+OCtUorGrdXbVomncoGqB6Wrq6APy8mrELj6Xn6XDD/7Ef/w2
H3JrZOyG9K+EBkPkbWWmw2atHZnz5O0qhPPgkli9oIbFOeaRdNMEgAVxG0pcuJJ1
t7Uh6DUPLOXdXFRUHMhCs4ru+M26bqrUdaRkE1I3YK9WIMdBUV4+0t8lY5WsgUja
qWqXDYgIOUSbnWssmMuo3EspPlXLpnniQjNb0rTVjFliPPKUl/dShNV2CwgNubSD
GGvIOhtWhK/zOxBbDqVby7iF7hoicN6XBABSbPCTW/aa7B/MeGc=
=nIGb
-----END PGP SIGNATURE-----

--ead28718e7daf4fde679b12363de2a270f69987579f3a4d8dace286ca19f--
