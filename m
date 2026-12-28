Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475877;
	b=UZQsMsGm+IEuKb8G+DbQy9NmKnscJ+5VEDS9j+7xReBPrjtqBjZKA6jQH5CzD9HJaOSt
	 h0jOlornv/U59A7tB1dcCVfO457iTenhelIuBAksGj+DWEmvprDlindHzeBorKkagzFWI
	 6nFNnmKKs/X1mxvvPd58ahM+wzeo9mgp9zD6r0dD/ZHuQsdEs4mXwB8vAHeBJuSMXibTZ
	 wY9ion9wrYZny/6GYgv/Y0NKLsNw0uj8vFW/ulJTfxh/OgtR5KftX2FiqaCpTkubyhpC/
	 9/7j/dKxXcAfiBL9dR/NLXKKrti9ZFs35NGH4gPZQtrM8agFY6nikDVitcARqdvQm9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475877;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=32GIq4F+hJQdj5F0FIMqeYwejyn9hrFVc4+tjUi8rdc=;
	b=AIS5CqSsqVOOr580Exa+xy7fuN6ofC5q0vvLeNJJUQ30O9ZZ53iGG8T49MqOLgtM3l1w
	 pKPIUHeBBvL8XHxhQNV2Wwyv7mWsa1sVi5RNWc40RUd/0P0JRS/V607ee7L7GrSCBjVVF
	 +WHzusUvJ5TdvbcCouI1vQfmb9vGfZhsU3iMxxmLmn8QzBh+w96C/s2pOGbwUdVmg0RvI
	 W4cWthOJY6Yy4PZN3/0KE49rjf4G/WAfMpbL8SOoxhD/AxJgNJ8eiLvTm2pqF13jssp2g
	 /a8yAmRxPj1rFRAvgQTmWv0U3LFhWHBvrlmAELaznXYiyA0p0Le8x/pLRHuuXTQQXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=FpJlOF3L;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDF9606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDF9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=FpJlOF3L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=32GIq4F+hJQdj5F0FIMqeYwejyn9hrFVc4+tjUi8rdc=;
  b=FpJlOF3LSlajbi60eqpz5mmeZ+5aINcJecp38qbL3knTaJbHLZ5fsBba
   QPW7Q/jFvsK4L4HE6xom34fphv8YXu70xLQ+xitZQJjpwGaNNSUtGSM1G
   tsu1whuItRU7GzXAwaTyDlpp39Tk+p/gYAPenyeHKlXwMXzxyVVrsxXHj
   o=;
X-CSE-ConnectionGUID: vHWA3Yd6T7mntsZ4sq1nEA==
X-CSE-MsgGUID: J8WfbGT1RamE6HMZo/0y+Q==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,132,1794870000"; 
   d="scan'208";a="166637962"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 17:37:54 +0100
Date: Mon, 28 Dec 2026 17:37:53 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Sascha Bischoff <Sascha.Bischoff@arm.com>
cc: Marc Zyngier <maz@kernel.org>, linux-kernel@vger.kernel.org, 
    oe-kbuild-all@lists.linux.dev
Subject: arch/arm64/kvm/vgic/vgic-v5.c:206:1-20: vgic_v5_irs_write_vm_mmio_reg()
 asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock)
 or __must_hold_shared(&vgic_v5_irs_lock) (fwd)
Message-ID: <97bbb93f-6d7c-1c39-fa29-e0468702f167@inria.fr>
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
Date: Sun, 27 Dec 2026 21:20:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: arch/arm64/kvm/vgic/vgic-v5.c:206:1-20: vgic_v5_irs_write_vm_mmio_reg()
     asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock)
    or __must_hold_shared(&vgic_v5_irs_lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Sascha Bischoff <Sascha.Bischoff@arm.com>
CC: Marc Zyngier <maz@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 884d518cef62c5f4beb940709bf1920021b773b8 KVM: arm64: gic-v5: Implement VMT/vIST IRS MMIO Ops
date:   3 months ago
:::::: branch date: 3 days ago
:::::: commit date: 3 months ago
config: arm64-randconfig-r2111-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227210957.DvwVGn57-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 884d518cef62 ("KVM: arm64: gic-v5: Implement VMT/vIST IRS MMIO Ops")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227210957.DvwVGn57-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/arm64/kvm/vgic/vgic-v5.c:206:1-20: vgic_v5_irs_write_vm_mmio_reg() asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock) or __must_hold_shared(&vgic_v5_irs_lock)
   arch/arm64/kvm/vgic/vgic-v5.c:635:1-20: vgic_v5_set_ppi_dvi() asserts &irq->irq_lock is held but lacks __must_hold(&irq->irq_lock) or __must_hold_shared(&irq->irq_lock); check prototype

vim +206 arch/arm64/kvm/vgic/vgic-v5.c

884d518cef62c5f Sascha Bischoff 2026-09-04  201
884d518cef62c5f Sascha Bischoff 2026-09-04  202  static int vgic_v5_irs_write_vm_mmio_reg(u64 val, u32 offset)
884d518cef62c5f Sascha Bischoff 2026-09-04  203  {
884d518cef62c5f Sascha Bischoff 2026-09-04  204  	int ret;
884d518cef62c5f Sascha Bischoff 2026-09-04  205
884d518cef62c5f Sascha Bischoff 2026-09-04 @206  	lockdep_assert_held(&vgic_v5_irs_lock);
884d518cef62c5f Sascha Bischoff 2026-09-04  207
884d518cef62c5f Sascha Bischoff 2026-09-04  208  	/* Make sure that we are idle to begin with */
884d518cef62c5f Sascha Bischoff 2026-09-04  209  	ret = vgic_v5_irs_wait_for_vm_op();
884d518cef62c5f Sascha Bischoff 2026-09-04  210  	if (ret)
884d518cef62c5f Sascha Bischoff 2026-09-04  211  		return ret;
884d518cef62c5f Sascha Bischoff 2026-09-04  212
884d518cef62c5f Sascha Bischoff 2026-09-04  213  	irs_writeq_relaxed(val, offset);
884d518cef62c5f Sascha Bischoff 2026-09-04  214
884d518cef62c5f Sascha Bischoff 2026-09-04  215  	return vgic_v5_irs_wait_for_vm_op();
884d518cef62c5f Sascha Bischoff 2026-09-04  216  }
884d518cef62c5f Sascha Bischoff 2026-09-04  217

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
