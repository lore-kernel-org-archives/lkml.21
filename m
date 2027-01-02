Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872066;
	b=MOrKVT9KmySPUkDcucODU9/8hkrpfCXSdz9U0UkOCOJdCZOCRJz2TC008XAlu6h31VfJ
	 Uu/x9DHttuPYWEb2UQoJFyilJm+KbjS8l/6KNF+2iQU/CbVa+gcWfq040lCqKsauIO0k/
	 PL1y8b2/SWK/weL2o05CUFJhLfgMv2sgLbAN/CzQPZE9pvtYczQE6XxPceo3tvEi88YVd
	 7cD1bpu9re0FxJQIusrmQHyAuE3yVnSCrhniJdFGYPF7eQOLTNsF5dO8Xt2eKwQ1+s4/i
	 9fdlC5lnAm6+QiiUUQFLzEVvvB1cJGDui5IA8NSaXNiJczGceIc0U/HV9Ab+5BBIgpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872066;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IfCQngivK2SWOLkDRtits5f3M4yR6BBMTjvu7E1JXl4=;
	b=SSVjlK1KEcu861EcHWePal50BOVaAh+graoCTPYqiJE+uvxYoyYez+xa+wqrBh9gIvW/
	 kz6OHySf3Vqpz6gDmdTHMwK3GnqHnlHm0Dvjmu/7C+BJXAOKvFEG3/X2944EX8/NQOnNl
	 O5UueXAnlV0a9dm8YCdBw6NtVe+DLa3X8OqUjOKnKxJ3zsCcoXf1jxn1SQnCF65eXYHFS
	 dZPYbYLFmYTzLt2vJoeaq2+hpF3Z/hwJsfr33WFRE5ks3Xkf8N4zbVz7dhvZjGWQsK9F8
	 AJ5NgVqvj5pb6vF6gQ44Oa4e5I4V0r+jB/oQ+zYixtfcdBABZrcHx8RJJxTfPAwGf8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=frdKHE+C;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF772606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 06:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF772606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=frdKHE+C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798872066; x=1830408066;
  h=date:from:to:cc:subject:message-id;
  bh=GRAMjToRPpo+fN8WcIL8StUvrSFfWmkPvYX5SVdVDEA=;
  b=frdKHE+C0cdFbKI+tl0fKth/1xomPcd+PK+LVREKz6TvzeLE1wZgdNpo
   K6qGIoeIOAHkzqWBnq7oNVflrjXc355bK8LDcfxvQHZMc9qIQkxFVzTB2
   blus8cvh1S2rOensHI/XtEsJla2axh3eYukD9br0IvEb6gPTa7TJoWQyc
   h/OCRsCAfzq7UuoGNGFqPtCSdQClh+st6LxHgcJQR1kXxQJbdHrIPB87+
   f24CjwZ6TX6AYXWTYovRXyGL3wGTHlHDEA/hhd7wJoVlW7c4a47HRm5nB
   hcWea52JMuWuEZ9OfCx5cpkDjsrTCQKlFtlHhIPeMpQ4LT3P263/qN+ka
   A==;
X-CSE-ConnectionGUID: VvSQwfkfRROmX08QWFeCYw==
X-CSE-MsgGUID: splzApB/TpW8yPwduPUkvA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="426759"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="426759"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 22:41:05 -0800
X-CSE-ConnectionGUID: VM/3efupTmC3BnDenkTieQ==
X-CSE-MsgGUID: zjhEhv6AS1eUndzVdlGSJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21035795"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 01 Jan 2027 22:41:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjsnV-000000001AJ-3Rpe;
	Sat, 02 Jan 2027 06:41:01 +0000
Date: Sat, 02 Jan 2027 07:40:45 +0100
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: drivers/input/misc/uinput.c:81:1-20: uinput_dev_event()
 asserts &dev->event_lock is held but lacks __must_hold(&dev->event_lock) or
 __must_hold_shared(&dev->event_lock)
Message-ID: <20270102073418.VUHImZ6K-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: ff14dafde15c11403fac61367a34fea08926e9ee Input: uinput - take event lock when submitting FF request "event"
date:   9 months ago
config: arm64-randconfig-r2102-20261230 (https://download.01.org/0day-ci/archive/20270102/20270102073418.VUHImZ6K-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ff14dafde15c ("Input: uinput - take event lock when submitting FF request "event"")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102073418.VUHImZ6K-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/input/misc/uinput.c:81:1-20: uinput_dev_event() asserts &dev->event_lock is held but lacks __must_hold(&dev->event_lock) or __must_hold_shared(&dev->event_lock)

vim +81 drivers/input/misc/uinput.c

    74	
    75	static int uinput_dev_event(struct input_dev *dev,
    76				    unsigned int type, unsigned int code, int value)
    77	{
    78		struct uinput_device	*udev = input_get_drvdata(dev);
    79		struct timespec64	ts;
    80	
  > 81		lockdep_assert_held(&dev->event_lock);
    82	
    83		ktime_get_ts64(&ts);
    84	
    85		udev->buff[udev->head] = (struct input_event) {
    86			.input_event_sec = ts.tv_sec,
    87			.input_event_usec = ts.tv_nsec / NSEC_PER_USEC,
    88			.type = type,
    89			.code = code,
    90			.value = value,
    91		};
    92	
    93		udev->head = (udev->head + 1) % UINPUT_BUFFER_SIZE;
    94	
    95		wake_up_interruptible(&udev->waitq);
    96	
    97		return 0;
    98	}
    99	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
