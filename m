Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260659;
	b=OMz8QRddOfdYiX8K7u+z/PiPvL+HJmM0hcdSfrih7nlYdM0ZGCsopm9sCbeoAyIV2BJV
	 6YYrva9sRUV5ltdhfM1D0fCnLX2B+yoV+POrIghQQg8hFCsLiX8KiZ1CdTMQ4o4+cyAIC
	 RYPmFPOZ9jZ4wN0PveHL1aMncnphmF2XyKj4XcVkfEfYv7XoW5WzoFVGsmupptYi1wLDM
	 YrDvKV3U1rwA4D870HVRYj/DhKaUtHcl0Ar4UIdCzCp+OKJThHsl49F+efXHkJiupPgqI
	 c78+0EZFNBgeuVYQqGFqN8yvLKL9j1JLWkwxnRr0xoGww5zD3DJA3z24Iij1EmSLygQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260659;
	h=Received:DKIM-Signature:Date:From:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=yYXk9mIT0ETmFo+jBGFxGxiU6di1OSbWGYX2mrar2WQ=;
	b=cEwzPp607z3nPU1urwPgMq/yM21m5TjrM6kYAmFV1a83nbBVI9Gr914S2qJ01TaRd+Mr
	 zdF211Q3FIUAKUW6Sp5hgPue0PZp9lJwSaa7iUSqMGFCGIF0p4qo/qFFFz3cuKK5eU0yX
	 vndf5ReBlccavN6PfZug/2FX8zjq7WfGX0KWlXZBSUks/+TKEeJDbjvUpWXTQdFKOjQWr
	 kihkPdNWq1yEpzVHd5fcrSHhH4DXrL9VyaJAILPduY6mFn+0J3yau42yF50sOLh/HMer+
	 ucAPR2rHjSAerHkCNo3XGmeG32csYp88VHwdg52PQphp/LjVzIELzYDCSwXzcBYZJAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTQcJVJ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BCC606A31D;
	Mon, 14 Dec 2026 15:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTQcJVJ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 198461F01563;
	Mon, 14 Dec 2026 15:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260658;
	bh=yYXk9mIT0ETmFo+jBGFxGxiU6di1OSbWGYX2mrar2WQ=;
	h=Date:From:Cc:Subject;
	b=GTQcJVJ815c+wAA9LisBNnVaCSFZQ1cBm9UCOoIOY3VXMowjMOKDBVRFPAvwFD+/Q
	 VNXBnthjPcCuoRiTnFMsXtzSgRFRTZew0Q7Ebwk7yd/3tbR5jk7dWo1CDSqWdR0DCe
	 p00z/iq1+50rCEoPeHhC8ld9vpENMUmseatEeUQwEu6c9zC3F+CCE+YCRs6b8NSO8f
	 q2EQCMl2EyPAaeHNrrf7c2whwNncpelgE+AYVd0S85BYCZFR14vbRSvCYj+M1ME1mt
	 e7U/iffFejN9goIFXKdpI2zqgzpB5hvpAY1TW/xjoHlEgzdwJsFmMlkDhrkDnR3kDL
	 Z8wxqzDoDvWnA==
Date: Mon, 14 Dec 2026 15:04:14 +0000
From: Mark Brown <broonie@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Christian Brauner <brauner@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: linux-next: manual merge of the fs-next tree with the mm tree
Message-ID: <ayAFbiq0ReugLA_F@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="7LcXDnIHGKddUP8w"
Content-Disposition: inline


--7LcXDnIHGKddUP8w
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the fs-next tree got a conflict in:

  mm/alloc_tag.c

between commit:

  9614a3959d6a7 ("mm/show_mem: avoid unsafe locking when reporting allocati=
on profiling")

=66rom the mm tree and commit:

  d7c2fa638f962 ("alloc_tag: let procfs copy the ioctl arguments of /proc/a=
llocinfo")

=66rom the fs-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc mm/alloc_tag.c
index 5483b7439cf95,1734705e29906..0000000000000
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@@ -6,9 -6,6 +6,8 @@@
  #include <linux/kallsyms.h>
  #include <linux/module.h>
  #include <linux/mutex.h>
 +#include <linux/panic.h>
 +#include <linux/preempt.h>
- #include <linux/compat.h>
  #include <linux/page_ext.h>
  #include <linux/pgalloc_tag.h>
  #include <linux/proc_fs.h>
@@@ -367,10 -315,14 +358,9 @@@ static int allocinfo_ioctl_get_at(struc
  	struct alloc_tag_counters counters;
  	bool fetched_counters;
 =20
- 	if (copy_from_user(&params, arg, sizeof(params)))
- 		return -EFAULT;
+ 	memcpy(&params, arg, sizeof(params));
 =20
 -	if (params.filter.mask & ~ALLOCINFO_FILTER_MASKS)
 -		return -EINVAL;
 -
 -	if ((params.filter.mask & ALLOCINFO_FILTER_MASK_MIN_SIZE) &&
 -	    (params.filter.mask & ALLOCINFO_FILTER_MASK_MAX_SIZE) &&
 -	    params.filter.min_size > params.filter.max_size)
 +	if (!allocinfo_filter_valid(&params.filter))
  		return -EINVAL;
 =20
  	priv =3D m->private;
@@@ -574,77 -449,23 +558,74 @@@ static long allocinfo_ioctl(struct fil
  	return ret;
  }
 =20
- #ifdef CONFIG_COMPAT
- static long allocinfo_compat_ioctl(struct file *file, unsigned int cmd,
- 				   unsigned long arg)
- {
- 	return allocinfo_ioctl(file, cmd, (unsigned long)compat_ptr(arg));
- }
- #endif
+ static const struct proc_ioctl_arg allocinfo_ioctl_args[] =3D {
+ 	PROC_IOCTL_IOC(ALLOCINFO_IOC_CONTENT_ID),
+ 	PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_AT),
+ 	PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_NEXT),
+ };
 =20
  static const struct proc_ops allocinfo_proc_ops =3D {
+ 	.proc_seq_ops		=3D &allocinfo_seq_op,
+ 	.proc_state_size	=3D sizeof(struct allocinfo_private),
  	.proc_open		=3D allocinfo_open,
- 	.proc_read_iter		=3D seq_read_iter,
- 	.proc_lseek		=3D seq_lseek,
  	.proc_release		=3D allocinfo_release,
- 	.proc_ioctl		=3D allocinfo_ioctl,
- #ifdef CONFIG_COMPAT
- 	.proc_compat_ioctl	=3D allocinfo_compat_ioctl,
- #endif
+ 	.proc_ioctl_buf		=3D allocinfo_ioctl,
+ 	.proc_ioctl_args	=3D allocinfo_ioctl_args,
+ 	.proc_nr_ioctl_args	=3D ARRAY_SIZE(allocinfo_ioctl_args),
  };
 =20
 -size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool=
 can_sleep)
 +void __alloc_tag_trace_hit(struct alloc_tag *tag)
 +{
 +	trace_alloc_tag_hit(tag);
 +}
 +EXPORT_SYMBOL(__alloc_tag_trace_hit);
 +
 +void alloc_tag_trace_mem_alloc(const void *ptr, struct alloc_tag *tag,
 +			       size_t bytes)
 +{
 +	trace_alloc_tag_mem_alloced(ptr, tag, bytes);
 +}
 +EXPORT_SYMBOL(alloc_tag_trace_mem_alloc);
 +
 +void alloc_tag_trace_mem_free(const void *ptr, struct alloc_tag *tag,
 +			      size_t bytes)
 +{
 +	trace_alloc_tag_mem_freed(ptr, tag, bytes);
 +}
 +EXPORT_SYMBOL(alloc_tag_trace_mem_free);
 +
 +/*
 + * Trylocking the module list never blocks, but unlocking it can: if a wr=
iter
 + * queued up after a successful trylock, up_read() has to take the rwsem's
 + * wait_lock to wake the writer.
 + */
 +static bool alloc_tag_can_trylock_module_list(void)
 +{
 +	/*
 +	 * Not safe from NMI (might have interrupted the lock holder).
 +	 * Not safe during panic (the lock holder might have been stopped
 +	 * on another CPU).
 +	 */
 +	if (in_nmi() || panic_in_progress())
 +		return false;
 +
 +	/*
 +	 * On PREEMPT_RT the unlock slow path uses raw_spin_lock_irq() and
 +	 * raw_spin_unlock_irq() which would enable interrupts unconditionally.
 +	 */
 +	if (IS_ENABLED(CONFIG_PREEMPT_RT) && (in_hardirq() || irqs_disabled()))
 +		return false;
 +
 +	return true;
 +}
 +
 +struct codetag_bytes {
 +	struct codetag *ct;
 +	s64 bytes;
 +	u64 calls;
 +};
 +
 +static size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t coun=
t)
  {
  	struct codetag_iterator iter;
  	struct codetag *ct;

--7LcXDnIHGKddUP8w
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgBW0ACgkQJNaLcl1U
h9Cfmgf5AciZRvMyWOKL/ATIScb+qQ92Q0DkbmhqlEFZgMLg6s34thoiFSKlPlAX
ptgWhKvISjZ1XWC64cjUW/VVvvfqBTafxx5fBoPKVfZ1l0giIt4LYG2lSqRVt5iz
7lCPKXWqhC+nIy6kNMKZh1oE+g2mwFsFf2RTujZuyASvYUo1oQX+BQGbUkMmxXI3
VTkXcGf/PLGEtklEH7DGGnmhJmOB2aTytVUnrQD3d4vW5BvQrkAXX1oK/bsJjw61
WaidUA4BIsBtBgnmseolEkPb5MXuy3DeaBREhacWZwjdSlinW/d9fq0sdRu5C/Qj
rDa+UVfgBbE6ZA7Mh1BHoNs02wWeYw==
=ZIOU
-----END PGP SIGNATURE-----

--7LcXDnIHGKddUP8w--
