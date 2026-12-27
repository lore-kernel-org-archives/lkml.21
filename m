Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798399991;
	b=u+QQmwJOpokf9uvMj8wk+KNzxdFnbRNJQSPVj9RMbSAbzKz0JwlykTygAlXd1NeR46kj
	 98DtosWNdjtsq4JM1h2nEpjSC1UiG5GzvUTB8Ox1Xka5QvWcYRlqpsVHc0zJtOMsZBf7B
	 OSLWqoiAmKJXcqXxqKOGxGAvb6Hw1zFMP1NB6bk6PcnFS1tXYDiRz7RV74OKMZWb2cJjJ
	 j6H7QSHx9JdlW3dWKt1Da5USn0tyCQ9kwtYTrdaV67Ue8nJv6JfGEOgvYTguyBSazwx3f
	 txpho0hgDOHKi6oxFnYt/OGqKt2ODKEyRmQfcJGV+wrup3a8CWEhffiZycLsMFgOo9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399991;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=HUOmfzZ4WbUkTg7cuc1zU0c9IEmcvwDnhLbRaBptw0Y=;
	b=f0K+t7rr5H7c/AURXCvTUzwjl9hdEa8p1L7Cb7x1LVuaEs6R5ZPk6DgiZl74kZaBh37T
	 Xa74ffY0kf465ZpDWk/pq53Se7EU7jnkMmCVVf97efjSyJ2VYYvWjbZRitMhvuTZBEVRX
	 qcdYpaMnHDQ5GAcgLrGVIcaB2RVWDoW/dbKbRftnyvtVa+Sa8brQBkCq36/uUNAfjrM3l
	 KhXEIifDZ9CptFGleZVuLRnt/y7/ZscHDeATDgX8j7Cz5CpVczMzXj44iRSKBAhvlZb1h
	 kT8KDQmpysgLRejX/OIe7Uj19YZR8sDYBMS/1CmJ9xFZF4NvW+1DthxlkMascKVxsEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=kJyfhDPB;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8BE606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C8BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=kJyfhDPB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=HUOmfzZ4WbUkTg7cuc1zU0c9IEmcvwDnhLbRaBptw0Y=;
  b=kJyfhDPBa6+bZta2JjO72ycGyT2kZqoeNTPMCooqZN1I1JUZd8L8uC9X
   esBuFgxTGtUZbiDDn1p41qRwWIFOoIj4hfncj8Z8ABlLUpCSk5xDTP7YC
   cAnCTuE2v7bP5t+EfEsxSzpu1waWcldfyFrBGSimowjq+wspQwttIdD/+
   0=;
X-CSE-ConnectionGUID: mvYB+HI2RFq47a4p5o5Ksg==
X-CSE-MsgGUID: jY6XTzTEQBe8fumqZt9IIg==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,130,1794870000"; 
   d="scan'208";a="312030940"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 20:33:08 +0100
Date: Sun, 27 Dec 2026 20:33:08 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Sascha Bischoff <Sascha.Bischoff@arm.com>
cc: Jonathan Cameron <jonathan.cameron@huawei.com>, 
    Marc Zyngier <maz@kernel.org>, linux-kernel@vger.kernel.org
Subject: arch/arm64/kvm/vgic/vgic-v5.c:240:1-20: vgic_v5_set_ppi_dvi() asserts
 &irq->irq_lock is held but lacks __must_hold(&irq->irq_lock) or
 __must_hold_shared(&irq->irq_lock); check prototype (fwd)
Message-ID: <3b69aad3-93d4-1e23-1d97-1635da123032@inria.fr>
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

Using __must_held allows clang to check callsites.

julia

---------- Forwarded message ----------
Date: Sun, 27 Dec 2026 20:19:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: arch/arm64/kvm/vgic/vgic-v5.c:240:1-20: vgic_v5_set_ppi_dvi() asserts
    &irq->irq_lock is held but lacks __must_hold(&irq->irq_lock) or
    __must_hold_shared(&irq->irq_lock); check prototype

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Sascha Bischoff <Sascha.Bischoff@arm.com>
CC: Marc Zyngier <maz@kernel.org>
CC: Jonathan Cameron <jonathan.cameron@huawei.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 9491c63b6cd7bdae97cd29c7c6bf400adbd3578f KVM: arm64: gic-v5: Enlighten arch timer for GICv5
date:   9 months ago
:::::: branch date: 3 days ago
:::::: commit date: 9 months ago
config: arm64-randconfig-r2111-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227201010.tWfpiVPp-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9491c63b6cd7 ("KVM: arm64: gic-v5: Enlighten arch timer for GICv5")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227201010.tWfpiVPp-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/arm64/kvm/vgic/vgic-v5.c:240:1-20: vgic_v5_set_ppi_dvi() asserts &irq->irq_lock is held but lacks __must_hold(&irq->irq_lock) or __must_hold_shared(&irq->irq_lock); check prototype

vim +240 arch/arm64/kvm/vgic/vgic-v5.c

4d591252bacb2d0 Sascha Bischoff 2026-03-19  231
5a98d0e17e59210 Sascha Bischoff 2026-03-19  232  /*
5a98d0e17e59210 Sascha Bischoff 2026-03-19  233   * Sets/clears the corresponding bit in the ICH_PPI_DVIR register.
5a98d0e17e59210 Sascha Bischoff 2026-03-19  234   */
9491c63b6cd7bda Sascha Bischoff 2026-03-19  235  void vgic_v5_set_ppi_dvi(struct kvm_vcpu *vcpu, struct vgic_irq *irq, bool dvi)
5a98d0e17e59210 Sascha Bischoff 2026-03-19  236  {
5a98d0e17e59210 Sascha Bischoff 2026-03-19  237  	struct vgic_v5_cpu_if *cpu_if = &vcpu->arch.vgic_cpu.vgic_v5;
5a98d0e17e59210 Sascha Bischoff 2026-03-19  238  	u32 ppi;
5a98d0e17e59210 Sascha Bischoff 2026-03-19  239
5a98d0e17e59210 Sascha Bischoff 2026-03-19 @240  	lockdep_assert_held(&irq->irq_lock);
5a98d0e17e59210 Sascha Bischoff 2026-03-19  241
5a98d0e17e59210 Sascha Bischoff 2026-03-19  242  	ppi = vgic_v5_get_hwirq_id(irq->intid);
5a98d0e17e59210 Sascha Bischoff 2026-03-19  243  	__assign_bit(ppi, cpu_if->vgic_ppi_dvir, dvi);
5a98d0e17e59210 Sascha Bischoff 2026-03-19  244  }
5a98d0e17e59210 Sascha Bischoff 2026-03-19  245

:::::: The code at line 240 was first introduced by commit
:::::: 5a98d0e17e59210b400734f2359c4453aab3af21 KVM: arm64: gic-v5: Implement direct injection of PPIs

:::::: TO: Sascha Bischoff <Sascha.Bischoff@arm.com>
:::::: CC: Marc Zyngier <maz@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
