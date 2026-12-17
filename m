Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522349;
	b=lq3koSTC6Ji4bRtjexNcnkbZevTsHUtaqhdTPANrVB25inqe/BYJtB8OpadPSLqXHqeu
	 3HGB96PHkmvEIUrKzdufuOvjiTwsDdlCjwDBpuEajgcNUy9jj7Ekd3LaHRZDTOxoNEdQJ
	 zr99BnVJOKP7CjrJ8SAkmkQ2qarfdTHr+uuZ0VnfruVBfOYWg+rLw+7FMT1tDmWhR8J9u
	 BM3/8Zzl+ztVuze6H4MJHJnOWtrhZqtPeAtkKKr8Eliq8wzOOT/uoDIKqPUXzp7l4t8YA
	 dUWeP0Km/k92IeenqweCovfZsLBi7qNcSBeNtCKDlrnGln5oE+fOB4Q5Ay8O86s4RhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522349;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=v02Z5dV/ifCNCwc4RmHWD2xCO3hfpiMPIXp9cQmQJ2g=;
	b=nVF4gEUc38gdDROs8U+FXm7xpTbXzUXbgmE8Futq///M5VUkGukafWWrMr6cskiFhcEh
	 hVg2ZG17/W06LonUbH8GDpU3lLl0aFeVVFdLSAewXNfjCsrUik1p0OzFtZ0kohkDtfvix
	 2QuLv3YjcKLi+/aA5QuMEj7yKy4uoLhowWSUCgjvjits6oSwrY2rknCrOKraRvuIXzWQ1
	 SGqBko0rP6ov99A9KGjMqNCGbhV5eIKKN5aO5LDO5BZRODmb67BY6j5ZSKySGjozwl5Dt
	 3BjzgrQf+8NU28w1BahrBpYvlhzaa2z1B6HW8ZF/T5DcTgrb5fIwLrcqUb4KRnVXIGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wh09G4Va;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7843A606A32E;
	Thu, 17 Dec 2026 15:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wh09G4Va
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 938F71F000DB;
	Thu, 17 Dec 2026 15:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522348;
	bh=v02Z5dV/ifCNCwc4RmHWD2xCO3hfpiMPIXp9cQmQJ2g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wh09G4VaO1e7Y9bIr6Rxh8upE5HcNTNq/rFkyxZCeSl350zzGwssH7GOkfPnnfM+R
	 fRN1SGt9pzBjTX/r5WRIwEJoSE1OFGyY0A3yupeSp+OxWovhYjOr8vFl7RD7VBIPpK
	 jdoe5j8vbQnUiei2xXa8DX6lkaybnu3PLlhVqXJGJxGKz0X9ua6W2azypbPZA07GEG
	 uzlKYx4MP8i0XWCqY9l7OMvUqWtJutoE6OWiy3au3BYC58DCwOlWXfzXj0PJ7ZAKnc
	 Knfw8cLJXdZFj8C3F4F1XZUK5iGGBVFBj6i+RRYzTZ5n1/DEvEUj1hOCVcaG04uYfz
	 FjPmaZTKAWk9Q==
Date: Thu, 17 Dec 2026 15:45:45 +0000
From: Mark Brown <broonie@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org,
	Yu Kuai <yukuai@kernel.org>
Subject: Re: Missing signoff in the block tree
Message-ID: <ae85c1e6-aca2-404a-8254-515aae883294@sirena.org.uk>
References: <ayPvap44K7SVmgDO@sirena.org.uk>
 <0c19f319-d299-4fdc-af24-3ae40a4ef9c9@kernel.dk>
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
	protocol="application/pgp-signature"; boundary="4BMydLmdmYH8e7WK"
Content-Disposition: inline
In-Reply-To: <0c19f319-d299-4fdc-af24-3ae40a4ef9c9@kernel.dk>
X-Cookie: You are magnetic in your bearing.


--4BMydLmdmYH8e7WK
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 17, 2026 at 08:15:40AM -0700, Jens Axboe wrote:
> On 12/17/26 7:19 AM, Mark Brown wrote:
> > Commit

> >   a8a5057be6f46 ("md/raid5: grow stripe hash table with the size of stripe cache")

> > is missing a Signed-off-by from its committer

> Would be great if the committer would be CC'ed on these kinds
> of emails too, as they are the ones that messed up.

The expectation is that anyone who can commit to a tree should be in the
-next contacts list for the tree, that's who gets these mails - if
there's people missing for block let me know and I can update it (or
send a patch for:

   https://git.kernel.org/pub/scm/utils/next-utils/etc.git main

in control).

--4BMydLmdmYH8e7WK
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmskA6gACgkQJNaLcl1U
h9AI3Qf/YSKGLPpuJXChYHhKvotUJE/6+Bsg6pWrJOHWGFZrWG4F/Z3KGDCbnC4M
chzFeHXNEPDw/zQm/PwNQWfDuikPhqOcRQRA0ELeA+NFkyFHD3/Int3IYIS1D7kW
HYNv9FjaWAU4qchrc+2oIepmOydnkpWqFkI7OOEv9qye69bYV/nQjbV11PQH0JZ1
ZA+c5IDwfoprNuQyLNzPu/sDu/3uwYUISz5H8vp5vIcfB9LtuCTrsoyg4EmX4EGI
Mntr886O4WQl9zzypgPpc9iHzdY4AI/fn8xwj/2WTQkOScNnGWfewxr1pQc3g4Zv
k5lUf4LeTdOvbEo/uM41Tg6e+/7kWg==
=MvfT
-----END PGP SIGNATURE-----

--4BMydLmdmYH8e7WK--
