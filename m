Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582599;
	b=RcsIply1PQHu/gb4YWrfLWv9X72Ju6SDByzTpIjJp1XBZ5pGiCsMzU8hqjI0FbXrKyxP
	 MXyXJqUr0sWpFWXxkWDxN2zPUYUI+S4snEoOTdjlbA5mJKaCqEDwDMLEHFs9XKSRPNZc8
	 mdlyDVHfLikfZsRtx7fu76NB4JOEVSa78Dcwv0UEaqcvN+758rhHnjf0N3kbD3Z2Quu9w
	 /1lLLCYHAV1OROWmcT8kaQlRC0ExYK56mTFNhtT7ek8ozawVnTpV0sZPfN8jG5ruGPG8x
	 rVEckzLuHM5RXlxKWTgtPqJLfrgHOGHU8zP2QSNMvhAocRmAZGX992nyMbhv8vp2d1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+W9Lrik9qxBU/ogaJ8+6fZ/HeTEmClGoCZyk/+7Ehc0=;
	b=EO/9SsrzKc4zxOolmIi16F9Ip8vah7OXOGSACv4Fc8BJJVyBH6Hx7lK4GbmMQA24px1y
	 I2aqiTOPPYBzEkDUDudFNY58es9pi2o8KCrBi2eMX71SIbN/lLrxBJV9Anuu2kF2vuGuV
	 qX2yGGrpNp8GrqEktJmB8gL0w1XDYJSSJl6Zb1TURTihFeRZXmM0/Oqaovj3K1vUFuC4W
	 b0O08wTrY5jbynAXQ/mEPtKSvI1o/p6ZX85RRgrBSaH7/9wklnUJ1puLy9cEExqRIdMj5
	 Xk+zJoF5N24Ur07ZayurNSotDKRaE9la9ENDOdkux1DqVgd93JrDfp7D1jLtAyuhS1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hWe6lrXc;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C434606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C434606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hWe6lrXc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797582598; x=1829118598;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+W9Lrik9qxBU/ogaJ8+6fZ/HeTEmClGoCZyk/+7Ehc0=;
  b=hWe6lrXcfjRESBhEQIz7Woz5f8rZC5e1a4xS7XMAqN2i+YbxyQ311JCL
   jh4JUsKe4Pgxgk83eHc39UcPqyt/6kxwejqRuV7EbCwiSa0zkn4I3QB2J
   42E5p70cO2G1EGdzAvo+A0eUgx5y7ECJpvgTsHvF4YKh2nOQ0jq4HEePS
   LPPo7X+qx0TaPxGooTqW5rQJE272fbjW5hlcL49dT19fZgEnXKF8RWGNW
   ZhBcIMvJMQDm2ByJSOGB7O6IgPnCkJJL0uZcYcCK9+sYwvCTvjTx+Lfe7
   GoZGtEuGGywawbPxdSPyunC36nj90IZbPJvsJkslpX0atDg1klDqDOhN0
   g==;
X-CSE-ConnectionGUID: /P5x6tcPRteq3pAD3JEyzw==
X-CSE-MsgGUID: Fc1kx1q7TwOhRjwobewW8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6776495"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6776495"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:29:58 -0800
X-CSE-ConnectionGUID: wjfWIuWYRrmXVzNwELbf7A==
X-CSE-MsgGUID: 873a1OnSRlqkTLnl4QBydA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17676238"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 18 Dec 2026 00:29:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeTLb-000000004Vt-2tjd;
	Fri, 18 Dec 2026 08:29:51 +0000
Date: Fri, 18 Dec 2026 09:28:52 +0100
From: kernel test robot <lkp@intel.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>,
	=?iso-8859-1?Q?Adri=E1n?= Larumbe <adrian.larumbe@collabora.com>
Cc: oe-kbuild-all@lists.linux.dev,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Heiko Stuebner <heiko@sntech.de>, dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/panfrost: keep the GPU clock low while runtime
 suspended
Message-ID: <20261218092310.LZcsAoyC-lkp@intel.com>
References: <20261217215543.3502753-1-giulio.benetti@benettiengineering.com>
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
In-Reply-To: <20261217215543.3502753-1-giulio.benetti@benettiengineering.com>

Hi Giulio,

kernel test robot noticed the following build errors:

[auto build test ERROR on drm-misc/drm-misc-next]
[also build test ERROR on linus/master v7.4-rc7 next-20261217]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Giulio-Benetti/drm-panfrost-keep-the-GPU-clock-low-while-runtime-suspended/20261217-225543
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/20261217215543.3502753-1-giulio.benetti%40benettiengineering.com
patch subject: [PATCH] drm/panfrost: keep the GPU clock low while runtime suspended
config: alpha-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218092310.LZcsAoyC-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218092310.LZcsAoyC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218092310.LZcsAoyC-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from <command-line>:
   drivers/gpu/drm/panfrost/panfrost_devfreq.c: In function 'panfrost_devfreq_target':
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:22: note: in expansion of macro 'READ_ONCE'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                      ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:22: note: in expansion of macro 'READ_ONCE'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                      ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:22: note: in expansion of macro 'READ_ONCE'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                      ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:22: note: in expansion of macro 'READ_ONCE'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                      ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:22: note: in expansion of macro 'READ_ONCE'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                      ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                          ^
   include/linux/compiler_types.h:626:27: note: in definition of macro '__unqual_scalar_typeof'
     626 |                 _Generic((x),                                           \
         |                           ^
   include/asm-generic/rwonce.h:50:9: note: in expansion of macro '__READ_ONCE'
      50 |         __READ_ONCE(x);                                                 \
         |         ^~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:22: note: in expansion of macro 'READ_ONCE'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                      ^~~~~~~~~
   In file included from arch/alpha/include/asm/rwonce.h:33,
                    from include/linux/compiler.h:394,
                    from include/linux/err.h:5,
                    from include/linux/clk.h:12,
                    from drivers/gpu/drm/panfrost/panfrost_devfreq.c:4:
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                          ^
   include/asm-generic/rwonce.h:44:73: note: in definition of macro '__READ_ONCE'
      44 | #define __READ_ONCE(x)  (*(const volatile __unqual_scalar_typeof(x) *)&(x))
         |                                                                         ^
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:22: note: in expansion of macro 'READ_ONCE'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                      ^~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:22: note: in expansion of macro 'READ_ONCE'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                      ^~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:22: note: in expansion of macro 'READ_ONCE'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                      ^~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:22: note: in expansion of macro 'READ_ONCE'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                      ^~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:22: note: in expansion of macro 'READ_ONCE'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                      ^~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)


vim +92 drivers/gpu/drm/panfrost/panfrost_devfreq.c

    71	
    72	static int panfrost_devfreq_target(struct device *dev, unsigned long *freq,
    73					   u32 flags)
    74	{
    75		struct panfrost_device *pfdev = dev_get_drvdata(dev);
    76		struct dev_pm_opp *opp;
    77		int err;
    78	
    79		opp = devfreq_recommended_opp(dev, freq, flags);
    80		if (IS_ERR(opp))
    81			return PTR_ERR(opp);
    82		dev_pm_opp_put(opp);
    83	
    84		err = dev_pm_opp_set_rate(dev, *freq);
    85		if (!err)
    86			pfdev->pfdevfreq.current_frequency = *freq;
    87	
    88		/*
    89		 * The rate is restored when the GPU is resumed, after its power domain
    90		 * is switched on.
    91		 */
  > 92		if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
    93			     READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
    94			panfrost_devfreq_set_suspend_rate(pfdev);
    95	
    96		return err;
    97	}
    98	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
