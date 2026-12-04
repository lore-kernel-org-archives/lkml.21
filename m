Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388647;
	b=y+6F0iAbTJJYOdMsSPqTS5Oy3bZFeq83pEBnlcRBOcciYH5sxTL1FOJO4bCd0JFzBqta
	 MwZWqdVtA/sBWEtnlgijf38Qpcvcv8FY9JwWZFRqwgOldQOzyZIifBChdYtzrhxV4Xidn
	 gshHn5PrvkyBQgSCioCjpYvrzFk3nz6SMyts4bipwTt8bKTDcdVBJuf3qYewgQuxjyvv2
	 rZ4W2Y3E8h5eORSlQZetuLa+8kNE6kbNiLBxnNBFxC11L7hVVCH8kcW5n9pOMQXss4cw3
	 +hFYaMlXKVl7ejAe9L7RsBBVSEMALbZ1GEe8TeAf0HodR/IKVuvKNRXUb4mktxdMX5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388647;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=5HL2hC65Mj/xRHG3nQIhErGIBTZvhweJ9dd5WKlmHmc=;
	b=Xh8H4bv8+Jhe2Qrp88A+GI2hS3gHzAsCZXcnk5iJbmhRlZxgA8ThPxdlUW9FLZYy5YF4
	 f0vVkSJN3hEd3Smcj6CmPhu3C1zw5VArXqWgB2WIGltyIsAr5uytZeJS455PgaeuVbJ1Z
	 jP9/eHyd4yJedaDsVGrM7PMvB+xSzRn+lDRjYvd4PmAefmKCaUuzCkCKjsuT4wbAn79LN
	 Mv23t3L6QHVHfZKvAgdOvqX5a2xnhmQ4dJ+UAwvMH8q4xUhG/q70vDLrn9zprKWbHLEap
	 L0JBc0xWTrIGylk3yTCYHHJOAr1JhjT6xvVbj177vjQsy+d478vDmlQEtrE8goOhVmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ievgQsDZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783CC606A330;
	Fri,  4 Dec 2026 12:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ievgQsDZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89C951F0093B;
	Fri,  4 Dec 2026 12:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388647;
	bh=5HL2hC65Mj/xRHG3nQIhErGIBTZvhweJ9dd5WKlmHmc=;
	h=Date:From:To:Cc:Subject;
	b=ievgQsDZazc7X2bEhCqvSlRJ9VTks3rzymiz82FBcZsMXuTOmO313U0cvUtfzxF73
	 9+ksZKJKXSacJXvUTqzSmVXT/NIRVVcfPTwksfif/8br+jPNbmIOzvYCGrYrXuIfJn
	 MX8mL09skyH280/AIaMlXUBTtdlVp/rdJe2XFgSEy5mIRk21zXTZJJ0VKH2QDdl3n5
	 SqjBtsfiKgRlybDCHw+/KS5M7NXcuXzcJ7eaAAlNjIUwSSFbHB3R1lpxnUkVFQT1pk
	 lWpbNZgNBXEHrDGxQfiI2g34x7+nDox5K5ZW4LiyV7fSM+vMgyS/85uGbXmgW8SPC7
	 +R8eUm5J6ZkjQ==
Date: Fri, 4 Dec 2026 12:50:43 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 3
Message-ID: <axK3I83ZyvimvDE7@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="rxr7p/0ZrmBWt8ML"
Content-Disposition: inline


--rxr7p/0ZrmBWt8ML
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

Changes since 20261202:

The qcom tree acquired a conflict with the origin tree.

The pci tree acquired a conflict with the origin tree.

The wireless-next tree acquired a conflict with the net-next tree.

The amdgpu tree acquired multiple conflicts with the drm tree.

The iwlwifi-next tree acquired a build failure, I used the version from
next-20261203.

The drm-xe tree acquired a build failure, I used the version from
next-20261203.

The vhost tree acquired a conflict with the origin tree.

The cgroup tree acquired a semantic conflict with the vfs-brauner tree
which I fixed up.

Non-merge commits (relative to Linus' tree): 13800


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

--rxr7p/0ZrmBWt8ML
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsStyMACgkQJNaLcl1U
h9BWegf/fdxteOtH4mzUyXwHRITxqq5P0bTxPmsHjLvFeUqPK+29hTa/QMqV9cgD
QjDr6K5Qrchja7LuJLSm+UiUT4vfHgIqC+BLWBVIvMWXpdBtalrSX6LWMWnGzQhI
agEDzvEv3U5B5stuEZodUFdwExqDvCRpNY9wPG6C9YnsmaTBYlkvdQ3VWKDmxoPm
w4iBc+2lCPlQjk1IfTc0cEnY9fdbAUEF+3XCibrXxnz5mq4Q2eZ+a1zHE2JXZCMc
0GlZ3Wt5zHEZhxrWhzh4l1C4oE1iAa7FFr+ISA4mzsXd+ep9iJWQX1Z8bFdbxWDF
yB3G6JSq7bFSSPqBiPohMr72SFBhig==
=eFA8
-----END PGP SIGNATURE-----

--rxr7p/0ZrmBWt8ML--
