Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234669;
	b=snyQ/7ntQgNsVhS8dFZr3xaxQ6h72wMnt+6OjRGQWHXibjBjvBAwZhHbJjAAWyaLahwD
	 E80sgt0peJNO4PrpZMeeWNFFi9qTz1i1NARZ0/vawdQgwKiF21EBhrBVmlLygj0I6NfA5
	 8hcX4DUQC81eq/EAtNzQ3DxG8V+jDS4kijnV2/2WI8eZ7FB0pWNxkWYXf8yTolgK0RYfF
	 Og5iESZ3yYQA/VDQo1KwUvtbce62nFf1t8HNfPaqYgnBgb/Tt3K+NaGUPjbE9XCGE9hzS
	 ol/5+5TxpXIJYnHFaJhRXtgMNmbqX/YAFmBFG9MpDoQ4XAbxUjnvbAOzzu7pOO3B47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234669;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=f2WWmkSjWbzU5LloSO7+8xkLG357aOtLoUwJuDwDe/A=;
	b=EHHCdxzIySvVyPMS4DtuSSV//Q1L+h/FaqlbAULfwnd7fypox7oEfywCgZ8Oztz+Qfo0
	 5itMsHmF4SZuS2H/buIMLcrgLdbXfMe5l74CSjm4OewHKm193pvVoPkRnYxE+uQpPyXBu
	 8Q4xGbnuJcvzZuy4o1w2UEaWtqgBGONINQVgCDLthF7FGfC7BlIsWQdpI7mHQDKYw0l96
	 aG1xp0c2OUgXW3iCIYfpWQu9no+EGHuQkOMHybZfqjUbSiAShK4pqFYSaL7JIG3tao18A
	 xcoIHLSXA00BxOCKEnR41inznlhx59sIlAjJui2c4AF3jaU+2BxuESUOiU/m4PdGfgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=emuA4YND;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09C2606A31D;
	Mon, 14 Dec 2026 07:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C09C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=emuA4YND
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797234669; x=1828770669;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=spPt6GaAj8JiDJuqwGcQEkv/q96CuE4oaRm+G5s41Rk=;
  b=emuA4YNDyRpEPr5FzwggfvOCY7AqB2GTvdHLlPIs/86H21KB9Fjuz8Uo
   iRFWd7v/lA2Fu2jYfsn6M6fVlQGJp7Y57JDhqINN2x2St3EIkv0cZqBuf
   Bo2AdRbgsSIByCEHBCPp3HVY2Lty7danPSbfEO+z4xxjBccA+xLZQtuZx
   XXjperpULpnYjAUV4mHXToofeA8Xaf1h6s+XCb4YOIC+EoNNd3RoVChS3
   r8q6S8Q5381b3g5RFYYsWwcAGPwtdmXMiyzuY6A996qN/pjbYqPaXbjvE
   Y7cw1pnQ9yd7jd5Y0AwqaO7gt806hMfnQmbNEoLayPozlLqNTkZUd2qBL
   w==;
X-CSE-ConnectionGUID: XQWRuoEDTReCpFdB23lTkQ==
X-CSE-MsgGUID: gzEbNttnSM+rKfb5Ac45Sw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="567619"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="567619"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:51:08 -0800
X-CSE-ConnectionGUID: roNcXb8HSPSZnpHG2dYEdg==
X-CSE-MsgGUID: RJCWh5hXRweux7CcR7OxaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16313089"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 13 Dec 2026 23:51:05 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd0pp-00000000GGB-3uEp;
	Mon, 14 Dec 2026 07:51:01 +0000
Date: Mon, 14 Dec 2026 15:50:50 +0800
From: kernel test robot <lkp@intel.com>
To: Tristram.Ha@microchip.com, Woojung Huh <woojung.huh@microchip.com>,
	Dipinder Chhabra <dipinder_chhabra@dell.com>,
	Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Tristram Ha <tristram.ha@microchip.com>
Subject: Re: [PATCH net-next 04/11] net: dsa: microchip: add KSZ9897 IBA
 transport
Message-ID: <20261214154436.C0HtbFDI-lkp@intel.com>
References: <20261211024928.12686-5-Tristram.Ha@microchip.com>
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
In-Reply-To: <20261211024928.12686-5-Tristram.Ha@microchip.com>

Hi,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Tristram-Ha-microchip-com/dt-bindings-net-dsa-add-Microchip-KSZ-IBA-transport/20261210-184918
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261211024928.12686-5-Tristram.Ha%40microchip.com
patch subject: [PATCH net-next 04/11] net: dsa: microchip: add KSZ9897 IBA transport
config: nios2-allmodconfig (https://download.01.org/0day-ci/archive/20261214/20261214154436.C0HtbFDI-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214154436.C0HtbFDI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214154436.C0HtbFDI-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/net/dsa/microchip/ksz_iba.c:201:5: warning: no previous prototype for 'ksz_iba_encode' [-Wmissing-prototypes]
     201 | u32 ksz_iba_encode(unsigned int width, u32 reg, u32 value)
         |     ^~~~~~~~~~~~~~
>> drivers/net/dsa/microchip/ksz_iba.c:218:5: warning: no previous prototype for 'ksz_iba_decode' [-Wmissing-prototypes]
     218 | u32 ksz_iba_decode(unsigned int width, u32 reg, u32 value)
         |     ^~~~~~~~~~~~~~
>> drivers/net/dsa/microchip/ksz_iba.c:234:5: warning: no previous prototype for 'ksz_iba_command' [-Wmissing-prototypes]
     234 | u32 ksz_iba_command(unsigned int operation, unsigned int width, u32 reg)
         |     ^~~~~~~~~~~~~~~
>> drivers/net/dsa/microchip/ksz_iba.c:242:14: warning: no previous prototype for 'ksz_iba_attempts' [-Wmissing-prototypes]
     242 | unsigned int ksz_iba_attempts(unsigned int operation)
         |              ^~~~~~~~~~~~~~~~
>> drivers/net/dsa/microchip/ksz_iba.c:249:5: warning: no previous prototype for 'ksz_iba_validate_control' [-Wmissing-prototypes]
     249 | int ksz_iba_validate_control(u32 control, unsigned int cpu_port)
         |     ^~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/net/dsa/microchip/ksz_iba.c:442:6: warning: no previous prototype for 'ksz_iba_response_matches' [-Wmissing-prototypes]
     442 | bool ksz_iba_response_matches(const u8 *frame, size_t frame_len,
         |      ^~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/net/dsa/microchip/ksz_iba.c:752:6: warning: no previous prototype for 'ksz_iba_supplier_unbinding' [-Wmissing-prototypes]
     752 | bool ksz_iba_supplier_unbinding(enum dl_dev_state state)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/ksz_iba_encode +201 drivers/net/dsa/microchip/ksz_iba.c

   199	
   200	VISIBLE_IF_KUNIT
 > 201	u32 ksz_iba_encode(unsigned int width, u32 reg, u32 value)
   202	{
   203		switch (width) {
   204		case 8:
   205			return (value & 0xff) << ((3 - (reg & 3)) * 8);
   206		case 16:
   207			value &= 0xffff;
   208			if (!(reg & 2))
   209				value <<= (reg & 1) ? 8 : 16;
   210			return value;
   211		default:
   212			return value;
   213		}
   214	}
   215	EXPORT_SYMBOL_IF_KUNIT(ksz_iba_encode);
   216	
   217	VISIBLE_IF_KUNIT
 > 218	u32 ksz_iba_decode(unsigned int width, u32 reg, u32 value)
   219	{
   220		switch (width) {
   221		case 8:
   222			return (value >> ((3 - (reg & 3)) * 8)) & 0xff;
   223		case 16:
   224			if (!(reg & 2))
   225				value >>= (reg & 1) ? 8 : 16;
   226			return value & 0xffff;
   227		default:
   228			return value;
   229		}
   230	}
   231	EXPORT_SYMBOL_IF_KUNIT(ksz_iba_decode);
   232	
   233	VISIBLE_IF_KUNIT
 > 234	u32 ksz_iba_command(unsigned int operation, unsigned int width, u32 reg)
   235	{
   236		return (operation << KSZ_IBA_CMD_SHIFT) |
   237		       ksz_iba_size(width, reg) | (reg & KSZ_IBA_ADDR_MASK);
   238	}
   239	EXPORT_SYMBOL_IF_KUNIT(ksz_iba_command);
   240	
   241	VISIBLE_IF_KUNIT
 > 242	unsigned int ksz_iba_attempts(unsigned int operation)
   243	{
   244		return operation == KSZ_IBA_CMD_READ ? KSZ_IBA_RETRIES : 1;
   245	}
   246	EXPORT_SYMBOL_IF_KUNIT(ksz_iba_attempts);
   247	
   248	VISIBLE_IF_KUNIT
 > 249	int ksz_iba_validate_control(u32 control, unsigned int cpu_port)
   250	{
   251		if (!(control & SW_IBA_ENABLE))
   252			return -ENODEV;
   253	
   254		if (((control >> SW_IBA_PORT_S) & SW_IBA_PORT_M) != cpu_port)
   255			return -EINVAL;
   256	
   257		return 0;
   258	}
   259	EXPORT_SYMBOL_IF_KUNIT(ksz_iba_validate_control);
   260	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
