Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671410;
	b=DyJbog+BYfq0AecLMQneWelHegaTBXH2xJ96AiHV964SXZvTVk5bBNVfURS0KZaJYsXf
	 EYukGMZnQrID8hcOUldMZ4nUeRwU52IrneOvS1n92h5MMABx4B3x1aaRl6aS8b37Oogwl
	 o65LLZwIS70aE/gA0RFtm2nC0Mej8axqIvABJBw1H3N08Y+uq0GoGHLJ1SZkwVzXOT7J9
	 NPSkOvLMUIwQzIbHG8YIU+4E1mqKcW1T/TsTDntuVRE1WDfKKR4hqeTZb3BebzwTZr0pT
	 fjeXD5LAQVLBMz45K95NfmgJQ16Bfk/Q767XtqgUi/3zCfoyO4x07OpyqHYaMt0n6pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671410;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Cookie;
	bh=TWXhL3T4ecgR618lhAvS76uaD+Eh+7G0tqNapekqtSU=;
	b=XO7htlc28CVuUZMtFEO+DeHdX4CmZS5BaYWPaH+wq4J3hfhw5Lbj/xVA1xR+zXOM+9NB
	 n5SRvHz19cqjF/ESs0TZS7pFFVyW5Eb3uhakE2eNoIbT5j+w/SVq1itsnbMIBSzONKk1q
	 5HcvKQoRZaLbK24Xla6nj1vhJUpEUfROdfCswt7/7E/BAdbTqH+RksvslArSeM0H+mYqf
	 RA6ZmGnXahz4Tng9f2lOC+xSbkry5KKRGjuA9JualswFAFmInTjU8AHHGKva8WQj7KLsQ
	 5JL4g3srEKkbxNF52dmbfpyWFVjZX7cnvxLe3eZvEuGethlqmYh4sfeuMR0nqXNERdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHXjc45x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5242F606A31D;
	Mon,  7 Dec 2026 19:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHXjc45x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F6211F0093B;
	Mon,  7 Dec 2026 19:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671409;
	bh=TWXhL3T4ecgR618lhAvS76uaD+Eh+7G0tqNapekqtSU=;
	h=Date:From:To:Cc:Subject;
	b=dHXjc45xh+w7cYPUHRd+DxFW7ZM/1brJ6JtK2mi8Df34qXz76qKAEevyGB+dgfXqB
	 oCviABpJkYcjFziWivMOQIRYpjcKieJsfD9Og6uGsYBk5k7k4X0lg6MPgjZlWvQhI7
	 1M5XYSICjkpGQijH9422T/sGMESAXiR3rB6ZMnTrhx/UFWOd8XIZyZ+6MkFTV+EBqb
	 hH1QpWBdH+PGeOlQQFNUvj6l7r4kHrPeXQJS3JQq4xUBBTI2eHs2CYs6GwRZbcK6jE
	 cXprehLZKVNE3EOXqUosUi5kvPcThYoTV5gwUraMcjf7wPOeJKAnUMyHLYqkwFVX+P
	 yCb0pjj7GnUoA==
Date: Mon, 7 Dec 2026 19:23:26 +0000
From: Mark Brown <broonie@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-next@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: -next status as at v7.4-rc6
Message-ID: <fcaa8632-88c8-4976-8ad0-f83616df179f@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="N1OrRTTlIyc9abe8"
Content-Disposition: inline
X-Cookie: Mother Earth is not flat!


--N1OrRTTlIyc9abe8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

This is shaping up to be an even larger release than last time.  For
some reason we had a spate of unusual conflicts today, most of it was
trees conflicting with their own fixes or minor but there were a bunch
of actual surprising inter-tree development collisions too.  It mostly
seemed sensible and reasonable enough, just a lot of it in one day.
Probably more to do with the fact that we're at the end of a very big
release cycle than anything interesting.

One source of those conflicts that's been coming up a bit that I didn't
mention before is that there's some VFS API improvements that have been
bumping into sysfs and proc code changes in subsystems, nowhere near
Kees' kmalloc_obj() stuff but noticable.

Trees being held at old versions:

  tty          	next-20261204

Trees with signoff problems:

  ieee1394	(missing committer)
  mediatek	(missing committer)
  vhost		(missing committer)

The mediatek one has been hanging around for a few weeks, Angelo said he
thought he'd fixed it but I'm still seeing at least some of the same
commits.  It looks like there's a huge batch of mediatek stuff
duplicated with the clk tree as well so I suspect there's an old tree
there which isn't going upstream in that form.

Non-merge commits relative to Linus' tree: 16177
 14734 files changed, 951272 insertions(+), 356700 deletions(-)

Top trees adding commits to -next:

 1698	drm
  997	net-next
  797	mm
  608	sound-asoc
  592	bpf-next
  543	vfs-brauner
  517	qcom
  492	iio
  482	v4l-dvb
  429	wireless-next

Trees adding duplicate commits to -next:

  162 drm
   68 clk		(this is all mediatek stuff)
   20 drm-intel
   17 nvmem
   15 btrfs
   12 amdgpu
    4 drm-intel
    2 net-next
    2 leds-lj
    2 ext4-fixes

Thanks,
Mark

--N1OrRTTlIyc9abe8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsXB60ACgkQJNaLcl1U
h9C14Af8CKe/MR1DAlR/DSdUMCOK/RQg2HEmutuG4QBo5qcU+f/qZ5Rp/IbRfPJj
0MMOLz6yVJ+dvIdhB0tpvhWLGscAfe7DLEhE+1iVMlOn3aB3RIpKNKXiTh8fUjxG
qQMtP0wUREp+bXmd6H4/3G7RDlrgY99ytF0F09kkWhTO99wyE5z0q//ia4P8JU0O
+Jy3QHUgy4jxmXL4fSboOuqPxo2uL2QKwGmElTRYlclb3lqo7JJs5D8mx9FHYiUi
r2NeGpxozFOsWhEgZITBru36LFJ9d9HlMR/djwjms7ple3s+eLLx3BY/SkK/H/eP
9VlViYrr899B/WHesBo95EBwEMoNhQ==
=N1Pd
-----END PGP SIGNATURE-----

--N1OrRTTlIyc9abe8--
