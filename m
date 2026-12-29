Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529622;
	b=ColbhqEIP3jW+kiWTc9VFyzskTwjttbp7w6vA1k3pLSAx9uCiDVuRTzjFlH/Re/gA/tN
	 Zyw+3o14eDksAnBspHem2gfRGkjJ8FkQevsq04Qpiew/V6Gr9klSKnVhoKQmNcnq7LSqD
	 AUua+RLuue9yzLtrms1+RuWogZ/SKCubGI2rMLe/ssZIc0Zl0FjoiLfueM1Wiga1EYDFr
	 kcnizX2ic9B/eBJyfm7JzeoR5SwJn8SRaP5wVA7p8Idg8bGspmRWg40eyzMx1ANJkUNVW
	 a4eSBtjMVmIKnjeRvOuzIiJtnZgYoiQKvItyirT5QiYu2WvFgjhmIw05tu2jkrwtBJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529622;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=2yDoU+RJbCNZLubO38Xwcwp3FaBVpMExFiZRGVNpybA=;
	b=ydDiekWuyez14eOLQ9n8/SIPbqHeGh4TN6R9yhSwn1eoSzDZ3dwbbpc5Wej52/ZAfID6
	 LoXIJrv9eRgpyRyfFEU4Vr3f66Aq0oN5loEJkkQ886zbjSk6lFNL/Uy+ajTQkhNkzXoML
	 mPQLvd4LESBFnkdF5wnDaSm+L2l20D4pEUGbEhm3AMptezKoiO2UKF/Otf7VIbORtcEMO
	 nJ08GGAgO8BG46IoC3QO0jHkEHhxTzgoOtKZXgpDcJmVp06zCwV9OCNrWpx9w8zT1CM8t
	 gxIWRqpmIFiITbmcD4Syro+l1hPycKdnMBCfh0APhsYn6Bor6g8H3SOoTkDsJlMDk8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=mWp8yNMf;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAB3606A68C
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCAB3606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=mWp8yNMf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=2yDoU+RJbCNZLubO38Xwcwp3FaBVpMExFiZRGVNpybA=;
  b=mWp8yNMfZUdj95chk0gTHqxFPmZToMZgBcHIvbRZHEhsjlU3R9dY6WtT
   wJ1qVbufAnOvrn05ANZtoOFT+XZTU0tuyy6wt/FxqFf9/wIV2a8RGQeMv
   uMZlCSY14mWrwmpy86SD2CcvDdPNZVCxdbvYsV70+gzSafJuAV79VL3dc
   M=;
X-CSE-ConnectionGUID: EqNdn9yOTGmH/aKqAsiHpA==
X-CSE-MsgGUID: ftrfi5lpSo+BT3TZ00nQPA==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="312149144"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:33:39 +0100
Date: Tue, 29 Dec 2026 08:33:39 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Jeff Layton <jlayton@kernel.org>
cc: Chuck Lever <cel@kernel.org>, linux-kernel@vger.kernel.org, 
    oe-kbuild-all@lists.linux.dev
Subject: fs/nfsd/nfsctl.c:2106:1-20: nfsd_nl_listener_set_msgsize() asserts
 &nn->nfsd_mutex is held but lacks __must_hold(&nn->nfsd_mutex) or
 __must_hold_shared(&nn->nfsd_mutex) (fwd)
Message-ID: <733ad6ba-73f0-c9a9-57b5-fe8ba6c3a8b6@inria.fr>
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

Using __must_hold allows clang to check the callsites.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 07:21:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/nfsd/nfsctl.c:2106:1-20: nfsd_nl_listener_set_msgsize() asserts
    &nn->nfsd_mutex is held but lacks __must_hold(&nn->nfsd_mutex) or
    __must_hold_shared(&nn->nfsd_mutex)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Jeff Layton <jlayton@kernel.org>
CC: Chuck Lever <cel@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 0ffc313d018bbd0b50ffa26ceae3ec04b104f201 nfsd: move the control plane to a per-namespace mutex
date:   2 weeks ago
:::::: branch date: 12 hours ago
:::::: commit date: 2 weeks ago
config: sh-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229071255.l0PMALfp-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0ffc313d018b ("nfsd: move the control plane to a per-namespace mutex")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229071255.l0PMALfp-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/nfsd/nfsctl.c:2106:1-20: nfsd_nl_listener_set_msgsize() asserts &nn->nfsd_mutex is held but lacks __must_hold(&nn->nfsd_mutex) or __must_hold_shared(&nn->nfsd_mutex)

vim +2106 fs/nfsd/nfsctl.c

bdcc85c2b05a937 Jeff Layton 2026-06-15  2097
0ffc313d018bbd0 Jeff Layton 2026-09-22  2098  static size_t nfsd_nl_listener_set_msgsize(struct nfsd_net *nn,
0ffc313d018bbd0 Jeff Layton 2026-09-22  2099  					   struct svc_serv *serv)
95ac4b0c62f5374 Jeff Layton 2026-09-15  2100  {
95ac4b0c62f5374 Jeff Layton 2026-09-15  2101  	size_t size = GENL_HDRLEN +		    /* genlmsg_iput() */
95ac4b0c62f5374 Jeff Layton 2026-09-15  2102  		      nla_total_size(0);	    /* userspace-rpcbind */
95ac4b0c62f5374 Jeff Layton 2026-09-15  2103  	struct svc_xprt *xprt;
95ac4b0c62f5374 Jeff Layton 2026-09-15  2104  	unsigned int p;
95ac4b0c62f5374 Jeff Layton 2026-09-15  2105
0ffc313d018bbd0 Jeff Layton 2026-09-22 @2106  	lockdep_assert_held(&nn->nfsd_mutex);
95ac4b0c62f5374 Jeff Layton 2026-09-15  2107
95ac4b0c62f5374 Jeff Layton 2026-09-15  2108  	for (p = 0; p < serv->sv_nprogs; p++)
95ac4b0c62f5374 Jeff Layton 2026-09-15  2109  		size += serv->sv_programs[p].pg_nvers *
95ac4b0c62f5374 Jeff Layton 2026-09-15  2110  			(nla_total_size(0) +		    /* rpcbind nest */
95ac4b0c62f5374 Jeff Layton 2026-09-15  2111  			 nla_total_size(sizeof(u32)) +	    /* program */
95ac4b0c62f5374 Jeff Layton 2026-09-15  2112  			 nla_total_size(sizeof(u32)) +	    /* version */
95ac4b0c62f5374 Jeff Layton 2026-09-15  2113  			 nla_total_size(sizeof(u32)));	    /* flags */
95ac4b0c62f5374 Jeff Layton 2026-09-15  2114
95ac4b0c62f5374 Jeff Layton 2026-09-15  2115  	spin_lock_bh(&serv->sv_lock);
95ac4b0c62f5374 Jeff Layton 2026-09-15  2116  	list_for_each_entry(xprt, &serv->sv_permsocks, xpt_list) {
95ac4b0c62f5374 Jeff Layton 2026-09-15  2117  		if (!test_bit(XPT_RPCB_UNREG, &xprt->xpt_flags))
95ac4b0c62f5374 Jeff Layton 2026-09-15  2118  			continue;
95ac4b0c62f5374 Jeff Layton 2026-09-15  2119  		size += nla_total_size(0) +		    /* addr nest */
95ac4b0c62f5374 Jeff Layton 2026-09-15  2120  			nla_total_size(strlen(xprt->xpt_class->xcl_name) + 1) +
95ac4b0c62f5374 Jeff Layton 2026-09-15  2121  			nla_total_size(sizeof(struct sockaddr_storage));
95ac4b0c62f5374 Jeff Layton 2026-09-15  2122  	}
95ac4b0c62f5374 Jeff Layton 2026-09-15  2123  	spin_unlock_bh(&serv->sv_lock);
95ac4b0c62f5374 Jeff Layton 2026-09-15  2124
95ac4b0c62f5374 Jeff Layton 2026-09-15  2125  	return size;
95ac4b0c62f5374 Jeff Layton 2026-09-15  2126  }
95ac4b0c62f5374 Jeff Layton 2026-09-15  2127

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
