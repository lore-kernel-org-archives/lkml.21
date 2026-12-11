Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009510;
	b=5fK/NzwNJT3nGpOf0gSl17qCvGpQfry7JF1UwS+WcV6vdMlnFbsT9Fd8dQeUn5ePi8ZN
	 vh5/NLx1P9r/ykWNuKPzC9mcDDyTaEZKfDDo6lTrTzH5ZRDjmX2To1sr12KAqeD1m2jWk
	 jAY/28MjS6lfLN5dVVYdS9nCduobOyxmnCaL2epD8CsWmuXLbW57uaTNGzPxuP/6lyaZb
	 xiU6fZrFtP+mzpw6w7iUGNxqu1fD0CMW5s0NDIBlRN/8ZQoGwoBEufCZr1dDyUDV4TjCJ
	 6ljgRgyNuR5IRvqTtd7OouqQHvjC6bf4olWvH+QrLHLH274iQyhsDuSfvtKz0b0YGaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009510;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1RajZqj1YhxPvuRE+TtYAkUXy1k9PA5hngAChkmW4Kc=;
	b=JX4+ZlGvtoSItR6Y3FTAtxz3fS6UCVPcyQVc1qV51BgdGhkzduyTVTlaYOi/S3xipu0d
	 O33yoRUngXrfmiZ6i+/tFVcN8YbR82TKrJaKXp1vl/SXoMbujcjYnM9VkAyZxYw7Cj7uL
	 b/xuvk/2HED5kDWcU78e9O+So2PQI8j+GWRbeKXaGVr6PPoxdg73LVVm25EYdt9yeHfmY
	 mbH8ioz/BCzv9CL4UULDiYrU+ivB8pn9tKdLs8nqUk2qT6fEa8uu1kEqAv2vOFufT2/mL
	 7MHWpdzeKlnbeWJZYJ9sjODdftEstIR1J3Esac+mFgdRPip+XOWZHZQp4bLPLZxn3yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="EeJDm/5S";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B480606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B480606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EeJDm/5S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797009510; x=1828545510;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=1RajZqj1YhxPvuRE+TtYAkUXy1k9PA5hngAChkmW4Kc=;
  b=EeJDm/5SwWRXo7uPRXNoHQQbXLe5qevY3XUSbfrL9D/cqG0hLJs3xop0
   p7UN1xrtMEOnQRIOI/4ZCo/PKhcknl/d3uSPEEKFHYHN07Uhuj4EiFMT4
   4otBSwI/tV0jmCSl2p9uJpBylxZaWURHmgYQdLpzGX6LjWDhfQ+MP4Fnn
   JgCbzGkMJisZxn6YFvwcwg08IkFqEwxuhpixO398VC/CK9Wlcn52wSzyc
   OP1cPdao9MD//z58IgCjvaGFwQjc4I5i38YhntAr8h81W+ddXHpur4tfD
   nqHghT2Nj5OoGIzI6slSdRz4bTZG0067Rumz1iRXXJDiU+S0Fd1G/PnJ8
   A==;
X-CSE-ConnectionGUID: 8KP3M4WpTlmsVbJBGCUWWA==
X-CSE-MsgGUID: tnAty2IVS8+zGnYsOvghHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5958954"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5958954"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:18:29 -0800
X-CSE-ConnectionGUID: J7KpYZjSTjKqNC/M4zLtCw==
X-CSE-MsgGUID: oqTK1RWTRhGEY/u4U48N3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15919704"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by orviesa002.jf.intel.com with ESMTP; 11 Dec 2026 09:18:24 -0800
From: Chen Yu <yu.c.chen@intel.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	linux-kernel@vger.kernel.org,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Jemmy Wong <jemmywong512@gmail.com>,
	Jirka Hladky <jhladky@redhat.com>,
	Phil Auld <pauld@redhat.com>,
	Chen Yu <yu.c.chen@intel.com>
Subject: [PATCH 0/6] sched/cache: Fixes for Cache-Aware Scheduling scan and footprint
Date: Sat, 12 Dec 2026 01:07:27 +0800
Message-Id: <cover.1796981894.git.yu.c.chen@intel.com>
X-Mailer: git-send-email 2.25.1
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

This patch set is a series of fixes for the recently reported issue
with Cache-Aware Scheduling. It includes one active-thread calculation
fix and two memory-footprint fixes.

1. Fix the scan of active threads in task_cache_work() (patch 1).

   This fix greatly reduces the run-to-run variance when the number of
   threads equals the number of CPUs in a LLC. Tested on an Intel server
   with multiple LLCs, hackbench -g 1 --threads --pipe -s 100 -f 20, run
   time normalized to the mean of the patched runs(the CoV has been
   reduced a lot):

                  before                    after
     long run     0.96x - 9.35x (CoV 70%)   0.98x - 1.03x (CoV 3%)
     short run    1.00x - 1.54x (CoV 16%)   0.95x - 1.03x (CoV 3%)

2. Fix the footprint missing on exec reported by Jemmy Wong (patch 4).

3. Fix the footprint calculation issue reported by Jirka Hladky when
   running the NAS workload (patch 5 and patch 6).

Patch 2 and patch 3 prepare the footprint for these fixes and for the
prctl-based Cache-Aware Scheduling: the footprint shared by all threads
of the process is made atomic, and it is written once per NUMA
placement to keep the contention low. Although the footprint becomes atomic,
it is not written often. A task updates it from task_numa_placement() only
after the NUMA scanner has finished a full sweep of the VMAs, so the write
rate is bounded by both the NUMA balancing scan interval and the sweep time.
Hackbench/redis tests on Intel servers with 4 LLCs per NUMA node show no
noticeable difference with/without atomic patch applied.

The patch series is applied on top of sched/core, based on commit
5be296f11133 ("sched/numa: Only pick a fair task as a swap partner").

Thanks in advance for any comments, reviews, and testing of these patches.

Chen Yu (2):
  sched/cache: Make the cache group footprint atomic
  sched/cache: Update the cache group footprint once per NUMA placement

Hang Zhengyang (1):
  sched/cache: Update nr_running_avg before testing it in
    task_cache_work()

Jemmy Wong (1):
  sched/cache: Remove the task's footprint from the old group on exec

Tim Chen (2):
  sched/cache: Account hint faults to the footprint as they arrive
  sched/cache: Use the RSS as the footprint floor until the second NUMA
    sweep

 include/linux/sched.h |  16 ++-
 kernel/sched/fair.c   | 252 ++++++++++++++++++++++++++++++++----------
 2 files changed, 210 insertions(+), 58 deletions(-)


base-commit: 5be296f11133622dccca142e3261bffe19db1603
-- 
2.25.1

