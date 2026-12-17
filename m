Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524624;
	b=ncX0D6lgkJGGSiTk7CX2h5CpYwpf/xMqI85iVbLTpXgEZ7meFyE16XIq6vi3Ww7F/hNY
	 yLEzUAZhsF5IZAsZScvrNRG+OeIlTGHhZYveXoK/RkuNZNt3prPwwb0+CyiAsdRg32Txw
	 6IipFQUWzAwH0v8JLrQXawQe54vYj06AeRKw+4gWtc7/GSsCPSKad1wwe2MDPtHW9o4QK
	 Lqk9iEQbQvGaydCAz1/0vwlqOi03oa3e7FWN8EFExs8MljhbAUZw2Hic/eq6PiFnEogAL
	 wV8quRI5/I03xrvriiPhkyHiz79jLkNm71WD1ik/35VayVzLBu4enUIsJLyjPOrOpxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524624;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=puqSg6bbAadN39vHP91k0yA42cPnqFVG4r8EdnY2yAQ=;
	b=1GLtbzeUPFCIH2PISPGBGyy488RTTfysiFiGz2XBWwS/xJey4zib/adfH53dhp3LnA6Q
	 BJE5WTIGs/0bJvx3iabt/qpPEASnhRB5RSxYuLU901TRallafjh7WOnoCKHnvarpFFF0Y
	 H6JGMOGR2SsgVIvH2No0VEjcCaGLieiH6dXzd1Fs969m3Umnmq3Fj07iVR4nQFZjbqDlB
	 Ofek4qrcgWyh560jgy1ZbapL5GY/LuTXTR1Uxixyx6gTSqQs66J5SHj818tqRSkRfbugv
	 nBr3W1f9Bb0ORJFLazRmx2qwRPZZA/ajyR5kwLBVwZ9346Fl0lgAjMUJe4yNa/fhNUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdOKBNkt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B19606A332;
	Thu, 17 Dec 2026 16:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdOKBNkt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A92D1F000DE;
	Thu, 17 Dec 2026 16:23:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524623;
	bh=puqSg6bbAadN39vHP91k0yA42cPnqFVG4r8EdnY2yAQ=;
	h=Date:From:To:Cc:Subject;
	b=FdOKBNktIdlvxB0+tA8nL/ahfABntTMqPuqekEyJ3cwustXmflJloQmP7da3bE/St
	 jCLIamLlK8LyEcDWPD/TfiiDeGzOgRalB4G4lxpRYY5BnH6MOvUBaUDajWvMCRMoX+
	 4PipcNnTwXXeqc3NOqrbAhJUWgHILTsYAFD9yeZGk5pjkeD1FAwhk7JFdzXSSnj+hY
	 FZx940271C8FLVNuTrASrvuJCxZ+16+Pe+qTJomX5c3Iq05xZ+dIsCjnBm18Pjt9Sk
	 GT+299hxD8K1ekT/SdhNimwtbuCrXD5cgcKyxVBLIvpHsBAhPh9uqxWatZeKQ/FT3d
	 d7KEgrL17qSTQ==
Date: Thu, 17 Dec 2026 16:23:40 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 17
Message-ID: <ayQMjGIEeOVZulZ8@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="lEN5EaNgX2ouh9xD"
Content-Disposition: inline


--lEN5EaNgX2ouh9xD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

I will be on holiday for the last two weeks of the year, I might do some
-next runs if I'm near a suitable computer (I expect things to be quiet)
but there will doubtless be some missing ones.

Note that github downtime meant most if not all github trees were not
updated today.

Changes since 20261216:

The alpha-magnus tree acquired a conflict with the perf tree.

The arm-soc tree acquired a conflict with Linus' tree.

The nand tree acquired a conflict with the mtd tree.

The crypto tree acquired a conflict with the origin tree.

The crypto tree acquired a conflict with the arm-soc tree.

Non-merge commits (relative to Linus' tree): 20989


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

I am currently merging 435 trees (counting Linus' and 132 trees of bug
fix patches pending for the current release).

Stats about the size of the tree over time can be seen at
http://neuling.org/linux-next-size.html .

Thanks to Paul Gortmaker for triage and bug fixes.

--lEN5EaNgX2ouh9xD
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmskDIsACgkQJNaLcl1U
h9BdJQf/YRMzihNtpAllU2VzhDZzhn5an2M0mb3fPp9n/nmBaDIL18cg+J2eXahF
rA8DOosMghVkzh3AjPfGWy980g8jLUcI1EcqyYyFOB5fpO32Kwek7ImW8lvrcmRN
YwFbeVemZSojkYi3M7MkgcRTFtlUBqHq0ITLONfoLQ54H4t41fMcZ1qBKzTfX/sn
jJ9/dIGiddQvZEDDona81W5zQyulOhfJ/Rr5ezqzPzU4wTEc68VSmg7lQh+YHobp
+WpHIrrdkOLJCM6WQJ3wEcuw3pcwWKLRYtjz71pAXPajJnVEd3H/89JTSosrErJS
oJSBcTpbUuM6o46/ya+hpHylSgr3/A==
=KnAQ
-----END PGP SIGNATURE-----

--lEN5EaNgX2ouh9xD--
