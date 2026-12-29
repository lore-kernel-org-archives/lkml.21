Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549727;
	b=v0mSDvl+mDctUL1MYJCor2WkhuW5TCYt7kjFHGeMyVfa6ZwXEIW/38qfG6SpKMEgpZn+
	 nbG9h+nO8scYtUSE6/8tzgBmAUeVNwBTCBt7EnvtJbbDKI8OvRHQMlZH35QdgN6kEvrp2
	 Sncsw5z/3yqkzak/UL9Lrk4InZ/Q0puKP9o9KRjm2ePTPOMs4Fp3oB4IrINfCKkgYLCsU
	 c12v+0yXyRhKyFbOeT7ivNWhmN1VIAx2Or/4IEZ6fChTece7izRqcdkBasGsG3Aqn61Fl
	 bKQ4LvriIGt2XZwpdgwG1IWOBcoW2L15cnyZprMiqacPD7WfQTDQgBAwHWybQqQE4fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549727;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=xRZAp/3aiW14A0ih7dIp0ltv8IVXIMGFQB4oztl1cTQ=;
	b=N+5Rmt0rINoIUPjZHjiwnPNA8jCIEm03/owGQ181xjBKGEQK295kuaoL8xYNYNPKHGLB
	 9KIEakPP2EPTMaMRZq+NfbtlguHPZhwyn0zdBmp3u1r/Z0CKnZH+UeY+kuJCWaHEhfHHH
	 nmLRIH3QNb/Msb1Pn8NEIJOFz1ak6Abr4jiVgxyx0dFr3tTLGORl/LKjzCr8jEX1NXlQq
	 p6C1Vlde+zotEgmGJRuh4v8QJccBy9yzCaLgb1ScFaJTNdvnQCDSEvcTeVwuISNxYsMdM
	 D7OQvEKv6AS+ZZB12Ov8L1jk6N7cpvZR/0fetsWoLnFRPGEop0iVsCl7CT3sjwQQaVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keELmFcU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD95606A31F;
	Tue, 29 Dec 2026 13:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keELmFcU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 612D01F000D9;
	Tue, 29 Dec 2026 13:08:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549726;
	bh=xRZAp/3aiW14A0ih7dIp0ltv8IVXIMGFQB4oztl1cTQ=;
	h=Date:From:To:Cc:Subject;
	b=keELmFcU8rIXVnzQiEaa1Kp0Mscwg20i9QGv6E0XETsylwDfoVSe182igpSnItMVE
	 HQsXCvlOiiZtiOm7hyL6nMzCzGQU8XCniQgNBwaeI7RaERTU8sLDwBxdpks9lHP+A3
	 ONHn1GEqHs3XZ9kAunMrRww9vS1Mim+Rzz82iuP+IA1/XqwudiTAmEoeeR5AnTqVMV
	 Uh7LMGLVoBbsbB2Q9XEA0v+4WoVvPCWOO4jt4Mh+oPZlWrCcqQiFCkkC4Gz5bBkU78
	 shHDwERQRMzZ7WRWEMXogAlgYUwb7KvnYN6equJ/TguTwYfzQ4Jh6jVPhgY/ZQVtnm
	 Jkt4e1p3SQv2w==
Date: Tue, 29 Dec 2026 13:08:38 +0000
From: Mark Brown <broonie@kernel.org>
To: David Sterba <dsterba@suse.cz>
Cc: David Sterba <dsterba@suse.com>, Dongjiang Zhu <zhudongjiang@fygo.io>,
	Filipe Manana <fdmanana@suse.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Miroslav Cimerman <mc@raidlab.org>, Qu Wenruo <wqu@suse.com>
Subject: linux-next: manual merge of the btrfs tree with the origin tree
Message-ID: <azOw1gw8QS-dGXA3@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="fuwTn0rsR0Foz/7s"
Content-Disposition: inline


--fuwTn0rsR0Foz/7s
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the btrfs tree got a conflict in:

  fs/btrfs/zoned.c

between commits:

  62217e5ea876d ("btrfs: zoned: keep active zones for a metadata block-grou=
p switch")
  8b773f7853cb0 ("btrfs: zoned: fix double zone finish scheduling detection=
 after zone reset")
  75f0c405a4622 ("btrfs: zoned: serialize zone finishing per block group")
  4f07b5c0da3e5 ("btrfs: zoned: remove obsolete non-data block group activa=
tion helper")
  45677fbe80a65 ("btrfs: zoned: don't wait for a zone finish after a filesy=
stem error")
  30d4f4ddeccff ("btrfs: zoned: allocate a new block-group per file")
  8c307ad573931 ("btrfs: zoned: tolerate a failed zone finish on a full blo=
ck group")
  987cbb451af10 ("btrfs: zoned: do not fail an ordered extent on a zone fin=
ish error")
  a4d79b91a059d ("btrfs: remove fs_info argument from btrfs_add_bg_to_space=
_info()")
  3bc0eda3da90f ("btrfs: convert zoned.c to use map->stripe_len")
  e4581e2ec636f ("btrfs: add a new 'stripe_len' parameter to btrfs_stripe_n=
r_to_offset()")
  e595d77ef1be9 ("btrfs: zoned: fix possible race for reserved_active_zones=
")

=66rom the origin tree and commits:

  1032d31b0daad ("btrfs: zoned: serialize zone finishing per block group")
  1182e44e8eb52 ("btrfs: zoned: remove obsolete non-data block group activa=
tion helper")
  a1629a5ca594c ("btrfs: zoned: don't wait for a zone finish after a filesy=
stem error")
  602788c9289ba ("btrfs: zoned: allocate a new block-group per file")
  67fd862513baf ("btrfs: zoned: tolerate a failed zone finish on a full blo=
ck group")
  a08588c6f875f ("btrfs: zoned: do not fail an ordered extent on a zone fin=
ish error")
  ef05aa000c186 ("btrfs: zoned: fix possible race for reserved_active_zones=
")
  b677c000fee20 ("btrfs: remove fs_info argument from btrfs_add_bg_to_space=
_info()")
  331c34df92e6f ("btrfs: convert zoned.c to use map->stripe_len")
  18fb56b501063 ("btrfs: add a new 'stripe_len' parameter to btrfs_stripe_n=
r_to_offset()")

=66rom the btrfs tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined fs/btrfs/zoned.c
index 3703450f92276,d2c89fa12da92..0000000000000
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@@ -2790,32 -2790,22 +2790,32 @@@ bool btrfs_can_spare_active_zone(struc
  {
  	struct btrfs_device *device;
  	const int needed =3D (flags & BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
 +	int meta_switch;
 +	unsigned int seq;
  	bool ret =3D false;
 =20
  	if (test_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags))
  		return false;
 =20
 +	/* Keep enough zones to switch to a new metadata block-group. */
 +	do {
 +		seq =3D read_seqbegin(&fs_info->profiles_lock);
 +		meta_switch =3D (fs_info->avail_metadata_alloc_bits &
 +			       BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
 +	} while (read_seqretry(&fs_info->profiles_lock, seq));
 +
  	rcu_read_lock();
  	list_for_each_entry_rcu(device, &fs_info->fs_devices->devices, dev_list)=
 {
  		struct btrfs_zoned_device_info *zinfo =3D device->zone_info;
 +		int reserved;
 =20
  		if (!device->bdev || !zinfo || !zinfo->max_active_zones ||
  		    !test_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_state))
  			continue;
 =20
 +		reserved =3D max(READ_ONCE(zinfo->reserved_active_zones), 0);
  		if (atomic_read(&zinfo->active_zones_left) >=3D
 -		    READ_ONCE(zinfo->reserved_active_zones) + needed +
 -		    BTRFS_ZONED_GC_SPARE_ZONES) {
 +		    reserved + needed + meta_switch + BTRFS_ZONED_GC_SPARE_ZONES) {
  			ret =3D true;
  			break;
  		}
@@@ -2940,7 -2930,6 +2940,7 @@@ static void btrfs_zone_finish_endio_wor
 =20
  	wait_on_extent_buffer_writeback(bg->last_eb);
  	free_extent_buffer(bg->last_eb);
 +	bg->last_eb =3D NULL;
  	ret =3D do_zone_finish(bg, true);
  	if (ret)
  		btrfs_handle_fs_error(bg->fs_info, ret,
@@@ -2955,7 -2944,7 +2955,7 @@@ void btrfs_schedule_zone_finish_bg(stru
  	    eb->start + eb->len * 2 <=3D bg->start + bg->zone_capacity)
  		return;
 =20
 -	if (WARN_ON(bg->zone_finish_work.func =3D=3D btrfs_zone_finish_endio_wor=
kfn)) {
 +	if (WARN_ON(bg->last_eb)) {
  		btrfs_err(bg->fs_info, "double scheduling of bg %llu zone finishing",
  			  bg->start);
  		return;

--fuwTn0rsR0Foz/7s
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmszsNUACgkQJNaLcl1U
h9Dfbwf+IrIj9mUnPsQr0zGXKVKEzc+eyG+SQhniYjI6M3b6MkQJ3iQTnx6d3b/6
vJAxcJl28lqPfX2cHMtb4aP2vlYglxmQRJfwLCF6J6Hu1PzXYEshEeAgBMEKjiGu
eJrxZ61Jb8BAPYhYVWoimdZJ6vXoB+IQB+JzfvBM04998JY0/YX1QM/TIlGkBbht
6sfQFK9Yx+xjX0HD0jaZbiokZldbuysr2Nfq4yb0oo5E6jSchhTGdCPT0J7AWSgn
5FkRSc/pbr65etAoOYjeFcSpgdQntmDDLSP3reZetmRBdV9cgB/grDEjM0ngP/hG
imd1llH+TGQ7gtwNemABeNnE9+jQug==
=u3HS
-----END PGP SIGNATURE-----

--fuwTn0rsR0Foz/7s--
