Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676130;
	b=ffIAmrgUjQlm0UpXL36jU2/dhSaiTXZlvUNAtcCA8Pn8anl6mjHyfmSQg0eEafT5vRh8
	 YC9IVLCMd7bNQmReDQqPZ+5PkX3oTx7GhwPiwUD/bmIRj18kmG+3zVAJr6OMHdM3Sb3mr
	 4Hzq3GfM9xq+07duCTzTW/3YIuMFcR7EY3EVGocPQAqukKOtAQiVcW/vm1mENuCcIf6RS
	 ouNnmz5Vd/hidflEtVTPU27Z/nXtzzYDGhEOmjhgMkZRzbaETafH9SuQZJsw8ODjBS3fZ
	 o474Ijanz1S6oKVp2eE8LiTf74mTaAELgTqzzxJ0m/GdXvOY7N5KN5yaswzWScSAgBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676130;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KpN32YMUZiF+v9NyQTKSRQCJijFbADmTFA8+3jhOKLg=;
	b=gZo0qyElQ9knFRt1Ze3AwhjoTSiBGuMmhHpS5ypjC5/IwfM1YWqFQxLJXzRuEJLKVY04
	 pB4iDIA3AP++UtwS74GbEC+HDLUHAMmX6hflu2pLsaE+Jt2NHT7AKJYinufdwSP5n65B1
	 UJ5RWB3LAhnsXfYNojtf7Md/LTQ3xhQSNZLergu/Dpt2NYYcJ6nZRYx0fruM7VZal82T4
	 4UgD+9XM/aiBMneGA7sEeIKeofD318vuKIxXWx8RWefuZ3jHVLzW8uoYDXWaknCAnaXgr
	 ih90/7AgBCEHknRSSbejjAOD4eGy2GqlhufVTACmlOW3RASJ8vpOfbvB/gxTlC+tBpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UFnMJZds;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8B6606A699;
	Mon,  7 Dec 2026 20:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8B6606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UFnMJZds
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796676127; x=1828212127;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=KpN32YMUZiF+v9NyQTKSRQCJijFbADmTFA8+3jhOKLg=;
  b=UFnMJZdskFRuEk7q3yaSTWx/OBAu5v0GO/vR00cE6zlHZuVT6tPWI/AS
   18YVWF0oLNfjvWJ4BE2nL3sNaAS3mF/xz17P35pSrlMInWSQ+qLKFxSCL
   bsmpFIufA4GnyBAWlOE9EIJdqwLAkhlyIgE6rYFSj55QiAR+wqOTm3br5
   Usq6Lh9TfJaFQqV/FtWcMzv2ZvZaIRSZxJ3P2Zj73yYa+OZKuhPyoedMX
   BuG8y1jcbV0Qt1w7gASQBVFUY9nS/Iz1jGbfE96YJDI2seArO3xsWlmc4
   i2Rinz5S08VqGb/Xa9fIynX/MFjs7F0b+fPUtx2ktg9ioY8uEcGyA6m3C
   A==;
X-CSE-ConnectionGUID: bUX2AneXRUeBfeBGbfyIhQ==
X-CSE-MsgGUID: eGgfpO9GTbaPXKV13qclIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5528806"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5528806"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 12:42:07 -0800
X-CSE-ConnectionGUID: 7s2ExfkZTmuXsay25ADkkQ==
X-CSE-MsgGUID: Mc3kJijWQuuegfKTZiWplQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16444512"
Received: from b04f130c83f2.jf.intel.com ([10.165.154.98])
  by fmviesa012.fm.intel.com with ESMTP; 07 Dec 2026 12:42:06 -0800
From: Tim Chen <tim.c.chen@linux.intel.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Tim Chen <tim.c.chen@linux.intel.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Chen Yu <yu.c.chen@intel.com>,
	Jemmy Wong <jemmywong512@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] sched/cahce: Document cache aware scheduling
Date: Mon,  7 Dec 2026 12:46:58 -0800
Message-Id: <cover.1796676117.git.tim.c.chen@linux.intel.com>
X-Mailer: git-send-email 2.32.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds the documentation for cache aware scheduling
(CONFIG_SCHED_CACHE) and fixes the migration decision tables in the
comment above can_migrate_llc().

Patch 1 adds Documentation/scheduler/sched-cache.rst, written in the
same style as sched-energy.rst. It explains the operation principles
of the scheduler and describes the debugfs tunables with tuning
guidance.

Patch 2 fixes the example tables in the comment above can_migrate_llc().
Several cells did not match what the function computes with the default
thresholds. The tables now use 45% instead of 40% so they also show the
imb_pct hysteresis. This is a comment-only change and is tagged for
stable so the comment matches the code in v7.2.y and v7.3.y.

v1->v2
1. Update sched_cache.rst according to feedbacks from Shrikanth.
2. Added an explanation of what happen when cur is not fair class in
active load balancing.

Tim Chen (2):
  Documentation/scheduler: Add cache aware scheduling documentation
  sched/cache: Fix decision matrix comment above can_migrate_llc()

 Documentation/scheduler/index.rst       |   1 +
 Documentation/scheduler/sched-cache.rst | 565 ++++++++++++++++++++++++
 kernel/sched/fair.c                     |  14 +-
 3 files changed, 573 insertions(+), 7 deletions(-)
 create mode 100644 Documentation/scheduler/sched-cache.rst

-- 
2.32.0

