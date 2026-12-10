Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903151;
	b=2d+aSQUvrDqUEQ3J4EltYLy8YU2+zb0hvrjRgs5dDvqtNmRxttonDmqxk7b6oDdP6Hbx
	 NtKPqnF7eHsO0iq67DU43B2wzoxPmzz+K5Wp+Dbq86BXQWINAN/OrKdwGdAQ6erByQr2D
	 XBYQ4BN6gMZeRCSQ1qaaI9X2H0OnPFoTZKqFYxwZ7wg1H7c+pGwlora8pIbkpgiSFh929
	 g2LlbpMUujXb265rvjxl/g+waNYyq1stkTYgXojcgBNpwoQiofkAD9QX8tSkXMZUDWHZ6
	 obKHIG0QcRPwmsORo72kr+iCo+rsDMoNgS08ysKqfCOwCkigzb+pKXTfVGy+brSM2Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903151;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/Mtw8xbMaX0Nt3X/PVfEFb6xcuVWy06cn3/zgykACzA=;
	b=eu/cPquCBZBS3Xje/jR809WpDTdg8LAAnFvIsAsUaZFmD+zeoxWzZowKCGlia1QqChzq
	 rxjr7hjXm9812sQCuHV5l3tVWYkFoJADyYyNhESUigMLWihBt+iMhuCQYBMraFl6YAYGD
	 hJGegibg7Z7EekUg1uKTVsoBGZ2pVKv8H8kgRtCB17MDSiK+PDFvICHc9OedQgICqoVM7
	 J7UmVMo39Sd1XRyxSkleKNRGrgVdAeuVx/hIM7CJ3ITK4QaZh/Ymss1BpX0h85xife3wm
	 2N2mTc9cqn4CEguHcttWSJiXuG/QxY32f1rABNniPlqAkQbSrYGfjEfg70f/K5Fx/Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M1+9CnvR;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC20E606A31A;
	Thu, 10 Dec 2026 11:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC20E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M1+9CnvR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796903151; x=1828439151;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/Mtw8xbMaX0Nt3X/PVfEFb6xcuVWy06cn3/zgykACzA=;
  b=M1+9CnvRKNPComc3uLAXcVze4zKdV44dMBepw2TfmuyQeh05jPWUhHTj
   pp6eL1SXitbqS8WnDNldQM4UPq1247VipiptuzLUW1hI92GVXdH8ml/Ij
   oF8k5DdOeiKD2Jzfx+Cn65cJZ3z20cicRyqkqwbCT7SMY6ZD7igi+a5D2
   VnPPFw5LQHVaBw362xNzOtOBWI8AGM0l97GH9hZz0oy10Q9pPSxPBA4p/
   s8y6G6mhQvmmtbrG4LCjYGPbC4dGtE88n9dWNHq6YJgC4B7eFv8tL9Oyi
   LoPGUfPY56LuQPJuPZNtqFsQVV9ISZ0iNUxFhVctJjx2kZIh/746v/CHG
   A==;
X-CSE-ConnectionGUID: Znv/iT85QnGITrabXGPcWg==
X-CSE-MsgGUID: GYHS7EY4TrSSEULAeJSQ0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5816650"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5816650"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:45:50 -0800
X-CSE-ConnectionGUID: QL4BscOsQ0yw8zC/vUhm6Q==
X-CSE-MsgGUID: lkbCUoGyQJ2rdMhRJkQ+GQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16173062"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 10 Dec 2026 03:45:46 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbcal-000000005ux-0Txy;
	Thu, 10 Dec 2026 11:45:43 +0000
Date: Thu, 10 Dec 2026 19:45:16 +0800
From: kernel test robot <lkp@intel.com>
To: Rosen Penev <rosenp@gmail.com>, Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: oe-kbuild-all@lists.linux.dev, Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH mt76-fixes v1 4/9] wifi: mt76: mt76x02u: stop USB
 register access after bus hang
Message-ID: <20261210193936.i8gcNiK1-lkp@intel.com>
References: <20261210001619.110708-5-rosenp@gmail.com>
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
In-Reply-To: <20261210001619.110708-5-rosenp@gmail.com>

Hi Rosen,

kernel test robot noticed the following build errors:

[auto build test ERROR on wireless/main]
[also build test ERROR on linus/master v7.4-rc6]
[cannot apply to wireless-next/main next-20261209]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Rosen-Penev/wifi-mt76-mt76x02-keep-frames-with-a-bad-FCS-away-from-the-station/20261209-161611
base:   https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless.git main
patch link:    https://lore.kernel.org/r/20261210001619.110708-5-rosenp%40gmail.com
patch subject: [PATCH mt76-fixes v1 4/9] wifi: mt76: mt76x02u: stop USB register access after bus hang
config: x86_64-rhel-9.4-bpf (https://download.01.org/0day-ci/archive/20261210/20261210193936.i8gcNiK1-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210193936.i8gcNiK1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210193936.i8gcNiK1-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/net/wireless/mediatek/mt76/mt76x2/usb.c: In function 'mt76x2u_resume':
>> drivers/net/wireless/mediatek/mt76/mt76x2/usb.c:126:9: error: 'mdev' undeclared (first use in this function); did you mean 'dev'?
     126 |         mdev->usb.ctrl_timeout = mt76x02u_ctrl_timeout;
         |         ^~~~
         |         dev
   drivers/net/wireless/mediatek/mt76/mt76x2/usb.c:126:9: note: each undeclared identifier is reported only once for each function it appears in


vim +126 drivers/net/wireless/mediatek/mt76/mt76x2/usb.c

   112	
   113	static int __maybe_unused mt76x2u_resume(struct usb_interface *intf)
   114	{
   115		struct mt76x02_dev *dev = usb_get_intfdata(intf);
   116		int err;
   117	
   118		err = mt76u_resume_rx(&dev->mt76);
   119		if (err < 0)
   120			goto err;
   121	
   122		err = mt76x2u_init_hardware(dev);
   123		if (err < 0)
   124			goto err;
   125	
 > 126		mdev->usb.ctrl_timeout = mt76x02u_ctrl_timeout;
   127	
   128		return 0;
   129	
   130	err:
   131		mt76x2u_cleanup(dev);
   132		return err;
   133	}
   134	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
