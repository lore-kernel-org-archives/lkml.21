Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398736;
	b=Qobw3mlP9LNGd5TGIg5A4gGUOe4vs7gh25PcJQhXidtxoyheC7IT7MwTTSwLSnqMvluL
	 3CLckU+1TT4ffBcFkKxuliZIQQZN0nnB+AwoqIOKS7yMz9W1Bq7Juba5eFh3K2ph3nxEg
	 1jsj4KNkhzNU6sPIcjal2ldzDQF8u88eDn9ojbMDQni7WCeVRdVJUWQI+F5WqYaHNIKkn
	 LgXii59+y7O/2KW76Jw7CR5/vRbeOsjJ/tEeGbURFjLAUDtQUnccLA9bTxPKK+d7jsTKj
	 QXYdZTTKANIY8k0GUo1OhOoBAPE74OgeQI3T7uBhmLK5pYFRkh7s/Q6xzRfatrtsP9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398736;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=k3cnL3dH5kfRn0akx+SccerD34epIOWE8kgmu5VBcpo=;
	b=dvpfdRNWLaywX8R3A0VJkv8f2VTr2S6Cyq+RtAfq9ColK6P9kZaCFIhpp0sKWIbvP0kG
	 80NruAEeXM38wb+dRq5oymH3+EhtdtS9o0xNKpmi8DCsPZOdzUuRf61tMIkcMCrpPsZ7/
	 iKuCx3Dl3cNSUcAU9r+n8aSuTF5/IORqA+/rt3jVKOYcyIZ3e1WZZejc/SCWZsFqeW/Nw
	 6YU3uhei1TlytmNcbyUm/FDOfQ/P2w0zxEHKnrc90oWJ0jpwHhcUmiTrDA1UgYeZvMler
	 bQv3rgLBkzVfypLJFiyCIn6/9Fa1jwLv8UNqgvJatDeeMScmv8dCJ4VLGdQ6ujugJ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQXcUPS3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9904B606A33A;
	Fri,  4 Dec 2026 15:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQXcUPS3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634CB1F00935;
	Fri,  4 Dec 2026 15:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398736;
	bh=k3cnL3dH5kfRn0akx+SccerD34epIOWE8kgmu5VBcpo=;
	h=Date:From:To:Cc:Subject;
	b=TQXcUPS3d69fMd47IeDGASMQXrSOgqrNvCVq/S2hbBsc+WNwXlfyP4DyKsYkmOTnC
	 /qEU6McZ7WD/5Z8AHeV3LzsQvb/PQx/8MKLYZmb0n+wTllFwLTynz43feQzvmdGL7t
	 g1EPhWjmfigax5LKx2dlMOOGujTtfNc1xJG70f5JN5j+trmp/sfbMOrjI6bTTHlBB/
	 UXLunwELw175ZJSCajRTuPJjETLGy+oi7Z2DemEyQpOYWgOos99kNvKCagAVLbJIOt
	 378SHiFZS28ybC51QHSaUlwDVYQklqkUwzzKrnynsnftcpEBSuaCa7F8ChRogQCNPc
	 1m2oGHJKo6VWg==
Date: Fri, 4 Dec 2026 15:38:51 +0000
From: Mark Brown <broonie@kernel.org>
To: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: George Guo <guodongtai@kylinos.cn>, Huacai Chen <chenhuacai@kernel.org>,
	Huacai Chen <chenhuacai@loongson.cn>,
	Kexin Liu <liukexin@kylinos.cn>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the liveupdate tree with the loongarch
 tree
Message-ID: <axLei-f9uBrOFFZe@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="TAjVpj1Wx+Bslb+J"
Content-Disposition: inline


--TAjVpj1Wx+Bslb+J
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the liveupdate tree got a conflict in:

  kernel/liveupdate/kho_block.c

between commit:

  7fc4012214987 ("kho: Include linux/mm.h in kho_block.c")

=66rom the loongarch tree and commit:

  a3f348253628d ("kho: move kho_{block,radix_tree}.h into include/linux/kho=
/")

=66rom the liveupdate tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc kernel/liveupdate/kho_block.c
index 6eed4875bce12,6cedcd36bfd29..0000000000000
--- a/kernel/liveupdate/kho_block.c
+++ b/kernel/liveupdate/kho_block.c
@@@ -23,8 -23,7 +23,8 @@@
  #include <linux/io.h>
  #include <linux/kexec_handover.h>
  #include <linux/kho/abi/block.h>
- #include <linux/kho_block.h>
+ #include <linux/kho/block.h>
 +#include <linux/mm.h>
  #include <linux/slab.h>
 =20
  /*

--TAjVpj1Wx+Bslb+J
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsS3ooACgkQJNaLcl1U
h9ByQAf/aJFYsjnuXeUzBwBvwj4dTFaVBwmXfhWpTYNasG1RwqeieNhECdeA7ov0
zXk/LWmg0A6ZCGsR5BNQkvKFAfpR5t4x0lC/o0gZZ4blkZZnI+F/LE+o3hx1uu9R
Uke1ROIMp7+Dd0326GPGfSS6SoD6mptO9StUQj8Zm0bAMXSJRzFO6nI7mXxfCZXQ
F0nURzrHEZY0BPW15wq58nSr8wy6JqcgY6LyhGYZLxNjAmdKGXC7dx/5Kx7Gpj69
2szAU3j3ExZ47csYjd4ivtWRwZOcetlFgL1xEt058puxprEKtUOkPOPMyVNGIBP1
o3IjwrQuQQ+iRdOI5PiT3vQEFJ3++Q==
=4wq/
-----END PGP SIGNATURE-----

--TAjVpj1Wx+Bslb+J--
