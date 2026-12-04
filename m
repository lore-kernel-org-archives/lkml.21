Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373763;
	b=qT4eIy4nxOU9yfRTdwGfLlpE9oBKTHDrvugRZ/NBIW9lTYtiQXN9g3YtmS8vEpWAbOOc
	 qjLc3Ox6YU+1E2o9vYwUu2vR14QhXPFsPYZnmSyVz0QcjsxFK0FPeYHNg5hOR7TNvBkAW
	 Dd2Mv0aj4lPaJnbUooB9umQOzckB+EMwT92B/5ncr4pp+M+XRtHVAVJHVq1P7O1d2xWeQ
	 FrhvZsHHOYBGzyD9FV6w5bbOtYAp0FzQKQAtPuehu5NY5E/3J+LufjUBwbpMENAi6kaNv
	 ODp3hQO/xudRh8dyzeLHX8J7upPQ7nhIbDqlWvdEagu3SJPUJf/atwcTe3P1aUueDWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FWMTE0n2+12tUB/lUTp8+x+Rs2JpRN5zOdbYrh3FLI4=;
	b=ce1tMWJ0qyTlaxqgwrXfK+nbAtl0GeAIZgmS+umYwbhC526gE5cZTtovQnpStgHps7/r
	 DOoljgcCdMgYngorf5S9cdxcRXhZgaexNLONUfDtNstqeqfie/fd31RlBEi6e1C5UeCxf
	 nIb66kybTs9Jebatp/ZOOJo2BN+GoXetMGVCUMLHgzKZk38iqS8Z1pEcw/duw6YulVB+H
	 4A87kjtLmVtqTLqdS1qKKrs8lXUHn0l+ieFLCSjUGoP4eSiWxdLJiYrIct3KfAgxyPZPk
	 GWbSYN8RqISE8tAcoiqe9TTz5FB06xDhmLVn66T+lEgNe1GNKqPPaxTeeMVQyzUqJxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WDY2iCyA;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A467606A698
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A467606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WDY2iCyA
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so621149f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796373761; x=1796978561; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FWMTE0n2+12tUB/lUTp8+x+Rs2JpRN5zOdbYrh3FLI4=;
        b=WDY2iCyAx8M7kfPWYy2WNW0mDjVysbM/1bieFkG/FiJFYcDitDPLKw0etDgI1Fifo1
         IBLnqdyFXvaAKKBhDVIjfLBoX/PEqP8jZBMsDKqZSvsNU9PAopiqwk2kH0135PEUv5oJ
         g32fq35UWEHQ+i6fYvMFZZELvMAqa7+m3o+XzSYd6PBwd4QoB6vCK1huUEWkT4N8zqlx
         qEjc3wBq1fqOpL21llUAjXgb3BQTWXIHV98y6L06+dgTCD19/Rhu2+Gli71yYrLeeNR2
         bIu3kXWpsYpiBEUjgj1bma3Sv9MpoGGm8rRu48oE7NDOTyGxlnpbJCte9F6NKFirausM
         Id7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373761; x=1796978561;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FWMTE0n2+12tUB/lUTp8+x+Rs2JpRN5zOdbYrh3FLI4=;
        b=p73a9tN+kpuFpRcXIVUw/p2DG6bzS0eKIg9Qvb4qCwN9phZon5XqeiNnTrcz1ni6uV
         PlEPYem80Y7botNEZ7rr77rDA54Laz0rpxDkPBjZrZzcOBK7g7icOhgIszLsx5JarDF1
         FqR0rhVtC2bd2OFwKCRCAx7shZlcdLZiqSm0BAjKDqa/oxIUXeQTeMFKGho0Y5z4G32f
         kCo6Jw7LWaGjxntdc2nEsLkc3lk8hhSUAMOEoFMnFL/I3Veq9F1NKynUpGCSMj0eoGcx
         6mvu24kCM00f6BOQmcWDIoH5jSZVr3+LT/hAMDPS5d9pKar4DxSxJXVxs+lq0+PI7R5z
         AeVw==
X-Forwarded-Encrypted: i=1; AL+hErHUFfIx7Jw2lUrG4mnFsRBkghrdspDawVS9azgQqFz+A5mVqFBRRbxY+KzYSvYbyy0ZUXKaD4FRmLdB6gM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vW65ZeH4uz/QKbYByyZH1CBw1NyOJ8zMEx2rglgmSargx2LGY
	SbF+j7uPVzen6wuGZHxL0hqG+1JUUSWJMATDlygVkbF1zJTRwXqZgCZPkGP6yY19ODw=
X-Gm-Gg: AZFdTZcZZDDBxm05TfsT5mK6fVzol1zQBm9fftm1ZOS4vqYGBvnBHvWEZXZRKfjs381
	fRy/wbt1K55ZhPumrHyA/ujCJJ0LhRqMX1/B/Qekibj64w0SMNnEV4fGwrJ65qnne403SiDlEF9
	DeT5PCP59rKNp3vTwy2yF7GdMtLiBhlhrOquyrWoxO+Ecssql1b7Ix4SJBHRmIU/0pAFZ4V6Ea+
	bckHnCojMNR3yqLm6EYs1MdEjsux1l+/KmjATl1M/i6yrFQ6S5RlUJsFX8rwmtqcUp703MGSrbq
	CnXoY52HEqTNF5HPWGpkDelA52edH1wdiQdpOI1AM7OuQS7Q9m7+qiE4xs+wKex7hph+EMT62Be
	yQRm4fSOecwA0uwXufjyOnijXZhNrj3PnszkUrNcDH8nPzjbzn5Lv077vzjqIEgqoEsOU2S2pxX
	fgcT4uNM1YKJp7nADJWrfOR2KSZj0y688Wj7pYOxWuPBZjRkoG7eyaaDkYvhyjerA41MRW5522x
	O2UULxdArpZ1tHKpubwvrn8DtblUeRbG8vlPVTbtoIKaDVYI4BQQ4Elj3lvgXUDxoi8qgS/0mvD
	ygzg6U/VmNrgBmoqi7DBYCnOZ5+uFNuUgOzmDdsss/PoMR66+JJzw+2hIXp1GlrnRnx0q0hUCTF
	Gw3lvgw6SE9pJ1YzLWWOPXHY0KjBMUPM1DGYo7w==
X-Received: by 2002:a05:600c:354f:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bbeb8d0d7fmr21078045e9.34.1796373761495;
        Fri, 04 Dec 2026 00:42:41 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe008d0c8sm149028095e9.6.2026.12.04.00.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:42:40 -0800 (PST)
Date: Fri, 4 Dec 2026 09:42:39 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Michael Kelley <mhklinux@outlook.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Bradley Morgan <bradley.morgan@linux.dev>, 
	Armin Wolf <W_Armin@gmx.de>, Masami Hiramatsu <mhiramat@kernel.org>, 
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, "driver-core@lists.linux.dev" <driver-core@lists.linux.dev>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-trace-kernel@vger.kernel.org" <linux-trace-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 01/10] driver core: Disable driver overriding by
 default
Message-ID: <axJ84yCSVTs8rdqb@monoceros>
References: <cover.1795171088.git.u.kleine-koenig@baylibre.com>
 <f7b5c6319203d288a166e6f811c6ea07e12d5f4f.1795171088.git.u.kleine-koenig@baylibre.com>
 <MN2PR02MB6863ECE0C9CC59979692D2ECD4782@MN2PR02MB6863.namprd02.prod.outlook.com>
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
	protocol="application/pgp-signature"; boundary="j3pyhah672jtsd7r"
Content-Disposition: inline
In-Reply-To: <MN2PR02MB6863ECE0C9CC59979692D2ECD4782@MN2PR02MB6863.namprd02.prod.outlook.com>


--j3pyhah672jtsd7r
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 01/10] driver core: Disable driver overriding by
 default
MIME-Version: 1.0

On Fri, Nov 20, 2026 at 08:07:28PM +0000, Michael Kelley wrote:
> From: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com> Sent: Friday, Nov=
ember 20, 2026 3:11 AM
> >=20
> > Driver overriding is useful only in a very limited set of situations
> > and then only with very few drivers that are designed to support that.
> >=20
> > Disallow matching via driver_override unless the driver explicitly
> > allows it or the safe guard is disabled using the
> > "allow_driver_override=3D1" kernel parameter.
>=20
> The "=3D1" syntax is no longer accurate.

Thanks, will be fixed in v2 that I'm preparing.

Best regards
Uwe

--j3pyhah672jtsd7r
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSfP0ACgkQj4D7WH0S
/k41MAf7BqAhGgboMRAyMgs+w1NXdURsxNXGRWaVAFpvgUucqnS+l8ijNS7424PB
P/Hoh480z/pMwiTyBupw67XgULruuoVsUxorHzveciR+9g2zrzW6qHbaD2R1Q4mR
6M6OGqlnkCj+9m7rGjNgEe2vp+A/plMkNCdClAJuWjONk/SqkXWdebGle6KefLZ3
oJi/Ep/Qqn1EqiVtCoUTxyBMkM++Vj3NPiPvKupThXpc1VqA3yQVs7xGTXItIbi/
g4iq786rPsPyGEx32YNkykkmoCYsr0Zx8vYMri1ns1z5tKun0oq7uN0/FWY5Is38
2txI9n1jXgLLyXDU/nhMaFJuMr1nzw==
=fVI2
-----END PGP SIGNATURE-----

--j3pyhah672jtsd7r--
