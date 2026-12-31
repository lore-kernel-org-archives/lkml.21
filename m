Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798752864;
	b=TWoVNPRMrvdRdVJRiDuw5C0AvQWaR6PJ3EOOWIOENl8kxDDDKeMaqnHXP5PRpwXrvULr
	 EmbQK1Y+oLO1tCDbvPED6yPT2ze8dQ9Prmk4ZjI/2MyBcAXNBO76IyhX9iTZJBsK2lI9v
	 CTc0EKRvx7aPy9Ou21rYdh2R65X5XFiBkVrQHUOPq+KQ3JH8YjlpevSNP1ZKh4u8ftZrL
	 H9XkZ8wV2iXl/0BGXuN8dU+f6hu2GVpwPxDyqtqb1uJpE1wb4OQb2Xn3sXQseYDQl3ZeI
	 SpspAKDNLUaO4TtOJ4uR97D/EK0LMCkEZXo9lfUcBiH/d1DlbfNYEvHxveW0Ggw6kdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752864;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=FXU5sn6u3vqTmvdD/2dwfYp9G9R1BCjHer5qJIP8m6c=;
	b=pxB/Hg8fWkOxo1r7P/++dd1GYTJtpcWrwLlDoh/XkQ3L8MTBGk4U6DzA+WSrEyhqIkRR
	 gxj5QqZdY+cmJEvBfW4vB0SjTAZFE7Qi+0xwN7UwLsr5bfXoouKCc6cqZ56Ns3e23f1np
	 qP/BuoKbH+PbyisOy4X39R1IuYB2gSVXolk/yRap5BFY45N1LSpDIf0/E4D+A1wk7WJAJ
	 DrG2LNpssSuwxI2rO6xvDLD6KVBlppzMKwyUruaI4FQnPzc024Irnf1g3xbSSm/7PuI+R
	 SHvdlUIt0QyVw67gKLxOvuMrepUXQqngA9517WK0/mJ9wx+8wNJZzczBhC9QV5uctFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g8k+OvRf;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6573C606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6573C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g8k+OvRf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798752865; x=1830288865;
  h=date:from:to:cc:subject:message-id;
  bh=FXU5sn6u3vqTmvdD/2dwfYp9G9R1BCjHer5qJIP8m6c=;
  b=g8k+OvRfPb41h1KOH9Z/gRrmrAgKerdmvqe1g0oaepVhw+wQksoorTBp
   aPi+RsYIped47EOolGCXxn7BAvnRyYMsywIAUuF1vogBIz6WLR+PyYg6u
   mV8nxCIVsj/q190mwxXgGXYY7edlqXxXhF/KdX58c3MHB2MxWs6OUabzs
   GP+K3cwaLndBCY2HLPuHaRXwq4+V8De/r6T1pLQDMQc6kXZehGdRvjS65
   iu9JIRT9UnHii/XOCChgx47D4o3kxcMLY9JsVpltOEmN+f2lf598bJo+s
   srqMdiApulORLHNqkwwM4n+UHV40uVnIwadAQuU8prcDqtqc5EtocZUC6
   Q==;
X-CSE-ConnectionGUID: doEOjNWLQfeWpcOH8Mc2Lg==
X-CSE-MsgGUID: ppCKfoi8RoK4qShXQ837qw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7610685"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7610685"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 13:34:23 -0800
X-CSE-ConnectionGUID: 7PKtajSpRTyj8r2TMqR/2Q==
X-CSE-MsgGUID: 9po2J1acSrqEE06xxlrkWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="20814564"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 31 Dec 2026 13:34:21 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjNmt-000000000cT-0KIG;
	Thu, 31 Dec 2026 21:34:19 +0000
Date: Thu, 31 Dec 2026 22:33:35 +0100
From: kernel test robot <lkp@intel.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Chuck Lever <cel@kernel.org>
Subject: fs/nfsd/nfs4state.c:1088:1-20: nfsd4_unhash_cpntf_state()
 asserts &nn->s2s_cp_lock is held but lacks __must_hold(&nn->s2s_cp_lock) or
 __must_hold_shared(&nn->s2s_cp_lock)
Message-ID: <20261231222310.krc0NxJh-lkp@intel.com>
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
commit: 3b0c3595db99bb4bebd7c8aa8a36f3c50e411bb7 nfsd: revoke copy-notify stateids before dropping their reference
date:   5 months ago
config: x86_64-randconfig-2105-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231222310.krc0NxJh-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3b0c3595db99 ("nfsd: revoke copy-notify stateids before dropping their reference")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231222310.krc0NxJh-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   fs/nfsd/nfs4state.c:2072:1-20: nfsd4_revoke_states() asserts &nfsd_mutex is held but lacks __must_hold(&nfsd_mutex) or __must_hold_shared(&nfsd_mutex); check prototype
   fs/nfsd/nfs4state.c:2160:1-20: nfsd4_revoke_export_states() asserts &nfsd_mutex is held but lacks __must_hold(&nfsd_mutex) or __must_hold_shared(&nfsd_mutex); check prototype
   fs/nfsd/nfs4state.c:587:1-20: find_openstateowner_str() asserts &clp->cl_lock is held but lacks __must_hold(&clp->cl_lock) or __must_hold_shared(&clp->cl_lock)
   fs/nfsd/nfs4state.c:5607:1-20: hash_openowner() asserts &clp->cl_lock is held but lacks __must_hold(&clp->cl_lock) or __must_hold_shared(&clp->cl_lock)
   fs/nfsd/nfs4state.c:8760:1-20: find_lockowner_str_locked() asserts &clp->cl_lock is held but lacks __must_hold(&clp->cl_lock) or __must_hold_shared(&clp->cl_lock)
   fs/nfsd/nfs4state.c:628:1-20: find_writeable_file_locked() asserts &f->fi_lock is held but lacks __must_hold(&f->fi_lock) or __must_hold_shared(&f->fi_lock)
   fs/nfsd/nfs4state.c:653:1-20: find_readable_file_locked() asserts &f->fi_lock is held but lacks __must_hold(&f->fi_lock) or __must_hold_shared(&f->fi_lock)
   fs/nfsd/nfs4state.c:693:1-20: find_any_file_locked() asserts &f->fi_lock is held but lacks __must_hold(&f->fi_lock) or __must_hold_shared(&f->fi_lock)
   fs/nfsd/nfs4state.c:765:1-20: nfs4_resolve_deny_conflicts_locked() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:793:1-20: __nfs4_file_get_access() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:804:1-20: nfs4_file_get_access() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:1463:1-20: nfs4_delegation_exists() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:1494:1-20: hash_delegation_locked() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:5637:1-20: nfsd4_find_existing_open() asserts &fp->fi_lock is held but lacks __must_hold(&fp->fi_lock) or __must_hold_shared(&fp->fi_lock)
   fs/nfsd/nfs4state.c:4015:1-20: find_confirmed_client() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
   fs/nfsd/nfs4state.c:4024:1-20: find_unconfirmed_client() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
   fs/nfsd/nfs4state.c:4036:1-20: find_confirmed_client_by_name() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
   fs/nfsd/nfs4state.c:4043:1-20: find_unconfirmed_client_by_name() asserts &nn->client_lock is held but lacks __must_hold(&nn->client_lock) or __must_hold_shared(&nn->client_lock)
>> fs/nfsd/nfs4state.c:1088:1-20: nfsd4_unhash_cpntf_state() asserts &nn->s2s_cp_lock is held but lacks __must_hold(&nn->s2s_cp_lock) or __must_hold_shared(&nn->s2s_cp_lock)
   fs/nfsd/nfs4state.c:1977:1-20: revoke_ol_stid() asserts &stp->st_mutex is held but lacks __must_hold(&stp->st_mutex) or __must_hold_shared(&stp->st_mutex)
   fs/nfsd/nfs4state.c:1879:1-20: nfs4_openowner_unhashed() asserts &oo->oo_owner.so_client->cl_lock is held but lacks __must_hold(&oo->oo_owner.so_client->cl_lock) or __must_hold_shared(&oo->oo_owner.so_client->cl_lock)
   fs/nfsd/nfs4state.c:1844:1-20: release_open_stateid_locks() asserts &open_stp->st_stid.sc_client->cl_lock is held but lacks __must_hold(&open_stp->st_stid.sc_client->cl_lock) or __must_hold_shared(&open_stp->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:8841:1-20: find_lock_stateid() asserts &ost->st_stid.sc_client->cl_lock is held but lacks __must_hold(&ost->st_stid.sc_client->cl_lock) or __must_hold_shared(&ost->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:1782:1-20: unhash_lock_stateid() asserts &stp->st_stid.sc_client->cl_lock is held but lacks __must_hold(&stp->st_stid.sc_client->cl_lock) or __must_hold_shared(&stp->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:1857:1-20: unhash_open_stateid() asserts &stp->st_stid.sc_client->cl_lock is held but lacks __must_hold(&stp->st_stid.sc_client->cl_lock) or __must_hold_shared(&stp->st_stid.sc_client->cl_lock)
   fs/nfsd/nfs4state.c:1714:1-20: unhash_ol_stateid() asserts &stp->st_stateowner->so_client->cl_lock is held but lacks __must_hold(&stp->st_stateowner->so_client->cl_lock) or __must_hold_shared(&stp->st_stateowner->so_client->cl_lock)

vim +1088 fs/nfsd/nfs4state.c

  1081	
  1082	/*
  1083	 * Unhash from the IDR and sc_cp_list. Gated on list_empty() to avoid
  1084	 * evicting a recycled so_id.
  1085	 */
  1086	static void nfsd4_unhash_cpntf_state(struct nfsd_net *nn, struct nfs4_cpntf_state *cps)
  1087	{
> 1088		lockdep_assert_held(&nn->s2s_cp_lock);
  1089	
  1090		if (!list_empty(&cps->cp_list)) {
  1091			list_del_init(&cps->cp_list);
  1092			idr_remove(&nn->s2s_cp_stateids, cps->cp_stateid.cs_stid.si_opaque.so_id);
  1093		}
  1094	}
  1095	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
