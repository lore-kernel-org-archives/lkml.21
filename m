Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555749;
	b=AZE1Z8GmtSey6ND5c9G2rBwaSo7gNFMnrFAPOs5OWSY11ZiiJA1buZfi+kwE1MOVWthb
	 6ajZ4t2yjZw+DR30sShjCed3xotBToYOLF6Ll9dW6MYUqXOIJRaS4/W7bI0UiKblLRoNt
	 mlostyuVy5t0oEV0bAtlDmfeABBIgsmLU2fyL0ud9EB200wrMM4x7CtI+4MEyPGnG58Eo
	 twh0Xv7o8zXf6FkxAB9NszeqTw3porc5cKJTXjwWlDTOOJ3qTQOWI09nN2J7NGAlmZGCX
	 Svy+R5vxS2O/YOVUSVHXsMOz4xEDOMxgMVfP8QB5Brl8oZJnICG7PEIEzRUCNRYhXQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555749;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TRdRLHLmro1AYYgu0Y6OlUZiCPvx3x2MFgppiX0P2h0=;
	b=PYzsqsakBEnf191jxIbmxwpFQoTRCw7t1BqbdepUKOeuM5bSy7WSZJKvOoTvqwH2ckK7
	 YnGGbr0g/OO3gRZTGEJm+bCr+kkJqnN0eNS0ALDwv+ly6r9T5JA2SeMW3uAH6hdt5IjEy
	 xs3ILqfQRHOEbS6oUU9q5z5PLQT4RMfR7eSRzl7+9uFBtviF1DtfJGFqM+G5PY31azOSt
	 t8EL120NtyNYlS7rDGKNw/duaQYD62z4y000eNgc67Er0HhRMdapdSzMdYTfnLsZdEAvq
	 yFXu3RKumA/V6LYAAqBu9AMxAIHv+Nzsw0CDrWrmdxnGm8hOv0kvh2Te66s/TyXCuiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KgxgIRTL;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00C1606A323
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B00C1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KgxgIRTL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797555747; x=1829091747;
  h=date:from:to:cc:subject:message-id;
  bh=TRdRLHLmro1AYYgu0Y6OlUZiCPvx3x2MFgppiX0P2h0=;
  b=KgxgIRTLkRDVOJJrPdcG/x3EDlpm5GQxm7YtKReAgSPkwd17zBS9pOMS
   2S9dzNblEllHAFRSFULmZ6eJsKGBRHWYFFOwdwbnVhwSqHAZ9YFc5HBxg
   ewPNlFaIn5482MaqUkgKxMBwJRHMoKmLbtO9GE0QzNLSeIw5QMy8ZPUXw
   e8+VX1bajb9g4+AhFqbSeqHL7NRGYC1GJJ/gNpUmFKg2q4ggI4hspLidR
   YRNIGp5QPptq9c4bYm6ZtrKrWY/+JVx/5al6ZhCiuBER+Jpjy9p+MxFjp
   FWXQY7PCGjnJsCN45/tGd1rL4IH29rYgcCGOY9CnOFS2Pe1XJ32LFgskB
   A==;
X-CSE-ConnectionGUID: h5b+dK3AT++Dlhgb7CU7Dg==
X-CSE-MsgGUID: mLfymuZYQtWKtVoOSAvdcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6565937"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6565937"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:02:27 -0800
X-CSE-ConnectionGUID: 8yhJWANrQXaR7oEPK0mugw==
X-CSE-MsgGUID: xGtxnwWZQJq2c8oIdxqv6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9368249"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 17 Dec 2026 17:02:25 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeMMY-000000004M5-30F5;
	Fri, 18 Dec 2026 01:02:22 +0000
Date: Fri, 18 Dec 2026 02:01:43 +0100
From: kernel test robot <lkp@intel.com>
To: Austin Zheng <Austin.Zheng@amd.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alex Deucher <alexander.deucher@amd.com>,
 Dillon Varone <dillon.varone@amd.com>, waynelin <Wayne.Lin@amd.com>
Subject: 
 drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c:407:140-184: ERROR:
 test of a variable/field address
Message-ID: <20261218020046.HxkrQ9bZ-lkp@intel.com>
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
head:   f6d1bb828be5f391126146200bc99f4b4ad0fee3
commit: e6a8a000cfe6a1106c17ab4a47eb6dd21596968c drm/amd/display: Rename dml2 to dml2_0 folder
date:   1 year, 2 months ago
config: x86_64-randconfig-2101-20261216 (https://download.01.org/0day-ci/archive/20261218/20261218020046.HxkrQ9bZ-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: e6a8a000cfe6 ("drm/amd/display: Rename dml2 to dml2_0 folder")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218020046.HxkrQ9bZ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c:407:140-184: ERROR: test of a variable/field address

vim +407 drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c

7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  353  
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  354  void dml_print_mode_support(struct display_mode_lib_st *mode_lib, dml_uint_t j)
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  355  {
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  356  	dml_print("DML: MODE SUPPORT: ===============================================\n");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  357  	dml_print("DML: MODE SUPPORT: Voltage State %d\n", j);
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  358  	dml_print("DML: MODE SUPPORT:     Mode Supported              : %s\n", mode_lib->ms.support.ModeSupport[j] == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  359  	dml_print("DML: MODE SUPPORT:     Scale Ratio And Taps                : %s\n", mode_lib->ms.support.ScaleRatioAndTapsSupport == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  360  	dml_print("DML: MODE SUPPORT:     Source Format Pixel And Scan        : %s\n", mode_lib->ms.support.SourceFormatPixelAndScanSupport == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  361  	dml_print("DML: MODE SUPPORT:     Viewport Size                       : %s\n", mode_lib->ms.support.ViewportSizeSupport[j] == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  362  	dml_print("DML: MODE SUPPORT:     Link Rate Does Not Match DP Version        : %s\n", mode_lib->ms.support.LinkRateDoesNotMatchDPVersion == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  363  	dml_print("DML: MODE SUPPORT:     Link Rate For Multistream Not Indicated    : %s\n", mode_lib->ms.support.LinkRateForMultistreamNotIndicated == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  364  	dml_print("DML: MODE SUPPORT:     BPP For Multi stream Not Indicated         : %s\n", mode_lib->ms.support.BPPForMultistreamNotIndicated == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  365  	dml_print("DML: MODE SUPPORT:     Multistream With HDMI Or eDP               : %s\n", mode_lib->ms.support.MultistreamWithHDMIOreDP == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  366  	dml_print("DML: MODE SUPPORT:     Exceeded Multistream Slots                 : %s\n", mode_lib->ms.support.ExceededMultistreamSlots == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  367  	dml_print("DML: MODE SUPPORT:     MSO Or ODM Split With Non DP Link          : %s\n", mode_lib->ms.support.MSOOrODMSplitWithNonDPLink == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  368  	dml_print("DML: MODE SUPPORT:     Not Enough Lanes For MSO                   : %s\n", mode_lib->ms.support.NotEnoughLanesForMSO == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  369  	dml_print("DML: MODE SUPPORT:     LinkCapacitySupport                        : %s\n", mode_lib->ms.support.LinkCapacitySupport == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  370  	dml_print("DML: MODE SUPPORT:     P2IWith420                                 : %s\n", mode_lib->ms.support.P2IWith420 == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  371  	dml_print("DML: MODE SUPPORT:     DSCOnlyIfNecessaryWithBPP                  : %s\n", mode_lib->ms.support.DSCOnlyIfNecessaryWithBPP == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  372  	dml_print("DML: MODE SUPPORT:     DSC422NativeNotSupported                   : %s\n", mode_lib->ms.support.DSC422NativeNotSupported == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  373  	dml_print("DML: MODE SUPPORT:     MPCCombineMethodIncompatible               : %s\n", mode_lib->ms.support.MPCCombineMethodIncompatible == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  374  	dml_print("DML: MODE SUPPORT:     ODMCombineTwoToOneSupportCheckOK           : %s\n", mode_lib->ms.support.ODMCombineTwoToOneSupportCheckOK == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  375  	dml_print("DML: MODE SUPPORT:     ODMCombineFourToOneSupportCheckOK          : %s\n", mode_lib->ms.support.ODMCombineFourToOneSupportCheckOK == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  376  	dml_print("DML: MODE SUPPORT:     NotEnoughDSCUnits                          : %s\n", mode_lib->ms.support.NotEnoughDSCUnits == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  377  	dml_print("DML: MODE SUPPORT:     NotEnoughDSCSlices                         : %s\n", mode_lib->ms.support.NotEnoughDSCSlices == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  378  	dml_print("DML: MODE SUPPORT:     ImmediateFlipOrHostVMAndPStateWithMALLFullFrameOrPhantomPipe : %s\n", mode_lib->ms.support.ImmediateFlipOrHostVMAndPStateWithMALLFullFrameOrPhantomPipe == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  379  	dml_print("DML: MODE SUPPORT:     InvalidCombinationOfMALLUseForPStateAndStaticScreen          : %s\n", mode_lib->ms.support.InvalidCombinationOfMALLUseForPStateAndStaticScreen == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  380  	dml_print("DML: MODE SUPPORT:     DSCCLKRequiredMoreThanSupported            : %s\n", mode_lib->ms.support.DSCCLKRequiredMoreThanSupported == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  381  	dml_print("DML: MODE SUPPORT:     PixelsPerLinePerDSCUnitSupport             : %s\n", mode_lib->ms.support.PixelsPerLinePerDSCUnitSupport == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  382  	dml_print("DML: MODE SUPPORT:     DTBCLKRequiredMoreThanSupported            : %s\n", mode_lib->ms.support.DTBCLKRequiredMoreThanSupported == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  383  	dml_print("DML: MODE SUPPORT:     InvalidCombinationOfMALLUseForPState       : %s\n", mode_lib->ms.support.InvalidCombinationOfMALLUseForPState == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  384  	dml_print("DML: MODE SUPPORT:     ImmediateFlipRequiredButTheRequirementForEachSurfaceIsNotSpecified : %s\n", mode_lib->ms.support.ImmediateFlipRequiredButTheRequirementForEachSurfaceIsNotSpecified == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  385  	dml_print("DML: MODE SUPPORT:     ROB Support                                : %s\n", mode_lib->ms.support.ROBSupport[j] == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  386  	dml_print("DML: MODE SUPPORT:     DISPCLK DPPCLK Support                     : %s\n", mode_lib->ms.support.DISPCLK_DPPCLK_Support[j] == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  387  	dml_print("DML: MODE SUPPORT:     Total Available Pipes Support              : %s\n", mode_lib->ms.support.TotalAvailablePipesSupport[j] == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  388  	dml_print("DML: MODE SUPPORT:     Number Of OTG Support                      : %s\n", mode_lib->ms.support.NumberOfOTGSupport == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  389  	dml_print("DML: MODE SUPPORT:     Number Of DP2p0 Support                    : %s\n", mode_lib->ms.support.NumberOfDP2p0Support == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  390  	dml_print("DML: MODE SUPPORT:     Writeback Latency Support                  : %s\n", mode_lib->ms.support.WritebackLatencySupport == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  391  	dml_print("DML: MODE SUPPORT:     Writeback Scale Ratio And Taps Support     : %s\n", mode_lib->ms.support.WritebackScaleRatioAndTapsSupport == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  392  	dml_print("DML: MODE SUPPORT:     Cursor Support                             : %s\n", mode_lib->ms.support.CursorSupport == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  393  	dml_print("DML: MODE SUPPORT:     Pitch Support                              : %s\n", mode_lib->ms.support.PitchSupport == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  394  	dml_print("DML: MODE SUPPORT:     Viewport Exceeds Surface                   : %s\n", mode_lib->ms.support.ViewportExceedsSurface == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  395  	dml_print("DML: MODE SUPPORT:     Prefetch Supported                         : %s\n", mode_lib->ms.support.PrefetchSupported[j] == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  396  	dml_print("DML: MODE SUPPORT:     VActive Bandwith Support                   : %s\n", mode_lib->ms.support.VActiveBandwithSupport[j] == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  397  	dml_print("DML: MODE SUPPORT:     Dynamic Metadata Supported                 : %s\n", mode_lib->ms.support.DynamicMetadataSupported[j] == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  398  	dml_print("DML: MODE SUPPORT:     Total Vertical Active Bandwidth Support    : %s\n", mode_lib->ms.support.TotalVerticalActiveBandwidthSupport[j] == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  399  	dml_print("DML: MODE SUPPORT:     VRatio In Prefetch Supported               : %s\n", mode_lib->ms.support.VRatioInPrefetchSupported[j] == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  400  	dml_print("DML: MODE SUPPORT:     PTE Buffer Size Not Exceeded               : %s\n", mode_lib->ms.support.PTEBufferSizeNotExceeded[j] == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  401  	dml_print("DML: MODE SUPPORT:     DCC Meta Buffer Size Not Exceeded          : %s\n", mode_lib->ms.support.DCCMetaBufferSizeNotExceeded[j] == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  402  	dml_print("DML: MODE SUPPORT:     Non supported DSC Input BPC                : %s\n", mode_lib->ms.support.NonsupportedDSCInputBPC == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  403  	dml_print("DML: MODE SUPPORT:     Exceeded MALL Size                         : %s\n", mode_lib->ms.support.ExceededMALLSize == false ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  404  	dml_print("DML: MODE SUPPORT:     Host VM or Immediate Flip Supported        : %s\n", ((mode_lib->ms.cache_display_cfg.plane.HostVMEnable == false && !mode_lib->scratch.dml_core_mode_support_locals.ImmediateFlipRequiredFinal) || mode_lib->ms.support.ImmediateFlipSupportedForState[j]) ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  405  	dml_print("DML: MODE SUPPORT:     dram clock change support                  : %s\n", mode_lib->scratch.dml_core_mode_support_locals.dram_clock_change_support == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  406  	dml_print("DML: MODE SUPPORT:     f_clock change support                     : %s\n", mode_lib->scratch.dml_core_mode_support_locals.f_clock_change_support == true ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28 @407  	dml_print("DML: MODE SUPPORT:     USR Retraining Support                     : %s\n", (!mode_lib->ms.policy.USRRetrainingRequiredFinal || &mode_lib->ms.support.USRRetrainingSupport[j]) ? "Supported" : "NOT Supported");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  408  	dml_print("DML: MODE SUPPORT: ===============================================\n");
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  409  }
7966f319c66d946 drivers/gpu/drm/amd/display/dc/dml2/display_mode_util.c Qingqing Zhuo 2023-07-28  410  

:::::: The code at line 407 was first introduced by commit
:::::: 7966f319c66d9468623c6a6a017ecbc0dd79be75 drm/amd/display: Introduce DML2

:::::: TO: Qingqing Zhuo <Qingqing.Zhuo@amd.com>
:::::: CC: Alex Deucher <alexander.deucher@amd.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
