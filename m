Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260669;
	b=wMw8qhT1byScgEiN+KGkuURVWyzm3i4jjBnGKEgcsczSCkYK0kVn40i7Lfu9QQM3+Cbt
	 KIn7Rv9tknuGNT+Avdzc5eE44kyk7w/3NWDsOvsFvddWsVks4X2kKc+IiIB0aJGCctFoA
	 2RugFgIjvDYDaZTxFPi4xLYsxvIWmoTvalQl+AiFNkkqrtuUdbI4OEhT5joel/vnNu8kJ
	 BlzKG3nPSz673zuOrkwF2E4/hxaQTuZ7iUwDt81ElVSKwmw3TYEmfr/REgZpoKVeYugu4
	 9M6OgjJjmFK/JA9GfpPsn2i3zL6lY/lRaqBNEVtoPcbCIwMBjqGYS0c57aL5uoYju/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260669;
	h=Received:DKIM-Signature:Date:From:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=qfjqDnautD7d9wF0DiTe0ByaBe+B333l4mxASUsdCls=;
	b=jJbR+0o0s2pkvjpk6p8bwOGWImBvrzAAqMNgBVQfKIEuMGk0r9DRWEe61iBZZOeOeXiY
	 ARI2Eh05LGvUq4v+GXra6+JhB3hcW1DrdJfA24J4UJqaVyV6KwSCFDu0hc3oLxQXLcpj/
	 ynrMWnDMNpUnXn1KvWI1VeglvoTY8i8tFCr72I6cnDSLJUMaAAPgy0N90ymXuSDcLgm1S
	 GyFvFiHl0mZ4SjBibdmDAGfQPS0DsoPnNIHqhmi9Z5rhYU4EOR9YJAAG++GIIRsE48nHR
	 wLxGj2z7TsSPH1ieJhH/Fx1pUW9niqZ6AWJ1KlHdl0Oa//Owv2BxZKeZOz4U03P4j3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HK1d5miq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2FE606A334;
	Mon, 14 Dec 2026 15:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HK1d5miq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8150D1F01563;
	Mon, 14 Dec 2026 15:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260669;
	bh=qfjqDnautD7d9wF0DiTe0ByaBe+B333l4mxASUsdCls=;
	h=Date:From:Cc:Subject;
	b=HK1d5miq97lDPQfUUPZ5jV0LVpMcFUuyAZEyScB2nVYHwulAAiqFP3h9NY6KtTPfP
	 Otf+uMIp8NcEr/KrJ0zhotUw0JZJvTNcwloCbsvynA9J8kE8C2UeBef7hUccRuOR0m
	 6IzFO3jaI7VBwDAO0JodIalBm0GPLz2rdrtY4mV+d52JndXIxxbZD45clhhErJEO8F
	 0ZUbwV/uJDC1maI9g+84Bx5JYDs4J2TCYpRb5O9LybptPP/+kTBGGJvIeba/6AANX0
	 afIWspPanCnXQWEQRMqWqx7Q6B4RNlHwkCYSTeTURZq4ESfNZ4bO2O9sHdVVJ8sB6i
	 ztu950yHXEdwg==
Date: Mon, 14 Dec 2026 15:04:25 +0000
From: Mark Brown <broonie@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Mason <mason@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: linux-next: manual merge of the fs-next tree with the mm tree
Message-ID: <ayAFeRxgM0RAyQjm@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="tRErvm24DJ6Z4m+j"
Content-Disposition: inline


--tRErvm24DJ6Z4m+j
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the fs-next tree got a conflict in:

  kernel/fork.c

between commit:

  aadc316e4d940 ("mm: make mm_count an atomic_long_t")

=66rom the mm tree and commit:

  69c0f273a7a5f ("mm/oom_kill: skip a vfork() child until it has left the m=
m it borrowed")

=66rom the fs-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc kernel/fork.c
index bf6ec75fa8255,bff74c011b1de..0000000000000
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@@ -1076,7 -1076,8 +1076,8 @@@ static struct mm_struct *mm_init(struc
  	mt_init_flags(&mm->mm_mt, MM_MT_FLAGS);
  	mt_set_external_lock(&mm->mm_mt, &mm->mmap_lock);
  	atomic_set(&mm->mm_users, 1);
 -	atomic_set(&mm->mm_count, 1);
 +	atomic_long_set(&mm->mm_count, 1);
+ 	atomic_set(&mm->mm_procs, 1);
  	seqcount_init(&mm->write_protect_seq);
  	mmap_init_lock(mm);
  	INIT_LIST_HEAD(&mm->mmlist);

--tRErvm24DJ6Z4m+j
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgBXgACgkQJNaLcl1U
h9DJzwf/d85rA2TFJ7WzzM7AAWC9Yamd5GrHbS+dSlvfAX3/NmCHM9w4ZFbL7XJ2
gF2mKzSARkU+L5OkptADH8RjhCugTGbPKZDSsgjCDBIryyCgtNDA/yJTxljQUbLw
eejMWXpo6YeJey/QZBWvrdbZ9z0L3hiGYNzi13M5FGOHh9/Y/adCcFfTRU0kD6yA
v9QAVQZJEAoSo+t9vAinnH80s6/eYO+TjRx/1PrfWxBGxVSJ31rhTc2GowAyBGkB
Z/LSVJJ8z48gGaocNIs4iBTvLogCeFCyXBHFow+74dUvN1oceuwqmfxhbpKtTbve
Hc/KM/X3H7FhfN7YBc3yLixSZI0Y3g==
=v5z5
-----END PGP SIGNATURE-----

--tRErvm24DJ6Z4m+j--
