Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596362;
	b=LAjbN7g4HU6qick647B8d86zIYt94HSxYBkyJz2XCL7ZE2CIEXjEkY4msXcxWPw5x5u5
	 VGIxLEi6z+04GU6c1L2KsM3h1kcaq2cb1idzZyYUaNbtGIW/nTw8/fv2QRg2VRoUGiods
	 drN/z9lypTI1qXGwAGa6FTBrOypmj77kg2vpAZK50FlY05DUE1GOZRFGtE80tMRmY2KW+
	 uMlnMi5BcaL0gpAy/BCpAhYDiRbKpXgxiuW9K55yxUlVTFaMS9AESPShrWosExOe4qA6O
	 FK6QjdXxhhkJzLjq8Ug3fnb6lVneV25LNNpGk0U4n2l1hPbVOmiW1c+wKlp/OQNaw7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596362;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=08sd9RP0NP3OxZQpe27epsJQ+hwekFU3zOLcN5LP93w=;
	b=mqqHDJdymVlwlkYakAO2v4SZwlsvwIDNtUhZRfN88RpcWHYTBD0eFFg3SNny2MXrWPdw
	 /3E5Ruo+IDaRz96/7Eeu5hbaieb9XY7cJMbbkvpTSfeBFLJ6qD6+yk+w3oMf875Iz6Hiv
	 zRDLmErmD9wUjM+KiCe4eZStP+IMY1Vv8t5SPmKRW4evU4Bn9HYZwqerqTQIoN+ht82Fr
	 /6DhLNCAkxCUDpM19rMFLiAC75pyIXua4K+CNdh0OSszQPO2WiSoQIMTtfeRqaxC2IekX
	 iCfY7zXxQUrTQI7InpIHqp6LNz5N1/OIQU7L45sLCA1Iv0Ha2KgTMKbI2bNStWFYzrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="W/9vUoyv";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C5A606A32D;
	Fri, 18 Dec 2026 12:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C5A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W/9vUoyv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797596362; x=1829132362;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=08sd9RP0NP3OxZQpe27epsJQ+hwekFU3zOLcN5LP93w=;
  b=W/9vUoyvDzu8UWBtC+YiUWs9D6Ba3x3ONx606WxfJo0BU7ygHjYe+kCX
   65OwFOvi3wPzXavw/25ZsU+aDbUcOPBtbqbqLxcVDjYGU+CKQKMkeqoyO
   0NFLp/jYCQEWaN0P5bJ3lrfk/dSXY9SYmaML68mmBzpAthQ7MhCsldi3v
   7qfwdtK4GWYcovWps5TM8cBGaX1yATUnACc5bWDAU/PJG6hwVtX4gqv1K
   QDJcqd3tR4QIRgvfOZ4/+N+QkSUc9f10+n6EkmVeMq0ApTyHAF0ubpSwb
   sqF3rdW3E/kwBzHPlvUmtdB3SdtmcgOVjZsGLewYpcckVCrYNXs+Kz7yu
   w==;
X-CSE-ConnectionGUID: SMVdhEf2QYSX2+DfvtWJmw==
X-CSE-MsgGUID: f/TpHrA7RvG3RlAJVdvS6g==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6637262"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6637262"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:19:04 -0800
X-CSE-ConnectionGUID: Nq9NlBYMRHSPcrV3htTc8g==
X-CSE-MsgGUID: YT+nLVw0RQevlGP59G5RQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18012727"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 18 Dec 2026 04:18:59 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeWvJ-000000004bT-1oA3;
	Fri, 18 Dec 2026 12:18:57 +0000
Date: Fri, 18 Dec 2026 13:18:43 +0100
From: kernel test robot <lkp@intel.com>
To: Vikas Gupta <vikas.gupta@broadcom.com>, davem@davemloft.net,
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
	andrew+netdev@lunn.ch, horms@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com, vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com, dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com, Vikas Gupta <vikas.gupta@broadcom.com>
Subject: Re: [PATCH net-next v2 5/8] bnge: keep NQs across open and close
Message-ID: <20261218131653.OUs5yXHf-lkp@intel.com>
References: <20261218055227.1230321-6-vikas.gupta@broadcom.com>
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
In-Reply-To: <20261218055227.1230321-6-vikas.gupta@broadcom.com>

Hi Vikas,

kernel test robot noticed the following build errors:

[auto build test ERROR on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Vikas-Gupta/bnge-rename-bnge_napi-to-bnge_nq_info-and-bnapi-to-bnq/20261218-112218
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261218055227.1230321-6-vikas.gupta%40broadcom.com
patch subject: [PATCH net-next v2 5/8] bnge: keep NQs across open and close
config: i386-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218131653.OUs5yXHf-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218131653.OUs5yXHf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218131653.OUs5yXHf-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/net/ethernet/broadcom/bnge/bnge_netdev.c: In function 'bnge_nq0_wq_to_napi':
>> drivers/net/ethernet/broadcom/bnge/bnge_netdev.c:3138:20: error: implicit declaration of function 'bnge_nq0_vector'; did you mean 'bnge_nq_vector'? [-Wimplicit-function-declaration]
    3138 |         enable_irq(bnge_nq0_vector(bn));
         |                    ^~~~~~~~~~~~~~~
         |                    bnge_nq_vector


vim +3138 drivers/net/ethernet/broadcom/bnge/bnge_netdev.c

  3130	
  3131	/* Hand NQ0 from nq0_work to NAPI. NQ0's NAPI was already enabled by
  3132	 * bnge_enable_napi(). The caller keeps NQ0's IRQ disabled; it is re-enabled
  3133	 * here.
  3134	 */
  3135	static void bnge_nq0_wq_to_napi(struct bnge_net *bn)
  3136	{
  3137		set_bit(BNGE_STATE_NQ0_NAPI, &bn->state);
> 3138		enable_irq(bnge_nq0_vector(bn));
  3139	}
  3140	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
