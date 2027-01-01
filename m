Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798840451;
	b=ZsnN4qr/DK83z8D9O0kE3D0jsJugFue6tAI6oAap3MQ0QO+wPimBUk097J+ZmVUTKR1W
	 nBJ0Rz0GSExhxKqWn08PR9DSU/4t6WPjpo4skUl9wJAa+6SyTuM7vGWRdy/PKa2iaFGNx
	 YokizNfgYmAL49TvZfUaW5A9mVgRE05iJ+4aV7M5eHrK9MvrUM6d1cr1MoZUY/qpOM9KI
	 8Z92rj+dGYGjIB7B3nQ0jN6BikxN5SKEtiTaO3g6yASfi1VLC3C+AzvM2Z/mYCyyG4RNi
	 G8ZM72Ir0+W+OrhaFO9yxuBlMA6KAJfDsTfcQdqqtiM3/sQKU6TnetHGglvNxiHu44Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840451;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vtlBN/X+vUMeIbgRsexrlgeNyEG4rddzEPLuFSay4OM=;
	b=i8VcOPvNVepSDxAwSU1dlMsYJWKHBcrisy9gV5ICUbZqG4nevcO0oyJ8bNuWFSOfk8Iu
	 ZpZ5g+rRYiBQ0Q0bKuRu4ZcDwimihFVEQI+dxbbPYIRfG0bGEHadAXyEFuqbqIHdnMSzN
	 6NkFkpDSjW9mWTUVVjxV52U3WVlgspxpBINgsG/0RFXbdQRAIBJ3dXrmXctDaqBFq5oPh
	 tfbtQ5Rii2ZM+I4v7B3Ksmi/03ceHq/7Y5eNzxnt2hXYkf3UjPncLlYf8AaD6GxgcYtSY
	 Qgd/iEAjuedMPvs7a1W54xiRUPkpG9PP4YmDq2QuuheXPTDWOO30n1fUy/G9BzAfcYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JXQlq58Y;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24DB606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 21:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24DB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JXQlq58Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798840450; x=1830376450;
  h=date:from:to:cc:subject:message-id;
  bh=vtlBN/X+vUMeIbgRsexrlgeNyEG4rddzEPLuFSay4OM=;
  b=JXQlq58YEmNeiG4jUB6dPu0QFbO74etmcv8Qprh5v8gzp+7IUGkBs/jY
   vAslrmOLMYdYltbrZJcak2G+M7HJGpZDCABvAJnTiKsDm4FaYLpdb8dtD
   9x7GB/CFKAwIthJTqDaZ4hJubn4zEUfahFuUzftmlmVh4nGtYjoWnxWTM
   x9aYQS0suXFKiueCSEm4eb0/izXEm1GWQCHLEeOoAV9sg+L7Y8sXgbfT7
   FeN0RfQFyA1JRvWVr14n9gjVWc3HDYC3rDNTwnZUKk2LFmY27kNaep8+H
   6Du/l3Zbg25rAaafoEBMxVl2K+EadtJa4wTcaQLPiD58o7PflS63aKrHw
   Q==;
X-CSE-ConnectionGUID: YY0N+b6pRRKEliv6asSWgg==
X-CSE-MsgGUID: beJhrRwaQRuSKxvW68HjJg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7547490"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7547490"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 13:54:09 -0800
X-CSE-ConnectionGUID: daBQS/3PTKirdnL5gw4cFg==
X-CSE-MsgGUID: i+PFPiO+QIepGZVLyI7AUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21042306"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 01 Jan 2027 13:53:54 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjkZL-0000000012V-3Yfn;
	Fri, 01 Jan 2027 21:53:51 +0000
Date: Fri, 01 Jan 2027 22:53:49 +0100
From: kernel test robot <lkp@intel.com>
To: Hermes Wu <Hermes.wu@ite.com.tw>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Hans Verkuil <hverkuil@kernel.org>
Subject: drivers/media/i2c/it6625.c:674:1-20:
 it6625_read_audio_info() asserts &it6625->it6625_lock is held but lacks
 __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)
Message-ID: <20270101224930.99m9qsBI-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 76d9281c6e20b48e4f442e1b3d5a267768ae819f media: i2c: it6625: decode audio status fields with FIELD_GET()
date:   4 weeks ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101224930.99m9qsBI-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 76d9281c6e20 ("media: i2c: it6625: decode audio status fields with FIELD_GET()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101224930.99m9qsBI-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/media/i2c/it6625.c:674:1-20: it6625_read_audio_info() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)
   drivers/media/i2c/it6625.c:1006:1-20: it6625_enable_stream_locked() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)
   drivers/media/i2c/it6625.c:1024:1-20: it6625_set_mipi_config_locked() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)

vim +674 drivers/media/i2c/it6625.c

   662	
   663	/*
   664	 * Sample the audio status. REG_RX_STATUS is always read; the stream
   665	 * description in 0x6B-0x6E is only read while audio is present, otherwise
   666	 * info->stream is left untouched. read_ok is false if any read failed.
   667	 */
   668	static void it6625_read_audio_info(struct it6625 *it6625,
   669					   struct it6625_audio_info *info)
   670	{
   671		u8 buf[AUDIO_INFO_LEN];
   672		int val;
   673	
 > 674		lockdep_assert_held(&it6625->it6625_lock);
   675	
   676		val = it6625_read_byte(it6625, REG_RX_STATUS);
   677		if (val < 0) {
   678			info->read_ok = false;
   679			info->vid_stable = false;
   680			info->present = false;
   681			info->avmute = false;
   682			return;
   683		}
   684	
   685		info->read_ok = true;
   686		info->vid_stable = val & B_RX_STABLE;
   687		info->present = val & B_RX_AUD_ON;
   688		info->avmute = val & B_RX_AVMUTE;
   689	
   690		if (!info->present)
   691			return;
   692	
   693		if (it6625_read_bytes(it6625, REG_HDMI_AUDIO_INFO1, buf, sizeof(buf))) {
   694			info->read_ok = false;
   695			return;
   696		}
   697	
   698		info->stream.fs_code = FIELD_GET(M_AUD_FS, buf[0]);
   699		info->stream.channels = FIELD_GET(M_AUD_CH, buf[1]);
   700		info->stream.type = FIELD_GET(M_AUD_TYPE, buf[2]);
   701		info->stream.multi_stream = buf[2] & B_AUD_MS;
   702		info->stream.is_3d = buf[2] & B_AUD_3D;
   703		info->stream.i2s_wl = FIELD_GET(M_I2S_WL, buf[3]);
   704		info->stream.out_if = FIELD_GET(M_AUD_OUT_IF, buf[3]);
   705	}
   706	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
