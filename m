Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572986;
	b=JilbdRtlikePhU3hxuJs6u7DzrZ5kpA5GcWpYmcgcWKnQ1YMVK6AbHptRszrsqDi36oN
	 9TsGSau52KMV0ETgH4gkm/YaCSdcjMwvlxTJjdUKIa+jPYuR5tegPh7FgC62EQf8uAs4s
	 01NujI6XFdl6ho/jzd1wehVR06w5YLMNmnhY37vomh497ViQ04CMQwt+42EBt3kJ8zjTW
	 OsfnHvNioCZcTm4zcufCyDubZO6DyFr+s8W2broc3YJz2plvnYHxJvPOx4738ryHrC+55
	 8uVl92QH7YwS8jmMLJ5lEq/Fv3BOmLIUWV8JCAa7mtAgWEqLIEz7bTSYP6VKIB6gmVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572986;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=SxzyNlUr7xnaGwtGbNKZKTijbqV83qViV+7U3I6kd3E=;
	b=gt8ikyi2dy25DhJL5/fsFv7yxHHYJVwgumIBz9odxZhbOu4njEOP7Rn7d2G1kLb/YI+5
	 8io4OAbvGViM/0sVaPsEchodRdbT9x1acA61cYCuDPmeiRsX7Nqh0DouNJ6LKJSS3nzeN
	 k/5ZJmFMQ9kenSv1NAbdN/KDRasrAzjotY95SSaG9iWGXYZs5Zd5cohiE8LOksxSaQa7e
	 RfMwlJCW5ZsZnOj62DUzRMWcI5aGQW1WPt0qBxJjXq8zZ6hbMp1g5269tnniKXjDKyA9V
	 0UKF0mTxm5AtSPozIDDMVR4OA2d0xRC7Ms9lSgO8axl+MXVB33mjCkLgz/1+WCmBzRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SZ4VXGwP;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35145606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35145606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SZ4VXGwP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572986; x=1828108986;
  h=date:from:to:cc:subject:message-id;
  bh=SxzyNlUr7xnaGwtGbNKZKTijbqV83qViV+7U3I6kd3E=;
  b=SZ4VXGwPBeUfSLAFVe46zkncfs1IXnhLnNt1N6KMAHVEfERanVQkqRE6
   u5V75mp3U5Nxii/PPnPH/kRW4a100dco4+jCXu7IG3+shV2mNe97uFDsQ
   kOJO9HUg3bNRLQsgBjIdYo5ARSau4LDZFC4ea5soYCrongzzUh3Ku4un0
   wxJVFzZOAxxgIEk73sSTY3YqqUOUrADk7lSqoborDiCO8kbOPiKy+pi0y
   7nWHfl/0Vub4kyHacHrFSP2LEUGSePgwYP2K3eEEL7B6J1v2jH/8mD9gE
   qOxmaI8ks+LRzGUgklAMOveZN1xk2eKzvqkkE/BBJTc7g4/VQmv1cElXe
   w==;
X-CSE-ConnectionGUID: IfoT24S7STythezAgKp2KA==
X-CSE-MsgGUID: eD/ohBSER9SRbSi6wDjW1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5397119"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5397119"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 08:03:06 -0800
X-CSE-ConnectionGUID: 4lhaBffESU2vARXT2Z8+uQ==
X-CSE-MsgGUID: Ce/3J0sOTBq8FbJ8nXZ/kg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5967124"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 08:03:04 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaEhZ-0000000053u-31Qk;
	Sun, 06 Dec 2026 16:03:01 +0000
Date: Sun, 06 Dec 2026 17:02:32 +0100
From: kernel test robot <lkp@intel.com>
To: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Paulo Alcantara <pc@manguebit.org>
Subject: fs/smb/client/file.c:2082:6-25: WARNING: atomic_dec_and_test
 variation before object free at line 2080.
Message-ID: <20261206170212.gzVFzX18-lkp@intel.com>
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
head:   d14d00a5fea1ee2540be6a2238314b7ba1e41f86
commit: 340ca61e9d31c31403013dc9190550d615844828 smb: client: fix busy dentry on unmount from persistent handle reopen
date:   2 weeks ago
config: i386-randconfig-2100-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206170212.gzVFzX18-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 340ca61e9d31 ("smb: client: fix busy dentry on unmount from persistent handle reopen")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206170212.gzVFzX18-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/smb/client/file.c:2082:6-25: WARNING: atomic_dec_and_test variation before object free at line 2080.

vim +2082 fs/smb/client/file.c

  2042	
  2043	bool
  2044	cifs_reopen_persistent_handles(struct cifs_tcon *tcon)
  2045	{
  2046		struct cifsFileInfo *open_file, *tmp;
  2047		struct cifs_sb_info *cifs_sb;
  2048		LIST_HEAD(tmp_list);
  2049		bool retry = false;
  2050		int rc;
  2051	
  2052		if (!tcon->use_persistent || !tcon->need_reopen_files)
  2053			return false;
  2054	
  2055		tcon->need_reopen_files = false;
  2056	
  2057		cifs_dbg(FYI, "Reopen persistent handles\n");
  2058	
  2059		/* list all files open on tree connection, reopen resilient handles  */
  2060		spin_lock(&tcon->open_file_lock);
  2061		list_for_each_entry(open_file, &tcon->openFileList, tlist) {
  2062			if (!open_file->invalidHandle)
  2063				continue;
  2064			cifs_sb = CIFS_SB(open_file->dentry);
  2065			cifsFileInfo_get(open_file);
  2066			atomic_inc(&cifs_sb->outstanding_rreq);
  2067			list_add_tail(&open_file->rlist, &tmp_list);
  2068		}
  2069		spin_unlock(&tcon->open_file_lock);
  2070	
  2071		list_for_each_entry_safe(open_file, tmp, &tmp_list, rlist) {
  2072			cifs_sb = CIFS_SB(open_file->dentry);
  2073			/* do not flush */
  2074			rc = cifs_reopen_file(open_file, false,
  2075					      CIFS_REOPEN_BOUND | CIFS_REOPEN_NOWAIT);
  2076			if (rc) {
  2077				tcon->need_reopen_files = true;
  2078				retry |= is_replayable_error(rc);
  2079			}
> 2080			list_del_init(&open_file->rlist);
  2081			cifsFileInfo_put(open_file);
> 2082			if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
  2083				wake_up_var(&cifs_sb->outstanding_rreq);
  2084		}
  2085		return retry;
  2086	}
  2087	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
