Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063124;
	b=COjdaZtQKIiwTpyiJWAUI1aIBQ8dO078ivAxTgiOGq5XrmcJIZij1Ui4Kj7wWec1o9/4
	 Kwi2kiwafVQDVhZW8Totu+nw34LShn6ZCWkb5Fa0O0Tudp5Umj6wh5xlaBZH1PTiYTSuB
	 bkNPZs0b80DrMec6d86GkLt+kdYccgk0/4VO2sIvaxupKWO6DdrH9h3Dv0quNxyXlUBbA
	 F5D8run0OZLOvMwB1tLfjF7vDJEMulmv7mbGd2BAgsOTaB73mnaKocqpVZ4UkYE5c+ZD2
	 4C/QczsbHXw/xFXhjrsnLyDBK6uknlLRTK6zGyGpJqQQrG18+2LsdeA0X/mIpUCpCAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063124;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cwi3FJa5b4+NMftHkgh7fnnTDPqpkq5WlBQ2r2xM+fA=;
	b=pmrIiwmc4Siyu+CSoYRzA4LbW2rCJUQjXJT1aXyprHIynTTLuhQxHDgmfYGGBApa92+x
	 Nlt+6C842BadAZTJVtdPr8CI8TiYkyUodkBKiTomWsCdGa9EcnBul3VkLna3kmVqbWh9R
	 dKTGDVdXpB+qOsnoJnym56X2IhSgfAJS4aK57razbJMDplwbgHQ3y/dfZOyAedLBj7YcM
	 bhsY6j1HMYu6wRkpNN9TSep2CHq1m7AwoD7Dp1n2MaD6ixsPmzfGl50l5PDkSeezd5p2a
	 IeLWBo9IieVky+gIqyrQllznKkConM/tRcoeauKeeGcEt1RH5dvj8t9GmOJ38G+8pHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TWTjj2m3;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C23606A31A;
	Wed, 23 Dec 2026 21:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TWTjj2m3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798063124; x=1829599124;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7OdvkxkKsprdS2aE3+6DZpIKWxJrSvvsqchliZ5jwxE=;
  b=TWTjj2m3bNa6u7DunzkXkkOzbUSURa1n6e06AfIqcXR2QUX65MIFb0h0
   5kszCIEutLYeEaSmQuwyqeubDXDJTr2zZLk8Veyd5TniGG6bfd9E8jDZa
   1DPcac/rtxG0kiosL83DQZdd6P2nh9BavzmhTPN0h6kcaWSQehlhFrfUA
   LnEBIZuBCbN0+3xfu6E0VYci27zpiw+qE7BiThHJwh6fQX/q5XfMlGRyy
   guACY0pfKm3kRDJop0SDBpZGX46H7EyFDq9zmyemTi0UJg1C/+l6Az2CL
   01oaa3BP7rqUXCwPjk7cc6AQuNAllfJJ+68GWCu8gh8uFJ31tp1G1laig
   w==;
X-CSE-ConnectionGUID: b9c/BBHoScue7q+/B0R3uA==
X-CSE-MsgGUID: cetD8xIUSNWMWcORsxwC9A==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1089603"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="1089603"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 13:58:43 -0800
X-CSE-ConnectionGUID: p65RhsrNQTq444lgRdNUew==
X-CSE-MsgGUID: BVRTaM5GT7e6qKol0qDUMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="21104000"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 13:58:39 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgUM1-000000001Uh-0eJv;
	Wed, 23 Dec 2026 21:58:37 +0000
Date: Wed, 23 Dec 2026 22:58:15 +0100
From: kernel test robot <lkp@intel.com>
To: Wenjie Qiao via B4 Relay <devnull+wenjie.qiao.amlogic.com@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	Wenjie Qiao <wenjie.qiao@amlogic.com>
Subject: Re: [PATCH 1/3] drm/meson: add IVCS HDMI TX bridge support [1/3]
Message-ID: <20261223224817.TUDoHAlI-lkp@intel.com>
References: <20261223-ivcs-bridge-v1-1-fafd18e39de8@amlogic.com>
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
In-Reply-To: <20261223-ivcs-bridge-v1-1-fafd18e39de8@amlogic.com>

Hi Wenjie,

kernel test robot noticed the following build errors:

[auto build test ERROR on 204d9a62039b78714199e4e77b03d07618af1f3e]

url:    https://github.com/intel-lab-lkp/linux/commits/Wenjie-Qiao-via-B4-Relay/drm-meson-add-IVCS-HDMI-TX-bridge-support-1-3/20261223-075224
base:   204d9a62039b78714199e4e77b03d07618af1f3e
patch link:    https://lore.kernel.org/r/20261223-ivcs-bridge-v1-1-fafd18e39de8%40amlogic.com
patch subject: [PATCH 1/3] drm/meson: add IVCS HDMI TX bridge support [1/3]
config: csky-randconfig-2000-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223224817.TUDoHAlI-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223224817.TUDoHAlI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223224817.TUDoHAlI-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/gpu/drm/meson/meson_ivcs_hdmi.ko: symbol '__udivdi3' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
