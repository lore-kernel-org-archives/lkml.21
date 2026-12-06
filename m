Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579039;
	b=wOCrorDgyD7/8A16KtMuR3Sng93+LV1SQc1GxT30WpihDADK8P4pomuS533gFEbrVgcE
	 MOMG7Jr4kvQx92dmiWSTLW2nmLkhvE5vHAmdHNpR/r3lnfJSqE+Mj5QDRn/T5IVK4HGcn
	 mmL+wjzmvCbEMmB6appcnxrstGiI98pSCn1tnd+dkgydkMVZ01juyU6re6818Z1ooi4rN
	 716FAoUbA3Uz4qmE62Y6o8UM23/ePkmlXNRVkY+ZmCu0JEyC/wb6OhrMQBEv7+Kt+Kg5W
	 5mDtaJZDigJCnNy/vFNm2isvRROdhMN8VO/6KIXkLy8PJ2p4Y43zjq3QkFTTEpaJLbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579039;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=0dtJI7wjXe38t+Ra+KDqfKvSq7T94+BZclaFDNKySFQ=;
	b=abGfBKmnMuJl725h5LzQdk4PuWM5z2qOf+Kr3eXBIdU6PLUe72eJxix+tVJ86OiFG+d6
	 tlavNWQEq5I4JryvQ/0no/CkV24EPfSkaZWGrgi0wJdB6TlOwRf2/WdnGRJykhduburk2
	 W+NBpj3Cy3HFRwJoIAYxWVn8FUrSkK1OJueOmkBDe8TjnKhxX2LWMZPND6WoUKIE2g/pq
	 7xBuxjr9gLpvM3pJhS3rdD2iAoOOQbF8ib7MXcbMEIChFcI6yHPs5WCEW13ZqX8GrbkjT
	 xKtp0uDg4wsdFxp5bjpGbukN05rH+QBmXoFVHIcA8AkXc/x7Ay0qAEttYAvqFmFOOuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYmeJIJT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4241606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYmeJIJT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427011F00A07;
	Sun,  6 Dec 2026 17:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796579039;
	bh=0dtJI7wjXe38t+Ra+KDqfKvSq7T94+BZclaFDNKySFQ=;
	h=Date:From:To:Cc:Subject;
	b=KYmeJIJTxdspAAb/hoY5Zj8Yv/mjLdyZ7rAh4lw33LsCPr5vTLtos1HYPWHbvEJLT
	 I5H953ayke5GsqncQzMfHRFux8cOXtg47Wcgyf5jzwLhwMTjaxIYixgoiengfWIM/j
	 5O49/YRJrpIHdynRmLLHrNmiTddsdoX1MaU4IoB92gGsCvBvHCdYOQsRIuEWiiB/V+
	 TavoKPG9RU/yxEMqjlu7t4Q1EyNwfrKB1IoL5pXaQvISK5dmt+foPG8ywt31kHjFkk
	 0/N58Ueeaaf4egwIsPZ2OUwYspUrjEtZCGNnsVbPHFIiAjAzEg6jjq40mUC1u/WAYK
	 fDKoOK8XQjY6A==
Date: Sun, 6 Dec 2026 18:43:48 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Mel Gorman <mgorman@suse.de>,
	Tejun Heo <tj@kernel.org>, Valentin Schneider <vschneid@redhat.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Subject: [GIT PULL] scheduler fixes
Message-ID: <axWe1AH5Ww7UEtHr@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Linus,

Please pull the latest sched/urgent Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-urgent-2026-12-06

for you to fetch changes up to c1fd8d5070db39f6c222ca2c06235313fc972c55:

Scheduler fixes:

 - Fix race between set_cpus_allowed_ptr() and CPU hot-plug,
   and preparatory restructuring (Peter Zijlstra)

 Thanks,

	Ingo

------------------>
Peter Zijlstra (3):
      sched/core: Introduce __set_cpus_allowed_force()
      sched/core: Introduce __select_fallback_rq()
      sched/core: Absorb pi->lock into set_cpus_allowed_force()

Peter Zijlstra (Intel) (1):
      sched/core: Fix race between set_cpus_allowed_ptr() and CPU hot-plug


 include/linux/sched.h  |  1 +
 kernel/cgroup/cpuset.c |  2 +-
 kernel/kthread.c       |  6 ++---
 kernel/sched/core.c    | 73 ++++++++++++++++++++++----------------------------
 4 files changed, 36 insertions(+), 46 deletions(-)
