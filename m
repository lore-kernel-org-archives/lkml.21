Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260682;
	b=bwQqEp1lo3w51w60eI3Ues8sGXRp0vg9yjU9RK4sCURY8iGnkQyjYhGemcBBRw8UroXb
	 QWDJpCuHDy8s32uHnpWugARgp/Upg3p6tw5x+gsDpvTpPzuBHFqWFXylSOCxenzwtDabg
	 Lu1guki5LjfBmjZpjl1eJOsZ1Vv2tvWOOTxlyBGpXpfmDMAZLb2vxqyc907GTadadqHVZ
	 Gh1XjTY2IlvsQspwPnYXFDyT0xw0tX8SYahD8IRV8b5XP2UOBHoWBh+XE9niVaPb7LQMn
	 SXHRRSSUNLNB2SyZllfLY6cqheconaXJtRlL/Y/bPKdWkQ1KWxGgBHOrrTCdejyVkNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260682;
	h=Received:DKIM-Signature:Date:From:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=ClwHPoc9eoAHnDLJrXUBdT9LdHBxzoL0ubmEQByR14I=;
	b=JyGb3tDDO/8AUFe2nVckyvOWsHAgyIoOm4cR2w2TSa9MQSthr6uAOi+geZn103WxJkhO
	 XiD86U5vmi52Q/uCgPSYOj7jleIX6LY17yoHlKBElg7cAz8S2L1k/4rUZUm0Nnuqiw9H9
	 sZssh/6Evpc9pb15ibotYiaVOC2NL4UAJ7Ooq9irwRIXmSV2gs59ji5OF2Jttc2jck/dP
	 yOmsOeUCn7knPs4kOXo8QalTXwJ6okEtaHQn6G6lufa3pDI9oten9gjeFaPONRUgTNRPI
	 qYf5ZxHVkpBwASPR68RLoTgBZjEC766odZlmNmtvz6d4K26SEY6UvM9Fx9EVs3DjERA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hor6IvQw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6237C606A329;
	Mon, 14 Dec 2026 15:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hor6IvQw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 409281F00936;
	Mon, 14 Dec 2026 15:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260682;
	bh=ClwHPoc9eoAHnDLJrXUBdT9LdHBxzoL0ubmEQByR14I=;
	h=Date:From:Cc:Subject;
	b=hor6IvQwmDiE6Xxjz90iESDKdpOzsHD+fE8QNW/ZcfVTtab+dRAT73tacahExfhsb
	 ym8if36JAeygciRhACyJtf75V39I35z9XrYScp7AXZfKLKgSfUvkmeQP94wHO6CeZL
	 GAzQp051kpNHF9T6XkrVrKutDtA76W4F9ffiVW0iKRYQYvGbBBl7Oc6ZAV5qKQ+Ajf
	 UoitiUnA/l//Yj2Rm3f5Dph7OoARNbhkf8crzlfuXbiDu6XTZa76kbaM6gJpZKX2w0
	 iXv/p++RlxvwdslkzfvPoq9Hbt+HwXrE029dXH9oYywydCF5u6ZCsiJ8Gs/H2nssMb
	 q3lLiQocrWDwg==
Date: Mon, 14 Dec 2026 15:04:38 +0000
From: Mark Brown <broonie@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Christian Brauner <brauner@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the fs-next tree with the
 mm-nonmm-unstable tree
Message-ID: <ayAFhjev2ZqDYNZa@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="enMzRBst5aatv8z6"
Content-Disposition: inline


--enMzRBst5aatv8z6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the fs-next tree got a conflict in:

  fs/kernfs/mount.c

between commit:

  4ccef3e3af72c ("kernfs: clear SB_POSIXACL on new superblocks")

=66rom the mm-nonmm-unstable tree and commit:

  903f8e2b98020 ("kernfs: use fc_init_pseudo()")

=66rom the fs-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc fs/kernfs/mount.c
index e39202926f422,9691ad4218e19..0000000000000
--- a/fs/kernfs/mount.c
+++ b/fs/kernfs/mount.c
@@@ -298,10 -307,6 +307,8 @@@ static int kernfs_fill_super(struct sup
  	struct dentry *root;
 =20
  	info->sb =3D sb;
- 	/* Userspace would break if executables or devices appear on sysfs */
- 	sb->s_iflags |=3D SB_I_NOEXEC | SB_I_NODEV;
 +	/* No ACLs here, and with SB_POSIXACL the VFS skips the umask */
 +	sb->s_flags &=3D ~SB_POSIXACL;
  	sb->s_blocksize =3D PAGE_SIZE;
  	sb->s_blocksize_bits =3D PAGE_SHIFT;
  	sb->s_magic =3D kfc->magic;

--enMzRBst5aatv8z6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgBYUACgkQJNaLcl1U
h9B29Af/XVmv+K/W8eZrVMnIM4TU9yA9hdxpr3H5ZDlJkoNjJSfsq36lHcgrEH/h
ld7q7T5d391NIZ10bWGi+YTKUNDEWaG/XiTmWLcOeSgHzz9LgWPCitsx8lSwpA84
7Ty63Rr5/SeXrng0gxT9eS87o12GRmqAtHnOJjC534XoN8E/ABPlHh7E1Hnmb3co
37cS+PVW2xQGQSj9DIufTFnbqq8DK8slf+xTorwJAJ/TrsTyloKnEGdvixnWakFT
4YWuLxJ1egRZKQQZ6PlAia5i6wgFWCCVMaLgnG34y10taf/HZtoktMgYQ3qyFBDa
X6RRxE4QM5eTvM9xOEGbW8uXtI60Yw==
=8wY5
-----END PGP SIGNATURE-----

--enMzRBst5aatv8z6--
