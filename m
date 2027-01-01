Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798803351;
	b=gOvfXaS71ZJrjx3RU3ptvTymHLPBxIAQcEG/M0ZHEQ/s3VwtdELdavfglnhWjQOsuK+H
	 clEyP62D2ImGnDEi7qw73tG7SjaQRyvTG/B/z+bO/eWYR8LInuUm75KBr3c4ZDeRUvSSp
	 KrijICXmPuy9glwiJ0FKozLPeVLHPH3NWqLVdWjfJkhcn5YgKoFN0h/VONn2v7kmxP9zW
	 ZvBAO5gg6B/dvgU16IghbVMnb8zQlXB6jthNMEhzgwfeul5ulTcsxfdRRLLUWKrRQMjlS
	 bCPnqP7KeZPuicmua+8uEgXu/Vc5ubY7LCh+zh7cgQT68YG4DscaTDDR3JqdSRNBo3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798803351;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=imura8yQwlTNgPeuRKe8z+MT1Zx9ZH17PFbZTUDjIcg=;
	b=k+C8M3pRNJa9OhjD7QigEChGvenjrav8pgR9UPJxoo3Vs4NVZNFtWldn+A/8YoDSs0qI
	 pq6eRTKOGO3lWUD75hUPG9/+AK4z0XIVeIgGRVuDUpKWyyKXDw4jNfhq1dkBzbDtF/qj/
	 KkVc7ne17yXPyHRqJhMmjyaIGF9AWEZ0qdyMQwLMtQK/XJPcqsqlP70YCZDE5XMxOfVzQ
	 E8xoN/tpeQsFWpS2A98skYLZqGo04rEGjZaC3Lq8n4b0tBQJPsmwsqDsiBM4TWZLxaJAY
	 WVxdJFpk84uypEq4oAXTDnjtAn43AhjlaxxumByZ+LXFrF8voHlXo8eQJv5SUgun8lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nQtMXGqq;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED227606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 11:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED227606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nQtMXGqq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798803350; x=1830339350;
  h=date:from:to:cc:subject:message-id;
  bh=imura8yQwlTNgPeuRKe8z+MT1Zx9ZH17PFbZTUDjIcg=;
  b=nQtMXGqqMyFaLSa71yYQyhfghHM0dgFaptLmQfEwPvEvO9wbr2DF27p5
   apuZ7t7LOXFjVDPsH8inxXrwlJXQwp7TMPNs8Cnf6divQMa3OJBss5RXA
   Pg1zeZSaGB3vhvUV2E2gam+EPgeaYEy8GJ6j8bGHENRtx350GBUxoENRM
   +zSOB99oYmY+8hHVeq9Q0LHz23JkEZNMN0fyY4etLfAgXE0/5+emAmz6o
   dVlyGeKNEHwc7tklqXs6lWD6yvK1BCMjg5MxlbGKUQEdBG0YBylaQqgBh
   rTd55z0IbdOyx9xAZAOI+CQPNo7kU0tK0/o6Dxy1suWy/rlQooV4MmSa0
   Q==;
X-CSE-ConnectionGUID: /NT9cbUXQ3CEMu/7WdmJqQ==
X-CSE-MsgGUID: SaJKIfv2QiiZSh+3StmYig==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7564170"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7564170"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 03:35:50 -0800
X-CSE-ConnectionGUID: IZu1Xk7IToy0ENVNX9ByIA==
X-CSE-MsgGUID: YCIZqH8BRL+793NukdIuIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="20907101"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 01 Jan 2027 03:35:47 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjavB-000000000vP-0mF4;
	Fri, 01 Jan 2027 11:35:45 +0000
Date: Fri, 01 Jan 2027 12:35:30 +0100
From: kernel test robot <lkp@intel.com>
To: Paulo Alcantara <pc@manguebit.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Steve French <stfrench@microsoft.com>,
 David Howells <dhowells@redhat.com>
Subject: fs/smb/client/smb1ops.c:398:1-20: cifs_downgrade_oplock()
 asserts &cinode->open_file_lock is held but lacks
 __must_hold(&cinode->open_file_lock) or
 __must_hold_shared(&cinode->open_file_lock)
Message-ID: <20270101123356.fgIPDc8n-lkp@intel.com>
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
commit: 4c91b67f87ac032c77650108ef9841772b9dc364 smb: client: fix data corruption due to racy lease checks
date:   11 months ago
config: hexagon-randconfig-r2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101123356.fgIPDc8n-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4c91b67f87ac ("smb: client: fix data corruption due to racy lease checks")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101123356.fgIPDc8n-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/smb/client/smb1ops.c:398:1-20: cifs_downgrade_oplock() asserts &cinode->open_file_lock is held but lacks __must_hold(&cinode->open_file_lock) or __must_hold_shared(&cinode->open_file_lock)

vim +398 fs/smb/client/smb1ops.c

   392	
   393	static void
   394	cifs_downgrade_oplock(struct TCP_Server_Info *server,
   395			      struct cifsInodeInfo *cinode, __u32 oplock,
   396			      __u16 epoch, bool *purge_cache)
   397	{
 > 398		lockdep_assert_held(&cinode->open_file_lock);
   399		cifs_set_oplock_level(cinode, oplock);
   400	}
   401	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
