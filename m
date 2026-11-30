Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068651;
	b=nX/G2+SxLS81O5P2hardf7jf54KGfpA2swBA7FR7AoI6IwUdDBVBYlLQFlLoN9tb9Wju
	 yVoN1IlvcgTJqYZNVdRO31mp0c5HQlWfhOinMJu6136cyF31ZVhk/2sx5X3ikeFObqRcu
	 zYjbQW4T73lYVXmRFiTbKJvVD3hi66QNdW6aY/jk28kNIOQoP9V8O7eATxO6woaHqK7Ad
	 FT4YOGsQdRZYxS/VWErXM4GLdIETJdtlvJDaModHuloBdWwW/ci4WOxzQk2j1hukF5Vc5
	 GHzcILnJ8IS/5AMwyORhwV1Tzia1tzgxUvEfzN3GbZiMTT+zvqYYBhvaYbxAwiM7yaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068651;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Cookie;
	bh=iebacH8K9cDa0Wf/LB5S0VPcHAhcK75gmSPoNX+Nb1g=;
	b=B/COs0YXcn9HS7Sxz8xj+a6Q2STbf7q9r4wfqRqt0Dh0YrnErVoYxLJhls/43ifIlhOp
	 CZenTnWToCncUvA2jDlwqx0tp+6W3lSBbxt+wqmtRHiUcg3L9Dq10OhBtPNTewGO7Ce9T
	 i2p/0nl1oIO3NolxJ5PxWMOncvZG7hE+3W22oGHOBiINUGfLBPi7kQ9fwnjgeYp7y7uHG
	 7b67aHCbEheoHPYtrCkJ1WsdLNw8NOC9AcFpGauDuT3p69vzCYCiQgbZR/hqKyxQ+fsC7
	 nHlIJBSDtV0YNRLcCA77vP5kspNFJPiMN18xh1f7gZm/7kbTXfnAaQMDy2tIp7ZyKdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTXqgNIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA60606A320;
	Mon, 30 Nov 2026 19:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTXqgNIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 357CF1F00896;
	Mon, 30 Nov 2026 19:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068651;
	bh=iebacH8K9cDa0Wf/LB5S0VPcHAhcK75gmSPoNX+Nb1g=;
	h=Date:From:To:Cc:Subject;
	b=PTXqgNIxJmUvD1oZr/Z/9iLkZQ+Uhm7wgnlc9He7WP7l9VqjYgwR3TjnT/HhEixIh
	 f0QIjCcVwS30WgMjKbVJ1olaCZTzm2hxtAuyGzI22hNtC0StPHVUMuCzDVacbpkYBp
	 UnxZ2Jdyg9nAD07Z7R0n/f33pFXdG0SVWZ3F4QSMRybVcxd6wpR/Tm9v0HpmAX8vRP
	 5LSYMqbn5EJzvrXNjaIDscks6/QChGj17FGeKkb64v5NrCXBfUFM2O+79WFRvf6Qd+
	 ZuT53gOdHTqr2iivyVPlhZvvMUQMxOPEYqMAwDOSG43bZoRMc5UxVz4BiqNhs4NsJS
	 iiNLmDvToA09Q==
Date: Mon, 30 Nov 2026 19:57:25 +0000
From: Mark Brown <broonie@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-next@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: -next status as at v7.4-rc5
Message-ID: <ad35bf0e-4a8a-4ba5-bde8-a79c7235b12c@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="iF1kD91jBx6ZuLR7"
Content-Disposition: inline
X-Cookie: The Moral Majority is neither.


--iF1kD91jBx6ZuLR7
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

Everything is quite busy at the minute, as is fairly normal for this
point in the release cycle.  Nothing especially stands out other than
the test failure in your tree, plus some unusually compelex BPF
conflicts caused by them having rewritten their verifier which I don't
think should reach you.  Kees' treewide stuff is causing fewer conflicts
now, probably a combination of people merging up the newer -rcs and a
slowdown in new driver work, but there are a couple of other more
localised API changes that keep conflicting.  Mostly it's noisy but not
in a worrying way.

Trees being held at old versions:

  arm64          	next-20261127
  mfd            	next-20261127

Trees with signoff problems:

  block		(missing author)
  hid		(missing author)
  mediatek	(missing committer)
  mtd-fixes	(missing committer)
  ntfs3		(missing author)
  pmdomain	(missing committer)

Non-merge commits relative to Linus' tree: 11681
 11890 files changed, 705011 insertions(+), 283197 deletions(-)

Top trees adding commits to -next:

  1352	drm
  791	net-next
  584	mm
  459	sound-asoc
  448	bpf-next
  447	vfs-brauner
  349	qcom
  309	iio
  300	v4l-dvb
  243	amdgpu

Trees adding duplicate commits to -next:
   74 drm
   70 amdgpu
   21 vfs-brauner
   17 drm-intel
    5 fastrpc
    3 perf
    2 leds-lj
    2 ext4-fixes

Thanks,
Mark

--iF1kD91jBx6ZuLR7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsN1SQACgkQJNaLcl1U
h9D/zgf/QBqHBASVdZi1ryFq+uEJZEMKRlbH3pEpUDx9cNbNW3BO0JCMjwaVa43V
jEJbGfGVLdRGpUdIObvhUKZuc6+2bmh+IGX/Bvub7GL5SiNTdFSh/Do9w+ywbSPj
a2ic06hIDNcV/EtpNP0BO+jL97rnAZNnv7OhqUmkre+G7vSoNHz1MoauFrscEfJ4
drMguTDQZn9NefIDAvwCBPWwEu/Qh05tciJHt0r2kL+O9fF0B2TGgAWXkmJac68Q
EVBqehuw42iVIIJ4g6qw+lvUxArf6EU70J+cNj7jnoO6uPZFFcSVt6xlBsP5z968
9cG92gBbBZGxBLS9tMLva5cRFAV41g==
=oh7V
-----END PGP SIGNATURE-----

--iF1kD91jBx6ZuLR7--
