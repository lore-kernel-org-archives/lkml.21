Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743501;
	b=28CQuRXkKxASupGY0XgVSQWDk2DA1r+qnnIq4/cAAGZ0Hj1F6SA3jfvuJOgtu/t3q2XK
	 /5GGoJVSnhG4gV7ZEOVQIA9FFNOGpdJlOHeFgLjcPgcVEpRrzoZGKSKwZsfZ49PZGVHA9
	 77jBeb1xcH02UWfF/QJWLsaavPfCyK9unMoXqGPmhsMXTCMH/vSvKb5FJLA338562TM0B
	 dvCB1XUGiJMSU/C9kw0lZrXbs2EqfdfJj0FvQ55xoXYRDFyFsi7hUN8Z7tpIrBg+jk12J
	 01NXwlTDfs05+OUQ72hr5GAev9AbeKKXYEfcSSAuxJqM8F+f8JwcfrcIyNTfGywyarg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743501;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=eM9g7t9TvYF3ZTvK8IOxuCY8moWSX/CPBqbObqKYlHY=;
	b=2X7ouWk69SDfIARCwPY2Qh73LblaGI9f8x4wreDjK8xpEyBglu5VEgyXljgcMpUfLQD0
	 D3P/GgGWf3PIIQIykynoEn+xeDrJBIB7+BlbLPYTOMyra55hYoMJgG3fgSIKdTzjMwKJc
	 3xCte0qzRglLwn5RNu64Jhd176aXWAEIEQ7WCvItL7yLpsOp9Ve3BxOiy5aKe8onfj9h8
	 cmAn47M5h6txyL3Lx4eRuNvo1jEoUByH4UeboMaOzPwTL9g5nI3kF6sNiXga82aCNGVUf
	 b/O4AucZ2MpWkDuJhL30xQsy7jCByzxCct592Klfraaud//kmsAj7X60+WplZWBAqHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="QVZ/axf1";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3715606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3715606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QVZ/axf1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798743500; x=1830279500;
  h=date:from:to:cc:subject:message-id;
  bh=eM9g7t9TvYF3ZTvK8IOxuCY8moWSX/CPBqbObqKYlHY=;
  b=QVZ/axf1Bo0485rDTazGMLvP4pmDRW6L57jn8qj3MKDeSKnx03bezOCu
   CiLjd+DBtcAFIFck7IrV0CwXS4lxvsK7FRWtFvSSBO+3XXIWuc3n0yFKl
   +l1vVH8/2lI/OF7aBJqBqbWmN8joGzzn6UQ5xNYhz4VYue7XstU9Ti3zh
   l/BRMWcf+bptnWd4QPYAIr0Xu2Fm8Zu96WjXRewkl/ID5kTScvQ5KXNHG
   /gbBWLewu7KYkz4bDCIUhIpgdEDwdeUFWC9PQ/jdc++Z6ksRJMfNC4N7u
   Ap7CARhbFxA9SCgngwm597gxWvRWMv7OR5qmdaddSNU/BkC19eBEUi7oV
   g==;
X-CSE-ConnectionGUID: vb8QNIRDQTWqSvxZFPIkeQ==
X-CSE-MsgGUID: Nyo4BVnqRFmBmFQK34f/jw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7547085"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7547085"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 10:58:19 -0800
X-CSE-ConnectionGUID: Zl7LbXJ2TLKTRoPESq+OgQ==
X-CSE-MsgGUID: k2lUL6JGROCdzlSEAdsUeg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="21250527"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 31 Dec 2026 10:58:18 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjLLr-000000000Yl-3fTT;
	Thu, 31 Dec 2026 18:58:15 +0000
Date: Thu, 31 Dec 2026 19:57:35 +0100
From: kernel test robot <lkp@intel.com>
To: Hermes Wu <Hermes.wu@ite.com.tw>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Hans Verkuil <hverkuil@kernel.org>
Subject: drivers/media/i2c/it6625.c:904:1-20:
 it6625_enable_stream_locked() asserts &it6625->it6625_lock is held but lacks
 __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)
Message-ID: <20261231195302.wQ6EPVVm-lkp@intel.com>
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
head:   98540d5e5c12be07ea1ea735db8e9f76a9eb5b51
commit: 142e5f00bd57ffdc03fcec2699f95f0cc6b7e9c6 media: i2c: add driver for ITE IT6625/IT6626
date:   4 months ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231195302.wQ6EPVVm-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 142e5f00bd57 ("media: i2c: add driver for ITE IT6625/IT6626")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231195302.wQ6EPVVm-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/media/i2c/it6625.c:904:1-20: it6625_enable_stream_locked() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)
>> drivers/media/i2c/it6625.c:924:1-20: it6625_set_mipi_config_locked() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)

vim +904 drivers/media/i2c/it6625.c

   898	
   899	static void it6625_enable_stream_locked(struct it6625 *it6625, bool enable)
   900	{
   901		struct v4l2_subdev *sd = &it6625->sd;
   902		int val;
   903	
 > 904		lockdep_assert_held(&it6625->it6625_lock);
   905	
   906		v4l2_dbg(3, debug, sd, "%s: %sable",
   907			 __func__, enable ? "en" : "dis");
   908	
   909		val = enable ? B_MIPI_OUTPUT : 0;
   910		it6625_set_bits(it6625, REG_MIPI_CONTROL, B_MIPI_OUTPUT, val);
   911		it6625_update_config(it6625);
   912	}
   913	
   914	static void it6625_enable_stream(struct it6625 *it6625, bool enable)
   915	{
   916		guard(mutex)(&it6625->it6625_lock);
   917		it6625_enable_stream_locked(it6625, enable);
   918	}
   919	
   920	static void it6625_set_mipi_config_locked(struct it6625 *it6625, u32 cfg_val)
   921	{
   922		u8 mipi_data_type;
   923	
 > 924		lockdep_assert_held(&it6625->it6625_lock);
   925	
   926		dev_dbg(it6625->dev, "mipi_data_type = 0x%x", cfg_val);
   927	
   928		mipi_data_type = cfg_val & 0xFF;
   929		it6625_write_byte(it6625, REG_MIPI_DATA_TYPE, mipi_data_type);
   930		it6625_update_config(it6625);
   931	}
   932	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
