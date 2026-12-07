Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656609;
	b=uCe6dH5NzZQDtUQZF8jDNIwwz5e2YzKJ3NkgY4LREJr/G8efm88cCt6HdTTE5Ec5qdqD
	 xk+GxzoDYOao9IVVJ8W661vnOCQPqk7NCEfMbn+/sH4FdjT89hMR6kBGawDDQ4unxmvX2
	 JulilzXguKlPvhxoO2Kiuwn6h7mPJOShUF9ziOpngXq+zI40FRq/Pzm826ZixybirUGvg
	 BeCICJhoTOd139MGeD947UZGj3ajUHLDvfWZ5d2fOXqby5JcTJ2BjjMAxYM+h6cBiCjjV
	 E0oO2YoHb44aLH+6/6BcCxvckjfzZR0RrlZKbpOxF/BEb7bueri4xMvSulP/jUzTbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656609;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=/N6erj2fBzk21iwX0wzzAONCwLrWIOMzvyAuzht5ifI=;
	b=Rb6kf9de5zI1/5XKg/zScYwgwd8q1V0hr4yXArWLPKVyuObgD/XwUGZ/kEEna+lFUMpF
	 Xu2ktNDaYBVfr/7USA168KBgYdpiWt/fCc57PV/HY+UaNcRBnVW2zL9OyPAnXm2BJHVs7
	 dossMzeGVigVg/Ke0R324Hm2o8VRzl6VP2RxjctH+/52PcIMcVTwDqeWWUw6r/M8UTpgs
	 7xiRkk5V3+G434ObLEX4iT3xbdQnMP2dy+ahYiogJL7gCl+oNY+2BYU6omulKzTp9JL9B
	 WhXDLUG9pZGKGu6QNGC5OZms8sN9B19Pb6mEgo5PSpCF0EylNbrEdg2TQOGez/Fv5kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jv1PX5s8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5A2606A68E;
	Mon,  7 Dec 2026 15:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jv1PX5s8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B2B41F0093B;
	Mon,  7 Dec 2026 15:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656609;
	bh=/N6erj2fBzk21iwX0wzzAONCwLrWIOMzvyAuzht5ifI=;
	h=Date:From:To:Cc:Subject;
	b=Jv1PX5s8AiOq5yJ0p8+IXIc0JZ+F7/FD1XO5hiD7tilkNzRMArWWkVC+ytStvudOg
	 J/TGH+RsngEgYH53Nnh+nZCb2a1fz08+NHrgZ/4oI2awxRetSxjvuvvh2wkh+PGPXd
	 2x2uDu3EPoovTZ3xFyPzT+5FdT4pI07pRIU/mOeKeGtXM6xulVcmVDPIfGzKxCNyMI
	 x+eL1SGpaVBj4Yj/dHX/F1IyhXnPrpZtRhy2Ya9i9b3cT0ye8bOkK5FKse3Vn1vbUn
	 zr8CvWXxFwggpDKeLfxE1zAZrnyPUGlyY0eFHQOmIjJwq5VoYV43/FA2vWBLOAKPNg
	 NRnJdHNxNjx6A==
Date: Mon, 7 Dec 2026 15:16:45 +0000
From: Mark Brown <broonie@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: linux-next: manual merge of the kvm-x86 tree with the origin tree
Message-ID: <axbN3eKahCVhnErQ@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="D4W5hDCICVSGzM5L"
Content-Disposition: inline


--D4W5hDCICVSGzM5L
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the kvm-x86 tree got a conflict in:

  virt/kvm/kvm_main.c

between commits:

  fca5e4804655f ("KVM: Set mn_active_invalidate_count when the VM's mm is r=
eleased")
  fd00a80aa395b ("KVM: WARN if there are in-flight memslot updates when a V=
M's process exits")

=66rom the origin tree and commit:

  70659bd090ecd ("KVM: Destroy memslots immediately after mmu_notifiers are=
 unregistered")

=66rom the kvm-x86 tree.  This really needs double checking, especially
the ordering.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc virt/kvm/kvm_main.c
index 926040ed39644,88a131b13735c..0000000000000
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@@ -1325,32 -1352,27 +1366,30 @@@ static void kvm_destroy_vm(struct kvm *
  	}
  	kvm_coalesced_mmio_free(kvm);
  	mmu_notifier_unregister(&kvm->mmu_notifier, kvm->mm);
 +
  	/*
 -	 * At this point, pending calls to invalidate_range_start()
 -	 * have completed but no more MMU notifiers will run, so
 -	 * mn_active_invalidate_count may remain unbalanced.
 -	 * No threads can be waiting in kvm_swap_active_memslots() as the
 -	 * last reference on KVM has been dropped, but freeing
 -	 * memslots would deadlock without this manual intervention.
 -	 *
 -	 * If the count isn't unbalanced, i.e. KVM did NOT unregister its MMU
 -	 * notifier between a start() and end(), then there shouldn't be any
 -	 * in-progress invalidations.
 +	 * Sanity check KVM's tracking and internal use of start()+end(), e.g.
 +	 * to detect a unpaired start() or end().  KVM increments the count in
 +	 * kvm_mmu_notifier_release(), so the count must be at least 1; and
 +	 * if kvm->mmu_invalidate_in_progress is set, then KVM unregistered
 +	 * its MMU notifier between kvm_mmu_invalidate_range_start() and
 +	 * kvm_mmu_invalidate_range_end(), so kvm->mn_active_invalidate_count mu=
st
 +	 * have been elevated further by kvm_mmu_notifier_invalidate_range_start=
().
  	 */
 -	WARN_ON(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
 -	if (kvm->mn_active_invalidate_count)
 -		kvm->mn_active_invalidate_count =3D 0;
 -	else
 -		WARN_ON(kvm->mmu_invalidate_in_progress);
 +	WARN_ON_ONCE(kvm->mn_active_invalidate_count < 1 + !!kvm->mmu_invalidate=
_in_progress);
 +
 +	/*
 +	 * Squash the invalidate count so that arch code can update memslots
 +	 * as part of VM destruction.
 +	 *
 +	 * TODO: Drop this once KVM x86 no longer relies on setting internal
 +	 *       memslots to munmap() the corresponding VMAs.
 +	 */
 +	kvm->mn_active_invalidate_count =3D 0;
+ 	kvm_destroy_memslots(kvm);
+=20
  	kvm_arch_destroy_vm(kvm);
  	kvm_destroy_devices(kvm);
- 	for (i =3D 0; i < kvm_arch_nr_memslot_as_ids(kvm); i++) {
- 		kvm_free_memslots(kvm, &kvm->__memslots[i][0]);
- 		kvm_free_memslots(kvm, &kvm->__memslots[i][1]);
- 	}
  	cleanup_srcu_struct(&kvm->irq_srcu);
  	srcu_barrier(&kvm->srcu);
  	cleanup_srcu_struct(&kvm->srcu);

--D4W5hDCICVSGzM5L
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWzd0ACgkQJNaLcl1U
h9B0TAf8DYeVeHBeUQQtqOapRyGvku83uccImj8v2Ljl71h1Xkn16gpMTFGOomxW
QzeKgw7y3/3teh4n2eP3aqNL2GVaQD0bJY+NJa2xSHzqyaxXWqa07X5aMq2s3zb2
bVJgZ7ZcSCHIAEGnl4mWchDzPAz8gvK5IqK18KHcJQ1vd56W8hNUu5fEDGhfJomF
XsULMl9UrdBcRp3towDsJ6zd+ZXxmbbf9o0g34271LkDAwI17cL926P1KdF1OrOV
r5almoQoXjGkXj9veksFOizY808uiARhym9E2eSCIkvKenofY5kHqBbLgus5dt3f
bzuYpkxm9ZOBHC/YCAnOwnoMggWStQ==
=r0nG
-----END PGP SIGNATURE-----

--D4W5hDCICVSGzM5L--
