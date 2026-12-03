Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305692;
	b=hzTQDqxSXWGeglu7uJ8ThXxeN31hUt2BndM4AFkPIz+4NbLMFiNfzbrZCbg2rE9ZFA0m
	 9VFWAipkxMIFWymqVA1LBG0jC7YjOciVFN2WQmrjRVThQXrIfGnmr+Eg8iZe4q66gohTU
	 Y2ki6hviZ41pkMdI+DC+sAI2pvoViIJkI/CDtzluEau128ILMVnLaf8sKlSi4dtgqfto4
	 BQPI4479DiQhljA7u5k/9DQ1RMKoQNm33JWeB10joRHv4uxYfQBbFLp1M4Mo4oEZdJDE0
	 /dkvYNQXEoYOLKe0gIResNesHo9rwNCW6kyvtMMel6ECA/TOSVR1CUfgRTZcQMcNSRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305692;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fCn3lFmPiZZCyjBkxtk/g8lpWKk4Sq/2boP/XBSoKKg=;
	b=Tk64yKxYd/v5jUj9VegXXT/CnMD42/nmnALAEyQmfp7uJJUeFef/DalM5WDoS2QKQ3qi
	 eULcUVthuWh9OKVBxUDDRxlX0oL/55W7cyNxXLOItKnyqN6+2/6VqKQhEA4/CpPpZRiQM
	 Cn7lMGGkMnqT0OAqHHHjFurbhcO3cpaRaywokYXz2wugyDvwk0zCcCfhFQcZwEXgqIeKC
	 BcQegDD4AsE65y1x9pPe9h+a+PVePBHvjMUvWwDIxgtcyRKc3geifAsFCAyxbV/Rs3Fd/
	 3htPas2siBJZA90gZMPtRvPBrGqJk4xDutUs8o/iTV8sobeCD066umlJcibQi0AmIOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Kz/piUtQ";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA83606A33F;
	Thu,  3 Dec 2026 13:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA83606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kz/piUtQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796305691; x=1827841691;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=fCn3lFmPiZZCyjBkxtk/g8lpWKk4Sq/2boP/XBSoKKg=;
  b=Kz/piUtQhO4Dhm1+R7HCUyXul47Tjm71lThnVeOzlHVDHE89jaN8PPGP
   lHTiDmH5AALREkCPA8RYjRAQAUEVjpPUXag2t5mmzAEyIz1Q3UKu4BXo6
   qJ5429VWZdjX0DXseYjqxIdOr8/+Ov5CnP61Jii8H+TGIfOe6RHVNW9Ms
   LsYzt6wA+XY1nJ9xKFvcmxSGeXfgyL7v+1PlpiPD5BIU4aY70eHdm1Tiu
   9NB4JvMch5mMsp2dmCaq7QOTfm4K/zyVCG9SlKl3danVlfDqDA/ibznjj
   3j08rR1ObwJPxowsW+aiw8QC2ChEw3Nkgjn7N8KHR2Zs1NDqKMcOC7gAT
   g==;
X-CSE-ConnectionGUID: U+FoAelGSpCGtZvzcc0jYQ==
X-CSE-MsgGUID: s1nLmpjLT1mXD4M2l/S9Vw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5238517"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5238517"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:48:10 -0800
X-CSE-ConnectionGUID: 50jwIn7+SFuS0x+LzUx3gA==
X-CSE-MsgGUID: 1Cx4/tsyRQef2l+o+fkxPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13746317"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 03 Dec 2026 05:48:07 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ7AJ-00000001hoD-2ivu;
	Thu, 03 Dec 2026 13:48:03 +0000
Date: Thu, 3 Dec 2026 21:47:20 +0800
From: kernel test robot <lkp@intel.com>
To: Wanquan Zhong <zwq2226404116@163.com>, netdev@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, chandrashekar.devegowda@intel.com,
	haijun.liu@mediatek.com, ricardo.martinez@linux.intel.com,
	loic.poulain@oss.qualcomm.com, ryazanov.s.a@gmail.com,
	johannes@sipsolutions.net, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, linux-kernel@vger.kernel.org,
	zwq2226404116@163.com
Subject: Re: [PATCH net 1/5] t7xx: validate PIT/BAT ids and restore failed RX
 BAT refill
Message-ID: <20261203213305.WYnNc84t-lkp@intel.com>
References: <0cfb6f26ef0a027fbfc9e74fb19e7a4e66a5d21b.1796279181.git.zwq2226404116@163.com>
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
In-Reply-To: <0cfb6f26ef0a027fbfc9e74fb19e7a4e66a5d21b.1796279181.git.zwq2226404116@163.com>

Hi Wanquan,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Wanquan-Zhong/t7xx-validate-PIT-BAT-ids-and-restore-failed-RX-BAT-refill/20261203-142631
base:   net/main
patch link:    https://lore.kernel.org/r/0cfb6f26ef0a027fbfc9e74fb19e7a4e66a5d21b.1796279181.git.zwq2226404116%40163.com
patch subject: [PATCH net 1/5] t7xx: validate PIT/BAT ids and restore failed RX BAT refill
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261203/20261203213305.WYnNc84t-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203213305.WYnNc84t-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203213305.WYnNc84t-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.c:241 function parameter 'allocated_cnt' not described in 't7xx_dpmaif_rx_buf_alloc'
>> Warning: drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.c:407 function parameter 'allocated_cnt' not described in 't7xx_dpmaif_rx_frag_alloc'
>> Warning: drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.c:241 function parameter 'allocated_cnt' not described in 't7xx_dpmaif_rx_buf_alloc'
>> Warning: drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.c:407 function parameter 'allocated_cnt' not described in 't7xx_dpmaif_rx_frag_alloc'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
