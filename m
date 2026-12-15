Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346705;
	b=uOfLODnQVSKdbT2Jq16W6pTUZUDED6v3DEhHMTWG/TfZZt/WuDOqxgZUB1ezODXuKrxR
	 N3PBGscfIapofTnEO648A61CyRhzR5OUC/3CE793M7CGCzMTPg6hqMI7rfDOVQVFLspvG
	 ahINvAPbxQr1/DY4bo8KPLBGSk6YuOAjFuAVNwc6Z6ichTCaCpBtCEKTHop/wY+PkPOZZ
	 IET4mjP644aDxh4vWMSwgJkQISg10B5V/5n0WZxXt4Izaq/L3EfM0Rqvbu2Ei0NdpnoWu
	 y4X1b9f1lvDDUIewGRvn4+OdhmfZWfv6Mg5CKa4uYsPxyA/uJBaDhNHkYX0E8aiNjWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346705;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lJuCkKr0HnpmsTukD/P4cckFdoqTaEVnouSVbI+NGiE=;
	b=foeviWRFca/HMqx18Henrlw+/09pQwjmFXnBwvvIw4FjY3ELBh88SOGqBEsWeiWssHWw
	 RlG5j769kNXcm4kNOMOa6nZSMghZPUrr+8T9AvM248+GFliumBLngIs/nUsUCLnq06uD0
	 qVbt1rtRtmtw+Nr72Pbq5MImbtfdmPJWsyYFsBFhlByXPQISuLUJGaqqk8/5tgl5RD3Mv
	 vZvKGTP145lAftYeysVAH0EFp4CPqOojPKOvHQ12DInnPUBUJf/LP9z3Gqb6/opY+ySmp
	 Q7QWPe5nr/+bVqkhZYahDk2oIcsxL1AvvSj/eInx36tFQ7wNKJnYDKHmCOs2RCyaqyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L3lpkD3b;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330E4606A31F;
	Tue, 15 Dec 2026 14:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 330E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L3lpkD3b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797346705; x=1828882705;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lJuCkKr0HnpmsTukD/P4cckFdoqTaEVnouSVbI+NGiE=;
  b=L3lpkD3bppF6chWYsfak04/v94iKJqO3VZFH/a0GCnNg0NHDDYgqpA+c
   cqwzc51nB0SlhXTxK8JzSO1jD3gTR9yl3xfpoIidmOWqMdETfJbD9aZVW
   fEs7c93jRZJU+hMWoEV1v8pHfvJbaSlpjchpQq02fSSs7V8bHX+2Y8XQF
   t7LrOktu4NybwGIt7GlBIenb5C2TJgxUS7f3wWIbk34fw8gxIzBIQxs9i
   5iHHj+rPLKTo1WBVzWD7EJhq1yXtPqTua00CzHCgvvD5p79Tw2yz2RIJX
   Kye83atV946CwDeOUE3fnqqOY3xdZe/IJ7lHaPl966nIawBrtnEFmWcV0
   A==;
X-CSE-ConnectionGUID: 8s2J7vPCSJOSKCoIFOYZHw==
X-CSE-MsgGUID: 09n7L4MtShSyvRNcSTh7Aw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6356231"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6356231"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 06:58:24 -0800
X-CSE-ConnectionGUID: uCMSY5x/TzSgP2VbIH7ryQ==
X-CSE-MsgGUID: 1MacUerMQrONMqZM3EmQGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="18762527"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 15 Dec 2026 06:58:19 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdTyq-00000000JFD-1fi0;
	Tue, 15 Dec 2026 14:58:16 +0000
Date: Tue, 15 Dec 2026 22:57:17 +0800
From: kernel test robot <lkp@intel.com>
To: Kyle Switch <kyle.switch@motor-comm.com>, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
	pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
	linux@armlinux.org.uk, Frank.Sae@motor-comm.com,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, ming.xu@motor-comm.com,
	xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com
Subject: Re: [PATCH net-next v30 3/3] net: phy: Add driver for Motorcomm Quad
 2.5GbE phy
Message-ID: <20261215224433.cPSNiw6U-lkp@intel.com>
References: <20261214104254.2019202-4-kyle.switch@motor-comm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214104254.2019202-4-kyle.switch@motor-comm.com>

Hi Kyle,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Kyle-Switch/dt-bindings-net-Document-Motorcomm-YT8824-PHY-package/20261214-184252
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261214104254.2019202-4-kyle.switch%40motor-comm.com
patch subject: [PATCH net-next v30 3/3] net: phy: Add driver for Motorcomm Quad 2.5GbE phy
config: sh-allyesconfig (https://download.01.org/0day-ci/archive/20261215/20261215224433.cPSNiw6U-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215224433.cPSNiw6U-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215224433.cPSNiw6U-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/net/phy/motorcomm.c:4175 expecting prototype for yt8521_write_page(). Prototype was for yt8824_soft_reset() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
