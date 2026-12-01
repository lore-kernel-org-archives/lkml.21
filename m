Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168996;
	b=wiDKfMeOE0yO9o/GSXTwpxCWL5Q4XuJmazGyTVN8ZojCinRnbNoqzhdgBL23RrdnNrFr
	 SFw8FJHIMl8FSg8qlPc5jwH2NyHzrAfIzfsef4UwTgZB2W1Oz/6VDZVV8SadmyU78gqUm
	 2HJCpzKaBkp9O7XzcSpE+3fD8B6dQQc/Q6kgXIZchdIXMH8DjQpuJO5ebyXD2e+0Z8DQp
	 mS+rSz8Ifgo4TpbRFzN9Y8n4jhnZNbHKfmvCFQlvHMAW+JseUbXajLluKm6cYwMMOXixn
	 MYr6kx2sXj1Gvfic9DJGlqOtCxVX6Ch1xIt52Pu/T72UNqf04pRaoArx8NopeaQ+1jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168996;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ArxrVXWxaadbNs4gUz9TQ3wXRvUnTi5zPkRqi/epxC8=;
	b=k7PglgKNdhrfGT9V6UpkkYrT2EO7z6qIbcHolv3yEqY9j98Hops1Q6v8gruF+9NrLusa
	 we8PLsv4z7dqhTJhz6JSoywLIAfPM0BwOxDq0c9MLtGWhcejY8NuGgy4ZWaF3IhrjQegz
	 jnQc9DetWE3WHlwvyQmDhKBGaMdvi5ewm11QGT8eBlc37uO30QJ/sXu2qagJSXSxM6oJT
	 NeKCg1vgD2/aKzxhlZHnA5f3mlOwYh+XgKGOPFt+wfQgsDP64x/78kXb0Q5LjxwzPdVzU
	 s7j292L57F/pF5c4Q4ljRmLJTIBsTWgeNxOVE4pPNJlGWPpr2IZRhsCdWs0LtTQZK6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SHs1i4kb;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30C2606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F30C2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SHs1i4kb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796168996; x=1827704996;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ArxrVXWxaadbNs4gUz9TQ3wXRvUnTi5zPkRqi/epxC8=;
  b=SHs1i4kbIPUkOkQVh1TCElExn0c+S1txWmm2GKt0vrQyO44ECzBDNQ4O
   aTEiHb3T/KBCGSxiX+BVZNVM2vWA+gDzj7fknTklYqxPw7CBA03LweqaG
   nIKvh7yHax9s5y21sET3GOleHRcHO8rk7Gbi9eQ/6ioVcZjf6QW5ds71A
   hNUrIsV++4dJzmh4087ICSbR5mRqZAwyJ3OSWwmDhc4z5P0DoUA7nw4I9
   QMHQD5kEIOsddOpPh7fmNAXnvzbXhdrmRs3tYNT7fcKG1nRbTP8sytwAD
   AJlkegqN11P12zyerHU4EsUXL9DOQaaNeqK4V3zvoU+KvsTWNN3au0Z7k
   w==;
X-CSE-ConnectionGUID: hAY41VhpR8mkePW0WXwb8w==
X-CSE-MsgGUID: 8MC0u24zQ12dvM3sBPtYIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5074647"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5074647"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 15:49:55 -0800
X-CSE-ConnectionGUID: r8sxDUGzRsWpAOM7mTZKSQ==
X-CSE-MsgGUID: mj24ccFaR1iUoA/xAz/kKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13744571"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 01 Dec 2026 15:49:52 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYXbZ-00000001e5Z-2MbP;
	Tue, 01 Dec 2026 23:49:49 +0000
Date: Wed, 2 Dec 2026 07:49:00 +0800
From: kernel test robot <lkp@intel.com>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
	Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vinod Koul <vkoul@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH] spmi: Drop <linux/mod_devicetable.h> from <linux/spmi.h>
Message-ID: <20261202074637.oWbgMqCi-lkp@intel.com>
References: <20261201120410.687584-2-u.kleine-koenig@baylibre.com>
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
In-Reply-To: <20261201120410.687584-2-u.kleine-koenig@baylibre.com>

Hi Uwe,

kernel test robot noticed the following build errors:

[auto build test ERROR on 253f86660c1f882fbf554db5eaa34bc5d66dc7e8]

url:    https://github.com/intel-lab-lkp/linux/commits/Uwe-Kleine-K-nig/spmi-Drop-linux-mod_devicetable-h-from-linux-spmi-h/20261201-130410
base:   253f86660c1f882fbf554db5eaa34bc5d66dc7e8
patch link:    https://lore.kernel.org/r/20261201120410.687584-2-u.kleine-koenig%40baylibre.com
patch subject: [PATCH] spmi: Drop <linux/mod_devicetable.h> from <linux/spmi.h>
config: arm64-randconfig-1003-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202074637.oWbgMqCi-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202074637.oWbgMqCi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202074637.oWbgMqCi-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/spmi/spmi.c: In function 'spmi_device_match':
>> drivers/spmi/spmi.c:68:11: error: 'SPMI_NAME_SIZE' undeclared (first use in this function); did you mean 'SI_MAX_SIZE'?
              SPMI_NAME_SIZE) == 0;
              ^~~~~~~~~~~~~~
              SI_MAX_SIZE
   drivers/spmi/spmi.c:68:11: note: each undeclared identifier is reported only once for each function it appears in


vim +68 drivers/spmi/spmi.c

5a86bf343976b9c Kenneth Heitke     2014-02-12  60  
d69d804845985c2 Greg Kroah-Hartman 2024-07-01  61  static int spmi_device_match(struct device *dev, const struct device_driver *drv)
5a86bf343976b9c Kenneth Heitke     2014-02-12  62  {
5a86bf343976b9c Kenneth Heitke     2014-02-12  63  	if (of_driver_match_device(dev, drv))
5a86bf343976b9c Kenneth Heitke     2014-02-12  64  		return 1;
5a86bf343976b9c Kenneth Heitke     2014-02-12  65  
5a86bf343976b9c Kenneth Heitke     2014-02-12  66  	if (drv->name)
5a86bf343976b9c Kenneth Heitke     2014-02-12  67  		return strncmp(dev_name(dev), drv->name,
5a86bf343976b9c Kenneth Heitke     2014-02-12 @68  			       SPMI_NAME_SIZE) == 0;
5a86bf343976b9c Kenneth Heitke     2014-02-12  69  
5a86bf343976b9c Kenneth Heitke     2014-02-12  70  	return 0;
5a86bf343976b9c Kenneth Heitke     2014-02-12  71  }
5a86bf343976b9c Kenneth Heitke     2014-02-12  72  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
