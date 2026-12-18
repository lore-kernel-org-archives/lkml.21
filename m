Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603511;
	b=eCIHJ86zSMOrSOb7v+YOoCwIzUXg8pPLaJ6WqFDnGlU32bdgOzpxt+RZ0EbRt3WfEMhF
	 9g40gPVHlIDrEIWQacuv/Zdsc3Z4uHTaHN25/OevTjyuCqfwDuWrcx44i8aI1x1bJStMY
	 p9OxxWRsnFt7n2DUiRD6mNyveYsBNfNnBSf863prSV/69YX/ayHSStJGvZaPR2gBlMhVi
	 4ONr1HzqLjqFTd+dzV6bIkuH3OJJ1wwykFiLV0tbDWwMmUqz23bCj+Rek2DcpPSBbRiiB
	 3DnST61nE3aG+LC0N3PgRNBuXqyVXrOgZQnn/x8MGhsV8OXbpDkcBDvAXdG13jcKeMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603511;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=H1s9vOd2fyf8qVTLuK0W7F3ibM/eLMz19Fj26At2YCc=;
	b=KQkcuyiU8hRqgBd/ZObrw48cfNQ1P1TUfQ8/IEZ0g7W6FAcCZ2Bps0fXt5dG2QmLPuKw
	 RlfcU0aMGxGh89biiWNSx4vlSxMXBrEuIvjrKzBNZuHuX1NVjPGLkilLNtk2MUxaHZLIY
	 +yunmV09pYVWUryDsIkTLRrlkRNHUoFYTPRbcy/fqev+8JmSeDuGbod0U3sM0x4g1F4fE
	 iYsp8L9eiWCrdSGtDYIewoDw//S3NXj1ALr1jI2h2gwCTntU210xD454OpibE5kdiE2LP
	 qwZjogNRrBO14iRnY2MEkLziHYNcjBIa1oTY8OSwPLOAfqGR7Bz0n35Ler+SOpKnfkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IK8dCY9a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784B3606A32D;
	Fri, 18 Dec 2026 14:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IK8dCY9a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3094D1F000DB;
	Fri, 18 Dec 2026 14:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603511;
	bh=H1s9vOd2fyf8qVTLuK0W7F3ibM/eLMz19Fj26At2YCc=;
	h=Date:From:To:Cc:Subject;
	b=IK8dCY9ak7OuKh6uvjnoILH1GlfX8UcKS4K73jOI98s0pNOYHOf13oEB5Mo4ZWsSS
	 lUJK7Xkkfs/ObK/Dzsj+kFqG0KrDELadZJraIrMwwN/iW4kQwAtN5TS6Q3MOrgOVFN
	 RCKxMbS5QlYhfRuLknIUomeVaIRadDnj1IyUL8jNGpVxNEEeNdHfD9ul1pfULaWeJl
	 bGl3RiUkaZ8NbH+TjXbarPXZ9/5fQN3QyTU/0ny1AyuXDdgjFfTez8VW+P7ln2SWjW
	 cSOEc88DKtiZkC1RNrCDZS3K7zyU3OapH9c716ispIaIN+MlqTC54II+bwOrCReomL
	 5KEWHTjgoYUNg==
Date: Fri, 18 Dec 2026 14:18:26 +0000
From: Mark Brown <broonie@kernel.org>
To: David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: linux-next: manual merge of the mm tree with the origin tree
Message-ID: <ayVAsvKx1A8ImNbb@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="05Vu/rUDg0fdLXSR"
Content-Disposition: inline


--05Vu/rUDg0fdLXSR
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the mm tree got a conflict in:

  kernel/events/uprobes.c

between commit:

  0fbc0605e0fd1 ("uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()")

=66rom the origin tree and commit:

  09a948ef4dd84 ("uprobes: convert VMA flag tests to use vma_flags_t")

=66rom the mm tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc kernel/events/uprobes.c
index 650058d0f744b,9c4f90d1d4938..0000000000000
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@@ -281,21 -283,14 +283,21 @@@ static void delayed_uprobe_remove(struc
  static bool valid_ref_ctr_vma(struct uprobe *uprobe,
  			      struct vm_area_struct *vma)
  {
 -	unsigned long vaddr =3D offset_to_vaddr(vma, uprobe->ref_ctr_offset);
 +	u64 ref_pgoff, pgoff;
 =20
 -	return uprobe->ref_ctr_offset &&
 -		vma->vm_file &&
 -		file_inode(vma->vm_file) =3D=3D uprobe->inode &&
 -		vma_test(vma, VMA_WRITE_BIT) && !vma_test(vma, VMA_SHARED_BIT) &&
 -		vma->vm_start <=3D vaddr &&
 -		vma->vm_end > vaddr;
 +	if (uprobe->ref_ctr_offset <=3D 0 || !vma->vm_file ||
 +	    file_inode(vma->vm_file) !=3D uprobe->inode ||
- 	    (vma->vm_flags & (VM_WRITE | VM_SHARED)) !=3D VM_WRITE)
++	    !vma_test(vma, VMA_WRITE_BIT) || vma_test(vma, VMA_SHARED_BIT))
 +		return false;
 +
 +	/*
 +	 * Compare page offsets instead of shifting vm_pgoff into a loff_t:
 +	 * on 64-bit vm_pgoff can be large enough to overflow the shift.
 +	 */
 +	ref_pgoff =3D (u64)uprobe->ref_ctr_offset >> PAGE_SHIFT;
 +	pgoff =3D vma_start_pgoff(vma);
 +	return ref_pgoff >=3D pgoff &&
 +	       ref_pgoff - pgoff < vma_pages(vma);
  }
 =20
  static struct vm_area_struct *

--05Vu/rUDg0fdLXSR
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmslQLEACgkQJNaLcl1U
h9CF6gf/dl1VeUaFU3/lJ6QP1jRaxXKQqxQtVlpKtFrS7wABoIjMP+9fa2HzFqvc
uUyTXtexcTXbUPWNAqi79CyCp4ZRQ2mcc7HltJLaD9nU1CioQLjv5I29RPlkS7rm
+8ivhwK46OxmHBtzHOMlTTlRsbuyeFC6gnFnrqinDD8whKyQjSQHZjoPIG+5jCbN
+YkpiVoc5OG2E24MPIn3OGIc0yY/2CqprX/zsR/ia+qjKjjABp5XxLmS9H79mTRc
5cP8LPmbjXj0ZzOOqGuRPnMyU8jTPgd5bE4Zt+t7+tCNdsUSDLfeRJ9S+7mWIN79
TzUbQ7yhkpGXdTUb0OLu9agLHj6pjg==
=+Emf
-----END PGP SIGNATURE-----

--05Vu/rUDg0fdLXSR--
