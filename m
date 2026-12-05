Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464565;
	b=rG317HIY8vD0jYIDCKPyaUwsUjesu0j5Ss5yGWBNB4GSRWtISQVeHrptvkVA18fUSEnN
	 BZ6Av0U+YhS0owNxXcpNg2seREXztaqvrngvzy8TZZHbvr8UnVuOnbEWMwiDw35GImgRN
	 CLIol6t0Pzg+VewT2nymltYUXE+Nzhpg8PfBwDMpFiQSAWVOigR4VhGs2ZPpXWmaOW+c0
	 MzOSUB54Wh17hMvt7DA+4uorYQS+4xBJuZed6ICYIffzFVvXFv/b+tnfLnnIEHa38KoGL
	 BHRwYHLVMEuV59f7rxixGjoL34aH4QfCaPiRLHcAtv79/fHfu3xuvYNBSKTPkhn5sOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464565;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BHfVT3KJdBUbozOlAjJKppfBN+OzFpUP6JnOAKqZTl8=;
	b=QRZ93/8iLrYI2d3wgUjaFgyr9ki+iknGru1v9/3kiSHsHPkhcFdctXUUXQNiLMil+J67
	 KeO1vZ+LhaRS+XsD5dwis15zwFwHKbAhly/sBYYmNv5pHwugq14J4Yyjtrp6wLBnVm6yU
	 BQsGrWCiDoDMh+N4vtYFKTDsykPhkIfMswTJyRtmx49VYi+CmJk5gfhxRsQM81lktNY0h
	 /mg3D7kZRxLLa0aU+ShCTNjyQUlsdE3hb/whMEeziNf7Gd8EaCNDQi3MiZbHO1cjJMGmf
	 sRTyyvbH6uqhKlztqjBL1FH1tC/MJjYlil2GFKMAJa6oAf53Su/M5EPDB+9zwFNe4MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aDKl7pak;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EAA606A695
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 09:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33EAA606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aDKl7pak
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464565; x=1828000565;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BHfVT3KJdBUbozOlAjJKppfBN+OzFpUP6JnOAKqZTl8=;
  b=aDKl7pak0lSv8Ag+9MRfze+SVjpBVN6K1P6XC6h/ioh6mUVy5w/gvArT
   rOaL1poYG7VznbMJEmNWU4PG+guxJpxi2ZpA82DjgAVgAWmbYnQM2nWCm
   mjnZtLZklBmNr4pE0Agg++TxYXYENb7pSEt1Qbf1zCKgoyjur2ACxlpWd
   Ju5rp4ZeEhS1v/lFpe7Td0UQOrCL+VgQl4JTLfXG4bl9+uaiA39jSe8qm
   YTjIwP4/xNdW7JhGtgfuzcYj7CwUvDYNnBS+pATohAFlKnmd48sdvntUA
   W0XfMV5sjJKloLnpCPrD0e97GDvv5B0tsR8c4nRWqrlRyNFT62+PeJupb
   Q==;
X-CSE-ConnectionGUID: 3zPNAodtQXWsQDqAX0t0Lw==
X-CSE-MsgGUID: luTVqfloTHO3GNm3/LoeEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442168"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442168"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:04 -0800
X-CSE-ConnectionGUID: wW1S6GZvSiS9zFrf+NQ8mA==
X-CSE-MsgGUID: YLcxHa/0SN6MfAMRl+0FNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292196"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m2M-0mst;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:26 +0800
From: kernel test robot <lkp@intel.com>
To: Robert Mader <robert.mader@collabora.com>,
	dri-devel@lists.freedesktop.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Pekka Paalanen <pekka.paalanen@collabora.com>,
	Harry Wentland <harry.wentland@amd.com>,
	Melissa Wen <mwen@igalia.com>,
	Sebastian Wick <sebastian.wick@redhat.com>,
	Robert Mader <robert.mader@collabora.com>,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Oarora Etimis <oaroraetimis@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Leandro Ribeiro <leandro.ribeiro@collabora.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] drm/vkms: Add support for
 DRM_COLOROP_1D_CURVE_GAMMA24
Message-ID: <20261205052018.UwTod31F-lkp@intel.com>
References: <20261204145427.221618-5-robert.mader@collabora.com>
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
In-Reply-To: <20261204145427.221618-5-robert.mader@collabora.com>

Hi Robert,

kernel test robot noticed the following build errors:

[auto build test ERROR on drm-misc/drm-misc-next]
[also build test ERROR on drm/drm-next drm-tip/drm-tip next-20261203]
[cannot apply to linus/master v7.4-rc5]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Robert-Mader/drm-vkms-Fix-inverse-lut-naming-scheme-in-script/20261204-155340
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/20261204145427.221618-5-robert.mader%40collabora.com
patch subject: [PATCH v2 4/4] drm/vkms: Add support for DRM_COLOROP_1D_CURVE_GAMMA24
config: powerpc64-randconfig-1001-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205052018.UwTod31F-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205052018.UwTod31F-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205052018.UwTod31F-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/vkms/vkms_composer.c:280:8: error: use of undeclared identifier 'DRM_COLOROP_1D_CURVE_GAMMA24'; did you mean 'DRM_COLOROP_1D_CURVE_GAMMA22'?
     280 |                 case DRM_COLOROP_1D_CURVE_GAMMA24:
         |                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                      DRM_COLOROP_1D_CURVE_GAMMA22
   include/drm/drm_colorop.h:119:2: note: 'DRM_COLOROP_1D_CURVE_GAMMA22' declared here
     119 |         DRM_COLOROP_1D_CURVE_GAMMA22,
         |         ^
>> drivers/gpu/drm/vkms/vkms_composer.c:285:8: error: use of undeclared identifier 'DRM_COLOROP_1D_CURVE_GAMMA24_INV'; did you mean 'DRM_COLOROP_1D_CURVE_GAMMA22_INV'?
     285 |                 case DRM_COLOROP_1D_CURVE_GAMMA24_INV:
         |                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                      DRM_COLOROP_1D_CURVE_GAMMA22_INV
   include/drm/drm_colorop.h:128:2: note: 'DRM_COLOROP_1D_CURVE_GAMMA22_INV' declared here
     128 |         DRM_COLOROP_1D_CURVE_GAMMA22_INV,
         |         ^
>> drivers/gpu/drm/vkms/vkms_composer.c:280:8: error: duplicate case value 'DRM_COLOROP_1D_CURVE_GAMMA22'
     280 |                 case DRM_COLOROP_1D_CURVE_GAMMA24:
         |                      ^
   drivers/gpu/drm/vkms/vkms_composer.c:267:8: note: previous case defined here
     267 |                 case DRM_COLOROP_1D_CURVE_GAMMA22:
         |                      ^
>> drivers/gpu/drm/vkms/vkms_composer.c:285:8: error: duplicate case value 'DRM_COLOROP_1D_CURVE_GAMMA22_INV'
     285 |                 case DRM_COLOROP_1D_CURVE_GAMMA24_INV:
         |                      ^
   drivers/gpu/drm/vkms/vkms_composer.c:272:8: note: previous case defined here
     272 |                 case DRM_COLOROP_1D_CURVE_GAMMA22_INV:
         |                      ^
   4 errors generated.
--
>> drivers/gpu/drm/vkms/vkms_colorop.c:16:6: error: use of undeclared identifier 'DRM_COLOROP_1D_CURVE_GAMMA24'; did you mean 'DRM_COLOROP_1D_CURVE_GAMMA22'?
      16 |         BIT(DRM_COLOROP_1D_CURVE_GAMMA24) |
         |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |             DRM_COLOROP_1D_CURVE_GAMMA22
   include/vdso/bits.h:7:30: note: expanded from macro 'BIT'
       7 | #define BIT(nr)                 (UL(1) << (nr))
         |                                            ^
   include/drm/drm_colorop.h:119:2: note: 'DRM_COLOROP_1D_CURVE_GAMMA22' declared here
     119 |         DRM_COLOROP_1D_CURVE_GAMMA22,
         |         ^
>> drivers/gpu/drm/vkms/vkms_colorop.c:17:6: error: use of undeclared identifier 'DRM_COLOROP_1D_CURVE_GAMMA24_INV'; did you mean 'DRM_COLOROP_1D_CURVE_GAMMA22_INV'?
      17 |         BIT(DRM_COLOROP_1D_CURVE_GAMMA24_INV);
         |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |             DRM_COLOROP_1D_CURVE_GAMMA22_INV
   include/vdso/bits.h:7:30: note: expanded from macro 'BIT'
       7 | #define BIT(nr)                 (UL(1) << (nr))
         |                                            ^
   include/drm/drm_colorop.h:128:2: note: 'DRM_COLOROP_1D_CURVE_GAMMA22_INV' declared here
     128 |         DRM_COLOROP_1D_CURVE_GAMMA22_INV,
         |         ^
   2 errors generated.


vim +280 drivers/gpu/drm/vkms/vkms_composer.c

   249	
   250	static void apply_colorop(struct pixel_argb_s32 *pixel, struct drm_colorop *colorop)
   251	{
   252		struct drm_colorop_state *colorop_state = colorop->state;
   253		struct drm_device *dev = colorop->dev;
   254	
   255		if (colorop->type == DRM_COLOROP_1D_CURVE) {
   256			switch (colorop_state->curve_1d_type) {
   257			case DRM_COLOROP_1D_CURVE_SRGB_INV_EOTF:
   258				pixel->r = apply_lut_to_channel_value(&srgb_inv_eotf, pixel->r, LUT_RED);
   259				pixel->g = apply_lut_to_channel_value(&srgb_inv_eotf, pixel->g, LUT_GREEN);
   260				pixel->b = apply_lut_to_channel_value(&srgb_inv_eotf, pixel->b, LUT_BLUE);
   261				break;
   262			case DRM_COLOROP_1D_CURVE_SRGB_EOTF:
   263				pixel->r = apply_lut_to_channel_value(&srgb_eotf, pixel->r, LUT_RED);
   264				pixel->g = apply_lut_to_channel_value(&srgb_eotf, pixel->g, LUT_GREEN);
   265				pixel->b = apply_lut_to_channel_value(&srgb_eotf, pixel->b, LUT_BLUE);
   266				break;
   267			case DRM_COLOROP_1D_CURVE_GAMMA22:
   268				pixel->r = apply_lut_to_channel_value(&gamma22_eotf, pixel->r, LUT_RED);
   269				pixel->g = apply_lut_to_channel_value(&gamma22_eotf, pixel->g, LUT_GREEN);
   270				pixel->b = apply_lut_to_channel_value(&gamma22_eotf, pixel->b, LUT_BLUE);
   271				break;
   272			case DRM_COLOROP_1D_CURVE_GAMMA22_INV:
   273				pixel->r = apply_lut_to_channel_value(&gamma22_inv_eotf, pixel->r,
   274								      LUT_RED);
   275				pixel->g = apply_lut_to_channel_value(&gamma22_inv_eotf, pixel->g,
   276								      LUT_GREEN);
   277				pixel->b = apply_lut_to_channel_value(&gamma22_inv_eotf, pixel->b,
   278								      LUT_BLUE);
   279				break;
 > 280			case DRM_COLOROP_1D_CURVE_GAMMA24:
   281				pixel->r = apply_lut_to_channel_value(&gamma24_eotf, pixel->r, LUT_RED);
   282				pixel->g = apply_lut_to_channel_value(&gamma24_eotf, pixel->g, LUT_GREEN);
   283				pixel->b = apply_lut_to_channel_value(&gamma24_eotf, pixel->b, LUT_BLUE);
   284				break;
 > 285			case DRM_COLOROP_1D_CURVE_GAMMA24_INV:
   286				pixel->r = apply_lut_to_channel_value(&gamma24_inv_eotf, pixel->r,
   287								      LUT_RED);
   288				pixel->g = apply_lut_to_channel_value(&gamma24_inv_eotf, pixel->g,
   289								      LUT_GREEN);
   290				pixel->b = apply_lut_to_channel_value(&gamma24_inv_eotf, pixel->b,
   291								      LUT_BLUE);
   292				break;
   293			default:
   294				drm_WARN_ONCE(dev, true,
   295					      "unknown colorop 1D curve type %d\n",
   296					      colorop_state->curve_1d_type);
   297				break;
   298			}
   299		} else if (colorop->type == DRM_COLOROP_CTM_3X4) {
   300			if (colorop_state->data)
   301				apply_3x4_matrix(pixel,
   302						 (struct drm_color_ctm_3x4 *)colorop_state->data->data);
   303		} else if (colorop->type == DRM_COLOROP_FIXED_MATRIX) {
   304			/*
   305			 * Fixed Matrix is a no-op here. YUV-to-RGB conversion
   306			 * is handled at format read time via the
   307			 * conversion_matrix set in vkms_plane_atomic_update().
   308			 */
   309		}
   310	}
   311	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
