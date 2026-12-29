Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560110;
	b=tKtcC3qdE5zXWijIJNzhWhf0KsNym2XlXdkdNk8oMbaOtwQmjljhF/AsOW93vz2dywCi
	 NYvWO8h59yhTdD0eUSsuxo/MKNzdGByt6lIWdlqZNyiwuVwhFxC1BaMxG76MZ8IAenUWm
	 LvK99T9FI7AIjzAKlYftiPJ+yEy2Tleqb0jJTGi5pnykboBsImh0FyEkz89V7J5JnpE0t
	 EQequPa+n/+jBjDdpjPXJfuuEMvwLzI5+fyUlW8bHMLaCzJDcjxu9EgIVyaQG5lMQpkPL
	 L/09N2UaeSUZwLmiGeK+QitJ4tinycGMlBt8ZUKFx2zbvBQhFQZwOd9dfqWvyfVRh0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560110;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Cookie;
	bh=YWJhi4pJ0EcJkCrOvbVJtGce8TX72DOHtjI7VOYpQfk=;
	b=CpqdGa7ITDJknjfmwVQOQWreCvXpE8Kyq5tknfD45F9nhGCKUKZlNyj9YnP+qmWL4vL9
	 koJ9/aFg86AdtgQEs0B0tbc3YjdCZYFwAHQg7gtPrC1ebNomqg0SCHE9XdOIecEwD2WJr
	 voxLpZ0lSln3a+H6WkcjSlJoB+gQEmvvDmksq+Dj+l1lXMfCIkzdBKnyGuFAEwoubQlgs
	 Wn9vd49PU1QzdHTC2MLwPGybRq6waxyqybpJbw/E3QloonAAgRMhjDS4hhPPLh0z9Qe6b
	 EBEWiLSevPmRscSKfOy78jbCB1MN4hZbIoS8XSwPLko0vU+UjhmPKfZDWvhGs4Q1s5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs5Jm90W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE6E606A31F;
	Tue, 29 Dec 2026 16:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs5Jm90W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60CC11F000DA;
	Tue, 29 Dec 2026 16:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798560110;
	bh=YWJhi4pJ0EcJkCrOvbVJtGce8TX72DOHtjI7VOYpQfk=;
	h=Date:From:To:Cc:Subject;
	b=hs5Jm90WZrotYlmwA25YEcGkZyhOZZ0qoAs+S49q6+ileh2tZu9Jp82Bi8CLV3vBb
	 5UeaFpPPunRK3NYqwjvX1PzK5BYqdTuYaDj/TAzHpe0SsELv7V2ZV2PPnSoRb/e7vd
	 KXsVJjvJ7fR2zTfDkhlGbHKIK0/uZgm31V8BHFYOgN04RDnOVjA4oLB1T2JnWm8FXv
	 YGyAy2lMWd2nqg0XdOkKP6DPrr8zKkvA7TGA9Z3OxF31kziTtnnn/TB8RhgJjgZ7W/
	 pReu4RtfLygEyRxOr7ElMJMlkoivStqP5zAY89UHq46k9gaKNFyICkQhAmMnDhN7Ct
	 jyB3QDYm9M8vw==
Date: Tue, 29 Dec 2026 16:01:46 +0000
From: Mark Brown <broonie@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-next@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: -next status as at half way through the v7.5 merge window
Message-ID: <19fb0bc8-166e-45d2-86c9-25356ab9ed23@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="kuQAsA1ny0OU2kBK"
Content-Disposition: inline
X-Cookie: <wiggy> bwah, vodka in my mouse


--kuQAsA1ny0OU2kBK
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

Everything is pretty quiet as one would expect for this being half way
through the merge window during the holiday season.  The only thing I
particularly noticed was the conflicting merge resolutions between you
and Linus Walleij.

There's a lot of non-fix commits showing, a good bit is from trees that
don't put a separate fixes branch in -next though there's also trees
that are just continually busy and probably catching up on backlogged
fixes.  There's also trees that you just didn't pull yet of course.  The
outlier is btrfs which appears to be doing some cherry pick/rebase thing
so the commits it adds are almost all duplicates which should get
dropped.

No trees are held at old versions

Trees with signoff problems:

  block		(missing author)
  mm-fixes	(missing committer)
  mm		(missing committer)

all of which are fixed already.

Non-merge commits relative to Linus' tree: 1733
 1606 files changed, 44542 insertions(+), 11723 deletions(-)

Non-merge fix commits relative to Linus' tree: 398
 387 files changed, 4821 insertions(+), 2452 deletions(-)

Top trees adding commits to -next:

  155	net
  135	btrfs
  127	mfd
  104	drm-xe
  95	leds-lj
  74	ceph
  71	sound-asoc-fixes
  65	phy-next
  57	dmaengine
  45	thermal

Trees adding duplicate commits to -next:

  130 btrfs
   45 thermal
   20 drm-xe
   14 drm-misc
    9 drm-xe
    3 dt-krzk
    2 leds-lj
    2 iwlwifi
    2 ext4-fixes

Thanks,
Mark

--kuQAsA1ny0OU2kBK
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsz2WoACgkQJNaLcl1U
h9AZ+gf9GkPmpqilPXP1V+xG9ZdZi5SHm/PLiBb+mM6KdNigqx6Cnqt8lJYpt8m4
0/p4V3tKdXes/0hBxnybVocPkFDgLuD+5NDfDIlN9++1tj/9wm3JPodpfMtIyodW
1egb5SPEgnUDPmPkBfaYaQ0CoqUxct98qnk5tefuic6BgG4owl+wj06ECiG3IBrN
5YHZGNq3LrRyX+uD8dbiuRkG9HryCF3gCyw4ekUtx3iYw3KseN48RAUGpwupcQX7
fp7nMvJ66EoxoJtE6UygiJJoMi2jx2kNFlNmGFHF7A71g4St53ybR0PVAt0C1AgX
pbwTh0RbDs7DtphuWjTLJxAk2LqKew==
=7jWY
-----END PGP SIGNATURE-----

--kuQAsA1ny0OU2kBK--
