Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828031;
	b=fNUL+eoET5LWGHz5FWGfABpvp/GCP+bVcFpzEu2ae8hEOUGNRv2h2moRCnxKfk0Re5H6
	 sW+jYel5UTng/uKeXY0PbVsS/A/uaoy8IkysQsXwytnz6gYEBCuZJlemjlNR/8mQku6y4
	 lE1GIIOb5TJPq6wQSCnsifoUDRahbrrbGfP98uNop65VLV8ru39jfA3xc2v86EdoPmlNE
	 8CaS/d8qvvAedvuH6HikLsIwHwK3eitFX7vh0OZ/V+lsaOW51qJu5I1TtIQjIiM9/Ba07
	 2zLhx4GBbUOiYjb4iVSybpSjQMoxyEcLJ0NWPBB8kVfU97Py8JQQUNVGsSwSTDMfrbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828031;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=VZBQM7JBTQxtoaUB/GNIAX3KQgHbYe8y7yqHT5H19KA=;
	b=tYuYLbljrDZ7hSJeQVYJavOTAPG0I0kTapJ4Bn0mzxckzVficL6j5VmvBy5SMkqPxowb
	 RjPSjf9TcrETzW+6Yz4JqbX2eeGeLjuJwQXc2IJDNxV3Iv/EjpdQIT6+6bx1CHD1kr+Kw
	 gRNjHqi2GyOyx6Gt7kJyd5WWfc7oYm7W63hVnvrS5/F4EyZOOfXeFF6287KvkruP4XK3Y
	 aT8uhhOlvVb4lsGL1isWQA5nHRY0XbkGQIrB8ADsgGu4lmtWf1pF801GwFvZ5YcV6BVpZ
	 Qq8HRPnBWMLC0nenvNeiWakoepmqWqgYA5qAA6KW69XWP6ywsX8nToo2HROkan4SzOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UISo+2B9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7A760A5BE2;
	Wed,  9 Dec 2026 14:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UISo+2B9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB991F00A13;
	Wed,  9 Dec 2026 14:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828031;
	bh=VZBQM7JBTQxtoaUB/GNIAX3KQgHbYe8y7yqHT5H19KA=;
	h=Date:From:To:Cc:Subject;
	b=UISo+2B96PG4hYn+iK0/j43zZfM5FJ+sRzDRnLBafrKjm5ySeki0yhCKbp3a3IFUE
	 BbUOZ+4jMw1ya58tCPrrJGq/5q8/JjHMWTxDy0nDQ7BtYXvd2Jt11E6JtsQrg3vKm0
	 GGqW8KJMQyNEnudDq55zYeM0QNq7bM82jT+0MgnNCu8Yzebbx5NgoqjkK2Rodyz4bY
	 jwQoM05h6KXrkyxC4AuZ3ppqjYazABLBAzRGfI7UtykA/VsFbfwOVzysap0ZLeNZmU
	 2yMKyv9foVxPf4nY9QaWOqSMWWTvo+uAA+FJ+pNqNrLVSKbnyHAfXgQRbX7Wj0FHo3
	 sKnOBuS5zQMzQ==
Date: Wed, 9 Dec 2026 14:53:46 +0000
From: Mark Brown <broonie@kernel.org>
To: Anup Patel <anup@brainfault.org>
Cc: Anup Patel <anup.patel@oss.qualcomm.com>, Can Qi <qican5708@163.com>,
	Kyle Zeng <kylebot@openai.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	SeungJu Cheon <suunj1331@gmail.com>,
	Tan Chi <tanchi25@mails.ucas.ac.cn>
Subject: linux-next: manual merge of the kvm-riscv tree with the origin tree
Message-ID: <axlretKV73o0OemB@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="nMPDJ7/IupESi4Qe"
Content-Disposition: inline


--nMPDJ7/IupESi4Qe
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the kvm-riscv tree got a conflict in:

  arch/riscv/kvm/gstage.c

between commit:

  20bca73f7af4c ("RISC-V: KVM: Flush TLBs *before* dropping mmu_lock, e.g. =
when yielding")

=66rom the origin tree and commits:

  4eb034a84c85d ("RISC-V: KVM: Flush TLBs before dropping mmu_lock when yie=
lding")
  8511a85fc7949 ("RISC-V: KVM: Use cond_resched_rwlock_write() in kvm_riscv=
_gstage_unmap_all()")
  a92e6041c5e5e ("RISC-V: KVM: Account G-stage page table memory")
  4f1fbd1d4ab9b ("KVM: riscv: Only fast-path dirty-log write faults on host=
-writable leaves")
  e1cb56e36edee ("KVM: riscv: Free G-stage page tables after an RCU grace p=
eriod")
  cc4eba3275507 ("KVM: riscv: Write-protect G-stage PTEs atomically")
  d708946fe790a ("KVM: riscv: Read G-stage PTEs once when walking page tabl=
es")
  64add6aa20af5 ("KVM: riscv: Age all G-stage PTEs in a GFN range")

=66rom the kvm-riscv tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined arch/riscv/kvm/gstage.c
index ee9bf5ff3ee8d,8aba426a32908..0000000000000
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@@ -19,8 -19,25 +19,25 @@@ unsigned long kvm_riscv_gstage_max_pgd_
  unsigned long kvm_riscv_gstage_max_pgd_levels __ro_after_init =3D 2;
  #endif
 =20
- #define gstage_pte_leaf(__ptep)	\
- 	(pte_val(*(__ptep)) & (_PAGE_READ | _PAGE_WRITE | _PAGE_EXEC))
+ #define gstage_pte_leaf(__pte)	\
+ 	(pte_val(__pte) & (_PAGE_READ | _PAGE_WRITE | _PAGE_EXEC))
+=20
+ static void gstage_free_page_table_rcu(struct rcu_head *head)
+ {
+ 	struct page *page =3D container_of(head, struct page, rcu_head);
+=20
+ 	kvm_account_pgtable_pages(page_to_virt(page), -1);
+ 	put_page(page);
+ }
+=20
+ /*
+  * Defer freeing an unlinked page table until lockless walkers
+  * that may have observed it have exited.
+  */
+ static void gstage_free_page_table(pte_t *table)
+ {
+ 	call_rcu(&virt_to_page(table)->rcu_head, gstage_free_page_table_rcu);
+ }
 =20
  static inline unsigned long gstage_pte_index(struct kvm_gstage *gstage,
  					     gpa_t addr, u32 level)
@@@ -84,14 -101,18 +101,18 @@@ static int gstage_level_to_page_size(st
  bool kvm_riscv_gstage_get_leaf(struct kvm_gstage *gstage, gpa_t addr,
  			       pte_t **ptepp, u32 *ptep_level)
  {
- 	pte_t *ptep;
+ 	pte_t *ptep, pte;
  	u32 current_level =3D gstage->pgd_levels - 1;
 =20
  	*ptep_level =3D current_level;
  	ptep =3D (pte_t *)gstage->pgd;
  	ptep =3D &ptep[gstage_pte_index(gstage, addr, current_level)];
- 	while (ptep && pte_val(ptep_get(ptep))) {
- 		if (gstage_pte_leaf(ptep)) {
+ 	while (ptep) {
+ 		pte =3D ptep_get(ptep);
+ 		if (!pte_val(pte))
+ 			break;
+=20
+ 		if (gstage_pte_leaf(pte)) {
  			*ptep_level =3D current_level;
  			*ptepp =3D ptep;
  			return true;
@@@ -100,7 -121,7 +121,7 @@@
  		if (current_level) {
  			current_level--;
  			*ptep_level =3D current_level;
- 			ptep =3D (pte_t *)gstage_pte_page_vaddr(ptep_get(ptep));
+ 			ptep =3D (pte_t *)gstage_pte_page_vaddr(pte);
  			ptep =3D &ptep[gstage_pte_index(gstage, addr, current_level)];
  		} else {
  			ptep =3D NULL;
@@@ -151,10 -172,12 +172,12 @@@ int kvm_riscv_gstage_set_pte(struct kvm
  		return -EINVAL;
 =20
  	while (current_level !=3D map->level) {
- 		if (gstage_pte_leaf(ptep))
+ 		pte_t pte =3D ptep_get(ptep);
+=20
+ 		if (gstage_pte_leaf(pte))
  			return -EEXIST;
 =20
- 		if (!pte_val(ptep_get(ptep))) {
+ 		if (!pte_val(pte)) {
  			if (!pcache)
  				return -ENOMEM;
  			next_ptep =3D kvm_mmu_memory_cache_alloc(pcache);
@@@ -162,10 -185,9 +185,9 @@@
  				return -ENOMEM;
  			set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
  					      __pgprot(_PAGE_TABLE)));
+ 			kvm_account_pgtable_pages(next_ptep, 1);
  		} else {
- 			if (gstage_pte_leaf(ptep))
- 				return -EEXIST;
- 			next_ptep =3D (pte_t *)gstage_pte_page_vaddr(ptep_get(ptep));
+ 			next_ptep =3D (pte_t *)gstage_pte_page_vaddr(pte);
  		}
 =20
  		current_level--;
@@@ -175,7 -197,7 +197,7 @@@
  	if (pte_val(*ptep) !=3D pte_val(map->pte)) {
  		bool was_invalid =3D !pte_val(*ptep);
  		set_pte(ptep, map->pte);
- 		if (gstage_pte_leaf(ptep) &&
+ 		if (gstage_pte_leaf(map->pte) &&
  		    !(was_invalid && riscv_has_extension_unlikely(RISCV_ISA_EXT_SVVPTC)=
))
  			gstage_tlb_flush(gstage, current_level, map->addr);
  	}
@@@ -207,7 -229,7 +229,7 @@@ static void kvm_riscv_gstage_update_pte
  int kvm_riscv_gstage_map_page(struct kvm_gstage *gstage,
  			      struct kvm_mmu_memory_cache *pcache,
  			      gpa_t gpa, phys_addr_t hpa, unsigned long page_size,
- 			      bool page_rdonly, bool page_exec,
+ 			      bool page_rdonly, bool page_exec, bool host_writable,
  			      struct kvm_gstage_mapping *out_map)
  {
  	bool found_leaf;
@@@ -246,6 -268,9 +268,9 @@@
  			prot =3D PAGE_WRITE;
  	}
 =20
+ 	if (host_writable)
+ 		prot =3D __pgprot(pgprot_val(prot) | KVM_GSTAGE_PTE_HOST_WRITABLE);
+=20
  	found_leaf =3D kvm_riscv_gstage_get_leaf(gstage, gpa, &ptep, &ptep_level=
);
  	if (found_leaf) {
  		/*
@@@ -316,7 -341,7 +341,7 @@@ bool kvm_riscv_gstage_split_huge(struc
  	unsigned long huge_pte, child_pte;
  	unsigned long child_page_size;
  	bool need_flush =3D false;
- 	pte_t *ptep;
+ 	pte_t *ptep, pte;
  	int i, ret;
 =20
  	if (!pcache)
@@@ -325,16 -350,17 +350,17 @@@
  	while(current_level > target_level) {
  		ptep =3D (pte_t *)&next_ptep[gstage_pte_index(gstage, addr, current_lev=
el)];
 =20
- 		if (!pte_val(ptep_get(ptep)))
+ 		pte =3D ptep_get(ptep);
+ 		if (!pte_val(pte))
  			break;
 =20
- 		if (!gstage_pte_leaf(ptep)) {
- 			next_ptep =3D (pte_t *)gstage_pte_page_vaddr(ptep_get(ptep));
+ 		if (!gstage_pte_leaf(pte)) {
+ 			next_ptep =3D (pte_t *)gstage_pte_page_vaddr(pte);
  			current_level--;
  			continue;
  		}
 =20
- 		huge_pte =3D pte_val(ptep_get(ptep));
+ 		huge_pte =3D pte_val(pte);
 =20
  		ret =3D gstage_level_to_page_size(gstage, current_level - 1, &child_pag=
e_size);
  		if (ret)
@@@ -357,6 -383,7 +383,7 @@@
 =20
  		set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
  				__pgprot(_PAGE_TABLE)));
+ 		kvm_account_pgtable_pages(next_ptep, 1);
 =20
  		if (flush)
  			gstage_tlb_flush(gstage, current_level, addr);
@@@ -373,7 -400,7 +400,7 @@@ bool kvm_riscv_gstage_op_pte(struct kvm
  			     pte_t *ptep, u32 ptep_level, enum kvm_riscv_gstage_op op)
  {
  	int i, ret;
- 	pte_t old_pte, *next_ptep;
+ 	pte_t pte, *next_ptep;
  	u32 next_ptep_level;
  	unsigned long next_page_size, page_size;
  	bool flush =3D false;
@@@ -384,11 -411,12 +411,12 @@@
 =20
  	WARN_ON(addr & (page_size - 1));
 =20
- 	if (!pte_val(ptep_get(ptep)))
+ 	pte =3D ptep_get(ptep);
+ 	if (!pte_val(pte))
  		return false;
 =20
- 	if (ptep_level && !gstage_pte_leaf(ptep)) {
- 		next_ptep =3D (pte_t *)gstage_pte_page_vaddr(ptep_get(ptep));
+ 	if (ptep_level && !gstage_pte_leaf(pte)) {
+ 		next_ptep =3D (pte_t *)gstage_pte_page_vaddr(pte);
  		next_ptep_level =3D ptep_level - 1;
  		ret =3D gstage_level_to_page_size(gstage, next_ptep_level, &next_page_s=
ize);
  		if (ret)
@@@ -400,15 -428,18 +428,18 @@@
  			flush |=3D kvm_riscv_gstage_op_pte(gstage, addr + i * next_page_size,
  							 &next_ptep[i], next_ptep_level, op);
  		if (op =3D=3D GSTAGE_OP_CLEAR)
- 			put_page(virt_to_page(next_ptep));
+ 			gstage_free_page_table(next_ptep);
  	} else {
- 		old_pte =3D *ptep;
- 		if (op =3D=3D GSTAGE_OP_CLEAR)
+ 		if (op =3D=3D GSTAGE_OP_CLEAR) {
  			set_pte(ptep, __pte(0));
- 		else if (op =3D=3D GSTAGE_OP_WP)
- 			set_pte(ptep, __pte(pte_val(ptep_get(ptep)) & ~_PAGE_WRITE));
- 		if (pte_val(*ptep) !=3D pte_val(old_pte))
  			flush =3D true;
+ 		} else if (op =3D=3D GSTAGE_OP_WP) {
+ 			/*
+ 			 * Clear W atomically to avoid clobbering a concurrent
+ 			 * Accessed-bit update by lockless aging.
+ 			 */
+ 			flush =3D test_and_clear_bit(__ffs(_PAGE_WRITE), &ptep->pte);
+ 		}
  	}
 =20
  	return flush;
@@@ -422,7 -453,7 +453,7 @@@ bool kvm_riscv_gstage_unmap_range(struc
  	u32 ptep_level;
  	bool found_leaf;
  	unsigned long page_size;
- 	gpa_t addr =3D start, end =3D start + size;
+ 	gpa_t fstart =3D start, addr =3D start, end =3D start + size;
  	bool flush =3D false;
 =20
  	while (addr < end) {
@@@ -449,17 -480,25 +480,25 @@@
  		 * If the range is too large, release the kvm->mmu_lock
  		 * to prevent starvation and lockup detector warnings.
  		 */
- 		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < en=
d &&
- 		    (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
+ 		if (gstage->flush_tlbs_range && gstage->yield && may_block &&
+ 		    addr < end && (need_resched() || rwlock_needbreak(&gstage->kvm->mmu=
_lock))) {
  			if (flush) {
- 				kvm_flush_remote_tlbs_range(gstage->kvm, start >> PAGE_SHIFT,
- 							    (addr - start) >> PAGE_SHIFT);
+ 				gstage->flush_tlbs_range(gstage->kvm, fstart >> PAGE_SHIFT,
+ 							 (addr - fstart) >> PAGE_SHIFT);
+ 				fstart =3D addr;
  				flush =3D false;
  			}
- 			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
+ 			gstage->yield(gstage->kvm);
  		}
  	}
 =20
+ 	if (flush && gstage->flush_tlbs_range) {
+ 		gstage->flush_tlbs_range(gstage->kvm, fstart >> PAGE_SHIFT,
+ 					 (addr - fstart) >> PAGE_SHIFT);
+ 		fstart =3D addr;
+ 		flush =3D false;
+ 	}
+=20
  	return flush;
  }
 =20
@@@ -468,7 -507,7 +507,7 @@@
   * kvm_riscv_gstage_unmap_range() only clears leaf PTEs and leaves the
   * page tables in place, so it cannot be used to tear down a G-stage.
   */
- bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage)
+ bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage, bool may_block)
  {
  	u32 level =3D gstage->pgd_levels - 1;
  	pte_t *pgd =3D (pte_t *)gstage->pgd;
@@@ -478,9 -517,23 +517,23 @@@
  	if (gstage_level_to_page_size(gstage, level, &page_size))
  		return false;
 =20
- 	for (i =3D 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++)
+ 	for (i =3D 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++) {
  		flush |=3D kvm_riscv_gstage_op_pte(gstage, i * page_size, &pgd[i],
  						 level, GSTAGE_OP_CLEAR);
+ 		if (gstage->flush_tlbs && gstage->yield && may_block &&
+ 		    (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
+ 			if (flush) {
+ 				gstage->flush_tlbs(gstage->kvm);
+ 				flush =3D false;
+ 			}
+ 			gstage->yield(gstage->kvm);
+ 		}
+ 	}
+=20
+ 	if (flush && gstage->flush_tlbs) {
+ 		gstage->flush_tlbs(gstage->kvm);
+ 		flush =3D false;
+ 	}
 =20
  	return flush;
  }
@@@ -514,6 -567,40 +567,40 @@@ bool kvm_riscv_gstage_wp_range(struct k
  	return flush;
  }
 =20
+ bool kvm_riscv_gstage_age_range(struct kvm_gstage *gstage, gpa_t start,
+ 				gpa_t end, bool test_only)
+ {
+ 	unsigned long page_size;
+ 	bool young =3D false;
+ 	gpa_t addr =3D start;
+ 	pte_t *ptep;
+ 	u32 level;
+ 	bool found;
+=20
+ 	while (addr < end) {
+ 		found =3D kvm_riscv_gstage_get_leaf(gstage, addr, &ptep, &level);
+ 		if (gstage_level_to_page_size(gstage, level, &page_size))
+ 			break;
+=20
+ 		if (found) {
+ 			if (test_only) {
+ 				if (pte_young(ptep_get(ptep)))
+ 					return true;
+ 			} else {
+ 				young |=3D ptep_test_and_clear_young(NULL, 0, ptep);
+ 			}
+ 		}
+=20
+ 		/*
+ 		 * Advance past this leaf, or past the non-present region at
+ 		 * the level where the walk stopped.
+ 		 */
+ 		addr =3D ALIGN_DOWN(addr, page_size) + page_size;
+ 	}
+=20
+ 	return young;
+ }
+=20
  static inline void clear_huge_mask(unsigned long *mask, unsigned long pag=
e_size,
  				   gfn_t base_gfn, gpa_t addr)
  {

--nMPDJ7/IupESi4Qe
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZa3kACgkQJNaLcl1U
h9AHIgf/fj/G/x0dn+TYvdVTxRFbWqeqnC0jN4vaFj5qpiaEs/+10VsSNNEHIeuZ
gnQOwQZQhAZn/SdC2KCxpj1ACcPTmmCzyIxEGUB0x6kC2Di/VDv8iFy53utcUKyl
kkfz3+9W72DIbOOw6ylrasD5hi8DgXlEC2xqtMEGuXXm12xOlotkiCKNR4djZm0f
6SNq9jPRDNb/HDXi6hUnXVlveSBTjkmNOKm6ZJ5WdnQ9Fo8u+vEDTe0oUu3bQDwJ
de34iM+fB8U8SfiLGzvFe/jVnd8Ulv/Ntv1JkxE9QFnnAVaObC4CuqLE/VfBg/7A
tP5IkDJ4VmAPyb4SFH5MdBpzs36jQw==
=3K96
-----END PGP SIGNATURE-----

--nMPDJ7/IupESi4Qe--
