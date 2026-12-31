Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741579;
	b=yqTL6J8gYadJfG5clN1+XcE2uwWfH5UiLGDKc7dF8mBy4C+7dVGBsH7Ia/YCea9n3X2V
	 bcnX/FJgFJtGt835sYp+0vIvznRpaCMasRfzq0YYi1N1ail9fSPwYHfrqpR3VeMsmdI2+
	 M4tHwiCCwWmoDlhktVLMFMwaXLm5Yp9oxrVxfXRpIxRay/LsP4hmALEd5gx/KedePpotL
	 2PdqmN67j8hLrAH6hpLYDaytSybdTIxzUM7oAZpVBFLS9QwImAgkdpNfaEmY1fHaecna0
	 VscWhyF7/Uq/BIjwxZuWalI2eIT5mEhYjy1YZ4zk+zVnZ7FyBeFRD6+7NfyG+Lqvo7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741579;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=eYF7Vdc5QXlLnhmZ7IyejvNq+ydr2Ea0GS2OiMd5vc0=;
	b=Lc/GTM0Ru2mgZOJQtWYrSZxGwMkptVdNecTgrWxv/ts4nfu65U9usA59WcHp46QwymWP
	 jInlryqR40lR6A/a7TGYTiwTu62DUYFht1rrFYB4yeZHQzcZ4eeFJoJAN/FV0wbe9zQLP
	 E5ErSN10DDzrxKt+SqZjRdRow03iYQHAm3RVXQTfyoH6AY91jUo76/PJ0p0ocdVDM1UvU
	 2h2m6UyH5uhSvYP4NfFyEjNiTke9ss6dGo2k0iomJu8bMcQBnVH20t+HOYGUvHeqI3uIM
	 6pW2WwRKJ0hYujn4WJaVknAoXyjtCA7YuQdTWSZs8cee9vhTl7E44QOqmkBk0rv7tFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q6HA4d5A;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E22606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E22606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q6HA4d5A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798741579; x=1830277579;
  h=date:from:to:cc:subject:message-id;
  bh=eYF7Vdc5QXlLnhmZ7IyejvNq+ydr2Ea0GS2OiMd5vc0=;
  b=Q6HA4d5APob5hywOwyPBw6qVof4riRIJPAGJfVBXKV+EzsMg9rbF4BkL
   joJGI9VNGPRecTm0IrbP25+mV6zhfXATt49wLIymcqWMvyGoei9o46n/6
   Q3L+NI6ScmyfJ/qBjjxiA3MDdnP2r0nh+JphdKgC0AO6eNmpQiC9AC8tt
   +OvuxhIfKcdLAUXqEOn4obIXSeoxesWS2akh0KItFaDB1SRoBEhZg+AyV
   kmAMZ5rNRYGXIah22vU2iZs9lhFQseOZKytAl3Q11nAE2xCj9ikA57zJj
   Ra3W/IPmVReXK5Q0V7dCDduKZZyFVX/HI8rP1DqRq1hcWfVx1pZe4pwdX
   w==;
X-CSE-ConnectionGUID: H69KkxZ3TEiSY0faeCMILQ==
X-CSE-MsgGUID: qetywK98RX6ZfnKyia6/gg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7560554"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7560554"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 10:26:18 -0800
X-CSE-ConnectionGUID: ESBMEtK4TWecuLs1g6lInA==
X-CSE-MsgGUID: CI0c4NkpQmy+NEboYexVbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20863624"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 31 Dec 2026 10:26:16 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjKqs-000000000Xd-3PzT;
	Thu, 31 Dec 2026 18:26:14 +0000
Date: Thu, 31 Dec 2026 19:25:23 +0100
From: kernel test robot <lkp@intel.com>
To: Chuck Lever <chuck.lever@oracle.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jeff Layton <jlayton@kernel.org>
Subject: fs/nfsd/nfs4state.c:1769:1-20: revoke_ol_stid() asserts
 &stp->st_mutex is held but lacks __must_hold(&stp->st_mutex) or
 __must_hold_shared(&stp->st_mutex)
Message-ID: <20261231192112.236piDEL-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Chuck,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 0a7c2aa5844c9ad57bee914d46bc1f84b2fd96a0 NFSD: Extract revoke_one_stid() utility function
date:   7 months ago
config: x86_64-randconfig-2105-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231192112.236piDEL-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0a7c2aa5844c ("NFSD: Extract revoke_one_stid() utility function")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231192112.236piDEL-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   fs/nfsd/nfs4state.c:545:1-20: find_openstateowner_str() asserts &clp->cl_lock is held but lacks __must_hold(&clp->cl_lock) or __must_hold_shared(&clp->cl_lock)
   fs/nfsd/nfs4state.c:5005:1-20: hash_openowner() asserts &clp->cl_lock is held but lacks __must_hold(&clp->cl_lock) or __must_hold_shared(&clp->cl_lock)
   fs/nfsd/nfs4state.c:8087:1-20: find_lockowner_str_locked() asserts &clp->cl_lock is held but lacks __must_hold(&clp->cl_lock) or __must_hold_shared(&clp->cl_lock)
   fs/nfsd/nfs4state.c:586:1-20: find_writeable_file_locked() asserts &f->fi_lock is held but lacks __must_hold(&f->fi_lock) or __must_hold_shared(&f->fi_lock)
   fs/nfsd/nfs4state.c:611:1-20: find_readable_file_locked() asserts &f->fi_lock is held but lacks __must_hold(&f->fi_lock) or __must_hold_shared(&f->fi_lock)
   fs/nfsd/nfs4state.c:651:1-20: find_any_file_locked() asserts &f->fi_lock is held but lacks __must_hold(&f->fi_lock) or __must_hold_shared(&f->fi_lock)
   fs/nfsd/nfs4state.c:723:1-20: nfs4_resolve_deny_conflicts_locked() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:751:1-20: __nfs4_file_get_access() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:762:1-20: nfs4_file_get_access() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:1280:1-20: nfs4_delegation_exists() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:1311:1-20: hash_delegation_locked() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:5035:1-20: nfsd4_find_existing_open() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:3438:1-20: find_confirmed_client() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
   fs/nfsd/nfs4state.c:3447:1-20: find_unconfirmed_client() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
   fs/nfsd/nfs4state.c:3459:1-20: find_confirmed_client_by_name() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
   fs/nfsd/nfs4state.c:3466:1-20: find_unconfirmed_client_by_name() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
>> fs/nfsd/nfs4state.c:1769:1-20: revoke_ol_stid() asserts &stp->st_mutex is held but lacks __must_hold(&stp->st_mutex) or __must_hold_shared(&stp->st_mutex)
   fs/nfsd/nfs4state.c:1692:1-20: nfs4_openowner_unhashed() asserts &oo->oo_owner.so_client->cl_lock is held but lacks __must_hold(&oo->oo_owner.so_client->cl_lock) or __must_hold_shared(&oo->oo_owner.so_client->cl_lock)
   fs/nfsd/nfs4state.c:1657:1-20: release_open_stateid_locks() asserts &open_stp->st_stid.sc_client->cl_lock is held but lacks __must_hold(&open_stp->st_stid.sc_client->cl_lock) or __must_hold_shared(&open_stp->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:8168:1-20: find_lock_stateid() asserts &ost->st_stid.sc_client->cl_lock is held but lacks __must_hold(&ost->st_stid.sc_client->cl_lock) or __must_hold_shared(&ost->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:1599:1-20: unhash_lock_stateid() asserts &stp->st_stid.sc_client->cl_lock is held but lacks __must_hold(&stp->st_stid.sc_client->cl_lock) or __must_hold_shared(&stp->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:1670:1-20: unhash_open_stateid() asserts &stp->st_stid.sc_client->cl_lock is held but lacks __must_hold(&stp->st_stid.sc_client->cl_lock) or __must_hold_shared(&stp->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:1531:1-20: unhash_ol_stateid() asserts &stp->st_stateowner->so_client->cl_lock is held but lacks __must_hold(&stp->st_stateowner->so_client->cl_lock) or __must_hold_shared(&stp->st_stateowner->so_client->cl_lock)

vim +1769 fs/nfsd/nfs4state.c

  1763	
  1764	static void revoke_ol_stid(struct nfs4_client *clp,
  1765				   struct nfs4_ol_stateid *stp)
  1766	{
  1767		struct nfs4_stid *stid = &stp->st_stid;
  1768	
> 1769		lockdep_assert_held(&stp->st_mutex);
  1770		spin_lock(&clp->cl_lock);
  1771		if (stid->sc_status == 0) {
  1772			stid->sc_status |= SC_STATUS_ADMIN_REVOKED;
  1773			atomic_inc(&clp->cl_admin_revoked);
  1774			spin_unlock(&clp->cl_lock);
  1775			if (stid->sc_type == SC_TYPE_LOCK) {
  1776				struct nfs4_lockowner *lo =
  1777					lockowner(stp->st_stateowner);
  1778				struct nfsd_file *nf;
  1779	
  1780				nf = find_any_file(stp->st_stid.sc_file);
  1781				if (nf) {
  1782					get_file(nf->nf_file);
  1783					filp_close(nf->nf_file, (fl_owner_t)lo);
  1784					nfsd_file_put(nf);
  1785				}
  1786			}
  1787			release_all_access(stp);
  1788		} else
  1789			spin_unlock(&clp->cl_lock);
  1790	}
  1791	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
