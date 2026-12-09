Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829375;
	b=x/P7x5D3Uz4TZLyn+rwP50zzAAYHzCrVSPqVY2rlMN8kg5OA6dHg3/+4z9bo5IoDV7cC
	 xrT/HJ46n0e9WonLOq9dEhDRfDeWkqGo4fFrRuST9cPldlo9PuK+mZFeRLIPCgtScwxaG
	 /vVAsz2Rm8x2SPkHT1pTG7b2Gb6F/nGlyj4kRy1nXwnwphc6JkLsyBcf2Uv/pbp8b3o3V
	 ZF4zOvD20RpFPsWBSzxSeURFqdixEfsVYvv/0k4ATw/ZPiItqQUZeAklkFg3IpUII66UA
	 hOtXFAkDUoGW4ISJ8Qn/ePP+8aVIbApimfA99MyLvvkcXwaXiyTGu08LWafPhFl5ljA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829375;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=ZIOjdMRgX+UzSS3U3tbS7F99g5UZWnNdjlCS4wwYgO4=;
	b=O/lAqwoUgLRRYi7b+4XpoIz7ILTiHZhxIP29g6FyQIkN9cAcgCbcetPUlzC4KI6+qCcc
	 Z5u2Jk4uSEDuF00A/MwOqxxKDmeTQUplfY02bUtr7hk0PYbPAFspvrgsAYB1xN+Z1HNoH
	 6HGi0UlOy/HONHOFibfGP0gWiTaMU+/SAbFOJhwzzfbOA2kjwzGHiNI0mvf8Sj5nese7b
	 JPJiq28089SI8EIs1ARwSsH6NBKC5lp3F8maaUQPoTPfYpG86yW9SuqPeFJgfQqAeco8L
	 JHP2byl4789oYrY50k73lS3ipYEp4YghJ+VGKfvqVIbFvu75cGpLWAuUTZuZ5CM89qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoI+SJia;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381A4606A31D;
	Wed,  9 Dec 2026 15:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoI+SJia
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BD3A1F00A06;
	Wed,  9 Dec 2026 15:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829375;
	bh=ZIOjdMRgX+UzSS3U3tbS7F99g5UZWnNdjlCS4wwYgO4=;
	h=Date:From:To:Cc:Subject;
	b=KoI+SJia95NXP2vxa1kIhyyuvIwcgXqkBPstz/Tsazy8eVZYqlZMeTepcE/5FDn5C
	 ymwvXXO3DgpISlWLxOGWJIToRSVnemHMZiV/YcS786c5g5I5m5x9ACO6ZRev8zgkdz
	 o22FkEQqxx87AQSsVPeNKHAlUNvDBnkxR1GgywL9VNba3cLtM47RhEOX7kzuAh8tf3
	 9YRhpjcwQJa0E88ZA2VkFgxlOzoL8ihZT2BBh1z8h2J1gQAULcck1nlR4uZMeJMzEL
	 3DPSEoTCMUDnnCGLSo/Fn9duPjCO0zcMp18CoC+qJU++PZJVQfszb4ofdO+lN5y2U4
	 T4aimRSYArl6A==
Date: Wed, 9 Dec 2026 15:16:10 +0000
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
Message-ID: <axlwuv4R1i_cd3Yk@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="5xJGH6nsEzwig9pG"
Content-Disposition: inline


--5xJGH6nsEzwig9pG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the kvm-riscv tree got a conflict in:

  arch/riscv/kvm/mmu.c

between commit:

  20bca73f7af4c ("RISC-V: KVM: Flush TLBs *before* dropping mmu_lock, e.g. =
when yielding")

=66rom the origin tree and commits:

  8511a85fc7949 ("RISC-V: KVM: Use cond_resched_rwlock_write() in kvm_riscv=
_gstage_unmap_all()")
  4eb034a84c85d ("RISC-V: KVM: Flush TLBs before dropping mmu_lock when yie=
lding")
  a92e6041c5e5e ("RISC-V: KVM: Account G-stage page table memory")
  4f1fbd1d4ab9b ("KVM: riscv: Only fast-path dirty-log write faults on host=
-writable leaves")
  a5c12c6f1bcc4 ("KVM: riscv: Age G-stage PTEs locklessly")
  e1cb56e36edee ("KVM: riscv: Free G-stage page tables after an RCU grace p=
eriod")
  64add6aa20af5 ("KVM: riscv: Age all G-stage PTEs in a GFN range")

=66rom the kvm-riscv tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined arch/riscv/kvm/mmu.c
index a0df19e924d9e,c2a1519741665..0000000000000
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@@ -85,20 -85,22 +85,22 @@@ out
  	return ret;
  }
 =20
+ static void riscv_mmu_resched_rwlock_write(struct kvm *kvm)
+ {
+ 	cond_resched_rwlock_write(&kvm->mmu_lock);
+ }
+=20
  void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long size)
  {
  	struct kvm_gstage gstage;
- 	bool flush;
 =20
  	kvm_riscv_gstage_init(&gstage, kvm);
+ 	gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
+ 	gstage.yield =3D riscv_mmu_resched_rwlock_write;
 =20
  	write_lock(&kvm->mmu_lock);
- 	flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
+ 	kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
  	write_unlock(&kvm->mmu_lock);
-=20
- 	if (flush)
- 		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
- 					    size >> PAGE_SHIFT);
  }
 =20
  static bool need_topup_split_caches_or_resched(struct kvm *kvm, int count)
@@@ -205,15 -207,13 +207,13 @@@ void kvm_arch_flush_shadow_memslot(stru
  	gpa_t gpa =3D slot->base_gfn << PAGE_SHIFT;
  	phys_addr_t size =3D slot->npages << PAGE_SHIFT;
  	struct kvm_gstage gstage;
- 	bool flush;
 =20
  	kvm_riscv_gstage_init(&gstage, kvm);
+ 	gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
+ 	gstage.yield =3D riscv_mmu_resched_rwlock_write;
 =20
  	write_lock(&kvm->mmu_lock);
- 	flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
- 	if (flush)
- 		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
- 					    size >> PAGE_SHIFT);
+ 	kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
  	write_unlock(&kvm->mmu_lock);
  }
 =20
@@@ -332,7 -332,6 +332,6 @@@ out
  bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
  {
  	struct kvm_gstage gstage;
- 	bool flush;
 =20
  	if (!kvm->arch.pgd)
  		return false;
@@@ -340,53 -339,38 +339,38 @@@
  	lockdep_assert_held_write(&kvm->mmu_lock);
 =20
  	kvm_riscv_gstage_init(&gstage, kvm);
- 	flush =3D kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHI=
FT,
- 					     (range->end - range->start) << PAGE_SHIFT,
- 					     range->may_block);
- 	if (flush)
- 		kvm_flush_remote_tlbs_range(kvm, range->start,
- 					    range->end - range->start);
+ 	gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
+ 	gstage.yield =3D riscv_mmu_resched_rwlock_write;
+ 	kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHIFT,
+ 				     (range->end - range->start) << PAGE_SHIFT,
+ 				     range->may_block);
  	return false;
  }
 =20
+ static bool kvm_riscv_age_gfn(struct kvm *kvm, struct kvm_gfn_range *rang=
e,
+ 			      bool test_only)
+ {
+ 	struct kvm_gstage gstage;
+=20
+ 	guard(rcu)();
+ 	lockdep_assert_not_held(&kvm->mmu_lock);
+=20
+ 	kvm_riscv_gstage_init(&gstage, kvm);
+ 	if (!gstage.pgd)
+ 		return false;
+=20
+ 	return kvm_riscv_gstage_age_range(&gstage, range->start << PAGE_SHIFT,
+ 					  range->end << PAGE_SHIFT, test_only);
+ }
+=20
  bool kvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
  {
- 	pte_t *ptep;
- 	u32 ptep_level =3D 0;
- 	u64 size =3D (range->end - range->start) << PAGE_SHIFT;
- 	struct kvm_gstage gstage;
-=20
- 	if (!kvm->arch.pgd)
- 		return false;
-=20
- 	WARN_ON(size !=3D PAGE_SIZE && size !=3D PMD_SIZE && size !=3D PUD_SIZE);
-=20
- 	kvm_riscv_gstage_init(&gstage, kvm);
- 	if (!kvm_riscv_gstage_get_leaf(&gstage, range->start << PAGE_SHIFT,
- 				       &ptep, &ptep_level))
- 		return false;
-=20
- 	return ptep_test_and_clear_young(NULL, 0, ptep);
+ 	return kvm_riscv_age_gfn(kvm, range, false);
  }
 =20
  bool kvm_test_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
  {
- 	pte_t *ptep;
- 	u32 ptep_level =3D 0;
- 	u64 size =3D (range->end - range->start) << PAGE_SHIFT;
- 	struct kvm_gstage gstage;
-=20
- 	if (!kvm->arch.pgd)
- 		return false;
-=20
- 	WARN_ON(size !=3D PAGE_SIZE && size !=3D PMD_SIZE && size !=3D PUD_SIZE);
-=20
- 	kvm_riscv_gstage_init(&gstage, kvm);
- 	if (!kvm_riscv_gstage_get_leaf(&gstage, range->start << PAGE_SHIFT,
- 				       &ptep, &ptep_level))
- 		return false;
-=20
- 	return pte_young(ptep_get(ptep));
+ 	return kvm_riscv_age_gfn(kvm, range, true);
  }
 =20
  static bool fault_supports_gstage_huge_mapping(struct kvm_memory_slot *me=
mslot,
@@@ -450,10 -434,10 +434,10 @@@ static int get_hva_mapping_size(struct=20
  {
  	int size =3D PAGE_SIZE;
  	unsigned long flags;
 -	pgd_t pgd;
 -	p4d_t p4d;
 -	pud_t pud;
 -	pmd_t pmd;
 +	pgd_t *pgdp, pgd;
 +	p4d_t *p4dp, p4d;
 +	pud_t *pudp, pud;
 +	pmd_t *pmdp, pmd;
 =20
  	/*
  	 * Disable IRQs to prevent concurrent tear down of host page tables,
@@@ -469,18 -453,15 +453,18 @@@
  	 * value) and then p*d_offset() walks into the target huge page instead
  	 * of the old page table (sees the new value).
  	 */
 -	pgd =3D pgdp_get(pgd_offset(kvm->mm, hva));
 +	pgdp =3D pgd_offset(kvm->mm, hva);
 +	pgd =3D pgdp_get(pgdp);
  	if (pgd_none(pgd))
  		goto out;
 =20
 -	p4d =3D p4dp_get(p4d_offset(&pgd, hva));
 +	p4dp =3D p4d_offset_lockless(pgdp, pgd, hva);
 +	p4d =3D p4dp_get(p4dp);
  	if (p4d_none(p4d) || !p4d_present(p4d))
  		goto out;
 =20
 -	pud =3D pudp_get(pud_offset(&p4d, hva));
 +	pudp =3D pud_offset_lockless(p4dp, p4d, hva);
 +	pud =3D pudp_get(pudp);
  	if (pud_none(pud) || !pud_present(pud))
  		goto out;
 =20
@@@ -489,8 -470,7 +473,8 @@@
  		goto out;
  	}
 =20
 -	pmd =3D pmdp_get(pmd_offset(&pud, hva));
 +	pmdp =3D pmd_offset_lockless(pudp, pud, hva);
 +	pmd =3D pmdp_get(pmdp);
  	if (pmd_none(pmd) || !pmd_present(pmd))
  		goto out;
 =20
@@@ -590,6 -570,12 +574,12 @@@ static bool kvm_riscv_mmu_dirty_log_wri
  			break;
  		}
 =20
+ 		/* Let the slow path handle host-side write protection and CoW. */
+ 		if (!(pte_val(old_pte) & KVM_GSTAGE_PTE_HOST_WRITABLE)) {
+ 			ret =3D false;
+ 			break;
+ 		}
+=20
  		if (!dirty_marked) {
  			mark_page_dirty_in_slot(kvm, memslot, gfn);
  			dirty_marked =3D true;
@@@ -634,6 -620,7 +624,7 @@@ int kvm_riscv_mmu_map(struct kvm_vcpu *
  	bool is_hugetlb;
  	bool unused =3D false;
  	bool writable;
+ 	bool host_writable;
  	unsigned int vma_pageshift;
  	gfn_t gfn =3D gpa >> PAGE_SHIFT;
  	struct vm_area_struct *vma;
@@@ -718,6 -705,8 +709,8 @@@
  	if (is_error_noslot_pfn(hfn))
  		return -EFAULT;
 =20
+ 	host_writable =3D writable;
+=20
  	/*
  	 * If logging is active then we allow writable pages only
  	 * for write faults.
@@@ -743,10 -732,12 +736,12 @@@
  	if (writable) {
  		mark_page_dirty_in_slot(kvm, memslot, gfn);
  		ret =3D kvm_riscv_gstage_map_page(&gstage, pcache, gpa, hfn << PAGE_SHI=
FT,
- 						vma_pagesize, false, true, out_map);
+ 						vma_pagesize, false, true, host_writable,
+ 						out_map);
  	} else {
  		ret =3D kvm_riscv_gstage_map_page(&gstage, pcache, gpa, hfn << PAGE_SHI=
FT,
- 						vma_pagesize, true, true, out_map);
+ 						vma_pagesize, true, true, host_writable,
+ 						out_map);
  	}
 =20
  	if (ret)
@@@ -754,7 -745,7 +749,7 @@@
 =20
  out_unlock:
  	kvm_release_faultin_page(kvm, page,
- 				 unused || (ret && ret !=3D -EEXIST), writable);
+ 				 unused || (ret && ret !=3D -EEXIST), host_writable);
  	write_unlock(&kvm->mmu_lock);
  	return ret;
  }
@@@ -809,17 -800,18 +804,18 @@@ long kvm_arch_vcpu_pre_fault_memory(str
  int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
  {
  	struct page *pgd_page;
+ 	int order =3D get_order(kvm_riscv_gstage_pgd_size);
 =20
  	if (kvm->arch.pgd !=3D NULL) {
  		kvm_err("kvm_arch already initialized?\n");
  		return -EINVAL;
  	}
 =20
- 	pgd_page =3D alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO,
- 			       get_order(kvm_riscv_gstage_pgd_size));
+ 	pgd_page =3D alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO, order);
  	if (!pgd_page)
  		return -ENOMEM;
  	kvm->arch.pgd =3D page_to_virt(pgd_page);
+ 	kvm_account_pgtable_pages(kvm->arch.pgd, 1 << order);
  	kvm->arch.pgd_phys =3D page_to_phys(pgd_page);
  	kvm->arch.pgd_levels =3D kvm_riscv_gstage_max_pgd_levels;
  	kvm->arch.pgd_split_page_cache.gfp_zero =3D __GFP_ZERO;
@@@ -827,28 -819,38 +823,38 @@@
  	return 0;
  }
 =20
+ static void kvm_riscv_mmu_free_pgd_rcu(struct rcu_head *head)
+ {
+ 	struct page *page =3D container_of(head, struct page, rcu_head);
+ 	int order =3D get_order(kvm_riscv_gstage_pgd_size);
+=20
+ 	kvm_account_pgtable_pages(page_to_virt(page), -(1 << order));
+ 	__free_pages(page, order);
+ }
+=20
  void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
  {
  	struct kvm_gstage gstage;
  	void *pgd =3D NULL;
- 	bool flush =3D false;
 =20
  	write_lock(&kvm->mmu_lock);
  	if (kvm->arch.pgd) {
  		kvm_riscv_gstage_init(&gstage, kvm);
- 		flush =3D kvm_riscv_gstage_unmap_all(&gstage);
+ 		gstage.flush_tlbs =3D kvm_flush_remote_tlbs;
+ 		gstage.yield =3D riscv_mmu_resched_rwlock_write;
  		pgd =3D READ_ONCE(kvm->arch.pgd);
- 		kvm->arch.pgd =3D NULL;
+ 		/*
+ 		 * Keep pgd_levels unchanged for lockless walkers that already
+ 		 * observed the old root.
+ 		 */
+ 		WRITE_ONCE(kvm->arch.pgd, NULL);
  		kvm->arch.pgd_phys =3D 0;
- 		kvm->arch.pgd_levels =3D 0;
+ 		kvm_riscv_gstage_unmap_all(&gstage, true);
  	}
  	write_unlock(&kvm->mmu_lock);
 =20
- 	if (flush)
- 		kvm_flush_remote_tlbs(kvm);
-=20
  	if (pgd)
- 		free_pages((unsigned long)pgd, get_order(kvm_riscv_gstage_pgd_size));
+ 		call_rcu(&virt_to_page(pgd)->rcu_head, kvm_riscv_mmu_free_pgd_rcu);
  }
 =20
  void kvm_riscv_mmu_update_hgatp(struct kvm_vcpu *vcpu)

--5xJGH6nsEzwig9pG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZcLkACgkQJNaLcl1U
h9CirQf/ZwTQsjv2g/GrPvfcu2Lz+yajwODqd3zo1k5oxkjz5SM2nDJ9F1VfV4Uf
TPsqtyXsZqd3lq/Uayl/GIPOJVhws0VF6MJv8hgqDjcx35ZDP641ieIWiuZNYs2C
YUMyfS9d1+/HJvrC8MJtpVEHTfVo7sKzt2Y9gb+StS5/bKUl7JPJngRwwcA3Vn2z
pBfWCSWl/tzMnODfBjQPXE3HFIUDvlQF0Invhfvk+Gb/0G+AXjMQv5zWyXE639eO
xx2sCyTpJbELIbMFBcY8IaltOlvHuMhEVAlzKOdLED2fwXtGj159Zhaunlhe0hJR
cBQfxfO3VU8n+S+Br4WEY57WQYiiMA==
=qGLV
-----END PGP SIGNATURE-----

--5xJGH6nsEzwig9pG--
