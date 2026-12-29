Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549687;
	b=hVhDybNtHav/PVQn3+UH7At5V7nn0Sn8k5uwwcnYakcYX65ch6VSBgShwhFm15f50B76
	 u/MJIz/SVmftxp/nGx6xcuLRjPjzdwG/pnCIREG3kCAg1TLBzjN046bUF37ZrMyR6yL/g
	 Xf8Yl1inGWnA0LDZbtGf9YAFOtW2DNmTVQC4sn4Dn6mzSaRMlFqHDRvV8Lmc/A9+GNNu0
	 2tRJV9j5VT0RFnuFcWAF7SrxI9taq3sROt0K49ID8MWqDxrZDETqJnqQqYjjlJhPBwCzv
	 33jnRmdFfOLgDEx4bXmnPiT9mi6l3BhrzkriiGJgTAAvY0AiysXOJMe8GImxoowNPrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549687;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=CIT4TAAV0IzuKK5YmrBihzCPFKnAwixkaiUjD1GwFtU=;
	b=r6naoXO5b9xpCFIm9OBtSD+MddnZOT+UI9MEiTNMWFK/G6/xDQmrp6VAOdp4WbgQ2lIE
	 +vSZ5h9kMLunwDXSKYKs8CYI9MB2m0mkZpVwmz2Yd02jR3hDBhPWXoK9r8tkP/cmSHCZP
	 dJoVg5AXO9k/tI4E6wYPcDNGqN9P7phdwuKzUZ8nTB1VzyB1CDN7aIqV9nuo0NSK6AERj
	 mmy5L6y9qOC5fWRZ4QLUQRiV9Z10zOSYQ5CgdGgjIbgccwcI2jiABJlrk955KrS0yZ0NX
	 Dqn310xh/9BL3gJEh/Eox6m7z3En5yBrMDXOJZ2THZt53FeCRnFCExUM5vfsF9wLbWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7u30zqe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8CA606A31F;
	Tue, 29 Dec 2026 13:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7u30zqe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EE671F000D9;
	Tue, 29 Dec 2026 13:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549686;
	bh=CIT4TAAV0IzuKK5YmrBihzCPFKnAwixkaiUjD1GwFtU=;
	h=Date:From:To:Cc:Subject;
	b=h7u30zqewBysiaROSUNDSLdp5LMkyEFmIVIhaKOhVaERx2N0shCF1+667JWszQaA9
	 Po3DehquSTYwb5zDjrf9vpsp4AqFKpcA/Qoj7r+rJPzpdKVGQUOGweKfh+eoCny9Sb
	 pzxRB8do2f5hiZN7jf1gmjksXeRrXb77vUs5VsWyA9wC9ds87LextkVMALBjGjskjW
	 zaFgQBxfn8BsQr36z0dsBV47u/6mIHcPzPtLEB1Opjr8xD8z42bL7yJF7yuuBdLUFi
	 OsO0dEd4hdY6BE+2pz5c3KMk3BUoLAM9HaGde3Ad3oh/jbN63NpEG+WRmwshdyVx5G
	 eUyiP/SQ9kuvA==
Date: Tue, 29 Dec 2026 13:08:02 +0000
From: Mark Brown <broonie@kernel.org>
To: David Sterba <dsterba@suse.cz>
Cc: Christian Brauner <brauner@kernel.org>, David Sterba <dsterba@suse.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the btrfs tree with the origin tree
Message-ID: <azOwsrA5k75LMphn@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="VD+v4ZSnIhisiL/0"
Content-Disposition: inline


--VD+v4ZSnIhisiL/0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the btrfs tree got a conflict in:

  fs/btrfs/fs.h

between commits:

  66a86e9471ea8 ("Merge tag 'for-7.5-tag' of git://git.kernel.org/pub/scm/l=
inux/kernel/git/kdave/linux")
  45677fbe80a65 ("btrfs: zoned: don't wait for a zone finish after a filesy=
stem error")
  268b7090038e8 ("btrfs: don't set SB_RDONLY after filesystem errors")

=66rom the origin tree and commit:

  a1629a5ca594c ("btrfs: zoned: don't wait for a zone finish after a filesy=
stem error")

=66rom the btrfs tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined fs/btrfs/fs.h
index b2efa1f7a69f5,de6ddb4745846..0000000000000
--- a/fs/btrfs/fs.h
+++ b/fs/btrfs/fs.h
@@@ -1183,15 -1183,6 +1183,15 @@@ static inline int btrfs_need_cleaner_sl
  		btrfs_fs_closing(fs_info);
  }
 =20
 +/*
 + * Set and cleared with SB_RDONLY on mount and remount but set alone afte=
r an
 + * error. Use this instead of sb_rdonly() at runtime.
 + */
 +static inline bool btrfs_fs_rdonly(const struct btrfs_fs_info *fs_info)
 +{
 +	return test_bit(BTRFS_FS_STATE_RO, &fs_info->fs_state);
 +}
 +
  static inline void btrfs_wake_unfinished_drop(struct btrfs_fs_info *fs_in=
fo)
  {
  	clear_and_wake_up_bit(BTRFS_FS_UNFINISHED_DROPS, &fs_info->flags);
@@@ -1221,12 -1212,15 +1221,12 @@@ static inline bool btrfs_is_shutdown(co
  static inline void btrfs_force_shutdown(struct btrfs_fs_info *fs_info)
  {
  	/*
 -	 * Here we do not want to use handle_fs_error(), which will mark the fs
 -	 * read-only.
 -	 * Some call sites like shutdown ioctl will mark the fs shutdown when
 -	 * the fs is frozen. But thaw path will handle RO and RW fs
 -	 * differently.
 -	 *
 -	 * So here we only mark the fs error without flipping it RO.
 +	 * A shutdown isn't an error, so don't use btrfs_handle_fs_error().
 +	 * BTRFS_FS_STATE_RO doesn't touch SB_RDONLY, so it's fine while the
 +	 * filesystem is frozen, e.g. for the shutdown ioctl.
  	 */
  	WRITE_ONCE(fs_info->fs_error, -EIO);
 +	set_bit(BTRFS_FS_STATE_RO, &fs_info->fs_state);
  	clear_and_wake_up_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags);
  	if (!test_and_set_bit(BTRFS_FS_STATE_EMERGENCY_SHUTDOWN, &fs_info->fs_st=
ate)) {
  		btrfs_crit(fs_info, "emergency shutdown");

--VD+v4ZSnIhisiL/0
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmszsLEACgkQJNaLcl1U
h9C0ngf/TK6+76o2LRoStaFexnDZzlecfmNZbhSVWD/iXwm1NMyKyAL3aoFdDSPu
DeJbyfpbxcIP2jgM7KnwHFer/Nu/G6p6JfEBF5Bx4K24o+mCIa+Bvpb3cHJGGdaF
aY8csgtO4SZKvtKtRh1uxIYTdj2kiELPwABGIOULvRNnV0kYW4MaYLEJ8nWxxCxI
zILaG+cu0ERks02D/h6BQaYCdUKwZ7hcE8KVFNWIlhi89nYa5MU1M3PuS8/rnPVi
oUoegrOKrwR2hTd3dPl9IFfc2VTKJ+FI+Y7c5PpJe5iP399yaqUV9mnH2gmRh+U9
6jKvy88HvWR7ttrPJpisPb3McUPJdA==
=KE41
-----END PGP SIGNATURE-----

--VD+v4ZSnIhisiL/0--
