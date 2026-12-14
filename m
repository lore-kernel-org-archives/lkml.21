Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276204;
	b=xQSRFWIWGbebitBV87PusCe7gPr+vfMesgJto9pi1haVxfpCPMYhViEh1+VVLUb/Mhc5
	 HcnREmOCdCQi6U6WWWbzj9WYby4FpXY7Eywz6QP5y/cBhznzMvaTyZ0anPvOGMJ1QRw3E
	 Q4qVWpqV9ENxJSJHCbVmfKz5YkjUG2kWcICghD+K8niVtAfbMDyrZ69alBQ0d7FD31lDh
	 8L/SJSUzcMFsa/k8UczoBF/mG6GTHVVmXvindxUPkePFO6xlro4CQ4OcOibPkeOA33uTA
	 JiPwTB6lTQsnEOiBXlNTDAAvs3JUbFJYA6m2Pb6EO6kJ3rbl3uIvcASkCDzHu6x2gSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276204;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=ZaIkulCEVV81AAAfwFviBAReCZ34+gDhvDkT39QPF3A=;
	b=Pt6Z4yb9BoGMY9ncoCcxoe7bVXR4JIO8NrHPSePm23YKo6EAA0MvPTDKll6sF5EtmiL3
	 71Q4mG/o7fYLTCgrviFJJ30Dre1QXU+VxNyf49YxQwUtvPTvo6x617UnMf8sx/xOVO2aw
	 /q7i0zQ93JV9d0kdD5md4+AmFBT07EBwGYM3g4Uw8YPuzeaXzBFy5KILBJgF4lnz7hHie
	 9oqkaWJhTbt/xBu33Av+eBKKH44iU83satdjUStjmbfLaFIwURm0aqvmMyvajNXOeDCGM
	 ykfPqpyr8fCVVGVlXZlnU8hfxHAghJAfxftoz1Rqh80BMBXJKNQSMMyiCyAUFMdvWUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrrCufCE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B43606A31D;
	Mon, 14 Dec 2026 19:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrrCufCE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BE4B1F01564;
	Mon, 14 Dec 2026 19:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797276203;
	bh=ZaIkulCEVV81AAAfwFviBAReCZ34+gDhvDkT39QPF3A=;
	h=Date:From:To:Cc:Subject;
	b=TrrCufCEbIMjzoZgneSZWL4fIesmPLT6gxx8hKknX3UunSaelVWqTY6wl6b8CnSgv
	 XDtpr8iHkZWdGpx235dwkNDBXWNlR6k7Y/enNWqW8fQyK3+smnIJ6kx6YTbB1n25tk
	 7jZ9oluJfaQo7Hsh+Hhvg/i+bVxHsQZ7UKp4U/XxAreo9yqWjj8B7yzKy3dhAAJLmb
	 Ad9uRQkEHrS9xglNl83Q/mLfpi3iRAfWjRj8G/P5grz+Dw5DB1++dbCV+3BIAB7/ZQ
	 p9TRiuh2ctwe85uctEuZ11ec9emkXB8pCJmRQNiBiCC0VJljijRNvG5TtqcYY9GzpD
	 AgyWRkOmnijcQ==
Date: Mon, 14 Dec 2026 19:23:20 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 14
Message-ID: <ayBCKDK8EoDqsu4f@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="VwVp+MhiV76FhMNN"
Content-Disposition: inline


--VwVp+MhiV76FhMNN
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

I will be on holiday for the last two weeks of the year, I might do some
-next runs if I'm near a suitable computer (I expect things to be quiet)
but there will doubtless be some missing ones.

Changes since 20261211:

The vfs-brauner tree acquired multiple conflicts with the origin tree.

The vfs-brauner tree acquired a conflict with the erofs tree.

The vfs-brauner tree acquired multiple conflicts with the mm tree.

The vfs-brauner tree acquired a conflict with the mm-nonmm-unstable tree.

The hwmon tree acquired a conflict with the broadcom tree.

The bpf-next tree acquired a conflict with the arm64 tree.

The ath-next tree acquired a conflict with the origin tree.

The libcrypto tree acquired a conflict with the crypto tree.

The drm-tip tree acquired a conflict with the rust tree.

The liveupdate tree acquired a conflict with the integrity tree.

The liveupdate tree acquired a conflict with the kexec tree.

The fastrpc tree acquired a conflict with the char-misc tree.

The cgroup tree acquired a conflict with the mm tree.

Non-merge commits (relative to Linus' tree): 19188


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

--VwVp+MhiV76FhMNN
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgQicACgkQJNaLcl1U
h9CEBgf/fDBnz6j2FA+vn4CiIyKw3QdRB9N1cKkmwN2L5bP2vIJcqKTM4+03qUUR
+2y+7QzFEUUsUrvfbPMHPLhCPcrthyN/3+pUh+/mbHRFwqZoe+HyWDy+WWOU0ChC
B2LVHyx24Lkx7wp4IvbyfMn0kNj4DX3SGasvBr1lEo0MJaddmti7vHEAa85O5lHR
vwdF/q+2yz+2XSr1vfFWryr+aymheKYJ+jrxzo7yaQdGMwLkqv4+ZP1YGtv+2zNw
ytKmwoKJn1cJX009bTdIk7PbYyS8MJDsm5x11vAncT7Gbq5sLXDkVQq4mVZU+H5H
O7o3oMfrAghWrCD4vsPzXqBt3XBs2g==
=bYfH
-----END PGP SIGNATURE-----

--VwVp+MhiV76FhMNN--
