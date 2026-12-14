Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267698;
	b=qn4a288JvJceQ3+9577tIW7H5lCeS9fsS5mGJCQkWdpgdcfoBMNH4O5WtixVQGf5awId
	 sRaLNiFXtY+k7u0JANED3BWzIc+nxE0AVvBK2juKSKttqbW6nlL9xhnPz/zbWIp1hRlzP
	 pvwbg2RhRSQ2dURQIKc9FZgwXDcJbPhukEElLTK/HVYrIEXN4BwSjK4FIA2DutywBK2ge
	 KSYEVm+F2dtliQGn5u4eOdsp3yzo9V8UyPwjjtA3Tk7eiKWubdFeofs82QPnxFxtgIwDO
	 Qf+uSQxAVXa+7dHld6gnl/Y2jTOpEivzG41FQWIy/ARQ9AjfU7cI2AVI8/K6TYhk7Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267698;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=88YMHH3doa9jjrp/IXFMrwLBNNsBeJfYWDZRnmclz98=;
	b=VCOV+HCBgc9qxLR6IBSN8FJ4W7ry3iNlTqbBbs8CDLyagp+yRIP9e8HC9FTFg+ebGrLo
	 AOUgPiBvR/AVTmsARJythh1FVweOWJrqW5CyN2fgVDRS+SQpVOlNLLmTJhBr4p01yXAjy
	 2EXg1dN27BSaQPy0/r6zguVD4YtZ2mWOUwdikC49UcZMgV9EGeQRuNrbcorZzZyi+5sPf
	 I4IfhZH35Y5lLoY4ogu7UvjzXo+BrxhVcu0wUio8ZotourqiLQSDv8XRNYqcmyLrIN0v3
	 RzR36JEqG9S3xybg1LXyJy79JfTB1OBeBec+Tp3bGP65KFv9rzPy9GlT9fl6c9Ad7nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+dukUz7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA36606A31D;
	Mon, 14 Dec 2026 17:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+dukUz7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC5B11F01566;
	Mon, 14 Dec 2026 17:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267698;
	bh=88YMHH3doa9jjrp/IXFMrwLBNNsBeJfYWDZRnmclz98=;
	h=Date:From:To:Cc:Subject;
	b=H+dukUz7HfJiLuAsLtQZqFKlJqpaY6VTlnKLVan3d8U6ZtQbT/We92+rDpvD5YFHW
	 gFHGjBqHaizsQQUOdp/Zr0iMw1VPUEkyY0S3JsOom5qI1fHNOZymAP0tF4wQrDuUy9
	 Qceme4J0ZvzWHVHj7tKvGgadbYhyHqmeFoZdRkTlMeA002Zas54hnVrbb0bjv4ojDZ
	 2xbeV9pg6BSu2yu2FXCzUxipjv6Zhw9cyiuWlfGiaLCgk09SuCqcW7Jb6uppeOuXtc
	 v0W2HcJWqEiNB2/58UQT9ontSH/byhwXFozs8FeVLJAII9uH74WYmMT4R8K6s5FekA
	 5STqC0qvEjDPw==
Date: Mon, 14 Dec 2026 17:01:34 +0000
From: Mark Brown <broonie@kernel.org>
To: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	"Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
Subject: linux-next: manual merge of the liveupdate tree with the kexec tree
Message-ID: <ayAg7iKLTVOvrnkr@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="th4hjKz66WH5wup8"
Content-Disposition: inline


--th4hjKz66WH5wup8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the liveupdate tree got a conflict in:

  MAINTAINERS

between commit:

  e2ef83e90f99c ("MAINTAINERS: add kernel/Kconfig.kexec to KEXEC")

=66rom the kexec tree and commits:

  29ec807b9b497 ("MAINTAINERS: add kernel/Kconfig.kexec to KEXEC")
  bebc593e2caaf ("MAINTAINERS: Add missing files to KEXEC and KHO subsystem=
s")

=66rom the liveupdate tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc MAINTAINERS
index 394c2d212aae3,bbd8d7748bd75..0000000000000
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@@ -14559,10 -14430,8 +14559,11 @@@ M:	Pasha Tatashin <tatashin@kernel.org
  M:	Pratyush Yadav <pratyush@kernel.org>
  L:	kexec@lists.infradead.org
  S:	Maintained
+ C:	irc://irc.oftc.net/liveupdate
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 +F:	Documentation/ABI/obsolete/sysfs-kernel-kexec-kdump
 +F:	Documentation/ABI/testing/sysfs-kernel-kexec-kdump
 +F:	Documentation/ABI/testing/sysfs-kernel-vmcoreinfo
  F:	Documentation/admin-guide/kdump/
  F:	fs/proc/vmcore.c
  F:	include/linux/crash_core.h

--th4hjKz66WH5wup8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgIO0ACgkQJNaLcl1U
h9CJKAf9GSBXv3q4ARNz7S3Pg7tRONwelmuRH79q83Q39iphyE16ZBkJQEAB3mU6
aOeCprWv4hpXDdxno+plviDENgDwT7K7d2gVX2PE3iwRKhPSmBApRejSlFIYQODu
Kp6kvCIown/yUBNSyaAsXIXvdFfVAUpyUn22GMfx+aqxJIRkGHMbE+M0qEdhy36o
Jp/GAn/YhP3ecErpmznGxhJxTbm509byigxwHlP46cHkTgG7njDaaREZHK02ZIV2
0mp4x3ftnEI8PoGsq6d7p4M07VTSS2VyxmoUleksFouL+anM/0ou5f1Ut8mqhWLM
RMa01kCUXv6vbJoSHiH7s5w3IHQnmw==
=kqtK
-----END PGP SIGNATURE-----

--th4hjKz66WH5wup8--
