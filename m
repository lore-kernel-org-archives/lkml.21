Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884977;
	b=qDRvjayvS5xNlsVGNCio/L0aYFtZz+pPOye0L1xKMVLZnHFieLaU2uZ0NNE2PwkqGQ7Z
	 jd4oBxehpq9/90RYfKxNdhQc2JNN63Vo/Z5GGUbQax1IvTtvAHxJjKPtNux2sLBP16esD
	 ujZzWiNexriq4hC5T2Y4Ml9yTVpmSIAWdSr6wFPU4aku6Q8l6/FXAiZaud2lyby8exfRu
	 Wr4d8l7Du3CGVrfbnXRH9dFizANDFSI75/GkomjzW7euFuMoPogD7Cq8UuKVa0kjSOib5
	 kyNiIwR8eQ5qi+YjXFZUofPGhNuo7GpOa68B5KGEwhyhbUKRkWcZcCFqe/33Cd1RYUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884977;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:Organization;
	bh=smX5VQFMc96ZCQDML9lqtdGUMAqOvS3QE4Rs77aGmx4=;
	b=AcqR8RXdhUXV49UVefIOnQ4PEmtHgxyenXwOY2Du85igdFiGmhlSfiRIRXR41BI4PhXx
	 cHyCuxDRpmhzc7P/6M9M22vhxGvqc0c/NJ98Pyj/Q7KItgdc8rWhd0OE9QLFcZr/MJ+Qm
	 mJ7fFPXPQBd0kUgPOMfEHNr1iNh22HccWdiXWjMHsxuCAVYcyZoV87uwR0p3igg57LdPG
	 6/wVIwF3eHO19IAKMGIYQOIr1FAMTzq7S9bzNDxk/VtwSNWbTC82sitlT59OE8Ag01GWg
	 DzY9/KdovQmtYX3+iqw+mlbYhq8H4V3TG7orUQ+e+nyPfkQTYBcNBpVCsE0OR5lUeDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U2dcQyEu;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01182606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01182606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U2dcQyEu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797884977; x=1829420977;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=smX5VQFMc96ZCQDML9lqtdGUMAqOvS3QE4Rs77aGmx4=;
  b=U2dcQyEu9gLTpeSEDALRdAactT/gmph2s/pugADlpT2WZPRfZvfjB8RX
   lENnBdOtojDwGy5H1Jo6wVbbROeX9SVVGY65nWUbMMWOPSO7hi6W3RZcX
   wyt1bz1ww65LekSTB1oM3VWsyo4JmLai02mrosybRaNGn1IOpmpwejF7t
   K9IolB9oo0uYMd0X04ot30IQOz5wHICVm+i4+51ro3Kf6H5R/FZoeOr3R
   t39+1Ck9PapRIXjaqoQpSl62oenDPdx/8+9z2AJI0tqwZnj35zIixLrTY
   dvdsaghaX0/O/55E3ZmsRhO9JYawLC+fQKZIzyaUf5zpvvGFXub1DFhnY
   g==;
X-CSE-ConnectionGUID: /GvakBTaSVCvJwTMx54OEw==
X-CSE-MsgGUID: eTOnY+g0SDOedAEExPLbFw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6868879"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6868879"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 12:29:37 -0800
X-CSE-ConnectionGUID: Q1GcnarYRYyTtnPX8yumCw==
X-CSE-MsgGUID: sMQkZZZ/RmO1GWDNnHe9dQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18763285"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa008.fm.intel.com with ESMTP; 21 Dec 2026 12:29:35 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 3EB5399; Mon, 21 Dec 2026 21:29:34 +0100 (CET)
Date: Mon, 21 Dec 2026 21:29:34 +0100
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Andy Shevchenko <andy@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>
Subject: [GIT PULL] auxdisplay for 7.5-1
Message-ID: <aymMLmqYybCGLJJ6@black.igk.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
Organization: Intel Finland Oy - BIC 0357606-4 - Westendinkatu 7, 02160 Espoo

Hi Linus,

Here is a small set of different fixes against auxdisplay drivers. They were
staying in Linux Next for a few weeks without any regression reports. Please,
pull this for v7.5-rc1.

Thanks,

With Best Regards,
Andy Shevchenko

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/andy/linux-auxdisplay.git tags/auxdisplay-v7.5-1

for you to fetch changes up to cd84806c3193692826788143f932e35c4c181ba2:

  Merge patch series "auxdisplay: Set missing .owner = THIS_MODULE in miscdevice fops" (2026-12-07 23:44:36 +0100)

----------------------------------------------------------------
auxdisplay for v7.5-1

* Fix ownership to avoid races with module removal in charlcd and panel
* Fix error path in init of cfag12864bfb to prevent leak and HW state
* Fix race during initial work setup in linedisp when preparing a message
* Use designated initializers for arrays of ID tables in the drivers

----------------------------------------------------------------
Andy Shevchenko (1):
      Merge patch series "auxdisplay: Set missing .owner = THIS_MODULE in miscdevice fops"

Haoxiang Li (1):
      auxdisplay: cfag12864bfb: Fix init cleanup and simplify error paths

Ian Rogers (2):
      auxdisplay: panel: Set .owner = THIS_MODULE in keypad_fops
      auxdisplay: charlcd: Set .owner = THIS_MODULE in charlcd_fops

Uwe Kleine-König (1):
      auxdisplay: Use designated initializers for arrays of i2c_device_data

Yibo Tan (1):
      auxdisplay: linedisp: prepare message before registration

 drivers/auxdisplay/cfag12864bfb.c | 34 +++++++++++----------
 drivers/auxdisplay/charlcd.c      |  1 +
 drivers/auxdisplay/ht16k33.c      |  6 ++--
 drivers/auxdisplay/lcd2s.c        |  2 +-
 drivers/auxdisplay/line-display.c | 64 ++++++++++++++++++++++++++-------------
 drivers/auxdisplay/max6959.c      |  2 +-
 drivers/auxdisplay/panel.c        |  1 +
 7 files changed, 68 insertions(+), 42 deletions(-)

-- 
With Best Regards,
Andy Shevchenko


