Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100496;
	b=nlz2QyceGd2LCCErvZVUT8NM1TIkCOYVfobiwJjeGUkhakIx8oQAjum3LUNw9lxVx6Cu
	 cbX/GOtTfYYWlgVJuWX1IWHjtozTbb87XV6Eu7kbqDFzuaOftqtAHikF6caxGAh9lxNVq
	 UCb2TjEHISTP2fUDQi72K3R+0Pr2ymAJvWqdV7VyV2MqFTbb9lwo4kxVc0BGjSEbDyUQy
	 aNEtHZxNjSDEAr53DdqVbKvaQIVp7vuofF9TkegNSIT0sLBmrUkfKOOMpeIzB6wmzAg6v
	 9ZPLkRdRPNeGwLu62pIHtMrDrSerAWFk2qYo/S46iotpHxlAbpnrijynptEGCbWFwtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100496;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Qv/e4ODqbepkgtTHyCUE8XxP0KxtrHyJKbZQCSfDieI=;
	b=atgxUFdZBYvHgVxaR524K6VUIUFj66xOFV2sLOPqfgJAK/hS3iX4UZy3FoSdjNALTN4N
	 lAyMvA9HxRXUB1qGtaCHTyK5eNXRpblieF/wXRokl4KSBVhh8mAOYUeHx8L3bnG5za+P8
	 wgA5dJVYMAvyi6ocNdMbxHBi0uCh0p8E8nSOKSTZ5aWMT11oCbDZdbqAte4PrvhUEbcsi
	 g6eQKgq10O05COSiouO/x1tzdk+k9KzCFcO433WlXwBM02Yu2mQeOOJlkit+9q+KqluHv
	 zQnQFQj0rXXmph10emX12rs1L8TLm0TH9tiZMul45w8XtVfKbVo2HI42TnPSmIVkuzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ebP/3JPm";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23781606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23781606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ebP/3JPm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797100497; x=1828636497;
  h=date:from:to:cc:subject:message-id;
  bh=uXwILiElqvis/RTW1zGYEb2b2TAlwG3jz2qZX4ySLfk=;
  b=ebP/3JPmMruxy8/5C7rEqrZJdEZ+6b2XVDjeV2Fcs7Y3fF833cUrYxEI
   gXl/Npyds8N+vttdZrwvRSlP9JWFWwDRgnuHQRvk0PCdBPutiPT4b9jvl
   3TZWExgcJ3WcbyphYQE4XCdMbCmcoSWhqip+xs2SIvq+rQRKgUmk1qwH7
   eTS/QcgZDoTc6PRaGqr7y63Wachl2T9INmh0uq6ouQK0NVLldDCxihI+6
   Z1GDVjbvqEjestJM0dyYK2tSu2a9F0UG/YJUg3X45kja/5nvl1C/IDpzT
   rbbTPyq6kStfq5CaUISgc81gdqqn92Y5THWRgxjEYBOn1DM+d4D1mrAki
   w==;
X-CSE-ConnectionGUID: hHHxVUEiSlaPta9sE80jxw==
X-CSE-MsgGUID: 4zMFZaSISFqzFEJBkrQrrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="502450"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="502450"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:34:56 -0800
X-CSE-ConnectionGUID: S+BWCTs+So+d0AZBjExOfQ==
X-CSE-MsgGUID: 6DoJh8HmSAGDcaiBT9vRSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="17814559"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 12 Dec 2026 10:34:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcRvn-000000002DF-2pjT;
	Sat, 12 Dec 2026 18:34:51 +0000
Date: Sat, 12 Dec 2026 19:34:21 +0100
From: kernel test robot <lkp@intel.com>
To: Dale Farnsworth <dale@farnsworth.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Hans Verkuil <hverkuil@kernel.org>, Benoit Parrot <bparrot@ti.com>,
 Sukrut Bellary <sbellary@baylibre.com>,
 Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
Subject: drivers/media/platform/ti/vpe/vip.c:353:24: sparse: sparse:
 symbol 'notifier_to_vip_port' was not declared. Should it be static?
Message-ID: <20261212193204.9m4Z5hBl-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   368c8aaaef5e76664339c54d364cd65e0a1970b0
commit: fc2873aa4a21355593b55eb49ff534d31f81c584 media: ti: vpe: Add the VIP driver
date:   11 months ago
config: riscv-randconfig-r2310-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212193204.9m4Z5hBl-lkp@intel.com/config)
compiler: riscv32-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212193204.9m4Z5hBl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fc2873aa4a21 ("media: ti: vpe: Add the VIP driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212193204.9m4Z5hBl-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/platform/ti/vpe/vip.c:353:24: sparse: sparse: symbol 'notifier_to_vip_port' was not declared. Should it be static?

vim +/notifier_to_vip_port +353 drivers/media/platform/ti/vpe/vip.c

   352	
 > 353	inline struct vip_port *notifier_to_vip_port(struct v4l2_async_notifier *n)
   354	{
   355		return container_of(n, struct vip_port, notifier);
   356	}
   357	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
