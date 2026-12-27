Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798399947;
	b=TxhunN3B1k2jxGSElNQ6CqOHN5lhYU0E/sRZp+1rD1WhfCrwNgoBQWc4PXxBQHmQPLzM
	 PSTA+eCvybAeBJ2rLFdtoAQqf4sR1B93cySh/tj4hkJnLVBcuNu70UCS6Y86hBwv1TuS+
	 OpkdktOD/SMXyIg5LNTpR3A5x3tO2oehak51KTYPSd9xAZE+3Pg0mVRkm2+NSurSl4ejU
	 pLn3yNhT4hEnnQhuPa0nXyKaG03bKMztS3J1GvY15yERXlj+QyxY5F9LbVRfkl6V5E+g7
	 qFdnqOtanjJ3WsSLWQxTz6UYuNx26BgqBtRVm2W2SkYPHTv4QFjQp/9ZUZvEjpAuJIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399947;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=RH4B1Hs58qkrTkzsIxf7DneJ/RXdNgQq+KMCaEIsle8=;
	b=depJ9bpGokILwxofmOM6fC6g2xbopNDvneukOmRc2pOyh7XVhoGeGOB14ylxoF0GpGvX
	 8TuRVCjQCsnOoICD7ykIc2apeOROBMCOmBhVr0EhK/KWm5FC9HhyRXLjr3NLM6egDE10o
	 KukUtWFwMsnzHUR3NX974O1Pjr5Ssasw67mWT/ufBYdZZ73u9cWngvfI/qifxJAn6n/su
	 uFJ3DXCT7Vfvb8PB7YoflDjWPzjBu2v6VUPW8UjahUdIFYIapFQvP2F738QMDBiUQAbV0
	 Tfsd3npHl/j1YvNU68U4WN54HGVjcTE4RT/B7vlZIrFE8IhFrSLpa588UCwB78i5BeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=oOoIKmUm;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DCD606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45DCD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=oOoIKmUm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=RH4B1Hs58qkrTkzsIxf7DneJ/RXdNgQq+KMCaEIsle8=;
  b=oOoIKmUmWZWmZgx/bQ55/2lUTsGXiPJiBeyCenHXFaLxD6nYIxsVpauw
   Nd2rDbAsCpwdSNKsMwaP/hZ0EPhdikSoxEmjYZjhKy0icEmBsvMiSrGeP
   6aSlWHJix3KpXwfGtA53WroSh+EKG/crBUGg+MmjVIZedAer2z51RxpMZ
   E=;
X-CSE-ConnectionGUID: 0SRH3/48SrSgUuojV/2rbw==
X-CSE-MsgGUID: 7vteVJpyTlaO4qLLeJ/t/w==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,130,1794870000"; 
   d="scan'208";a="312030917"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 20:32:17 +0100
Date: Sun, 27 Dec 2026 20:32:17 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Ricardo Ribalda <ribalda@chromium.org>
cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
    Hans Verkuil <hverkuil@kernel.org>
Subject: drivers/media/dvb-core/dvb_frontend.c:2853:1-20: wait_dvb_frontend()
 asserts &adapter->mfe_lock is held but lacks __must_hold(&adapter->mfe_lock)
 or __must_hold_shared(&adapter->mfe_lock) (fwd)
Message-ID: <79f21843-fcfb-5851-2de4-64ae26f8ee73@inria.fr>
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

Using __must_held allows clang to check callsites.

julia

---------- Forwarded message ----------
Date: Sun, 27 Dec 2026 20:08:29 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/media/dvb-core/dvb_frontend.c:2853:1-20: wait_dvb_frontend()
    asserts &adapter->mfe_lock is held but lacks __must_hold(&adapter->mfe_lock)
     or __must_hold_shared(&adapter->mfe_lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Ricardo Ribalda <ribalda@chromium.org>
CC: Hans Verkuil <hverkuil@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 245019a0836cb5f24efae05cb7b3b0d9c10519d9 media: drivers/media/dvb-core: Refactor dvb_frontend_open locking
date:   6 months ago
:::::: branch date: 3 days ago
:::::: commit date: 6 months ago
config: arm-randconfig-r2108-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227200109.m3scG8ZC-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 245019a0836c ("media: drivers/media/dvb-core: Refactor dvb_frontend_open locking")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227200109.m3scG8ZC-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/media/dvb-core/dvb_frontend.c:2853:1-20: wait_dvb_frontend() asserts &adapter->mfe_lock is held but lacks __must_hold(&adapter->mfe_lock) or __must_hold_shared(&adapter->mfe_lock)

vim +2853 drivers/media/dvb-core/dvb_frontend.c

e8123c85a6fd15 Ricardo Ribalda 2026-06-29  2844
245019a0836cb5 Ricardo Ribalda 2026-06-29  2845  static int wait_dvb_frontend(struct dvb_adapter *adapter,
245019a0836cb5 Ricardo Ribalda 2026-06-29  2846  			     struct dvb_device *mfedev)
245019a0836cb5 Ricardo Ribalda 2026-06-29  2847  {
245019a0836cb5 Ricardo Ribalda 2026-06-29  2848  	struct dvb_frontend *mfe = mfedev->priv;
245019a0836cb5 Ricardo Ribalda 2026-06-29  2849  	struct dvb_frontend_private *mfepriv = mfe->frontend_priv;
245019a0836cb5 Ricardo Ribalda 2026-06-29  2850  	int mferetry = (dvb_mfe_wait_time << 1);
245019a0836cb5 Ricardo Ribalda 2026-06-29  2851  	int ret = 0;
245019a0836cb5 Ricardo Ribalda 2026-06-29  2852
245019a0836cb5 Ricardo Ribalda 2026-06-29 @2853  	lockdep_assert_held(&adapter->mfe_lock);
245019a0836cb5 Ricardo Ribalda 2026-06-29  2854
245019a0836cb5 Ricardo Ribalda 2026-06-29  2855  	if (mfedev->users == -1 && !mfepriv->thread)
245019a0836cb5 Ricardo Ribalda 2026-06-29  2856  		return 0;
245019a0836cb5 Ricardo Ribalda 2026-06-29  2857
245019a0836cb5 Ricardo Ribalda 2026-06-29  2858  	mutex_unlock(&adapter->mfe_lock);
245019a0836cb5 Ricardo Ribalda 2026-06-29  2859
245019a0836cb5 Ricardo Ribalda 2026-06-29  2860  	while (mferetry-- && (mfedev->users != -1 || mfepriv->thread)) {
245019a0836cb5 Ricardo Ribalda 2026-06-29  2861  		if (msleep_interruptible(500))
245019a0836cb5 Ricardo Ribalda 2026-06-29  2862  			if (signal_pending(current)) {
245019a0836cb5 Ricardo Ribalda 2026-06-29  2863  				ret = -EINTR;
245019a0836cb5 Ricardo Ribalda 2026-06-29  2864  				break;
245019a0836cb5 Ricardo Ribalda 2026-06-29  2865  			}
245019a0836cb5 Ricardo Ribalda 2026-06-29  2866  	}
245019a0836cb5 Ricardo Ribalda 2026-06-29  2867
245019a0836cb5 Ricardo Ribalda 2026-06-29  2868  	mutex_lock(&adapter->mfe_lock);
245019a0836cb5 Ricardo Ribalda 2026-06-29  2869
245019a0836cb5 Ricardo Ribalda 2026-06-29  2870  	return ret;
245019a0836cb5 Ricardo Ribalda 2026-06-29  2871  }
245019a0836cb5 Ricardo Ribalda 2026-06-29  2872

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
