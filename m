Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529991;
	b=mTRxNVFfZkBU9GIw1GZqMSdF/VPCWY3iFL60uSJSks6WYrB6MYGT2iFer3tgvlCbw69Q
	 02mlluTFl9wCLxLj2qoyw+IbgvYjneNUOHrOt/Xcn7AEsLNYW1sK3tLznLLJ3O4iCgDSl
	 3uEkfJc63mcRmbJ2WJfrpJUI//AF/PTSe15sAn+nz6hgSSDuUgra9E1lJ58Ci+nafogXW
	 NXSqvcXdV6ybzwOwBZqOtR+OO/nzVFsA9rIS//z3AawaJJ+zsoO/NXMhpPlB6hfolw2q1
	 SDPkRYBRgzq4uFQcvCyTT/n5CBN6Z4QU5dbZDsIyW842Zy2ZUKzGPC+EXeoPxtNsb3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529991;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=IJmVaCkN0jE0pjMf5IAVix3VB2iROgchOyYbdgEZ18g=;
	b=iv8kpphSh7zSIjO2mHghMoK72IBS1xCQN+eQMRZsRSAJQuukHjzvQZbByMGfflb/MHhW
	 w0Nq6+SKuC9ME7QqLJG1VJqlXJi0R3tmul+/i93WtF5+60KlaQCNEJ1oYB3SRZZ9JwsMX
	 0ViUvIJfOVHK3vHiZxiujz6HLsTQb8cXRLygI7DufVz08WC5nLl6wC67dVIFMdK43D7ZG
	 1M8wkogngkA8KPKFCWEoyUbXuZImbZDxZYkiaaIgMsQRonwmN+s5XEYhMGqmfLgEyguzA
	 X1KRNUw8AW77+f+6Ftio4oaj78bg9g/aEHUq2uUw0/JBopMr3n6JBiUFCTOO1BBVWjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=HALtYt3E;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC61C606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC61C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=HALtYt3E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=IJmVaCkN0jE0pjMf5IAVix3VB2iROgchOyYbdgEZ18g=;
  b=HALtYt3Eq6JNdOan1lM11weGQjY+Nhzi0OxfOUcj9Nz3nlqqHbbgTzRX
   3HRVVO+AvtU5Uxuo0TPvbGJ3Rw3JFJ6qbI675gEzQbV26iqHGZZ3krSLR
   6nqP8ObdNrIH1ngNLuFp/trSggc86zLFrXfge+16ICiZGUo1MupLslpL5
   A=;
X-CSE-ConnectionGUID: w65lMUQxRR6xSrAgDjlLuQ==
X-CSE-MsgGUID: +Snrqkv9Qj+9iRcqW6JqQg==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="166661242"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:39:49 +0100
Date: Tue, 29 Dec 2026 08:39:48 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Jeff Layton <jlayton@kernel.org>
cc: Chuck Lever <cel@kernel.org>, linux-kernel@vger.kernel.org, 
    oe-kbuild-all@lists.linux.dev
Subject: fs/nfsd/filecache.c:445:1-20: nfsd_file_dispose_list_delayed()
 asserts &nfsd_gc_lock is held but lacks __must_hold(&nfsd_gc_lock) or
 __must_hold_shared(&nfsd_gc_lock) (fwd)
Message-ID: <2173e4bc-33b-4d60-8c9d-a4bd61fc2a3f@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold lets clang check the callsites.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 05:26:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/nfsd/filecache.c:445:1-20: nfsd_file_dispose_list_delayed() asserts
    &nfsd_gc_lock is held but lacks __must_hold(&nfsd_gc_lock) or
    __must_hold_shared(&nfsd_gc_lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Jeff Layton <jlayton@kernel.org>
CC: Chuck Lever <cel@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 40162cfea79b9510380decfdd1795b754dc9f972 nfsd: close shrinker/GC/fsnotify vs per-net shutdown race in filecache
date:   5 months ago
:::::: branch date: 10 hours ago
:::::: commit date: 5 months ago
config: sh-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229052249.B2CfmVJE-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 40162cfea79b ("nfsd: close shrinker/GC/fsnotify vs per-net shutdown race in filecache")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229052249.B2CfmVJE-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/nfsd/filecache.c:445:1-20: nfsd_file_dispose_list_delayed() asserts &nfsd_gc_lock is held but lacks __must_hold(&nfsd_gc_lock) or __must_hold_shared(&nfsd_gc_lock)
   fs/nfsd/filecache.c:843:1-20: nfsd_file_cache_init() asserts &nfsd_mutex is held but lacks __must_hold(&nfsd_mutex) or __must_hold_shared(&nfsd_mutex); check prototype
   fs/nfsd/filecache.c:978:1-20: nfsd_file_cache_purge() asserts &nfsd_mutex is held but lacks __must_hold(&nfsd_mutex) or __must_hold_shared(&nfsd_mutex); check prototype
   fs/nfsd/filecache.c:1005:1-20: nfsd_file_cache_shutdown() asserts &nfsd_mutex is held but lacks __must_hold(&nfsd_mutex) or __must_hold_shared(&nfsd_mutex); check prototype

vim +445 fs/nfsd/filecache.c

65294c1f2c5e72b Jeff Layton     2019-08-18  429
92e4a6733f922f0 Jeff Layton     2023-04-14  430  /**
bbf13732f74351d Jeff Layton     2026-06-02  431   * nfsd_file_dispose_list_delayed - queue dead files for nfsd thread disposal
92e4a6733f922f0 Jeff Layton     2023-04-14  432   * @dispose: list of nfsd_files to be disposed
92e4a6733f922f0 Jeff Layton     2023-04-14  433   *
bbf13732f74351d Jeff Layton     2026-06-02  434   * Transfers each file to the dispose list in its nfsd_net and wakes an nfsd
bbf13732f74351d Jeff Layton     2026-06-02  435   * thread to do the actual close.  This keeps the cost of fput() in the nfsd
bbf13732f74351d Jeff Layton     2026-06-02  436   * threads rather than in the shrinker or GC worker.
40162cfea79b951 Jeff Layton     2026-06-04  437   *
40162cfea79b951 Jeff Layton     2026-06-04  438   * All callers must hold nfsd_gc_lock, so that nfsd_file_cache_shutdown_net()
40162cfea79b951 Jeff Layton     2026-06-04  439   * can synchronize against them before draining the per-net dispose list.
40162cfea79b951 Jeff Layton     2026-06-04  440   * This guarantees nf_net is still live when we call net_generic().
92e4a6733f922f0 Jeff Layton     2023-04-14  441   */
9542e6a643fc69d Trond Myklebust 2020-01-06  442  static void
92e4a6733f922f0 Jeff Layton     2023-04-14  443  nfsd_file_dispose_list_delayed(struct list_head *dispose)
9542e6a643fc69d Trond Myklebust 2020-01-06  444  {
40162cfea79b951 Jeff Layton     2026-06-04 @445  	lockdep_assert_held(&nfsd_gc_lock);
40162cfea79b951 Jeff Layton     2026-06-04  446
92e4a6733f922f0 Jeff Layton     2023-04-14  447  	while (!list_empty(dispose)) {
92e4a6733f922f0 Jeff Layton     2023-04-14  448  		struct nfsd_file *nf = list_first_entry(dispose,
8e6e2ffa6569a20 Youzhong Yang   2024-07-10  449  						struct nfsd_file, nf_gc);
92e4a6733f922f0 Jeff Layton     2023-04-14  450  		struct nfsd_net *nn = net_generic(nf->nf_net, nfsd_net_id);
b9382e29ca538b8 Jeff Layton     2025-01-25  451  		struct svc_serv *serv;
9542e6a643fc69d Trond Myklebust 2020-01-06  452
bbf13732f74351d Jeff Layton     2026-06-02  453  		spin_lock(&nn->fcache_dispose_lock);
bbf13732f74351d Jeff Layton     2026-06-02  454  		list_move_tail(&nf->nf_gc, &nn->fcache_dispose_list);
bbf13732f74351d Jeff Layton     2026-06-02  455  		spin_unlock(&nn->fcache_dispose_lock);
b9382e29ca538b8 Jeff Layton     2025-01-25  456
b9382e29ca538b8 Jeff Layton     2025-01-25  457  		/*
b9382e29ca538b8 Jeff Layton     2025-01-25  458  		 * The filecache laundrette is shut down after the
b9382e29ca538b8 Jeff Layton     2025-01-25  459  		 * nn->nfsd_serv pointer is cleared, but before the
b9382e29ca538b8 Jeff Layton     2025-01-25  460  		 * svc_serv is freed.
b9382e29ca538b8 Jeff Layton     2025-01-25  461  		 */
b9382e29ca538b8 Jeff Layton     2025-01-25  462  		serv = nn->nfsd_serv;
b9382e29ca538b8 Jeff Layton     2025-01-25  463  		if (serv)
b9382e29ca538b8 Jeff Layton     2025-01-25  464  			svc_wake_up(serv);
ffb402596147ac5 NeilBrown       2023-12-15  465  	}
ffb402596147ac5 NeilBrown       2023-12-15  466  }
ffb402596147ac5 NeilBrown       2023-12-15  467

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
