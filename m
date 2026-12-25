Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224240;
	b=WBlNqxXlsdgjZ0Unn31bP3jSEnJzDz2ouRKyvGWoKWsNIBFe9n1dGom4xmU2XXYkRRPJ
	 H/oTQFmFKc2zfjoCjRr30vItxVyaqNbzgw0tOcexH0DbDI/riqcjgwsESnEISQVaWr171
	 9Yb0EqnOre1Ym3sLn3m678jF4w2LKyHWSoNduT+3bTyNy3tAuIGYJmI3BTH97Hh4V+xg2
	 lFJjtvWm1mKbJJHEvNEFtEV+K1sT8oIUhtbKQuwOr0xaAkiUUs2W03Ehr9kYCty6tS696
	 qkbqhFpI3Q2aRJKY8KB5grFT+AdOX2ux1fiwkSwHDMkMEEA29Fb5z4UipKmplk6QYnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224240;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VYKnZACxHRb50tP/QUWJFogAKozDktQYfLDbkOSvznA=;
	b=b9r+PxOIToFLpnnFzxJqWe9UtkWmaLNPTmnIQb3NcZXh7PEh6+1RXbh7gq/Rj1tDOjT/
	 cOsJ2i953V8jGUIXBBJsAxn0JxYDQ+ykVLMCHZdqFfdfm8tQ5DZakZhy+tmsCN6yWGRAk
	 C39N4qtR9SJWhPZrpT0CIOScZADlJ+X17EGQb8Dvf4vszpDQV+uc1FKsd0CbscdPs1pzY
	 lUgBrQvxovHaA0VYxbYtrGwGBAwG/kAsfqf4r9oJQ9pb91z2bXUsccF83lOygx796r8wM
	 LBVVoiuc1XI0bOCmvLpZBPoUqeJg1OkFM3IZqjWpkRDG4fkBxK/yNPAV7xZ9Ifuio5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eS1yuMGa;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913D5606A32C;
	Fri, 25 Dec 2026 18:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913D5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eS1yuMGa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798224240; x=1829760240;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=VYKnZACxHRb50tP/QUWJFogAKozDktQYfLDbkOSvznA=;
  b=eS1yuMGaKu1qgSFmSjVRE7xDHkXd1ZQhZ2xdPXb9UJ0TxgoRdTrwrU3d
   sZ/e6ZD0jmiNTEytFv1wP9e0NlXZVlCE6YASSQVYQ198HCMRbJGvoWHxL
   CsLTGUZGeAr+zlf4/yPYS1ModoZF7GX4kv7CyETDUyHFo2DfDi3AZofF5
   H3cDdOYbKXTU9eBfDZwG6EKvP2vmlXnX4LaHiReQCtJpKU4y4IBOm48SW
   0LsebcUKZUSl+4MCFllsHe/7Q5XA9lIsPP7MB5yWOKhNx0+G7eC/29MyA
   cE5nX1c8GS6hiBravjqTWMya2QWuNL0GcBGZptViciPqgPEh0tLgkBDz2
   w==;
X-CSE-ConnectionGUID: GRu6eznoTHCRLNc2nE02sw==
X-CSE-MsgGUID: hAB+BaFsR7SGPMZhPIGTXA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7259272"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7259272"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 10:44:00 -0800
X-CSE-ConnectionGUID: RUpbMYRnSfGI0Y14onLSAw==
X-CSE-MsgGUID: fEx3cS5vRr2UqrhGTIeRjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19840259"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 25 Dec 2026 10:43:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhAGe-000000002YR-2D8n;
	Fri, 25 Dec 2026 18:43:52 +0000
Date: Fri, 25 Dec 2026 19:43:42 +0100
From: kernel test robot <lkp@intel.com>
To: Cheng Li <cheng.li@amlogic.com>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: oe-kbuild-all@lists.linux.dev, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org, Cheng Li <cheng.li@amlogic.com>
Subject: Re: [PATCH 4/6] drm/meson: cvbs: switch to PHY consumer API
Message-ID: <20261225193234.dEWXXS03-lkp@intel.com>
References: <20261225-cvbs-community-v1-4-d672929ce26f@amlogic.com>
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
In-Reply-To: <20261225-cvbs-community-v1-4-d672929ce26f@amlogic.com>

Hi Cheng,

kernel test robot noticed the following build errors:

[auto build test ERROR on 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

url:    https://github.com/intel-lab-lkp/linux/commits/Cheng-Li/dt-bindings-phy-Add-bindings-for-the-Amlogic-Meson-CVBS-DAC/20261225-044153
base:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
patch link:    https://lore.kernel.org/r/20261225-cvbs-community-v1-4-d672929ce26f%40amlogic.com
patch subject: [PATCH 4/6] drm/meson: cvbs: switch to PHY consumer API
config: arm64-randconfig-2200-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225193234.dEWXXS03-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225193234.dEWXXS03-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225193234.dEWXXS03-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/meson/meson_encoder_cvbs.c:225:20: error: use of undeclared identifier 'priv'
     225 |         writel_relaxed(0, priv->io_base + _REG(ENCI_VIDEO_EN));
         |                           ^~~~
   drivers/gpu/drm/meson/meson_encoder_cvbs.c:226:2: error: use of undeclared identifier 'priv'
     226 |         priv->venc.current_mode = MESON_VENC_MODE_NONE;
         |         ^~~~
   2 errors generated.


vim +/priv +225 drivers/gpu/drm/meson/meson_encoder_cvbs.c

bbbe775ec5b5da drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  215  
318ba02cd8a8ba drivers/gpu/drm/meson/meson_encoder_cvbs.c Neil Armstrong     2021-10-20  216  static void meson_encoder_cvbs_atomic_disable(struct drm_bridge *bridge,
5164f7e7ff8ec7 drivers/gpu/drm/meson/meson_encoder_cvbs.c Maxime Ripard      2026-04-27  217  					      struct drm_atomic_commit *state)
bbbe775ec5b5da drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  218  {
94356b48fe63d5 drivers/gpu/drm/meson/meson_encoder_cvbs.c Cheng Li           2026-12-25  219  	struct meson_encoder_cvbs *encoder_cvbs = bridge_to_meson_encoder_cvbs(bridge);
bbbe775ec5b5da drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  220  
318ba02cd8a8ba drivers/gpu/drm/meson/meson_encoder_cvbs.c Neil Armstrong     2021-10-20  221  	/* Disable CVBS VDAC */
94356b48fe63d5 drivers/gpu/drm/meson/meson_encoder_cvbs.c Cheng Li           2026-12-25  222  	if (encoder_cvbs->phy)
94356b48fe63d5 drivers/gpu/drm/meson/meson_encoder_cvbs.c Cheng Li           2026-12-25  223  		phy_power_off(encoder_cvbs->phy);
031cb26cef4940 drivers/gpu/drm/meson/meson_encoder_cvbs.c Guillaume La Roque 2026-12-07  224  
031cb26cef4940 drivers/gpu/drm/meson/meson_encoder_cvbs.c Guillaume La Roque 2026-12-07 @225  	writel_relaxed(0, priv->io_base + _REG(ENCI_VIDEO_EN));
031cb26cef4940 drivers/gpu/drm/meson/meson_encoder_cvbs.c Guillaume La Roque 2026-12-07  226  	priv->venc.current_mode = MESON_VENC_MODE_NONE;
bbbe775ec5b5da drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  227  }
bbbe775ec5b5da drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  228  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
