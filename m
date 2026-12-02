Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232561;
	b=yOrJiH71oeIn0RfmLPwz2wxpA8hbbUOAhGAyRTcUGuPPwGGpN+l5BmscDt4IuuBBoTal
	 YFKj4+DNfh3jiiKdWKvGVyeW8sQr57rxAOUEndcPplHlvOuaZ60Jm0QuKyERUVdQ2aN+e
	 4EsZ6KaaVmTXTdLr4nXlbVf9nQzXj5EajFnQTVrBlhY/pwlM3ey87NCUXMvIkaFkeY38B
	 km+/Qli6Hjb9zP3rmevWzFR7JAUwi54kduwK0o/ktyCPc3MDk9nAAbAvRk8CWa3u1aaYk
	 7M9xKdkFEd3rSBopklkKFFOzCsQJwidIIBUo1vW/Ls83sVePyGuZAKCT5AKlnETV+KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232561;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=lmwCDi1lzipUBsSKp+DXDsyEA6w5Y22Xgh+PB/PIZJ8=;
	b=aimGK96ZXa3fWq3HOw4Wkfu3y1PAxi2jCTLjEYwLWWar9U1swDqMaxDtTkZf2gKVeCkJ
	 fsERVmzjCOyYqLubX/s+QeTnSeNBTSSIPRU9rZT4YQeyqcWb4MQ9hu3GCuqMVqd0CpM3F
	 /9B21+1juhomRAIsKZupjAhQl3pNxG3DGpNVclktLlpIB9CxVXDhwUfXJA+YUVQEjmKzf
	 BHVCmtC1FpdjkYi/MiMhYvYKAXGqBYRflIbJHEXumaBjmHb5xnF0WgSr0m7OvzWr/MzOY
	 QA/vfGP32K0FSpmtI8CdREoGw+deY5B1U7ywaVf3MASlc/j03IrGtKubyU/8V/Btgpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ldF92RIG;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5263E606A6B2
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5263E606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ldF92RIG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796232561; x=1827768561;
  h=date:from:to:cc:subject:message-id;
  bh=lmwCDi1lzipUBsSKp+DXDsyEA6w5Y22Xgh+PB/PIZJ8=;
  b=ldF92RIGbjyckPilTOg6WO5ai2iTppCBr6ZCXeKGjpYE4BDZYmfpE/Uk
   kpWib6IHGvB/stR5paePNYuc7mO7cBoIirOSLTJozSlIEuVH7OxMbMjTj
   zYdxD0AO35qTDH9a1OSjDeH913Q/54NTFwAn3WLlQZzejrN4bLu0gym/W
   BxxYIgt6QkLR8ky3bS3JumA5TViZ1mgbMwBvja/quh29Tlx3ug2G9K5km
   C6Berth2KXfB4kZDgcOOdduUj1M/Z7ESq4Z9IOEOmoBsGU9hTYa7giTXh
   WCovpGXMmjR7upvx7uDYTTNnJoi/F1bPMD3k/bYNyqAwh0TO310XUZvBf
   A==;
X-CSE-ConnectionGUID: U1Ewht52Tpefk2269TXnUQ==
X-CSE-MsgGUID: onTP3Rj9RYqmt4xjqs2Q7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5049760"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5049760"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 09:29:20 -0800
X-CSE-ConnectionGUID: 123zBu9PSoqx5m6hfWAJTQ==
X-CSE-MsgGUID: mmZ8X3RwR06fzXKdjXJWnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13807630"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 02 Dec 2026 09:29:18 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYo8p-0000000036Y-43DK;
	Wed, 02 Dec 2026 17:29:15 +0000
Date: Wed, 02 Dec 2026 18:28:55 +0100
From: kernel test robot <lkp@intel.com>
To: Suman Ghosh <sumang@marvell.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jakub Kicinski <kuba@kernel.org>,
 Ratheesh Kannoth <rkannoth@marvell.com>
Subject: drivers/net/ethernet/marvell/octeontx2/af/rvu_debugfs.c:3736
 rvu_dbg_npc_exact_drop_cnt() warn: inconsistent indenting
Message-ID: <20261202182202.2F0G08HH-lkp@intel.com>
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
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: 4e527f1e5c155ce28164ba34cad47b635d16f827 octeontx2-af: npc: cn20k: Add new mailboxes for CN20K silicon
date:   9 months ago
config: arm64-randconfig-2200-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202182202.2F0G08HH-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4e527f1e5c15 ("octeontx2-af: npc: cn20k: Add new mailboxes for CN20K silicon")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202182202.2F0G08HH-lkp@intel.com/

New smatch warnings:
drivers/net/ethernet/marvell/octeontx2/af/rvu_debugfs.c:3736 rvu_dbg_npc_exact_drop_cnt() warn: inconsistent indenting

Old smatch warnings:
drivers/net/ethernet/marvell/octeontx2/af/rvu_debugfs.c:1376 parse_cmd_buffer_ctx() warn: variable dereferenced before check 'cmd_buf' (see line 1356)

vim +3736 drivers/net/ethernet/marvell/octeontx2/af/rvu_debugfs.c

  3705	
  3706	static int rvu_dbg_npc_exact_drop_cnt(struct seq_file *s, void *unused)
  3707	{
  3708		struct npc_exact_table *table;
  3709		struct rvu *rvu = s->private;
  3710		struct npc_key_field *field;
  3711		u64 cfg, cam1, off;
  3712		u16 chan, pcifunc;
  3713		int blkaddr, i;
  3714		char *str;
  3715	
  3716		blkaddr = rvu_get_blkaddr(rvu, BLKTYPE_NPC, 0);
  3717		table = rvu->hw->table;
  3718	
  3719		field = &rvu->hw->mcam.rx_key_fields[NPC_CHAN];
  3720	
  3721		seq_puts(s, "\n\t Exact Hit on drop status\n");
  3722		seq_puts(s, "\npcifunc\tmcam_idx\tHits\tchan\tstatus\n");
  3723	
  3724		for (i = 0; i < table->num_drop_rules; i++) {
  3725			pcifunc = rvu_npc_exact_drop_rule_to_pcifunc(rvu, i);
  3726			cfg = rvu_read64(rvu, blkaddr, NPC_AF_MCAMEX_BANKX_CFG(i, 0));
  3727	
  3728			/* channel will be always in keyword 0 */
  3729			cam1 = rvu_read64(rvu, blkaddr,
  3730					  NPC_AF_MCAMEX_BANKX_CAMX_W0(i, 0, 1));
  3731			chan = field->kw_mask[0] & cam1;
  3732	
  3733			str = (cfg & 1) ? "enabled" : "disabled";
  3734			if (is_cn20k(rvu->pdev)) {
  3735				off = NPC_AF_CN20K_MCAMEX_BANKX_STAT_EXT(i, 0);
> 3736			seq_printf(s, "0x%x\t%d\t\t%llu\t0x%x\t%s\n", pcifunc,
  3737				   i, rvu_read64(rvu, blkaddr, off), chan, str);
  3738			} else {
  3739				off = NPC_AF_MATCH_STATX(table->counter_idx[i]);
  3740				seq_printf(s, "0x%x\t%d\t\t%llu\t0x%x\t%s\n", pcifunc,
  3741					   i, rvu_read64(rvu, blkaddr, off),
  3742					   chan, str);
  3743			}
  3744	
  3745		}
  3746	
  3747		return 0;
  3748	}
  3749	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
