Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929891;
	b=O6ZDh4AxB4AnDW113LnkEJPBYh7J5vg0Xs+VzPfU4C8hV9q/2WDQGypXm8tzrgZMcNOK
	 oGftsMOizun4tdShUfRHXwriB5c9bczHpJGMNE2HjECQhNbj23u1pFRoYDygqCwhKXXSS
	 xhvxF7/eRMmaiE/pq12G3W+Yuv1fpHj5RoJ+uV3+sqRL5wWE4FJ43YLDEuI2jsDLPObb8
	 Arx3ehUfeTDPgEolEiw0c4NKmeDLfHNV2UyMjBCuLAJL76mTawybLdnZZqIB/meqX2hrL
	 yEcEQGnY9Mo5ILUEWMfJboZcefiJa2+VffdemZ/KlNwGtI3ZpWgYrZi1mdOQweRdz3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929891;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=HSLQJ3GaaVTVjNxvwA6gIAh4hO8lPfP3kPBBbOiHEhY=;
	b=hLyNEqKYUDP6CBBSdG1alCmi8wFKRafbrrF1lLfQBPi+ttQY6KoV7XCqyENji1pp3nE9
	 rwzAw8m+J0rdUuzzff4ckHPkn5umDBlBL7c/dWzPIT09aZpDCVF/9b2UbETKfab7qVWB8
	 pIU9PzSr8ocZRBqkInSrfR/fd/pNFxo+RMkDLlfrI3iCevwOTyMr6F6D8xR8iHO0tU8s8
	 +eksz0UJR9N6Hb8JVwijNpBT1KTjeC7R2J1eOSmK87jyoN8/QhPPXKV/sNX+wMuz9foZz
	 22LYSOc49PWFdKXOUZ019mIA7Gs6AINs555crImgTDmtyTw+NHCvUVLXEKcv1ULUG8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=SXLOg43P;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F260A606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F260A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=SXLOg43P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=HSLQJ3GaaVTVjNxvwA6gIAh4hO8lPfP3kPBBbOiHEhY=;
  b=SXLOg43PK/AeVgMzc12pEiOUiURbsOsVmq3I+yZCvW55zGXORfPt52em
   /Tvm57tFwsMLV6BvgOQQMO2ZeJNAu4iJ9XH9X8tcURLyoiHTIt8XF0btS
   hvS7xDaDiPB8H+lIcUqKidl6RomwEfdxGTc5UVikJuNf/oiRV78Z5vgDC
   s=;
X-CSE-ConnectionGUID: DSpy7O6fTCu1x+kTfdn1LQ==
X-CSE-MsgGUID: u6mkMu9zQpKxnB4V8K47Sw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="166300786"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 09:58:08 +0100
Date: Tue, 22 Dec 2026 09:58:07 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Xu Rao <raoxu@uniontech.com>
cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
    Heikki Krogerus <heikki.krogerus@linux.intel.com>
Subject: drivers/usb/typec/hd3ss3220.c:221:37-39: opportunity for
 str_enable_disable(on) (fwd)
Message-ID: <5547dcc5-cda5-eca2-c040-e8235df36194@inria.fr>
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



---------- Forwarded message ----------
Date: Tue, 22 Dec 2026 09:52:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/usb/typec/hd3ss3220.c:221:37-39: opportunity for
    str_enable_disable(on)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Xu Rao <raoxu@uniontech.com>
CC: Heikki Krogerus <heikki.krogerus@linux.intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
commit: 10ff55ff552b3bf1dadba03fcc430ea205fa2761 usb: typec: hd3ss3220: fix VBUS regulator error message
date:   4 months ago
:::::: branch date: 8 hours ago
:::::: commit date: 4 months ago
config: sparc64-randconfig-r2111-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222095024.7YWZbugm-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 16105a325d310780517beb33f5376a812e6c4bc2)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 10ff55ff552b ("usb: typec: hd3ss3220: fix VBUS regulator error message")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261222095024.7YWZbugm-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/usb/typec/hd3ss3220.c:221:37-39: opportunity for str_enable_disable(on)

vim +221 drivers/usb/typec/hd3ss3220.c

642b1017dc4371 Heikki Krogerus 2019-11-04  206
27fbc19e52b9a7 Jan Remmet      2026-01-15  207  static void hd3ss3220_regulator_control(struct hd3ss3220 *hd3ss3220, bool on)
27fbc19e52b9a7 Jan Remmet      2026-01-15  208  {
27fbc19e52b9a7 Jan Remmet      2026-01-15  209  	int ret;
27fbc19e52b9a7 Jan Remmet      2026-01-15  210
b3f9d6e491fda7 Jan Remmet      2026-02-06  211  	if (regulator_is_enabled(hd3ss3220->vbus) == on)
b3f9d6e491fda7 Jan Remmet      2026-02-06  212  		return;
b3f9d6e491fda7 Jan Remmet      2026-02-06  213
27fbc19e52b9a7 Jan Remmet      2026-01-15  214  	if (on)
27fbc19e52b9a7 Jan Remmet      2026-01-15  215  		ret = regulator_enable(hd3ss3220->vbus);
27fbc19e52b9a7 Jan Remmet      2026-01-15  216  	else
27fbc19e52b9a7 Jan Remmet      2026-01-15  217  		ret = regulator_disable(hd3ss3220->vbus);
27fbc19e52b9a7 Jan Remmet      2026-01-15  218
27fbc19e52b9a7 Jan Remmet      2026-01-15  219  	if (ret)
27fbc19e52b9a7 Jan Remmet      2026-01-15  220  		dev_err(hd3ss3220->dev,
10ff55ff552b3b Xu Rao          2026-08-12 @221  			"vbus regulator %s failed: %d\n", on ? "enable" : "disable", ret);
27fbc19e52b9a7 Jan Remmet      2026-01-15  222  }
27fbc19e52b9a7 Jan Remmet      2026-01-15  223

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
