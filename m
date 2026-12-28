Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475825;
	b=pTgXAZLBfv+DwChhCTOVz7MDZBTFAucWaZXp0HgoozA6WbV59bMvSuFV/GoS12l+uF8x
	 I7zUEq3vTlOhuI4jUSnkWNOiyeSUmCO+V8/iq+GNISfHZ8TfbGiUocvunDtikuDCkOzcm
	 JteA/jlf09aC3rm/OjHCYR4RpVut3yGAr4eU6asZawSHvJDIxabvRn07YmGPAj5ZSNN1A
	 Yr9Ovy7NExG5bcrXtS6Zj6yCRLI8trW13sB27JGwU+ZIhqGnyK+cjsz+Y24dku64zl6Oj
	 1tmbxbfCLmxulSAODTxeohNPp/k/QwxO/XcChhT4x2uyeYXPJJaWhlboBfD/dDqZE2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475825;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=Fpk8Yv0ywzlSITiwb7euXooBCJ6R5jIGs5u8rll/vzU=;
	b=souHloVhFHQHAGGMuG9BfTqQyULj7QDiCMttU1bAKE0KSrPmONn1RFRP8A+jJ/dxz52I
	 WmY8b9dMoDJdhKKqnhuKumgMrobQrUMgsZW5liDsW/vIGIpUhoU9/zAVwDbbtD2XR0IFG
	 mxo4dFTHppCBuMnF0Tp51zFsoEX5MIl+UXnJ8JFcgE3nfFg9phnigxqMtLfTuFGrKZZ4k
	 OLI4gGudr8fYFHshhBlrp+n+bzyoGTNjEImnaHp6v1fPmP/k3ld8sBDAcQD7F4ns8UGCt
	 AoSkHKns/eqiUpppT+X5ETxL9Fbu0tw/dvEbom7CKHhrxDbXK6aEdKNQofhxIl5dALg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=SSW+Cnq7;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE164606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE164606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=SSW+Cnq7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Fpk8Yv0ywzlSITiwb7euXooBCJ6R5jIGs5u8rll/vzU=;
  b=SSW+Cnq7K2ugAX1vyJ/8hz4L7u2LOjxKPbQCDCcKLb4xUH7kX8hJfvWj
   zbrkjgqUQ8tMRXKxc3aRnHRkm3g/KzjvPsWGMveBg1lOc7P9GjKLC+vkn
   8srAEEIq99mk0YICKDQdjhc3X+x9/jRT9W1ivuhbcQojA6wpLHdlHISM1
   g=;
X-CSE-ConnectionGUID: CGC9KkxITCeHj94irEO6rw==
X-CSE-MsgGUID: iMTuuMNfQNKEkvO5N30V2A==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,132,1794870000"; 
   d="scan'208";a="166637941"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 17:37:02 +0100
Date: Mon, 28 Dec 2026 17:37:01 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Sascha Bischoff <Sascha.Bischoff@arm.com>
cc: Marc Zyngier <maz@kernel.org>, linux-kernel@vger.kernel.org
Subject: arch/arm64/kvm/vgic/vgic-v5.c:330:1-20: vgic_v5_irs_set_up_vpe()
 asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock)
 or __must_hold_shared(&vgic_v5_irs_lock) (fwd)
Message-ID: <0da64c5e-22aa-df6e-67d6-55bd27099a5c@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold allows clang to check callers.

julia

---------- Forwarded message ----------
Date: Sun, 27 Dec 2026 22:10:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: arch/arm64/kvm/vgic/vgic-v5.c:330:1-20: vgic_v5_irs_set_up_vpe()
    asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock)
    or __must_hold_shared(&vgic_v5_irs_lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Sascha Bischoff <Sascha.Bischoff@arm.com>
CC: Marc Zyngier <maz@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: d749533c006d4e6bd4413a8c99768cdd4f4e706d KVM: arm64: gic-v5: Implement VPE IRS MMIO Ops
date:   3 months ago
:::::: branch date: 3 days ago
:::::: commit date: 3 months ago
config: arm64-randconfig-r2111-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227220657.2XuULUJ3-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d749533c006d ("KVM: arm64: gic-v5: Implement VPE IRS MMIO Ops")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227220657.2XuULUJ3-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   arch/arm64/kvm/vgic/vgic-v5.c:220:1-20: vgic_v5_irs_write_vm_mmio_reg() asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock) or __must_hold_shared(&vgic_v5_irs_lock)
>> arch/arm64/kvm/vgic/vgic-v5.c:330:1-20: vgic_v5_irs_set_up_vpe() asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock) or __must_hold_shared(&vgic_v5_irs_lock)
   arch/arm64/kvm/vgic/vgic-v5.c:721:1-20: vgic_v5_set_ppi_dvi() asserts &irq->irq_lock is held but lacks __must_hold(&irq->irq_lock) or __must_hold_shared(&irq->irq_lock); check prototype

vim +330 arch/arm64/kvm/vgic/vgic-v5.c

884d518cef62c5f Sascha Bischoff 2026-09-04  322
d749533c006d4e6 Sascha Bischoff 2026-09-04  323  static int vgic_v5_irs_set_up_vpe(u16 vm_id, u16 vpe_id,
d749533c006d4e6 Sascha Bischoff 2026-09-04  324  				  irq_hw_number_t db_hwirq)
d749533c006d4e6 Sascha Bischoff 2026-09-04  325  {
d749533c006d4e6 Sascha Bischoff 2026-09-04  326  	u64 vmap_vper, dbr, selr;
d749533c006d4e6 Sascha Bischoff 2026-09-04  327  	u32 statusr, cr0;
d749533c006d4e6 Sascha Bischoff 2026-09-04  328  	int ret;
d749533c006d4e6 Sascha Bischoff 2026-09-04  329
d749533c006d4e6 Sascha Bischoff 2026-09-04 @330  	lockdep_assert_held(&vgic_v5_irs_lock);
d749533c006d4e6 Sascha Bischoff 2026-09-04  331
d749533c006d4e6 Sascha Bischoff 2026-09-04  332  	/* Make sure that we are idle to begin with */
d749533c006d4e6 Sascha Bischoff 2026-09-04  333  	ret = vgic_v5_irs_wait_for_vm_op();
d749533c006d4e6 Sascha Bischoff 2026-09-04  334  	if (ret)
d749533c006d4e6 Sascha Bischoff 2026-09-04  335  		return ret;
d749533c006d4e6 Sascha Bischoff 2026-09-04  336
d749533c006d4e6 Sascha Bischoff 2026-09-04  337  	/* Mark the VPE as valid */
d749533c006d4e6 Sascha Bischoff 2026-09-04  338  	vmap_vper = FIELD_PREP(GICV5_IRS_VMAP_VPER_VPE_ID, vpe_id) |
d749533c006d4e6 Sascha Bischoff 2026-09-04  339  		    FIELD_PREP(GICV5_IRS_VMAP_VPER_VM_ID, vm_id) |
d749533c006d4e6 Sascha Bischoff 2026-09-04  340  		    GICV5_IRS_VMAP_VPER_M;
d749533c006d4e6 Sascha Bischoff 2026-09-04  341  	irs_writeq_relaxed(vmap_vper, GICV5_IRS_VMAP_VPER);
d749533c006d4e6 Sascha Bischoff 2026-09-04  342
d749533c006d4e6 Sascha Bischoff 2026-09-04  343  	/* Wait for the VPE to be marked valid in the VPET */
d749533c006d4e6 Sascha Bischoff 2026-09-04  344  	ret = vgic_v5_irs_wait_for_vm_op();
d749533c006d4e6 Sascha Bischoff 2026-09-04  345  	if (ret)
d749533c006d4e6 Sascha Bischoff 2026-09-04  346  		return ret;
d749533c006d4e6 Sascha Bischoff 2026-09-04  347
d749533c006d4e6 Sascha Bischoff 2026-09-04  348  	selr = FIELD_PREP(GICV5_IRS_VPE_SELR_VPE_ID, vpe_id) |
d749533c006d4e6 Sascha Bischoff 2026-09-04  349  	       FIELD_PREP(GICV5_IRS_VPE_SELR_VM_ID, vm_id) |
d749533c006d4e6 Sascha Bischoff 2026-09-04  350  	       GICV5_IRS_VPE_SELR_S;
d749533c006d4e6 Sascha Bischoff 2026-09-04  351  	irs_writeq_relaxed(selr, GICV5_IRS_VPE_SELR);
d749533c006d4e6 Sascha Bischoff 2026-09-04  352
d749533c006d4e6 Sascha Bischoff 2026-09-04  353  	ret = vgic_v5_irs_wait_for_vpe_op();
d749533c006d4e6 Sascha Bischoff 2026-09-04  354  	if (ret)
d749533c006d4e6 Sascha Bischoff 2026-09-04  355  		return ret;
d749533c006d4e6 Sascha Bischoff 2026-09-04  356
d749533c006d4e6 Sascha Bischoff 2026-09-04  357  	statusr = irs_readl_relaxed(GICV5_IRS_VPE_STATUSR);
d749533c006d4e6 Sascha Bischoff 2026-09-04  358  	if (!FIELD_GET(GICV5_IRS_VPE_STATUSR_V, statusr))
d749533c006d4e6 Sascha Bischoff 2026-09-04  359  		return -EINVAL;
d749533c006d4e6 Sascha Bischoff 2026-09-04  360
d749533c006d4e6 Sascha Bischoff 2026-09-04  361  	/* Set targeted only routing (disable 1ofN vPE selection) */
d749533c006d4e6 Sascha Bischoff 2026-09-04  362  	cr0 = GICV5_IRS_VPE_CR0_DPS;
d749533c006d4e6 Sascha Bischoff 2026-09-04  363  	irs_writel_relaxed(cr0, GICV5_IRS_VPE_CR0);
d749533c006d4e6 Sascha Bischoff 2026-09-04  364
d749533c006d4e6 Sascha Bischoff 2026-09-04  365  	ret = vgic_v5_irs_wait_for_vpe_op();
d749533c006d4e6 Sascha Bischoff 2026-09-04  366  	if (ret)
d749533c006d4e6 Sascha Bischoff 2026-09-04  367  		return ret;
d749533c006d4e6 Sascha Bischoff 2026-09-04  368
d749533c006d4e6 Sascha Bischoff 2026-09-04  369  	/*
d749533c006d4e6 Sascha Bischoff 2026-09-04  370  	 * The VPE has not yet run. Therefore, make sure that all interrupts
d749533c006d4e6 Sascha Bischoff 2026-09-04  371  	 * will generate a doorbell.
d749533c006d4e6 Sascha Bischoff 2026-09-04  372  	 */
d749533c006d4e6 Sascha Bischoff 2026-09-04  373  	dbr = FIELD_PREP(GICV5_IRS_VPE_DBR_INTID, db_hwirq) |
d749533c006d4e6 Sascha Bischoff 2026-09-04  374  	      GICV5_IRS_VPE_DBR_DBV;
d749533c006d4e6 Sascha Bischoff 2026-09-04  375  	irs_writeq_relaxed(dbr, GICV5_IRS_VPE_DBR);
d749533c006d4e6 Sascha Bischoff 2026-09-04  376
d749533c006d4e6 Sascha Bischoff 2026-09-04  377  	ret = vgic_v5_irs_wait_for_vpe_op();
d749533c006d4e6 Sascha Bischoff 2026-09-04  378  	if (ret)
d749533c006d4e6 Sascha Bischoff 2026-09-04  379  		return ret;
d749533c006d4e6 Sascha Bischoff 2026-09-04  380
d749533c006d4e6 Sascha Bischoff 2026-09-04  381  	return 0;
d749533c006d4e6 Sascha Bischoff 2026-09-04  382  }
d749533c006d4e6 Sascha Bischoff 2026-09-04  383

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
