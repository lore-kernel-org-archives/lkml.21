Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877137;
	b=aAXArZoULC4KKh6tnpt8a5kDURS5p7LCn3sVJviH/75xf7hH8WhcRJTb1cO2WGXe5RK9
	 c0sLPIFc/DpvvrWVG8Rt9YeeLp6MV1CQlzEH12OiGLVYrLvlVomw1571oO/6VH+e/+3h6
	 3WgEgD/IQdqf4A+hGhDPf/TNr3hm19QYCI/owbpoBzPj/xD4HISdjmtNC7ZTrL8CG9uY0
	 n0D8IKyB1sH8fOt8qISWy0Y7Qxjli1elfP2tnVMe9hTJ57MUjC3TZYAKHVjxCXNW8A0jS
	 mqPnNmhjf/KOof5lxBlfsG/nZOEnyDCcMjmxDNkRDzoFPb3LQ8Yaw9i4iRXLmjkB8mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877137;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Cookie;
	bh=9ktS4tqC1zKg7m/KMymTFLCGbkua5jGu3v75CbT7j88=;
	b=1TdfhtfPs6zTxanRrp4naJSJvjBzLx+xxIYJ37JJ4RT+lcX/MhhELjx5lI1YGucdPNgs
	 x4Ywu2RL/X20x99r1+iW0FGuyA5YmX+7sgURx4Ar4TNwg4z26byENI3w4eMGwWOMytDHq
	 mIJy/5gliFdylEL4wvUtW3CegdmgUAvuGxIy5cJlnDw1cjUkxf4A9sXbf+fSfTc9n49XX
	 vrsDpdsx3iZVMWCL8eyvsXGVLOytPEgiT1CFjESOyzn5khjjUBjpgGnIGh+9UedVY80az
	 J0s3VQYaZpF6/Rtug9IX86nzosI0YR+0dTir5fSeObWI4KQOIItBD9Ksz9k3qTErSKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3sAF0Dc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFEC606EB0A;
	Mon, 21 Dec 2026 18:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3sAF0Dc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFF511F000DA;
	Mon, 21 Dec 2026 18:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877136;
	bh=9ktS4tqC1zKg7m/KMymTFLCGbkua5jGu3v75CbT7j88=;
	h=Date:From:To:Cc:Subject;
	b=k3sAF0Dcdrh1YFTvV9+VBsiWykNGkHAxWQo8O+fbe4+huz7Ed0jK7pmKKznLixVDo
	 1SRv8aB3zNQ7M+jMwGU5PYtRK6+Kd3sRm8tMjFD6GngGN4bUVKQl0HoVL7SkymW+sD
	 I+xd6r1eBn6wfYAXJV9vwLMRG9jpOjAFnH06J26eKIMqkhjHJv8E/T1lvZph1nEMVR
	 0mjjwbjPZn0jFDNGRFPBGqLAB66FjHthUqgmOYLej9HTeX1CXAqDgxm7H4ZH5DzjC6
	 aF/GPyQENY4HsVfRvH7WvKedqGUs94rRcR0ncj74HhikSkptUETIelzpIl4e46rQOt
	 2U8JrhU9afnrA==
Date: Mon, 21 Dec 2026 18:18:53 +0000
From: Mark Brown <broonie@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-next@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: -next status as at v7.4
Message-ID: <f66160f3-a003-4c9c-ac28-afe8ae68cd6c@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="LO1xFoMkeb3Qvczn"
Content-Disposition: inline
X-Cookie: Love IS what it's cracked up to be.


--LO1xFoMkeb3Qvczn
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

Up until today things were looking busy but fairly unremarkable over the
past week, then today we got quite a few mostly simple semantic
conflicts for some reason.  I guess everyone was rushing things in at
the last minute.  I probably won't be doing any more -next runs this
week, there will probably be at least one next week.  Hopefully between
holidays and the merge window it'll be quiet.

I added diffstat and patch count for pending-fixes as well as -next, the
numbers there are higher than I'd expect.  A good chunk of it looks like
minor fixes that would likely have been sent if anything more serious
turned up to bundle them with, and the biggest single source by far is
that all the crypto tree work is being targetted at pending-fixes.  I'll
chase up on that.

Trees being held at old versions:

  drm-tip        	next-20261218

That's a duplicated hunk added in a merge breaking things, nothing
substantial.

Trees with signoff problems:

  block	(missing committer)

Non-merge commits relative to Linus' tree: 20980
 17705 files changed, 1198243 insertions(+), 456910 deletions(-)

Non-merge fix commits relative to Linus' tree: 490 (260 from crypto)
 493 files changed, 17019 insertions(+), 9477 deletions(-)

Top trees adding commits to -next:

  2469	net-next
  2313	drm-tip
  1826	arm-soc
  1044	sound
   898	mm
   823	char-misc
   740	bpf-next
   483	v4l-dvb
   474	usb
   411	perf

Trees adding duplicate commits to -next:

  234 amdgpu
   44 thermal
   14 drm-misc
   13 drm-intel
    7 drm-xe
    5 btrfs
    4 landlock
    3 net-next
    3 dt-krzk
    2 watchdog-fixes
    2 usb
    2 liveupdate
    2 leds-lj
    2 ext4-fixes
    2 drm-xe
    2 drm-tip

Thanks,
Mark

--LO1xFoMkeb3Qvczn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmspbYwACgkQJNaLcl1U
h9DyBAf/eTYpU+KvAvnqgFIjT2aIUMUDbzVkX5HGshiC2ygmZQOwf+SEerqQHARD
2H6gOLb3Ao48QZnUH+A75TxOJcgl4po1O57xUVpMrMkyfGinG2Fhdvlh62RCS0wN
VtGRUN3L+tmWAuyKY20wP69B6bCC6a+xvfHe5x+fLxKJgQMUNyzhlmNAI+tICCGs
PG0xvlnWWWS367BdqPDQucm3PvdE/UpbIqjrzP6yBPElHgkfFVuFHumBAJpg/ROH
/Hg/dnU9T9qsjIqHbO0YyWFnzw40kVEcEMprb4kwLki59bQdW9NWNIj3gJCRiTRx
UZVnJ0zYUjgmfwy7WhgYRd6qmzLdZg==
=22Gd
-----END PGP SIGNATURE-----

--LO1xFoMkeb3Qvczn--
