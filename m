Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818312;
	b=za8JScmRP/SKnnjNM9wL2Msw4i527Z1qsXc9XFg6LfS8OXErdd6UE+jgsalMrmHhko2T
	 Fiyot0Mh68GlB3uaaXutHikJa72NcxCYIEvh5q6KJRmtjQfJCw5SnpZ631/yuVs+JJUdG
	 ePSDVilmIMVxQO6nDvPwngzC0u8iY8CTJOJMjhifnTUQ+5jPY6Z3a47TTObWhpV2Br7jo
	 cI6QQoDw/QVc6gyhPiCvuNSzsNAtP9ANUPSWwet+tVbMe+3YDtS6GVl7HHyFQFABi90YY
	 gAKVjW2DZMACvSDdUi3jka8/wq0r1WJ3cgfCJgrTgElAhhFU8diu9m+a4Rt+/oWmT/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818312;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=654mIDAf9jAJDeFR2aDUO9ZIc78BbfegSVkN7m9Zd2w=;
	b=dZ2kcPmVXwFWAoO2rhHV+T4qMHuMttnGdMvByt0rI6f/+A7hLFXZMniq+lz40TtFzRlu
	 YUS0VgVndRrLN8B8bA/ExLJA0gHbwHoEI388R3OOTntRgDJyQF46WaHeCimx8WQN305pJ
	 CZWsNB8l7m35VsP8cKru8nPL7muWAZDx3OXNkb84OdSWJYBBZnFj+hRwCgHgsJ3MTwoNH
	 FMmXTdBbxqAY5HXMuL3Fltreergq415LYzrOmoff6Yzl8hti/4G/Yd/wK2SjNyR/J25LQ
	 VNJTRRDnNg4gPtCkRyVH+KCkX4f6qaHOuT2uxjaWcidSb3Az/YrhNbSrF1/UXJYFG5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=vpKz3nwY;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C158606A686
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 15:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C158606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=vpKz3nwY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=654mIDAf9jAJDeFR2aDUO9ZIc78BbfegSVkN7m9Zd2w=;
  b=vpKz3nwY76etWN/XKlx9XzPMrzQY/vawk8YNFEUaBMAh1+/HSeDcVXcv
   ZyiIiPr5uF13MAMAi+2AfRcyZ0UBpgADDcmT/qU/3ysvz0WiXmpxUjxp5
   3XxXIBEVT1paGsxuXGD4Y3/bXej7nTslymmcuLazsBiR0qxlDapMWL0u1
   w=;
X-CSE-ConnectionGUID: 9jMJg3LwRaKcEl8ZTGBjuw==
X-CSE-MsgGUID: +T0z0aJET3Covn9QDvmW9A==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,140,1794870000"; 
   d="scan'208";a="166835255"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 16:45:10 +0100
Date: Fri, 1 Jan 2027 16:45:09 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Jai Luthra <jai.luthra@ideasonboard.com>
cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c:282:1-7:
 preceding lock on line 242 (fwd)
Message-ID: <d94b1e50-9129-79f-e868-b2fa8da8d21f@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-234156931-1798818309=:3925"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-234156931-1798818309=:3925
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

Maybe the goto on line 246 needs an unlock.

julia

---------- Forwarded message ----------
Date: Fri, 01 Jan 2027 15:09:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c:282:1-7:
    preceding lock on line 242

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Jai Luthra <jai.luthra@ideasonboard.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: aa125180c673881f88b528600b57865dc158b3a7 platform/raspberrypi: Destage VCHIQ interface
date:   1 year, 2 months ago
:::::: branch date: 15 hours ago
:::::: commit date: 1 year, 2 months ago
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101150245.Ay6LtO5t-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: aa125180c673 ("platform/raspberrypi: Destage VCHIQ interface")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101150245.Ay6LtO5t-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c:282:1-7: preceding lock on line 242

vim +282 drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c

f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  203
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  204  static int vchiq_ioc_dequeue_message(struct vchiq_instance *instance,
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  205  				     struct vchiq_dequeue_message *args)
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  206  {
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  207  	struct user_service *user_service;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  208  	struct vchiq_service *service;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  209  	struct vchiq_header *header;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  210  	int ret;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  211
42a2f6664e1887 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Umang Jain       2024-04-12  212  	DEBUG_INITIALISE(instance->state->local);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  213  	DEBUG_TRACE(DEQUEUE_MESSAGE_LINE);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  214  	service = find_service_for_instance(instance, args->handle);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  215  	if (!service)
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  216  		return -EINVAL;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  217
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  218  	user_service = (struct user_service *)service->base.userdata;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  219  	if (user_service->is_vchi == 0) {
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  220  		ret = -EINVAL;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  221  		goto out;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  222  	}
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  223
12cc5f92c159e9 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Umang Jain       2024-04-12  224  	spin_lock(&service->state->msg_queue_spinlock);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  225  	if (user_service->msg_remove == user_service->msg_insert) {
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  226  		if (!args->blocking) {
12cc5f92c159e9 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Umang Jain       2024-04-12  227  			spin_unlock(&service->state->msg_queue_spinlock);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  228  			DEBUG_TRACE(DEQUEUE_MESSAGE_LINE);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  229  			ret = -EWOULDBLOCK;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  230  			goto out;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  231  		}
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  232  		user_service->dequeue_pending = 1;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  233  		ret = 0;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  234  		do {
12cc5f92c159e9 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Umang Jain       2024-04-12  235  			spin_unlock(&service->state->msg_queue_spinlock);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  236  			DEBUG_TRACE(DEQUEUE_MESSAGE_LINE);
8757f705d936ad drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Gaston Gonzalez  2021-09-12  237  			if (wait_for_completion_interruptible(&user_service->insert_event)) {
55e23aa95b1073 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Umang Jain       2023-12-05  238  				dev_dbg(service->state->dev, "arm: DEQUEUE_MESSAGE interrupted\n");
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  239  				ret = -EINTR;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  240  				break;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  241  			}
12cc5f92c159e9 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Umang Jain       2024-04-12 @242  			spin_lock(&service->state->msg_queue_spinlock);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  243  		} while (user_service->msg_remove == user_service->msg_insert);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  244
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  245  		if (ret)
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  246  			goto out;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  247  	}
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  248
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  249  	if (WARN_ON_ONCE((int)(user_service->msg_insert -
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  250  			 user_service->msg_remove) < 0)) {
12cc5f92c159e9 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Umang Jain       2024-04-12  251  		spin_unlock(&service->state->msg_queue_spinlock);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  252  		ret = -EINVAL;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  253  		goto out;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  254  	}
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  255
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  256  	header = user_service->msg_queue[user_service->msg_remove &
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  257  		(MSG_QUEUE_SIZE - 1)];
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  258  	user_service->msg_remove++;
12cc5f92c159e9 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Umang Jain       2024-04-12  259  	spin_unlock(&service->state->msg_queue_spinlock);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  260
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  261  	complete(&user_service->remove_event);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  262  	if (!header) {
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  263  		ret = -ENOTCONN;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  264  	} else if (header->size <= args->bufsize) {
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  265  		/* Copy to user space if msgbuf is not NULL */
8757f705d936ad drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Gaston Gonzalez  2021-09-12  266  		if (!args->buf || (copy_to_user(args->buf, header->data, header->size) == 0)) {
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  267  			ret = header->size;
14780bb174266e drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Adrien Thierry   2022-05-18  268  			vchiq_release_message(instance, service->handle, header);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  269  		} else {
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  270  			ret = -EFAULT;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  271  		}
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  272  	} else {
e70f17ed997cb7 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Umang Jain       2023-12-05  273  		dev_err(service->state->dev,
96622d58f50b8f drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Thomas Weißschuh 2025-03-11  274  			"arm: header %p: bufsize %x < size %x\n",
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  275  			header, args->bufsize, header->size);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  276  		WARN(1, "invalid size\n");
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  277  		ret = -EMSGSIZE;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  278  	}
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  279  	DEBUG_TRACE(DEQUEUE_MESSAGE_LINE);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  280  out:
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  281  	vchiq_service_put(service);
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21 @282  	return ret;
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  283  }
f05916281fd75d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev.c Ojaswin Mujoo    2021-07-21  284

:::::: The code at line 282 was first introduced by commit
:::::: f05916281fd75db2fe32294e26c04d666c762370 staging: vchiq: Move vchiq char driver to its own file

:::::: TO: Ojaswin Mujoo <ojaswin98@gmail.com>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
--8323329-234156931-1798818309=:3925--
