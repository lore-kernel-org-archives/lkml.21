Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428749;
	b=xWRn1YmLWzgisgN7RfaZ8rxOKc6ttcg2rCBPFQ6Dm9TehhvuVB/lpiFfwCwAS5c7o5lz
	 qNOtFbT5cSSZcs3kCLVYfkwyxV8yCGkLWC3Y1ACIPr2x00Rcx3fReCtVi6yFYhfKzQCYm
	 fhO6pJIvEVFlZR1+7NtjjLpU4Wd6P+YQbRBFlbOvy/6U0nCfX5eOYih5CGI8jW9LGmYG5
	 pVou8P6bJGWBAJxs+Oiq5Bst91f5W/+O928Wu/oJxIiplsMl5Rce1yISNjlNFPaa8ZOqa
	 vQf3EKur1wJboWqrQZ7RZb76baXU3U+Te9v8JmHRLbb+74uiPthUV4HrTpvjrhc+yww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428749;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=GynV83es2k0u7Ftj3tlzxY/hXWMMaCO7WmCLrtiRcgs=;
	b=vav8hSo3D5eLVDf5hJ5e/LEB+omApEvrufR5dv58Hsa+2DnGFlsWq+dj9TY1u/icX26A
	 gkK6tagLbzCXXoUOqrztKANHn9/z9ma23cxcsbYdzATRjtW9mMtu4r+ppbT7+pqpXI3q9
	 n/II6bcCj6g7EaUQ98UyHkl7sIMpDLdYqodk8unvBxax+jtP11+llwh1CtQfeBTQm/yd0
	 cC0ThvLr068wzWeqZYi2gODW/13Zyb1Kt7aVlozvTUFm+pdKlYdPrHrUz0URG0zIdCAfH
	 45m/ACdoyn0N0I7MhTnzWLJ+oXn7KcfvFeKNGNJ7Et0v0KnuIqZ/Qch/tOixB+tx+Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlGMS1sO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79BC606A322;
	Wed, 16 Dec 2026 13:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlGMS1sO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAE461F00936;
	Wed, 16 Dec 2026 13:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797428748;
	bh=GynV83es2k0u7Ftj3tlzxY/hXWMMaCO7WmCLrtiRcgs=;
	h=Date:From:To:Cc:Subject;
	b=IlGMS1sOyLWZqHeUUxZ5jcKWW+gpPQuRVLb/0ewVEhA4cccbvXe8o5q4QGMARpo/d
	 /l7J3GMCmfSKTXyzeJE4DCpoBTGqjYWJSd6NS7+uW5V+gY8JpfGQSH2/WI1qcHDSQA
	 iYJdB5t3gvSkDvXQLSqh349yt5184clRD5ahS2uqE/jMWyuZzQseEjUhz0Rus03uKJ
	 3grG9+hH5GUe9fJgcTiWW4PanTm6NlMiI92TNFRok+N51eR/DWXZex9Y/pn0/ZAzGA
	 V//wTEnYKdLCldpynHyPdP1q+/3V5Em9Hs8Y64CSIEigb9G0juJUSAFr6bdQUc0TXb
	 KVWE1HgMdZJzQ==
Date: Wed, 16 Dec 2026 13:45:44 +0000
From: Mark Brown <broonie@kernel.org>
To: Christian Borntraeger <borntraeger@de.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>
Cc: Andreas Grapentin <gra@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>
Subject: linux-next: manual merge of the kvms390 tree with the s390-fixes tree
Message-ID: <ayKWCDE6dG1czhtG@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="K+Lo7zzXXnHYv4Gv"
Content-Disposition: inline


--K+Lo7zzXXnHYv4Gv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the kvms390 tree got a conflict in:

  arch/s390/include/asm/kvm_host_s390.h

between commit:

  98fdfb5130f70 ("KVM: s390: Fix noinstr for sie64a()")

=66rom the s390-fixes tree and commit:

  36671d962bc71 ("s390/sae: Add sae_entry and sae_exit symbols")

=66rom the kvms390 tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined arch/s390/include/asm/kvm_host_s390.h
index c439bea102b12,6fc38813bac56..0000000000000
--- a/arch/s390/include/asm/kvm_host_s390.h
+++ b/arch/s390/include/asm/kvm_host_s390.h
@@@ -696,12 -696,15 +696,15 @@@ void kvm_arch_crypto_set_masks(struct k
  int __sie64a(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *sie_b=
lock, u64 *rsa,
  	     unsigned long gasce);
 =20
- extern char sie_exit;
+ static inline int sie64a(struct kvm_s390_sie_block *sie_block, u64 *rsa, =
unsigned long gasce)
+ {
+ 	return __sie64a(virt_to_phys(sie_block), sie_block, rsa, gasce);
+ }
 =20
  bool kvm_s390_pv_is_protected(struct kvm *kvm);
  bool kvm_s390_pv_cpu_is_protected(struct kvm_vcpu *vcpu);
 =20
 -extern int kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
 +extern int kvm_s390_enter_exit_sie(phys_addr_t sie_block_phys, struct kvm=
_s390_sie_block *scb,
  				   u64 *gprs, unsigned long gasce);
 =20
  extern int kvm_s390_gisc_register(struct kvm *kvm, u32 gisc);

--K+Lo7zzXXnHYv4Gv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsilgcACgkQJNaLcl1U
h9Bw5Af/ZTlVycvTXpfWRuMfw8w98A2mC32YeWrkkHejqLc3Hp17PnOm/9jXJLpm
yQ8eIiIEBF3LJCjlBUs0DCV+4EHTnSWeSlx/kTd0Gpbx/2DnENDEg+Wv9Xb6ID3Z
ACdabYC9M7EfZ5wl99AFoLM0b7jt2jGk80znA4YZHxAui53N6iWkhZRkzXfSUKnu
lvJKtZY3HnbjWkPzWUYz0Ksk9MlPku09PmtjBHHNWOUpsWBABgLDG1FHJmKObzUc
LBbZWMj54nQw0x0JGK6X8xHt7APx59MbfmdDmiy1AXUHTRh47uVF7UqxRstHiAZU
L5ff4jFGnJgHPZDZFNKrj2EKyFhstg==
=b+wM
-----END PGP SIGNATURE-----

--K+Lo7zzXXnHYv4Gv--
