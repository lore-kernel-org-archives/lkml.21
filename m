Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139667;
	b=YJiT5+F82Kq1aBis1Q0B8dln6lJtUKE8ieIk0HDQArf4MK4jGUBOWAv++0EcTQgdEGXk
	 NxcAddPsJHDN8bXxPPSITKuLEtJyomzbUFe1PBj79Xy6ORv9hxfCYhJ0DfuIJzA77rRP0
	 7RqEyK9m5ls7dKqPI/M7UhMSLeANBZ0KxDlvTtPVrgqcbL14BaFWnsoe3qtNmxcUr1heQ
	 0bRkn7IopbOw2Wwcjtq01bF5UXa1eHC/yNh4JHMaKB2mv75p9pRs/p8Ll//WrWkQ5zena
	 mYb5uX/KdN2052q3D5tow8fimEzL7fthWzhbC95YeMTcsdS1jZAYBNs2q59uvFWvXlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139667;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=vIV4ka9eI0+Fm7I6w22umRyUJTa1g0lZA1DF/vJOWxo=;
	b=o6xejv9frZVvOHP85MWWTc779p3lGJA46Gmv9t5ttiqelqmNB8qXLDVoP4hDeXwKHJL9
	 y/JEAgyjvR7EL+mnXCmyh4DvOy+CrxR7NreRTLdmpX6ptKST3VVP3cIYg8OgJf3a0OxGV
	 jhoLgSza3b3jRyHkOQSGdRlhwANpmPbyR219ZeDm2lO/41l5EGDJhqGmNMNjAJS9DdgXc
	 ddZLu6e/mvzIhuGQeI89M5npdekLCbuG6ly3iZ+CMYbgJ+Yn+buMblXdt1f6sw7XfIqJf
	 j6EdV8rFtRk4k2ea9aAPLQevhD2Kf+VW5rqP8zAm190JQNFq6un0FijKo8uzAvx/w9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bwt6RFHY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED27606A31A;
	Tue,  1 Dec 2026 15:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bwt6RFHY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C69E1F000C1;
	Tue,  1 Dec 2026 15:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796139667;
	bh=vIV4ka9eI0+Fm7I6w22umRyUJTa1g0lZA1DF/vJOWxo=;
	h=Date:From:To:Cc:Subject;
	b=Bwt6RFHYOSXxxoPdUi5AQZ+DRZTl2pAzKz9CxwLy5VLXZng7tytMf3RV8NyUKCp3E
	 uwzRI/lqMqEDQiAz7Q74BhBAJUefaZOT8lx48b2oVhmVpcSLrjeCr2DA+7dC06cCof
	 jGoSGYyvTcN+ikalYX4vlDcYtbnt5Nf3XpzpKXyB5oOM/ECCJip3s1YHqT05myOG46
	 C6qd4BinxzEw1CX6E1DpXfe0RXKkR5rcNhX20maTcR627WXlZL3Lc1PB8HqTXrTFDQ
	 aVUbMo9WWFg4FzzjVFD8NTZ+fbAot9TBArUvPFHhrGJp0U5OJL6TbOv0T3NCHYpAja
	 Ecb3mLOuxTxCQ==
Date: Tue, 1 Dec 2026 15:41:03 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 1
Message-ID: <aw7qjxz4AdfaLHnv@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="icWkHJ6fG9hhDeEc"
Content-Disposition: inline


--icWkHJ6fG9hhDeEc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

Changes since 20261130:

The vfs-brauner tree acquired a conflict with the gfs2 tree.

The v4l-dvb tree acquired a conflict with the origin tree.

The v4l-dvb tree acquired a conflict with the hwmon-staging and clk trees.

The net-next tree acquired a conflict with the net tree.

The mfd tree lost it's build failure.

Non-merge commits (relative to Linus' tree): 12386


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

--icWkHJ6fG9hhDeEc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsO6o8ACgkQJNaLcl1U
h9C3TQf+O4FQiLrS6itXDctolSYkmwVrxw1Bru2cZCakxA6qs/LE+idyZhJkC+wJ
6ko2WpQW+YNFj7SaiY67S69fdKGEtZUBxi+I9yiwTaNVvfWOWLTIPD7klf2gGho6
j9BBSKdeHXDDStAlf9GEzZP9eqkbUd+kbYy94OVMRDB13FzogdC9adGZnDbkhfUJ
xukOSils3oqFMSe8OEdK7a2JlmSS6JBQ/EdEcvUd4FGh8S5kIBi1ztKAFdop++EF
SipwoNT4RsVXG2a+Rzr1FW+wL3WRIxf6wukHA9UgLLbOWo48frT9F68h6nvwjfb5
e4WA8srCpFqAb0hzuiMQhI/dhQckMg==
=2rWl
-----END PGP SIGNATURE-----

--icWkHJ6fG9hhDeEc--
