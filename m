Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066331;
	b=NhTxLoEY1tUlBm88Q/q9yO1g5+RySOKj6MVbwF2KWxWnrJXaTxnF/7REwl3neo7fc5g6
	 FzoJ+sgquHsOthZJ0+14w0GxA+GK4KN+g37pRJ2AF+NEgA6M0Qc+bAdzIgHWDH9qSdvvo
	 jiA4xxOdc5rzEHB+wS5CoIrvZdaIDJJ93/+1MHAYh8lvfEMpO9RiTaGuqu+27jYEvP5GY
	 FIeskRg3Xq82KO6iEBSwLTdXw1l1gyGDs2Cb1lrD2BI8ybRNi30KbD9g7qDZBw1bINvuI
	 4q45kYighn82WSnkL9iNn0qjcglxtAl2vGkeSSts5MBfXjfEOji3PhtoAsxseleBPiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066331;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=g0qUiTVokUZsolzfWkNS8FQqt91f2JHxnRkhAPUWDUs=;
	b=euZBfzyOWXSNhfD0Cckp8UBNUw8q5lyXeANdl7J8l/nYYYJ+Tv1eiJRIjMKpAf2NK07V
	 3w+fTDTfSHpXl8NbfhFJXDrMhLEybOgrgEQ2LF3DrM0YwXp+6HbwntZtijqJFbSZunAGY
	 Sa/xj4q+ljOhn/a5NpZygdH4SawgRm/KNl7eyWF90bK+TpvKFY9Za9ws/OLJEs1hm3vS5
	 ogDv+SfUp0NFHyNYrda1QB2FxdJqw5+4LPut475h329yr+tMJ+OQf07tCMJkYN/6VfLYJ
	 lX1ruyu7XZwU42321ngVzpCJMqJEWec58Ct8J1cpyPQ1ANNl5rE9wAvz7Q5YuYHVjfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzT9aM3A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81499606A31C;
	Mon, 30 Nov 2026 19:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzT9aM3A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3B11F000C1;
	Mon, 30 Nov 2026 19:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796066331;
	bh=g0qUiTVokUZsolzfWkNS8FQqt91f2JHxnRkhAPUWDUs=;
	h=Date:From:To:Cc:Subject;
	b=BzT9aM3A81d6JsBVsTq9+ORfRFTaPzZetbdh9BorwUBs1u1lLmBVCLq+P3ugqw9Sj
	 7jaJUkGLYT6Fna8zzgbjTQFPHjjjYzweWd8XIi3/B6p5VIgH94bLMyMlj2X7+G7sTX
	 VlGKjbr8Icny/4uZn3REGtrW7HdpB/I6FULDlCL8cT6/gwfxLl+Pbb71Jfd+zkivWv
	 DHpXaCnzel2VAEas1ew4B6TeXZgs2XsSsg3tdLU9D0aGNLic2qIXcjN/vRP3tkvtU2
	 YB/g6Jpz6Hmu/KYF+INaf7iq7URDbSdN1KcwVkoX3W9rcBMmbXT+tlzPjrNnV4f1+m
	 FwaOgWuHQ3kNQ==
Date: Mon, 30 Nov 2026 19:18:47 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Nov 30
Message-ID: <aw3MF2zt9u4HS2-6@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="l3njKWQ0IJTbORVB"
Content-Disposition: inline


--l3njKWQ0IJTbORVB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

Changes since 20261127:

The vfs-brauner tree acquired a conflict with the vfs-brauner-fixes tree.

The vfs-brauner tree acquired a conflict with the mm tree.

The arm64 tree acquired a build failure, I used the version from
next-20261127 instead.

The hid tree lost it's build failure.

The hwmon-staging tree acquired a conflict with the clk tree.

The v4l-dvb tree acquired a conflict with the origin tree.

The rdma tree acquired a conflict with the origin tree.

The net-next tree acquired a conflict with the rdma tree.

The drm tree acquired conflicts with the amd-drm-fixes, amd-drm-next,
drm-intel-fixes, drm-intel-next, drm-misc-next, drm-xe-fixes,
drm-xe-next,net-next, and riscv-dt trees.

The amdgpu tree acquired a conflict with the origin tree.

The drm-msm tree acquired a conflict with the origin tree.

The liveupdate tree acquired a conflict with the kexec tree.

The fastrpc tree acquired a conflict with the char-misc.current tree.

The pagemap-headers tree acquired a conflict with the mmc tree.

Non-merge commits (relative to Linus' tree): 11681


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

--l3njKWQ0IJTbORVB
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNzBYACgkQJNaLcl1U
h9DI2Af/XXvqaxs+mMrY9Y+zlakfmNSbUS0oizKMVqLJOZ44u3qjjqLTTiGfBGKs
A+syMYaVL/8w+pWA1C2zv1zFwqE9xUP16v4jPNV9clJznq03s807Hti0oK3Obv30
zrawzhS9iXm1uu5pclXgyNhfffzbaos5ZmfZBdiWvNTgTQ4svTKzkBnE/zFgfwjn
B7bRNfd7TomE2i0fLRs1OW4TtHdAkIxffevMN5Fb3q/5MMyBf3/x2QICpaS1m8EY
z9UTLDg01lZsMaWAVvzQdPm/9I7QzYHpowe06z4LcqlTyoTYgsey9T7EvOjrBoFT
XuFSH+MTDsfo29UvKytyOQHWTSmpYg==
=7AKz
-----END PGP SIGNATURE-----

--l3njKWQ0IJTbORVB--
