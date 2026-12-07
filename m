Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605112;
	b=JizBjJ7tqG9JVG7MS1zqsV6ps2XSC9a4fBI662PBos74y1cvAmfu7lymKLfXOBLK710o
	 HQEDL1VJgsxQ0ftDtqxrGfO2XYl6msojsFmN/xTiujHSRS816dkg+ZerV6y1VLXKEM+d5
	 QK9c02mX09hJNEoS7kaq22/vpnM7RvqQpCMHQcu2VdhDdKrgBSvpv1J7jWB6mx0FAP7tT
	 NsEZvm05212icMHvaR5BTjFGUQp2tTA8LIArtsy1Yme1oZX2DFUqXWpdjWoOhTGVUgIVZ
	 I3M4nlaihjBCok56Rchcn8A6/Kr690px+L/980ZR9pzcz5Wl7ntvQ81YS5A1KvAPcqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605112;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2snTctt5I46ium3t2hw9sd84r6YClSZkUIdQERIRVmg=;
	b=UCKj2ROE+jmaJ1HAL/ZyvZiU/tha5Rg2OtyTXEQlHQFaZDSBchonPWxP1R/RHJS1JbSE
	 1Uvs0gulvW3lvx4Pfhl5RfkU8EcoTx9a15ciknV9/ojBLm1dsDnlF0bkXw2P/9OOjLPDE
	 aq+Ha9kb3Q+DJxlNjDbR7ueQCOtgvCTpfaj6983pYrzrS1smLTKtV6llaj15TxZ97pwpb
	 R4p0VZZDgrohsUvck3TMnd3kC2BgA50a71z0TWHbEG1eSxihTX6tqHbGEvJ103A0ynBLe
	 YDFNa8lNcyrq/vZwmAr/DCyS68+IMS0lx+DcIItG1+auWBF3wDGHJ0XwhhHfKGouIcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dq0pEULD;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF79C606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF79C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dq0pEULD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796605111; x=1828141111;
  h=date:from:to:cc:subject:message-id;
  bh=2snTctt5I46ium3t2hw9sd84r6YClSZkUIdQERIRVmg=;
  b=Dq0pEULDr3+bIACA3cajmVLTuAELLBgfJ0Edmk6aHZyskalagOPnqpUr
   OVj0mlWfLT9DiPFE29rqnWzUB33WqTc6a9+dxrWMKIKz3BClPsEp7RxJG
   Hl9bFSoFLbKBcBi/XcEjCr2G26hmmYUNiodQZCN8t9TBoD88XHsuwedd5
   49AoYHBk/8xSW/5noxjSrEp4E3cAcAoFXGWb5Vb30xLBymdeqHzbx2WrB
   14vVhGGCmkWlwY8ZKQbBhCb8ree0ypYiIgSyFD6qgKmuehOdxoLLlkN/A
   WNdXIDqfDxS23YPDEA6lNuDtuZYtsKNa4azPFZ9y+YCmB0cctEeTclwme
   g==;
X-CSE-ConnectionGUID: pcy7c/NnQcqNcXqk5AzllQ==
X-CSE-MsgGUID: iOM9UIWNT2aeDBYbrFrbtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5523922"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5523922"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 16:58:31 -0800
X-CSE-ConnectionGUID: C0WnZyP1ReWng/JxgPzijg==
X-CSE-MsgGUID: iMczlEHyR5W3FYQODIy/2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16337761"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 06 Dec 2026 16:58:29 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaN3i-000000005Lg-2u0J;
	Mon, 07 Dec 2026 00:58:26 +0000
Date: Mon, 07 Dec 2026 01:57:34 +0100
From: kernel test robot <lkp@intel.com>
To: David Woodhouse <dwmw@amazon.co.uk>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 x86@kernel.org, Thomas Gleixner <tglx@kernel.org>
Subject: [tip:timers/core 34/53]
 timekeeping.c:(.text.__timekeeping_advance.constprop.22+0x56c): undefined
 reference to `__udivdi3'
Message-ID: <20261207015520.ErJE3cmb-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers/core
head:   180049f0866c8ccafbbfef17176c955bb2de7142
commit: 740289e8596538a6b24ffca848bc4c997fa8bb71 [34/53] timekeeping: Reinstate proportional correction of ntp_error
config: powerpc-randconfig-2000-20261206 (https://download.01.org/0day-ci/archive/20261207/20261207015520.ErJE3cmb-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207015520.ErJE3cmb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207015520.ErJE3cmb-lkp@intel.com/

All errors (new ones prefixed by >>):

   powerpc-linux-ld: powerpc-linux-ld: DWARF error: could not find abbrev number 13657
   kernel/time/timekeeping.o: in function `__timekeeping_advance.constprop.22':
>> timekeeping.c:(.text.__timekeeping_advance.constprop.22+0x56c): undefined reference to `__udivdi3'
>> powerpc-linux-ld: timekeeping.c:(.text.__timekeeping_advance.constprop.22+0xf90): undefined reference to `__udivdi3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
