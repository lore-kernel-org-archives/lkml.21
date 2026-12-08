Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736113;
	b=mXsKPqnwGtRJWjRdefeC6heHTOl4YaZlmRxGUp8qsZ19LAiP/bUeF24CsB0rvW0PU9bx
	 zEsPo9xnTvalDqH4tmPZQbMEy7NKH6Qv+hARkNXHadLurCl6HlkZu59ZtiyWrZQzIbZMX
	 zPnDP1PHYDfOqbLUKU12IpmY79zcfigYii/yPtHQtMVzbWK5f1pUZkbeAPwR6dCl4NXNQ
	 OUtDWXS3Dp1D43Qv38abCsuJa65yaWesSZzzmVzhUdoQS7puOvV0Bov79dVY5L2/2kE3n
	 HJcUIjJEA2RML0jzBpR3A/0qq3FocLaZRF0CZe0GaJm9wIKaQxHMGWsgogOnNq0w8tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736113;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=snzkLcJ+EeyeHUqYSE3yovoVg4oJtJGQuGB+cCkr+AI=;
	b=nYN5C+6h9esT6Nios66AwJ81mam5rwV9YSmk4ZfTRaijUaJaU6AbBJHFdXSOubDfGedp
	 spWJeXZZgnMmjSjxu7IBbYk0Qo5IQ8iqniW5amnsYUGxQb4GJk3rATBokTdjrZsnqi1/u
	 jsskOiG5Re+Fqspr+FTxMtbRY1M7oRC2xnTXIOVUTFZqUrlAteDtH8hYtohyRG1xrNgAb
	 brFnKM2oDooRl9X1du7ZiZDM8xOsBfDSGxdzL/3+ehbSqELrqhNeNkSNnVmPJP8dNV2/Y
	 6FxqumM8ThEGHJrTF9m/ZU+aqEL5/19FAls6CuvS+DYqNqiUGJUzvXtEiLekzNq0pEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hoceJADg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D85606A31D;
	Tue,  8 Dec 2026 13:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hoceJADg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E42621F00A11;
	Tue,  8 Dec 2026 13:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796736113;
	bh=snzkLcJ+EeyeHUqYSE3yovoVg4oJtJGQuGB+cCkr+AI=;
	h=Date:From:To:Cc:Subject;
	b=hoceJADg9CUC+JLm6eQMZO5KL3DmMMNXEF2XJPvRuofbtxjaGv9h/o0uvFxa2PEVQ
	 FyPQ3lAGk06D6kfWBHMnTs+pxXroBCgehE31agRYHacTg4pOiVeUOV22EfRFBW5NzV
	 pz2vF2ovucrAbYmf/YCwt/9RA2GsQ3+T6ChAilCa4juXEGPE5h6BMCvxSnN45z/TKb
	 Yhb491945KWWTngS04Bd0A8ABi9eDCc5Y5kBbMwWEXW4xPhQL16PyH7Pc01+dbCQKs
	 nsoX9aI6d8oZEqob8CHMvQt/40xv7NQGC7BylCFYa5+ieuA8OT9Tu4DuVJyB0YSmtI
	 h1VBGGgj/Wgww==
Date: Tue, 8 Dec 2026 13:21:49 +0000
From: Mark Brown <broonie@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: David Sterba <dsterba@suse.com>, David Sterba <dsterba@suse.cz>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the vfs-brauner tree with the btrfs tree
Message-ID: <axgEbddbe6gUOU7X@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="9Zp9CjTVftTBwzIS"
Content-Disposition: inline


--9Zp9CjTVftTBwzIS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the vfs-brauner tree got a conflict in:

  fs/btrfs/fs.h

between commit:

  a1629a5ca594c ("btrfs: zoned: don't wait for a zone finish after a filesy=
stem error")

=66rom the btrfs tree and commit:

  268b7090038e8 ("btrfs: don't set SB_RDONLY after filesystem errors")

=66rom the vfs-brauner tree.  Somewhat dubious of my resolution here,
please double check.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc fs/btrfs/fs.h
index de6ddb4745846,39fd1a04d25ba..0000000000000
--- a/fs/btrfs/fs.h
+++ b/fs/btrfs/fs.h
@@@ -1212,16 -1232,12 +1221,13 @@@ static inline bool btrfs_is_shutdown(co
  static inline void btrfs_force_shutdown(struct btrfs_fs_info *fs_info)
  {
  	/*
- 	 * Here we do not want to use handle_fs_error(), which will mark the fs
- 	 * read-only.
- 	 * Some call sites like shutdown ioctl will mark the fs shutdown when
- 	 * the fs is frozen. But thaw path will handle RO and RW fs
- 	 * differently.
- 	 *
- 	 * So here we only mark the fs error without flipping it RO.
+ 	 * A shutdown isn't an error, so don't use btrfs_handle_fs_error().
+ 	 * BTRFS_FS_STATE_RO doesn't touch SB_RDONLY, so it's fine while the
+ 	 * filesystem is frozen, e.g. for the shutdown ioctl.
  	 */
  	WRITE_ONCE(fs_info->fs_error, -EIO);
 +	clear_and_wake_up_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags);
+ 	set_bit(BTRFS_FS_STATE_RO, &fs_info->fs_state);
  	if (!test_and_set_bit(BTRFS_FS_STATE_EMERGENCY_SHUTDOWN, &fs_info->fs_st=
ate)) {
  		btrfs_crit(fs_info, "emergency shutdown");
  		fserror_report_shutdown(fs_info->sb, GFP_KERNEL);

--9Zp9CjTVftTBwzIS
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYBGwACgkQJNaLcl1U
h9AE0wf8C/P5H9jnups5z4nJcl1lug6JY+QznxBu0uyiZcgf5c3v9CmTXbxM50Bi
P1x75PaZJDk/J/U2WXdxV3ObZed41yqJ/lL7nwgmLQn/ukqtBUVnzBzJlc1PTdgs
gGF8/ThjVrS5tce7lqLJQx6ynYChZl6+dMpKz1eK+fZdjxGjASSJutii6X70i9Kc
Jbjugj/N8+P7Oxq07H9x/bHkuDMxQ14tUvbwSvtz0KquhafrGFX+av/0Nm0G4OTV
BoCtsl9etiv7bqJKsXge+34ohvqHnf7UYFs2U5FC0sQEiE/EteGYlEXSVMa7Xb6I
P2a/irVVq83DEx9nKCidOVu/SrJhSA==
=w+di
-----END PGP SIGNATURE-----

--9Zp9CjTVftTBwzIS--
