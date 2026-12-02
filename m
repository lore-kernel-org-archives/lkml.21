Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216412;
	b=u6UFb8PDDxCOm4Q5tPWMPE6i++C8DqP6a5aX6qWsJJv8uuzfKD/f+cFBSNQ2c7MpaQ9Z
	 P1HgnksLX56noBOcDBVouZmSF2pNaxX5gxa1s/fPuRY26RSKSDhtTloo9nEXYTqcrs1JU
	 q3tcbyuSZFi3BS3YpoZnC2IGn2BEq1K/5Pj8+mYAgE0lPmqjJLSUuOGwcP4sxTRMhJqu9
	 rFQiDLUJ4PKTLMOobzK8OzoMXD4ImfYGHS5vFi1h6qXlhuOKwBbDV7rWod+SYczqDWp3D
	 CYkpnp0BCidDUH2ume3ISIsG4D8BKEoQVPYp71sSE8S/qhGanVPzfBEu6Mo7mjXyT+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216412;
	h=Received:DKIM-Signature:Date:From:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=vUNB6kvifOIFknBQ9uBXuH7nRLZLiYv3oFNhfy7tOf0=;
	b=STnCd5DihnmFIwk/KqVumsS2UzjI6rBbez+CZ2qQS8YLtE4Pad9jgA8QeXiBIlR5Jl/v
	 3nsc0NE9sMpeJ0sanzUiNOGKlrWVciMcfu2+azqFC5qkMbGFtCpQAZZm13zqq5gQsN2VE
	 zV+brpNjmhDDrzZVMKJLugon/gOIcSF5DsrQSIOj96mEhbzyAzk1oRWMb8EqqpYoKmm3G
	 wtvc4n3UIGE3KXsMSJjq5yma7nuJVCPzvwveZZ6HFvgsNCQutd0HqTINEUefhRUIQkc4E
	 RSGVwiuI3UopYt066itptWtR/NG3XsN3l2EOjdOfUAQr8ZPiYEBlJFmgf+r/7pYzzmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsxbUyRW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1066C606A327;
	Wed,  2 Dec 2026 13:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsxbUyRW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF9291F00893;
	Wed,  2 Dec 2026 13:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216411;
	bh=vUNB6kvifOIFknBQ9uBXuH7nRLZLiYv3oFNhfy7tOf0=;
	h=Date:From:Cc:Subject;
	b=HsxbUyRWczB9BGWs3rc7vs25yDk5LtQLvL3DyGLSeGxCbp7cK0o8G5cP0RLR9VneG
	 XnJq4FC5WjTlotLk4jcyLBHoTi9mLYC5/6G3G14SVxbjaizA4sItpxsXq2tFq8CifB
	 wKRshsrY5jMtcv+4rinrXEA929kiaWOtIC7qdgYSB080ToVUUF98WdCn9wgvro8xXE
	 rJr+lazlkZej7WAZJEaf20mil8sPdd27OGLW1qfAhFX8ZVxIuDkTubM4iIlq95+k06
	 YXb/m3aKb00o8TvtfWjHqW3bou/P5h4Lmt8XbVxAIPNcP8f+KrS0Mm8YyOOazmM+Oe
	 2jgvNxIABK5mw==
Date: Wed, 2 Dec 2026 13:00:07 +0000
From: Mark Brown <broonie@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Christian Brauner <brauner@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Tejun Heo <tj@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: linux-next: manual merge of the fs-next tree with the mm tree
Message-ID: <axAWVwYB_NkDYXFa@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="FPEb5svXmXFOcnnx"
Content-Disposition: inline


--FPEb5svXmXFOcnnx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the fs-next tree got a conflict in:

  fs/super.c

between commit:

  7dae269d04637 ("mm/vmscan: fix legacy memcg reclaim deadlock against file=
system freeze")

=66rom the mm tree and commit:

  e4344c5966aec ("quota: really wait for the thaw in quotactl_block()")

=66rom the fs-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc fs/super.c
index 74d3be78ee961,4e68e7cac3426..0000000000000
--- a/fs/super.c
+++ b/fs/super.c
@@@ -2251,11 -2552,13 +2556,14 @@@ retry
 =20
  	/* All writers are done so after syncing there won't be dirty data */
  	ret =3D sync_filesystem(sb);
+ 	/* An error while we waited for the writers means nothing was synced. */
+ 	if (!ret && sb_emergency_ro(sb))
+ 		ret =3D -EROFS;
  	if (ret) {
  		sb->s_writers.frozen =3D SB_UNFROZEN;
 +		atomic_dec(&sb_nr_freezing);
  		sb_freeze_unlock(sb, SB_FREEZE_PAGEFAULT);
- 		wake_up_var(&sb->s_writers.frozen);
+ 		sb_freeze_wake(sb);
  		deactivate_locked_super(sb);
  		return ret;
  	}
@@@ -2270,9 -2573,8 +2578,9 @@@
  			printk(KERN_ERR
  				"VFS:Filesystem freeze failed\n");
  			sb->s_writers.frozen =3D SB_UNFROZEN;
 +			atomic_dec(&sb_nr_freezing);
  			sb_freeze_unlock(sb, SB_FREEZE_FS);
- 			wake_up_var(&sb->s_writers.frozen);
+ 			sb_freeze_wake(sb);
  			deactivate_locked_super(sb);
  			return ret;
  		}
@@@ -2284,8 -2586,7 +2592,8 @@@
  	WARN_ON_ONCE(freeze_inc(sb, who) > 1);
  	sb->s_writers.freeze_owner =3D freeze_owner;
  	sb->s_writers.frozen =3D SB_FREEZE_COMPLETE;
 +	atomic_dec(&sb_nr_freezing);
- 	wake_up_var(&sb->s_writers.frozen);
+ 	sb_freeze_wake(sb);
  	lockdep_sb_freeze_release(sb);
  	super_unlock_excl(sb);
  	return 0;

--FPEb5svXmXFOcnnx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQFlYACgkQJNaLcl1U
h9DLwgf/bQkwQ+lZ4taMQioVnluNvJsGE0OitfSYHQRukLJs0sZ3J7hjK165/pex
QA6XCHDHKqVN2NJ4fun73U106IntOvQKoHGwm7R5NQrNt7EKOCkrtd8q6QQoTpv3
Lgy5ufs2eryov7A3gp2eFTKl7zuTHWN5Lpv03wkaJGJMVYrfxLCS0BO+IgKT6sBX
v8x0JLGCmi2yWtTAPRGNoUbzLn9hCHLJJcxNbzZ0Yrw/oGrgxqOMynSnFKq4fc8M
w6v1tM5+SEeWUrZbdM9oq9+OwYgUh4Gm55vWyNThf+IepVGsXixVqYNUzuNBGTgc
WX3RLpcdFtBuivFs40v08kZQ9+xpsw==
=eU2x
-----END PGP SIGNATURE-----

--FPEb5svXmXFOcnnx--
