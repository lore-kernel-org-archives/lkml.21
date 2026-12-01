Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128801;
	b=JUIpz3nVYMjEDFv53ILPOWbBgoG5CKCugnKfqueF5JHShwJjTvzjwQyCM2A7XUZGbB0H
	 II8CCtm2TjHoXCon418W/zLso+EP/sjXj7/E+XNREchlWWCINl3TSx7qQHNxbI5enyFj8
	 D6lE6Z3Xhfd+X29DG6gVO1OjUDgYA5ukVOI1LAU49UeeAOKL9x23N7CeFZGDcluO5ixLC
	 rbahg1dil7zlZLGvmX8G9SnTR5/kxrxMgxpZfenwTiZ7FIh1Wk5OXXSSkUdhXORwwUZxw
	 rPt10oeUcG4EtYEExUCELr4zmxSlaXLzD1Z/e8HBWYopUrRuC0aQ+WhPfuPuWCcum+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128801;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=5BjW8jaop7/w4WEfxa063w6kCCizGqgmbR0+QUAZXt4=;
	b=RQiupP5hsJ+zFffkzEYXbCWG8zRE+ICnIYGh24tFG4weVvQ+aJ+QLWyJ793Qv58SV2ec
	 svm+H1ouQ6cKPHTOcIoqFxPWMGYUtAAbd3e7Bmv2dpD1UcQO8gIYAU9YpF34uQAM/ptSQ
	 zDH4fjuiioZqo9peOI/RiSDBfXHsew0d7rIsjy7VfUZp9nB44nLmw5ZhP1dFbrrPfhbvf
	 E0hRpCZk0PH1LuTb/94h2siEesK7yrZ8oLnVJbVRg+doLbjCGLMiKcmuCAnpOZS6kULAN
	 KT1YYLvPuhRtyIoKQqK0p3DqvTvk2oCCj8M3LUmlCMlHcyVCkSP3zoeh4K9sgGXq87Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTUytoJX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB48606A325;
	Tue,  1 Dec 2026 12:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTUytoJX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EFD71F00897;
	Tue,  1 Dec 2026 12:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128801;
	bh=5BjW8jaop7/w4WEfxa063w6kCCizGqgmbR0+QUAZXt4=;
	h=Date:From:To:Cc:Subject;
	b=FTUytoJXfBsCZQjGI62W6P6wMoxvhK9jmhNNraP7b5ATWZKVYm91KqlE78N7drjqX
	 WwMf+CD+D6A9wYy3W5Sm3oEFmWXQcQAf/Ea5cRNJHbhLfJsVivl6Xzwsz3/wJJMErS
	 ULCOo3WQ7XDkWNH8ynoKFtY3oG81z3rXNKgHrgYWjGXdkCySCDwO9xZkfO8vNRPdhE
	 a5LcVJ6n3ENR2DjnE43FGMB2QXZ7A1TnSpsT81u685HMV6Vw1LFZtzznXd6socz/KN
	 McrSSlKm6dcpNIXleGzMhu3U7mFn5zFDFKY6rNTMdARe7pC7lssNnEWcmnImOhjizD
	 UZYvgkR8xFZlw==
Date: Tue, 1 Dec 2026 12:39:57 +0000
From: Mark Brown <broonie@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Andreas Gruenbacher <agruenba@redhat.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Steven Whitehouse <swhiteho@redhat.com>
Subject: linux-next: manual merge of the vfs-brauner tree with the gfs2 tree
Message-ID: <aw7AHRp8MVmtotK2@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="EIeqPvG9/jcgj0G6"
Content-Disposition: inline


--EIeqPvG9/jcgj0G6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the vfs-brauner tree got a conflict in:

  fs/gfs2/util.c

between commit:

  2e177e272b59c ("gfs2: fix withdraw after SDF_JOURNAL_LIVE clearing")

=66rom the gfs2 tree and commit:

  cb9a7305d280c ("gfs2: wait for a pending withdraw before remounting read-=
only")

=66rom the vfs-brauner tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc fs/gfs2/util.c
index c20d84100b99e,e720f73b7b24e..0000000000000
--- a/fs/gfs2/util.c
+++ b/fs/gfs2/util.c
@@@ -117,7 -117,11 +117,7 @@@ void gfs2_freeze_unlock(struct gfs2_sb
  static void do_withdraw(struct gfs2_sbd *sdp)
  {
  	down_write(&sdp->sd_log_flush_lock);
- 	clear_bit(SDF_JOURNAL_LIVE, &sdp->sd_flags);
 -	if (!test_bit(SDF_JOURNAL_LIVE, &sdp->sd_flags)) {
 -		up_write(&sdp->sd_log_flush_lock);
 -		return;
 -	}
+ 	clear_and_wake_up_bit(SDF_JOURNAL_LIVE, &sdp->sd_flags);
  	gfs2_ail_drain(sdp); /* frees all transactions */
  	up_write(&sdp->sd_log_flush_lock);
 =20

--EIeqPvG9/jcgj0G6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsOwBwACgkQJNaLcl1U
h9Cs6Qf/WVMOLnLj8JqIUs7fNMnwiplRYiEP6jzLdaE8dSiCJBoUm8Vs/3+rpaDs
iC3hb/be7B24H8/gytnRLbqyIFNDNhL1EIh8ZMl5MXKKZ2JjZT8q7bhc2xDIDVBA
EfaRtyJZk1QgmuccL7Ay8RGUO5/Eu33FfDEZ8voYpFbbskD/D5u03jvaewOliRbi
aeyasbUkHGBV+wVDLjS1NNREQx+60gGQ8uJ78yBjo51jAa9Mnu3v4oeYCBlT7kva
PnBWO/9cxlizdmDNIQ2ra2AsOFMlUnaLhx5Q3UW30pYdyI0MAAeKJSyMpe6cs6A+
SYUDtD8q21/T1DDvoA9eSzMb7I/sfw==
=+Q9f
-----END PGP SIGNATURE-----

--EIeqPvG9/jcgj0G6--
