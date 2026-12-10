Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920646;
	b=lUnjTmx0mdF2GQC397mSmwYAVwszGlrAh/V/2AcC7HE11msP+vHSlrks4RePqMvGwJYZ
	 Pz00otLAXtVgMUTKXhR/GymKnjjNLKZ/XTPDtlfQXgNTI9VqN/d7sDr7/QDSYxJyoiihT
	 kSjhXkooJk/ZG1J6dIwo70nGojgTjnd3XckSXZenKwEhPrQMi85uhcedgTTbwvLVaC6Eb
	 Cywwqt81+U1Wq/MOM4yuvgFrpIbpsNSLojaFrUlfI+t7sFW/v1rblNTvApZ3o+RluCcAq
	 o6Emt0LL05r8bdZD0RV/ZSeppe2UnwBOfZikTDFLtHBAcEigjiGOnrKToNq6X6H9Aiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920646;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=FgPpHUxJBuFSMBo+iDEtEB0YlIR1jLoSKIKxPWrBvJc=;
	b=CzeJvYQlc+8c5F1PpHAA9GPoR8ir7KL3LFQiKUuecGKU5CFEMt30TY/12hiLl8j47I18
	 qcfwHVRlmdvsDBgvsQVxKa4a7nXK0/h+yiPKv4OF/QDzfUD5R+VcLwjpTqlRK6hGPLgO2
	 w+2gPBNoyu9BKwKKmrPl1VoLrZiBotV3shWz9VYGJvMj5O8QVrSDOki6Bs04N4P1d0hL6
	 KMB3GrxuLqCgafNUNvG1mZ8z9RziGiJ1X+1/VpVDn+egzFiU+M2rp7RCmjL2r67gqelTP
	 8Yeo/GZ2lk5p+sx1ia8W/wgmCQ3jhBrEt3hurereHPtVwLrneOm36mUmSZp3WmFg/Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jD9iUf6R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BA0606A31D;
	Thu, 10 Dec 2026 16:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jD9iUf6R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C9B61F00936;
	Thu, 10 Dec 2026 16:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920645;
	bh=FgPpHUxJBuFSMBo+iDEtEB0YlIR1jLoSKIKxPWrBvJc=;
	h=Date:From:To:Cc:Subject;
	b=jD9iUf6R4Ek5V1rfJ9DXA9GBNqKX5Zcb00X5d0sEboCacGoue8BTQCiT9hL0CXmb2
	 Jufr+NtL6YfvddOnKdHEL5vbOSPO+Nf7n547ulZpyk5PgJetH2WZ0UrLbnEe0EMwOy
	 HAgf28V+Dr8UvnAI3L/Et3Lg4YVX8pqqKyjstY5KcSfnN93PwZyqY06uhh5Nvbay0M
	 p2jDXRfVv8ehp4Rm06yxLrv0K6MiwzzK47zWXMGnRCuklnG5Uo0o9U61UcWp+zJoT2
	 7AKFKh5II47sSZn1o4BljABcE5K1acZRSjS6EfhQ4BzD6gx9c/OxUPu8KMubuwIkcj
	 X5ZMCCKNr1yxQ==
Date: Thu, 10 Dec 2026 16:37:22 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 10
Message-ID: <axrVQvWNrns-Stv5@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="0Z1R6h6l+q/rrgfp"
Content-Disposition: inline


--0Z1R6h6l+q/rrgfp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

Changes since 20261209:

The pci tree acquired a conflict with the pci-current tree.

The drm-tip tree acquired a conflict with the drm tree.

The efi tree acquired a conflict with the fbdev tree.

Non-merge commits (relative to Linus' tree): 18003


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

I am currently merging 439 trees (counting Linus' and 135 trees of bug
fix patches pending for the current release).

Stats about the size of the tree over time can be seen at
http://neuling.org/linux-next-size.html .

Thanks to Paul Gortmaker for triage and bug fixes.

--0Z1R6h6l+q/rrgfp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsa1UEACgkQJNaLcl1U
h9CaKQf+JBeNtQOvfGXLHHBOzdtbFqMxD2/hb30cA1qJEDPwxm3YwbvDDmyfrWAE
o7/DDC5wZNK0MLBp4/GxCAZm37unvVu/OqbecHokf7O5W+X8VERz+qfrg+2OovDo
9cFEKZzIiEHKQsQazL79tAvF7ZSDZpU4jNbBq6IHASDzooIaQMT5B5QQjOKz4tL/
LXjWT72T5cK0Dd13AuwpYPSpi1TLxv1F0ixBNCkyp+U5ILffm9orOFv0q+yAipsr
RBOiK+yzN2W1iNdKMyOnM8ds8B8f7656l40vMSGuPHYM4npOr27HWOWycIQTRUdF
bAodlOJeZ9am8MwzVKRM/2pwbals4w==
=KGmV
-----END PGP SIGNATURE-----

--0Z1R6h6l+q/rrgfp--
