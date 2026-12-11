Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998819;
	b=Wp56W/UGPPn8TXoMQKAc7vEKdxBv5731ni0nU5CUBGZwJCxDx/npH0entk2Qw/JJXPsC
	 O8bgk9uJeBzTB3APCepmamujKGiZ2aoOl5mXaz2hRRUinMTtJ2jN8aO9gvsPCTdL3tmL8
	 eHiljP4FbQ3OyPEvO5FPvppVa97KAuGZKpaoPCw6va/lYDGymQT4KLI04Fdk6wE0F/Xoh
	 2KrgIvKjpuMI/L1Sxp6AxbjiqQHaC/JCAQEB9g4Azu2tI3wnd7GGgDISO41ehP3fUz0xN
	 gCgprCAELvJxCuupiJVW2KT4CtB4sjTHMA5q01xElJhCfQt2vmh/lyw+hAO2qM/lTdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998819;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8jPLOfK0YY74+cjdK0NlnPB+oeYGSUJo0vdl9cypRiQ=;
	b=BBdj164M0HGOjJ4v32OnVTuivod7RD4nj6k/yjqLH/SSUz5ufnhWjW4j/XbDfuiX+tvw
	 2InrbzShmCEt15hG6/RZfwwht/mZk4YFYFmPLRaE3ZffuEKdsGo0AFSCXS14mOzi1VpIe
	 8dih2zCHk2p4hfSrfmqRXcI9BlBDZ83/YXreIG5sjVR1K0+uEzWmurWdGpKTOzPd9lr4f
	 95Xy7BfU+M1ihZyV2zD9wOi0a7FqiIa8FI+8fQFr2J/R5FUcTk6EmrHvcTzt5dRmL2Ok2
	 MDZdtkQLiStv5FUu9Kg6bLSGLnwRfCfExbzmG1+Bqsh/3S0ag7yaGD/jCH7+3PP5NKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nKvmYCLF;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F0C606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08F0C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nKvmYCLF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796998819; x=1828534819;
  h=date:from:to:cc:subject:message-id;
  bh=l0nz8A0q84AbN5m3simPdhXZLxSoPy/yX1t8M7s2rpY=;
  b=nKvmYCLF3S1wKbkGTON71idVq8GSDiGJGRaZSP2idNZZ2mIwl1ZTOvIo
   VLhYDNdncEgj07l7TjuCBjDXTF502bsVbqDdQNuYZwBhcj/AZoiyv7nQD
   zmgCDFT8pDmbyjdKeQ85nlrT2Y0uWP/RtMhardh+fZSR3LOjP41r92ale
   QQXUj6AQNCsb0Ghw+r88z6fnrjfyW1XVmVGbAQD+eNQMdQjHt1rjKnQmQ
   KYsRfPY93FIIeiQy3ju8khHYppEtrT7x0KgeHIJYd/7YXh3yJEWbpAvPO
   NsQMqMqs69rHo6JNw0r055WuDS1aIe+LY+nxJZ7klZNRepcKjO5yo3qco
   Q==;
X-CSE-ConnectionGUID: 70Tn7MMeQoq6VVXiES7sCw==
X-CSE-MsgGUID: tUZYKFrDSGWnOcAqfNe9+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="773431"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="773431"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:20:18 -0800
X-CSE-ConnectionGUID: 0KeWKbtZQkOYbTDiUMMGfQ==
X-CSE-MsgGUID: ATZ3vbNpQKmA642MAd0liA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15764291"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 11 Dec 2026 06:20:17 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc1Tq-000000001vD-3jOW;
	Fri, 11 Dec 2026 14:20:14 +0000
Date: Fri, 11 Dec 2026 15:19:49 +0100
From: kernel test robot <lkp@intel.com>
To: "Yu-Hsuan Hsu" <yuhsuan@chromium.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Takashi Iwai <tiwai@suse.de>
Subject: {standard input}:6207: Error: flag mismatch for instruction
 'mpydu'
Message-ID: <20261211151830.YtP7OLL2-lkp@intel.com>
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
head:   b3b75d4f18c4fe2f2be3cb718095483d46330808
commit: bf08a5f698dcb8495efd94f14d863a8e6b123d25 ALSA: aloop: Add 'hrtimer' option to timer_source
date:   5 months ago
config: arc-randconfig-2004-20261211 (https://download.01.org/0day-ci/archive/20261211/20261211151830.YtP7OLL2-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211151830.YtP7OLL2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: bf08a5f698dc ("ALSA: aloop: Add 'hrtimer' option to timer_source")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211151830.YtP7OLL2-lkp@intel.com/

All errors (new ones prefixed by >>):

   {standard input}: Assembler messages:
>> {standard input}:6207: Error: flag mismatch for instruction 'mpydu'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
