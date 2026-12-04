Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404955;
	b=pfK1J3x5EUTzHzr/qQNHyKRwavfKf4CjRFQCYFaLBf8a7FEGLHaOog6zl2KBxQktUL3S
	 hJK7YZNKdzYGTVlkZPB1M6rTox+Bb5yzr9uqqi1NFB9DkSPy4gLmwb1LjPeixdM/gZyUv
	 f505+qxU1XfJzVpASeo8oEc1eVkqSIBdKsUmr8c4oMWpJMU1nE/lWcZNMoXzUaInstOG3
	 VxjY8JOe6MiQWKmofE3PNSdkbblGiJb3tOUQyZmIntDHE7RenQq8B0rTM/TpQHNU8z4u2
	 /VtRdr1XHFmuR3UvLZpxbm21KYQ5tKNR0zdk6RsLIBbxVKtPuVT+WSzlfyy42RGljUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404955;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=k+OEFygwmuwo/WzMW0UDYb8an4o474hL3Zs1tTP8oWc=;
	b=XVF58pKWgEmzy9osEg/ob3aGXJj80iOsHQq1rITq0YiSYn+zSeRBne0IbNAr6Ab9prdA
	 ok/bz1zbAvnOOIf8Qd5NRsR500zQoiwc767AwWAr16chl/po+hLPgLeQRHUS/NUm0w5u6
	 wvp2KcIZ2/+3vRiId6+RIpQzrW/1h0XsKPFeLdKqvRLKmy0O3FpGXH1EAdjnDIVsgAoSR
	 nHdlVGg458RzqlWwL6EZoiDz/KY7mWsaWci/YiK4n/rdjoZYBZjWIz7ivg2IXM6mLQwQ2
	 D7HnclM6X6FT6FvAMzaXt5qvG/zKfmkYVbxAmiKG3A5Us7HHRyRAyKa1bcn7mx733zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UeFWkc3V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D819606A32C;
	Fri,  4 Dec 2026 17:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UeFWkc3V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74B771F00A11;
	Fri,  4 Dec 2026 17:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404955;
	bh=k+OEFygwmuwo/WzMW0UDYb8an4o474hL3Zs1tTP8oWc=;
	h=Date:From:To:Cc:Subject;
	b=UeFWkc3VD84w6/Tc3nRRhG+wjus5claHY2tZSPKzKg+Tahz9az72EZkO2zb7xwE3T
	 iucULXpHgrc80MqRTicVt1h5G08GWxycMhGdWdAIgapJ5nJJMpnRlb2F+9jfzZIeWB
	 eSoizrp9E6gzxSYIXVHpDTm2VMg5ExIsvi8J67ypuNsSBnzkAXRracwbZSn5e6XRlS
	 xkOaman/pIBonh1k6/aZsUuOIWYgMCCaOkeSxRpjkTOHJqvMuFtkY+SlD+0b8Q1D6Z
	 dbOY6D5S4Gv+HktE05LXGypOTs3d22hwzJh5FjQoBV4/hu5UBXYw2nowz9h5sALC87
	 V0TgQTIuhBvCg==
Date: Fri, 4 Dec 2026 17:22:31 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 4
Message-ID: <axL2115SrXWQHjro@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="34g68Dztpv9W6vz4"
Content-Disposition: inline


--34g68Dztpv9W6vz4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

Changes since 20261203:

The rdma tree acquired a conflict with the origin tree.

The drm tree acquired a conflict with the drm-fixes tree.

The drm-xe tree lost it's build failure.

The liveupdate tree acquired a conflict with the loongarch tree.

The ftrace tree acquired a conflict with the trace-fixes tree.

The drivers-x86 tree acquired a conflict with the pm tree.

The char-misc tree acquired a conflict with the char-misc.current tree.

The nvmem tree acquired a conflict with the char-misc tree.

Non-merge commits (relative to Linus' tree): 14534


----------------------------------------------------------------------------

I have created today's linux-next tree at
https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
(patches at https://www.kernel.org/pub/linux/kernel/next/ ).  If you
are tracking the linux-next tree using git, you should not use "git pull"
to do so as that will try to merge the new linux-next release with the
old one.  You should use "git fetch" and checkout or reset to the new
master.

You can see which trees have been included by looking in the Next/Trees
file in the source.  There is also the merge.log file in the Next
directory.  Between each merge, the tree was built with a defconfig
for arm64, an allmodconfig for x86_64, a multi_v7_defconfig for arm,
an arm64 build of various kselftests, a KUnit build and run on arm64,
and a native build of tools/perf.  After the final fixups (if any), I do
an x86_64 modules_install followed by builds for x86_64 allnoconfig,
arm64 allyesconfig, powerpc allnoconfig (32 and 64 bit),
ppc44x_defconfig and pseries_le_defconfig and i386, s390, sparc and
sparc64 defconfig and htmldocs.

Below is a summary of the state of the merge.

I am currently merging 438 trees (counting Linus' and 135 trees of bug
fix patches pending for the current release).

Stats about the size of the tree over time can be seen at
http://neuling.org/linux-next-size.html .

Thanks to Paul Gortmaker for triage and bug fixes.

--34g68Dztpv9W6vz4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsS9tcACgkQJNaLcl1U
h9ABWQf6AgFT426oZBZim/r7qyU8DO0i3QOxLun5q4vGCMzlNABnEodSjd/kHcj6
BfLa0Fp3q2LzOmFlgLQOK68fLe7cW01ZobJGstSYr0sQNPDlznkFAaZyjg567jVU
Y2uGg+30zRk16M10A7noWaviVX38jGmmICWUUZo6poOo12z2aXBbu6dZUaEJ+DOg
f6aNLXMvZyLRpeE5qIGoQwl3AAnIYc6BFkUH20gQXixFwCWcDrPNTnRcIcZMdXle
uenzW0iyD8S+kvLu3s4ghoQy0XoaoBl60XUVJy/ofiEKRNIxtDPLZzzfhyS8X4gG
QCFfwA8QyY8bYqtiSgHZdUGpBBWivQ==
=8Xxa
-----END PGP SIGNATURE-----

--34g68Dztpv9W6vz4--
