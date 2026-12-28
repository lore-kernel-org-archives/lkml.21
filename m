Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452604;
	b=b721l19INWFbMkOph1V7xnQAX6CH6PIIgc1KoDZIc57xty9LOsyyUGnkdOjVoFNAVdGM
	 V41DbWKtMkJZiwzzJv2DHdz2WgfgAX+nq1rQZIJxOzAjtn3Rm9meW+FThVMWW6eO2Nw1T
	 e12vmcJO09MJBuWq2cQ/JV/3xvvP/hA9r9OK3NVgKg9Vr/Gb169du3v5fgEfNbHSiDDT/
	 xUvbZXyxjmYBHRKsZBA2r+ESenIRiler6C++9uqg3aFLZI75gGefAEt2psFnuXA91KAfS
	 Cm+JwufHsTG6NLG6Eo0MA5tyYQngEHvZ64w0iV1/SLC3YQeB4UloSh3LLzT7wyK3w7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452604;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=I6Q5EhCfv1q7Jnx7tbEgDpUdbXLVYtqXnm+4VecCIHo=;
	b=Z8hrdkOlotNJUAel6LaAND+/GcUqMTuBK6SAqEOpMqveObOlBy6R6vojcb35/GJRtKQV
	 Drjh2EAcIfjzdH1CShJseGfD2KKWZ4Gv+quy4jwr2FOo8bIFuC1vn+fXvMd/U77jUKnkx
	 OaSoScC8+iNqB3/4x11Y1UZ1xeJXemhJ7ec7faAbzOTqdbzO7CM80PeiOSkhfI8L74MrD
	 59CaBFs2WvsnicwCRVtMSaa9YBTSy7w5HyptdrnGmnIHaiyU4n1TW/U/2G25vE8O9I4sj
	 pIWlgFlJNzBPxRiGxALat+URdW8UBse3hOZY1x7awWcGF9a6TCwJ6MOtYXKApvKxzcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=ElLvrveT;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1822B606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1822B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=ElLvrveT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=I6Q5EhCfv1q7Jnx7tbEgDpUdbXLVYtqXnm+4VecCIHo=;
  b=ElLvrveTxTlwPMK+jyeFB/TCQL9loT0xNsN9K37MV/iHKlYi9YOW6NmP
   R4HHXVqIRcTy9E3cuxVUFcDuR1j7T+a/mnqceDygdfhnkWmlpf4hQC2+S
   mF1KBO/70pzyvx31zWLNbkWZcmy6hlGcj33fGDJzeH1R2B8vUNKosjzj4
   I=;
X-CSE-ConnectionGUID: Vz4qP+gDQ6Gu8/JDQVRFJg==
X-CSE-MsgGUID: BbzVVWTaSiKuupQJxdU/Cw==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,131,1794870000"; 
   d="scan'208";a="312075010"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 11:09:59 +0100
Date: Mon, 28 Dec 2026 11:09:59 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Zhenzhong Duan <zhenzhong.duan@intel.com>
cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
    Joerg Roedel <joerg.roedel@amd.com>, Yi Liu <yi.l.liu@intel.com>, 
    Kevin Tian <kevin.tian@intel.com>, Lu Baolu <baolu.lu@linux.intel.com>
Subject: drivers/iommu/intel/iommu.c:3693:1-20: domain_set_dirty_tracking()
 asserts &domain->lock is held but lacks __must_hold(&domain->lock) or
 __must_hold_shared(&domain->lock) (fwd)
Message-ID: <28691899-3848-3ff1-5ffa-37d4d49fac49@inria.fr>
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

Using __must_hold allows clang to check the call sites.

julia

---------- Forwarded message ----------
Date: Mon, 28 Dec 2026 10:38:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/iommu/intel/iommu.c:3693:1-20: domain_set_dirty_tracking()
    asserts &domain->lock is held but lacks __must_hold(&domain->lock) or
    __must_hold_shared(&domain->lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Zhenzhong Duan <zhenzhong.duan@intel.com>
CC: Joerg Roedel <joerg.roedel@amd.com>
CC: Yi Liu <yi.l.liu@intel.com>
CC: Kevin Tian <kevin.tian@intel.com>
CC: Lu Baolu <baolu.lu@linux.intel.com>

Hi Zhenzhong,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 922e2598a40f1851620144b3997aeefe066bd4de iommu/vt-d: Rename device_set_dirty_tracking() and pass dmar_domain pointer
date:   9 months ago
:::::: branch date: 4 days ago
:::::: commit date: 9 months ago
config: i386-randconfig-2104-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228103747.VToMWwIl-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 922e2598a40f ("iommu/vt-d: Rename device_set_dirty_tracking() and pass dmar_domain pointer")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261228103747.VToMWwIl-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/iommu/intel/iommu.c:3160:1-19: domain_support_force_snooping() asserts &domain->lock is held but lacks __must_hold(&domain->lock)
>> drivers/iommu/intel/iommu.c:3693:1-20: domain_set_dirty_tracking() asserts &domain->lock is held but lacks __must_hold(&domain->lock) or __must_hold_shared(&domain->lock)
   drivers/iommu/intel/iommu.c:1105:1-19: copied_context_tear_down() asserts &iommu->lock is held but lacks __must_hold(&iommu->lock)

vim +3693 drivers/iommu/intel/iommu.c

55243393b06ced Yi Liu         2023-08-18  3686
922e2598a40f18 Zhenzhong Duan 2026-04-02  3687  /* Set dirty tracking for the devices that the domain has been attached. */
922e2598a40f18 Zhenzhong Duan 2026-04-02  3688  static int domain_set_dirty_tracking(struct dmar_domain *domain, bool enable)
0c7f2497b39da4 Yi Liu         2024-02-19  3689  {
0c7f2497b39da4 Yi Liu         2024-02-19  3690  	struct device_domain_info *info;
0c7f2497b39da4 Yi Liu         2024-02-19  3691  	int ret = 0;
0c7f2497b39da4 Yi Liu         2024-02-19  3692
922e2598a40f18 Zhenzhong Duan 2026-04-02 @3693  	lockdep_assert_held(&domain->lock);
922e2598a40f18 Zhenzhong Duan 2026-04-02  3694
922e2598a40f18 Zhenzhong Duan 2026-04-02  3695  	list_for_each_entry(info, &domain->devices, link) {
0c7f2497b39da4 Yi Liu         2024-02-19  3696  		ret = intel_pasid_setup_dirty_tracking(info->iommu, info->dev,
0c7f2497b39da4 Yi Liu         2024-02-19  3697  						       IOMMU_NO_PASID, enable);
0c7f2497b39da4 Yi Liu         2024-02-19  3698  		if (ret)
0c7f2497b39da4 Yi Liu         2024-02-19  3699  			break;
0c7f2497b39da4 Yi Liu         2024-02-19  3700  	}
0c7f2497b39da4 Yi Liu         2024-02-19  3701
0c7f2497b39da4 Yi Liu         2024-02-19  3702  	return ret;
0c7f2497b39da4 Yi Liu         2024-02-19  3703  }
0c7f2497b39da4 Yi Liu         2024-02-19  3704

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
