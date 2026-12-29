Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529820;
	b=O/PVFSeRuzkA52VjcdMVLRy3L2WQ4aGqnw2L2n00Y7TVae/nm9uaU73gYjU4slMgZ32+
	 Xwm20OnMiyWtMjYhfF5rFlho0QWNbtsC0eYyCl5n3FNCXTE/c75GVVm82hEcyA8+UGsEP
	 aydVtTFPinE+hhM1H1gS6Q1xZqQLhLu7OyJS1mEZ71a3ardeyzQINVmIYUF/70ATudlMc
	 c+Frfnr93xI3RUUOLq2BmaGDLFzAVrZOM2AFwSTCjgb6aNNagIBAgB85eqamZojs4wUnY
	 h6ynrOEIJUvAodiHaegvmcXBVTzB32onWu1vnEeWe1Mb2g30Ljt8/xvVQ2Yd9h2rFWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529820;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=2vgsezKFYtm+H3b+gMXoTj4hQt0xMJNG6R+xdJe/lTQ=;
	b=PJJDtis1yyXBCyXu9aoTWJGcWrJsH3fGdEdCKUHHaVUlbRKMgMczmPCI450X1cmJswk7
	 EuQn/ZISd8wDXpPt7vCLAB8O7Iq5ORpjCoz/bPqlhEGOj66OEXFcOIojAvh0miD0bDo+x
	 80Qk/5UzBjPIBHSovndHavNzvrsrDDI5Fveb7WTqIgYU13+nnZHKss0dfnXg6frHyCKkl
	 dKncBD2s5AMTQ2bUGXuR+wpFMrKU+ZSGk4qf4VN6mzhbRAaQb08/6GjfIrJ+9cMhJRqDc
	 hgrd8w1f/LATgL7OCl8u1w0fBtShuiHmGHock4yAlLq8dDHG8NMi13XtoH3Nhesh8XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Piz1j35u;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24085606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24085606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Piz1j35u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=2vgsezKFYtm+H3b+gMXoTj4hQt0xMJNG6R+xdJe/lTQ=;
  b=Piz1j35udLOf0xhWrykiyU0LP8jbrJ1USyM3lNwmDcAS3jzQILRgCzsH
   bkkx+VSitTZG+M2Q9ePnf6z2armx00YdrDsSWc1MN8qKzKz0QZ13EOlT2
   vT31ylkaTxHzN+qbbgZD0xSoQlES22M/BfYvH9MRjpiHwL5fPI+ftrydk
   k=;
X-CSE-ConnectionGUID: Z0gXGdVVROmXFIAfxkm5ag==
X-CSE-MsgGUID: 3GnvFng9R4GFAPOcZX6Rtw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="166661164"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:36:57 +0100
Date: Tue, 29 Dec 2026 08:36:56 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: NeilBrown <neil@brown.name>
cc: Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
    linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: fs/nfsd/nfsfh.c:822:1-26: fh_fill_pre_attrs() asserts
 &fhp->fh_dentry->d_inode->i_rwsem is held but lacks
 __must_hold(&fhp->fh_dentry->d_inode->i_rwsem); check prototype (fwd)
Message-ID: <e4d01bab-345f-9a26-8110-ee9662d5fc6@inria.fr>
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
Date: Tue, 29 Dec 2026 06:28:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/nfsd/nfsfh.c:822:1-26: fh_fill_pre_attrs() asserts
    &fhp->fh_dentry->d_inode->i_rwsem is held but lacks
    __must_hold(&fhp->fh_dentry->d_inode->i_rwsem); check prototype

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: NeilBrown <neil@brown.name>
CC: Chuck Lever <cel@kernel.org>
CC: Jeff Layton <jlayton@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: d8f3aa88e464e0ad05c42a704b51f77950438b13 nfsd: replace fh_fill_both_attrs() with fh_fill_post_noop()
date:   3 months ago
:::::: branch date: 12 hours ago
:::::: commit date: 3 months ago
config: sh-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229062645.0rV8eT2M-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d8f3aa88e464 ("nfsd: replace fh_fill_both_attrs() with fh_fill_post_noop()")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229062645.0rV8eT2M-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/nfsd/nfsfh.c:822:1-26: fh_fill_pre_attrs() asserts &fhp->fh_dentry->d_inode->i_rwsem is held but lacks __must_hold(&fhp->fh_dentry->d_inode->i_rwsem); check prototype

vim +822 fs/nfsd/nfsfh.c

fcb5e3fa012351f Chuck Lever 2021-12-24  807
d8f3aa88e464e0a NeilBrown   2026-07-17  808  /**
d8f3aa88e464e0a NeilBrown   2026-07-17  809   * fh_fill_pre_attrs - Fill in pre-op attributes
d8f3aa88e464e0a NeilBrown   2026-07-17  810   * @fhp: file handle to be updated
d8f3aa88e464e0a NeilBrown   2026-07-17  811   *
d8f3aa88e464e0a NeilBrown   2026-07-17  812   * Post-op attrs are filled and pre-op attrs are copied
d8f3aa88e464e0a NeilBrown   2026-07-17  813   * from there.  The post-op attrs can later be replaced by
d8f3aa88e464e0a NeilBrown   2026-07-17  814   * fh_fill_post_attrs() or activated by fh_fill_post_noop().
d8f3aa88e464e0a NeilBrown   2026-07-17  815   *
d8f3aa88e464e0a NeilBrown   2026-07-17  816   * The inode must be locked.
d8f3aa88e464e0a NeilBrown   2026-07-17  817   *
d8f3aa88e464e0a NeilBrown   2026-07-17  818   * Returns: error from vfs_getattr() which must be checked.
d8f3aa88e464e0a NeilBrown   2026-07-17  819   */
d8f3aa88e464e0a NeilBrown   2026-07-17  820  __be32 __must_check fh_fill_pre_attrs(struct svc_fh *fhp)
d8f3aa88e464e0a NeilBrown   2026-07-17  821  {
d8f3aa88e464e0a NeilBrown   2026-07-17 @822  	lockdep_assert_held_write(&fhp->fh_dentry->d_inode->i_rwsem);
d8f3aa88e464e0a NeilBrown   2026-07-17  823  	return __fh_fill_pre_attrs(fhp);
d8f3aa88e464e0a NeilBrown   2026-07-17  824  }
d8f3aa88e464e0a NeilBrown   2026-07-17  825

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
