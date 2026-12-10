Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932218;
	b=2HotZOPVLpj6GZzC3hiVU4Cd3kQEY/r7osFRuQYJEL5gxKC7UVgTPGdmWrpYWnNhDDe7
	 TClZpAKu1upsSt8CduJgwguY+ga0UQ31angsDYG/vuLMVaUb8OoI2HhrFYJSexWgyDIIF
	 0KcAj4MAYCaw+xVHG3TCJikSL6K7hJwe8mdcRHnmcXcXTtJnSqksFSknEiqlUBgt/pT2U
	 8NAQ9v5hQaFpjDpabgOJdaWCqkQfHpxHVIbKhvvhAYDYvs4ISAiO2KA/OqMtan8KBSVAo
	 bzyhFPvZMMnJzYNM1yDUAJYioWc8Q5yduWmDer+AU6yT53URd1aeginxHIJaAl85oNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932218;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FQ1v6ulHaMq4fmo6UzRxrqzwBlwtWT6LdVoxlKanI44=;
	b=CeOHV9919mbSvEqZTTqC61eHflEL3OmCC94aJM+UhHsH2sNlpTf80kApXbAY+SizAI80
	 TRelOAUo5dRcDJJ9Nc/BJzs/JolrunCQNCRGwSsoFisEKC4on8j7S7DXw741NTAFEDhQX
	 HHRJyLCLwk4uNPRbjCpX/QDM6GH8v2Ra/wcj6W/EEbdMfsnZyqDTHF/BSJMLz4lOObbvu
	 avQGdBJaZX5mPFB06VH5xIEqE/YKTZm+sNAOUKPoyIxzLiTDQfHIVam/wSLSeNU4fhqJP
	 /pKh0i5DTv/trkUxZgX/QL2WKEX2gEfn0gqYLnuaYYpM4LCs13GcMwxx+XpHz0cL5CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q8pbDPSH;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66FA606A31A;
	Thu, 10 Dec 2026 19:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A66FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q8pbDPSH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796932218; x=1828468218;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FQ1v6ulHaMq4fmo6UzRxrqzwBlwtWT6LdVoxlKanI44=;
  b=Q8pbDPSHXMRqFf7zRQCb3+2uXFt1bgUjz8VS4mnT6JDtiSAmDxF4eJeA
   bHmlTe+L8i/VnT1hKhlFGFxE70yMpE3PTojjcp1mBzcyn2QScTTmEvvrp
   KC4DHxmFr0lgNP/KVWZ1V4IRK7skFHb5FDIXJKdZ5CsMTkwrVal730pXR
   SnXQCVBKoBJOaeQ0Mf444Sbo7MRVKatPQcVC5yDYTDY5DoWl03RuXL0HL
   4HZpevKnmjbbfasRPkvhUz15wLeSem+41yYXtl6NStCi8kJ8X8d9o/sqv
   0PTwV53+N5pZN3SnmJTFfVsKI713JUNoNgLgGvR2FZPfxW8ZQTh5eW+hi
   A==;
X-CSE-ConnectionGUID: XtvVv75tSf+Xaxq9Qxn1Pw==
X-CSE-MsgGUID: 7L6DqOI2T4KKbRtyAbTx/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6064756"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6064756"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 11:50:17 -0800
X-CSE-ConnectionGUID: h7zuqFwlSz+sXLkmm5TGmA==
X-CSE-MsgGUID: XUL3AHs1QmOQ5SZkQZ73ew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15797298"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 10 Dec 2026 11:50:13 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbk9a-0000000074t-0iZH;
	Thu, 10 Dec 2026 19:50:10 +0000
Date: Fri, 11 Dec 2026 03:49:35 +0800
From: kernel test robot <lkp@intel.com>
To: Rosen Penev <rosenp@gmail.com>, Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH mt76-fixes v1 4/9] wifi: mt76: mt76x02u: stop USB
 register access after bus hang
Message-ID: <20261211034003.OiurIU4k-lkp@intel.com>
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
[cannot apply to wireless-next/main next-20261210]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Rosen-Penev/wifi-mt76-mt76x02-keep-frames-with-a-bad-FCS-away-from-the-station/20261209-161611
base:   https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless.git main
patch link:    https://lore.kernel.org/r/20261210001619.110708-5-rosenp%40gmail.com
patch subject: [PATCH mt76-fixes v1 4/9] wifi: mt76: mt76x02u: stop USB register access after bus hang
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261211/20261211034003.OiurIU4k-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 1058f33daddaa906d7b2bc7de985b161428b1190)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211034003.OiurIU4k-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211034003.OiurIU4k-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/net/wireless/mediatek/mt76/mt76x2/usb.c:126:2: error: use of undeclared identifier 'mdev'; did you mean 'dev'?
     126 |         mdev->usb.ctrl_timeout = mt76x02u_ctrl_timeout;
         |         ^~~~
         |         dev
   drivers/net/wireless/mediatek/mt76/mt76x2/usb.c:115:22: note: 'dev' declared here
     115 |         struct mt76x02_dev *dev = usb_get_intfdata(intf);
         |                             ^
>> drivers/net/wireless/mediatek/mt76/mt76x2/usb.c:126:8: error: no member named 'usb' in 'struct mt76x02_dev'
     126 |         mdev->usb.ctrl_timeout = mt76x02u_ctrl_timeout;
         |         ~~~~  ^
   2 errors generated.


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
