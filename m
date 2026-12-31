Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761575;
	b=5UR2QktpP9R0um2AirfXHB0q6dTNn/WhA/Ln9cDog3IZQt1xaEUj5bnu4vK3uITScFYL
	 b2ErBcGszrscpaVenXzB4HjVEvvkpAxhCcC03rcMW9cSg5B5GpJdrq+sJdQAWcpFi15WS
	 jm+c5IINn6Te4533XEjkU6X3UOLrDxVtsafY1Ay97lIJdU2ZEHyuqgWa0JgcU9oNKnaNm
	 XrVcd5n52aH/V7QwehKza/rl2wM+PqoL58JXVrxMgIDvBDyYy668/lDpH6HQ9VRBgoxTP
	 S4+P6l4uDCSqRZWOpaFVdI8MTixVghhAB6F2r4N5IdywgOJxYIkOZb2BQ4Z1hmhIRNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761575;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=5ER5wXESQOIWEQs2l0YXKEtfjNEBP647rXn8X+dWblY=;
	b=H7//UQcpe3idblWVZW2q6nL9pgdUSuLmpAaGMz7Tr0jjXto8+Uzdh0wEw1DqnhyMsUWR
	 1XoGD0h8h5rLLWJ9XpfXpKKIYjuKGRjNMNUXHPKzqGdYnOlmKfJouaXBv+vWDJnryJ5yD
	 D6J3RFg/vSQNOnljBJLEE+fHs0d2aZ5P6KSoY4U38qacypbkFBHvqTYzDovP0wdGHr/io
	 e15+iqfJEng3QLvZvtrIYLLRrYKiD3k0LN3UwCAMd9JbofXpfPIiFrtfhYycKOHbmHmjN
	 A9wtXqOj8hYHbgaa81Bq5IpfoqM/WNQhWai0y4mZWO1tIhUu3djdrszCdWXSHtI4FnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eO1veiVP;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C2C606A6AC
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C2C606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eO1veiVP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798761573; x=1830297573;
  h=date:from:to:cc:subject:message-id;
  bh=5ER5wXESQOIWEQs2l0YXKEtfjNEBP647rXn8X+dWblY=;
  b=eO1veiVPHn1bOKf+rtCsq/UkaW4b06P40jgybu4bSuIlwW2JUUU+W/fQ
   EbDwwxBIi2XBi106FuCF59e+v2lGQnFXNwN7iMdMmT4FpAOqTGE7EOnEg
   qgkzSan2LiSwBJi+sAMKFrrQghQyx1mBY0ILSz/XSve/V4XmUnevzsUTV
   UNy1KBN7VAfJgk3O+Jbv+ut3xcwTrHopPd1j7PZrbszSXyoFik2qPb7GK
   zlQVs34MyU4LP3AT+ID7Br3Lh9tR6ZIisLo0kYUIfD7B480aaU1C1A66V
   m2yjup+NTsBnWUJhzyDm9HXfNuhKTnE/nFazWwl0TTxMMn+IYSXIfOY4z
   g==;
X-CSE-ConnectionGUID: WU+S+1KiQmebDHmikCvIyA==
X-CSE-MsgGUID: gfT6Han1TJ+2InpsUU31ZA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7589482"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7589482"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 15:59:33 -0800
X-CSE-ConnectionGUID: mLySVXzvT8qLRXnDvEE2gw==
X-CSE-MsgGUID: rHRi9m5ETW2mdZeunsL2ew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21024782"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 15:59:31 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjQ3K-000000000iJ-3hOj;
	Thu, 31 Dec 2026 23:59:26 +0000
Date: Fri, 01 Jan 2027 00:58:31 +0100
From: kernel test robot <lkp@intel.com>
To: Paulo Alcantara <pc@manguebit.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Steve French <stfrench@microsoft.com>,
 David Howells <dhowells@redhat.com>
Subject: fs/smb/client/smb1ops.c:398:1-20: cifs_downgrade_oplock()
 asserts &cinode->open_file_lock is held but lacks
 __must_hold(&cinode->open_file_lock) or
 __must_hold_shared(&cinode->open_file_lock)
Message-ID: <20270101005027.kkhi6D8u-lkp@intel.com>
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
head:   60033c8dd82da88b3dc7bfdd0895dfcea7017078
commit: 4c91b67f87ac032c77650108ef9841772b9dc364 smb: client: fix data corruption due to racy lease checks
date:   11 months ago
config: hexagon-randconfig-r2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101005027.kkhi6D8u-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4c91b67f87ac ("smb: client: fix data corruption due to racy lease checks")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101005027.kkhi6D8u-lkp@intel.com/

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
