Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549698;
	b=j4+MpRGLERyV21lxUItL4uE9OVsp8VoOrWwM3vJnehdGKRfOAcgyzNWnfZpCms6g31SW
	 2y8wdFm7jnYuFuXUDwkko75PtVeoRSVNYm54o7o8b1mK9A2hf2xHGQ3UK1CvI/MXupsl2
	 vJbc1QRo6adH7YbIA2AXCw/GohWAT+Cj/SA13aMgIPHkTWjKogvjHAWwAxmrEdVWxsakt
	 kqtGlHNDH9JhN/jS/2/+aciyUkwK7ZR4BvZGVtjCfAotzr4c+cJusdhEjf6qvlHtrvvlh
	 a4BHfntuSg1kCaXxIii+syEyrIzaCWgXWo0b98YCgtm8/ZvBc9B8n3aNLN76+gnCdKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549698;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=SsOZyGatmExxsji1KZ9m2gAm+XxSIJTRPQI3oEVuJa0=;
	b=Fm1HngrcxKU2s8iE2sbcPvwRDtn96dejVDeZTQmPfjlwza3bLIYH748wNJf+QrMa9605
	 l5ubkPsv/Bs+g9MCwYR8nEzONnzDeiyJxHflMZH4GAB2jMB3zUrnjsXCugRbx48286ux2
	 B1rNyYcw46vzBCLNixHti8oRrIWW0C7Xmm5FjVOnrGQhpE31RJV7fe34k3XHutbZE7O4C
	 6EeOE9peDBYV/+E4msj3byOqg67qkwzaWYgwaZ5RbsWbDtuIVCvhkxDCnYQGDbB9XpqDs
	 GzYUm4QzSTyMlUvMtgB7sKsgKSTwUA7nNbXBPn7820lbZ+7+k09+1CbHk7cOElWv0og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owbhyVnU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD525606A31F;
	Tue, 29 Dec 2026 13:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owbhyVnU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5D501F000DA;
	Tue, 29 Dec 2026 13:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549698;
	bh=SsOZyGatmExxsji1KZ9m2gAm+XxSIJTRPQI3oEVuJa0=;
	h=Date:From:To:Cc:Subject;
	b=owbhyVnUcKbuCfviecYEDiU+7wUNzr3450H6Ar9rwg3xXThyuh/ouzB71HJNf4uEK
	 g/mre94qjWJ9GOLPPuoi0gMogrWWzbge72Jr5b1nBDyYHa6MITRyzbCYzTbGPCW65e
	 SxTkcieGCbFArpMQoJihrPfg/6gt64Fg7kgHf2FdyVwhaPnHF5+fy0wi+3btM0m02V
	 3LTUTsdHpfB4nmbJTmQ9t09RBesqwy3V+VeqpTnzenMAskVPbb9dtSk0IPpUAwRnnD
	 VLVJ4O3ZwQ8qi899zjE9GucNQh58hmHzoUzrKSIjPm3rUuzm/M/gpuBLqjFZffpGgm
	 PD3/3vJucEQjw==
Date: Tue, 29 Dec 2026 13:08:14 +0000
From: Mark Brown <broonie@kernel.org>
To: David Sterba <dsterba@suse.cz>
Cc: Boris Burkov <boris@bur.io>, David Sterba <dsterba@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Qu Wenruo <wqu@suse.com>
Subject: linux-next: manual merge of the btrfs tree with the origin tree
Message-ID: <azOwvsXuwlVqZhea@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="CtPWF1GZButvLxMp"
Content-Disposition: inline


--CtPWF1GZButvLxMp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the btrfs tree got a conflict in:

  fs/btrfs/scrub.c

between commits:

  0f2933376f41c ("btrfs: scrub: release the commit root paths before pausin=
g")
  4fa807124e1dc ("btrfs: use boolean types in struct btrfs_dev_replace")
  47e9ac2ba2aae ("btrfs: scrub: fix use-after-free when waking up the strip=
e I/O waiter")
  65746d7911664 ("btrfs: scrub: fix use-after-free when waking up the repai=
r waiter")
  e4581e2ec636f ("btrfs: add a new 'stripe_len' parameter to btrfs_stripe_n=
r_to_offset()")
  064da90355296 ("btrfs: change scrub to use stripe_len")
  8c2e70a487c3d ("btrfs: scrub: remove unused first_free member from struct=
 scrub_ctx")
  f6606c117e249 ("btrfs: scrub: allocate stripe buffer with GFP_KERNEL")
  0d0d64d76c73f ("btrfs: rename btrfs_chunk_map::stripe_size")

=66rom the origin tree and commits:

  dda2096477911 ("btrfs: scrub: throttle per stripe instead of per stripe g=
roup")
  d8405bc6839d2 ("btrfs: scrub: handle bwlimit below 512KiB")
  55944edef3556 ("btrfs: scrub: cancellable pause during throttle sleep")
  369eb65fb836e ("btrfs: scrub: release the commit root paths before pausin=
g")
  1fa3dfcd3e945 ("btrfs: use boolean types in struct btrfs_dev_replace")
  feda61a97d0df ("btrfs: scrub: fix use-after-free when waking up the strip=
e I/O waiter")
  ec049a60a6f94 ("btrfs: scrub: fix use-after-free when waking up the repai=
r waiter")
  18fb56b501063 ("btrfs: add a new 'stripe_len' parameter to btrfs_stripe_n=
r_to_offset()")
  27ffac9ed2a2e ("btrfs: change scrub to use stripe_len")
  d4c5bd553b492 ("btrfs: scrub: remove unused first_free member from struct=
 scrub_ctx")
  08aba8ad30b5c ("btrfs: scrub: allocate stripe buffer with GFP_KERNEL")
  058b4782cd9b7 ("btrfs: rename btrfs_chunk_map::stripe_size")

=66rom the btrfs tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined fs/btrfs/scrub.c
index 1a721623813f9,17e7dad4a6248..0000000000000
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@@ -57,6 -57,9 +57,9 @@@ struct scrub_ctx
 =20
  #define SCRUB_TOTAL_STRIPES		(SCRUB_GROUPS_PER_SCTX * SCRUB_STRIPES_PER_G=
ROUP)
 =20
+ /* Length of a burst of throttled scrub IO, see scrub_throttle_dev_io(). =
*/
+ #define SCRUB_THROTTLE_BURST_MS		10
+=20
  /* Represent one sector and its needed info to verify the content. */
  struct scrub_sector_verification {
  	union {
@@@ -195,9 -198,8 +198,8 @@@ struct scrub_ctx=20
  	atomic_t		cancel_req;
  	int			readonly;
 =20
- 	/* State of IO submission throttling affecting the associated device */
- 	ktime_t			throttle_deadline;
- 	u64			throttle_sent;
+ 	/* Earliest time the next read may be submitted under scrub_speed_max. */
+ 	ktime_t			throttle_next;
 =20
  	bool			is_dev_replace;
  	u64			write_pointer;
@@@ -448,6 -450,23 +450,23 @@@ static void scrub_blocked_if_needed(str
  	scrub_pause_off(sctx->fs_info);
  }
 =20
+ /*
+  * Pause the scrub, and sleep for the throttle duration. Pausing allows t=
he
+  * commit to proceed unblocked.
+  * Scrub cancel interrupts the sleep.
+  */
+ static void scrub_throttle_sleep(struct scrub_ctx *sctx, ktime_t timeout)
+ {
+ 	struct btrfs_fs_info *fs_info =3D sctx->fs_info;
+=20
+ 	scrub_pause_on(sctx);
+ 	wait_event_interruptible_hrtimeout(fs_info->scrub_pause_wait,
+ 					   atomic_read(&fs_info->scrub_cancel_req) ||
+ 					   atomic_read(&sctx->cancel_req),
+ 					   timeout);
+ 	scrub_pause_off(fs_info);
+ }
+=20
  static noinline_for_stack void scrub_free_ctx(struct scrub_ctx *sctx)
  {
  	int i;
@@@ -497,7 -516,7 +516,7 @@@ static noinline_for_stack struct scrub_
  	atomic_set(&sctx->cancel_req, 0);
 =20
  	spin_lock_init(&sctx->stat_lock);
- 	sctx->throttle_deadline =3D 0;
+ 	sctx->throttle_next =3D 0;
 =20
  	mutex_init(&sctx->wr_lock);
  	if (is_dev_replace) {
@@@ -1392,58 -1411,29 +1411,29 @@@ static void scrub_write_sectors(struct=
=20
  }
 =20
  /*
-  * Throttling of IO submission, bandwidth-limit based, the timeslice is 1
-  * second.  Limit can be set via /sys/fs/UUID/devinfo/devid/scrub_speed_m=
ax.
+  * Throttling of IO submission, bandwidth-limit based. Limit can be set v=
ia
+  * /sys/fs/UUID/devinfo/devid/scrub_speed_max.
   */
  static void scrub_throttle_dev_io(struct scrub_ctx *sctx, struct btrfs_de=
vice *device,
  				  unsigned int bio_size)
  {
- 	const int time_slice =3D 1000;
- 	s64 delta;
+ 	const u64 bwlimit =3D READ_ONCE(device->scrub_speed_max);
  	ktime_t now;
- 	u32 div;
- 	u64 bwlimit;
+ 	ktime_t ahead;
 =20
- 	bwlimit =3D READ_ONCE(device->scrub_speed_max);
  	if (bwlimit =3D=3D 0)
  		return;
 =20
- 	/*
- 	 * Slice is divided into intervals when the IO is submitted, adjust by
- 	 * bwlimit and maximum of 64 intervals.
- 	 */
- 	div =3D clamp(bwlimit / (16 * 1024 * 1024), 1, 64);
-=20
- 	/* Start new epoch, set deadline */
  	now =3D ktime_get();
- 	if (sctx->throttle_deadline =3D=3D 0) {
- 		sctx->throttle_deadline =3D ktime_add_ms(now, time_slice / div);
- 		sctx->throttle_sent =3D 0;
+ 	ahead =3D ktime_sub(sctx->throttle_next, now);
+ 	if (ahead < 0) {
+ 		sctx->throttle_next =3D now;
+ 	} else if (ahead > SCRUB_THROTTLE_BURST_MS * NSEC_PER_MSEC) {
+ 		scrub_throttle_sleep(sctx, ahead);
  	}
-=20
- 	/* Still in the time to send? */
- 	if (ktime_before(now, sctx->throttle_deadline)) {
- 		/* If current bio is within the limit, send it */
- 		sctx->throttle_sent +=3D bio_size;
- 		if (sctx->throttle_sent <=3D div_u64(bwlimit, div))
- 			return;
-=20
- 		/* We're over the limit, sleep until the rest of the slice */
- 		delta =3D ktime_ms_delta(sctx->throttle_deadline, now);
- 	} else {
- 		/* New request after deadline, start new epoch */
- 		delta =3D 0;
- 	}
-=20
- 	if (delta) {
- 		long timeout;
-=20
- 		timeout =3D div_u64(delta * HZ, 1000);
- 		schedule_timeout_interruptible(timeout);
- 	}
-=20
- 	/* Next call will start the deadline period */
- 	sctx->throttle_deadline =3D 0;
+ 	/* (bytes * (nsec / sec)) / (bytes / sec) =3D=3D> nsec */
+ 	sctx->throttle_next =3D ktime_add_ns(sctx->throttle_next,
+ 				div64_u64((u64)bio_size * NSEC_PER_SEC, bwlimit));
  }
 =20
  /*
@@@ -1972,15 -1962,13 +1962,13 @@@ static void submit_initial_group_read(s
  	ASSERT(first_slot < SCRUB_TOTAL_STRIPES);
  	ASSERT(first_slot + nr_stripes <=3D SCRUB_TOTAL_STRIPES);
 =20
- 	scrub_throttle_dev_io(sctx, sctx->stripes[0].dev,
- 			      btrfs_stripe_nr_to_offset(nr_stripes,
- 						sctx->stripes[0].stripe_len));
  	blk_start_plug(&plug);
  	for (int i =3D 0; i < nr_stripes; i++) {
  		struct scrub_stripe *stripe =3D &sctx->stripes[first_slot + i];
 =20
  		/* Those stripes should be initialized. */
  		ASSERT(test_bit(SCRUB_STRIPE_FLAG_INITIALIZED, &stripe->state));
+ 		scrub_throttle_dev_io(sctx, stripe->dev, stripe->stripe_len);
  		scrub_submit_initial_read(sctx, stripe);
  	}
  	blk_finish_plug(&plug);
@@@ -3334,6 -3322,7 +3322,7 @@@ int btrfs_scrub_cancel(struct btrfs_fs_
  	}
 =20
  	atomic_inc(&fs_info->scrub_cancel_req);
+ 	wake_up(&fs_info->scrub_pause_wait);
  	while (atomic_read(&fs_info->scrubs_running)) {
  		mutex_unlock(&fs_info->scrub_lock);
  		wait_event(fs_info->scrub_pause_wait,
@@@ -3358,6 -3347,7 +3347,7 @@@ int btrfs_scrub_cancel_dev(struct btrfs
  		return -ENOTCONN;
  	}
  	atomic_inc(&sctx->cancel_req);
+ 	wake_up(&fs_info->scrub_pause_wait);
  	while (dev->scrub_ctx) {
  		mutex_unlock(&fs_info->scrub_lock);
  		wait_event(fs_info->scrub_pause_wait,

--CtPWF1GZButvLxMp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmszsL0ACgkQJNaLcl1U
h9ALiQf/QX+buposlaJ3VPs8j64bzbnvM4+4cePihPL7o5WVtu1bJDNlu89vmrLS
1XhezqflSXGJo1yTnIJbXF34CB4vCs4ban6gBsKmHjxMLqz3N19tCUB92vXe8wrc
RRthMeMQiQCzUF+foM88HwLPRjE49syWHYOKR7yjq8vYqFm35bciYV4lO2wyQCyZ
IDG7pVqmZ+664lWjXKdlysfmdT7GY3lMbLJQC2ZBFyEsEdfTJkZXAHPa2D57mPl+
xZ/3lPr/px5sN34gm3NPjbDXxvHdJjZ744Fb6cBfWKtiFmUp3R5wG1nZ2aId+wX+
xtWFsGLU8W3pL07qOQ4ekUxhSkBRaw==
=sQ/5
-----END PGP SIGNATURE-----

--CtPWF1GZButvLxMp--
