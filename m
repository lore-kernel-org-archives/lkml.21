Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070565;
	b=kQsa+u5hzzBJD4MuqPtfL4tcNrxZeqlORhIU/7aFhM013w1Q3DwRxZBzB5OvTybxQ8g7
	 +iYvV+h6id5LoaLze04lkVWCPUN10vRwiMLZ38nZO3rIqzBvdWafmf5Rx9GI6jrWtxVIP
	 EZM1DNwz++NhrEKshyrJDPNG9aRsyL9Wz83vWyv1iLo1Dl0Yql88LNOZH64AQ2VdOoKh6
	 lzO3QdZ2Rs6WepzAszzb6OlkyynwS/RCzoRB3vnZ39w1sMmC3/pvyYg3Wco8huWXBrYZ6
	 TYYNCtTpCfpJUrOqnwyF90ohF7RrG7qWz4Gc2Bzac+I75IiZKVeRuCQZbMA6UgiRkYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070565;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=j5CdfC4kCeZZkfVvlVnQ1BxBxJ6+vyx1JgWLwd0nseY=;
	b=JtJi7iO6X1X/+/QYPKKxr2wHtPg5xvrB7131AjocxcJYxB6W1eXZic/cCe3yd0aTz2mw
	 75u5TwKiN0kak7HT4itN2sbYstuTDnLQ28wjJBhVdbLKgqIsRh/nhkKo8n6qxdJWY3LH5
	 sjfv4xj0F1YjWJVNjqzO+o4DGnTmMxmqfgE3P+RYq2AzaxoGLoCy0aiVOHCcqj56GfVik
	 fmeBeWKng66c931V94SX3lDAx7HHWzrvckLNzaQlVY5w0gpUOSRdBGSzQKi2oSQFFztus
	 3vyL3C4FoMz3XiFpK5OKzPOLc0vM0qzyKavbtgNDVvgD3Uc1zIHkOuXXsIAVfIA4kKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q9Z6/bjK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE020606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9Z6/bjK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6FC41F00936;
	Sat, 12 Dec 2026 10:16:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797070564;
	bh=j5CdfC4kCeZZkfVvlVnQ1BxBxJ6+vyx1JgWLwd0nseY=;
	h=Date:From:To:Cc:Subject;
	b=Q9Z6/bjKWB35MzVJrjD3mdpkUo1qWBr8dVZoV82r4K/K5gr0qKGw4L0wMFVh9a9kY
	 lZK6CsyakcetSpXOUZyYTXGouMtbIXFi14AXwERP+BNACcfnBQwfUyVSVlqp0/5h/T
	 CqPjTFHXEfcGCMQ6uWxF3JJWaBlJrQy2KD5eOM0KkPh3Il9UX1VIABUYTFvOKa8v++
	 B4wZRnJSRHouR920zvM0Qod1TRwXJ4cOytiKLrllvqJVIVw7RQyFb1oNhwzW11VYp6
	 B5lE6h2igh5AmrMOozTIgyg4n95DCBn7F7IdozqJn1mT6ULVPmMLfcX8GVFWkJ97RW
	 9lQvb9oNtdNkQ==
Date: Sat, 12 Dec 2026 11:15:59 +0100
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
Message-ID: <ax0e36dzV-jdR-N7@gmail.com>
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

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-urgent-2026-12-12

for you to fetch changes up to da4a6f99fd04a91f5e27b829668a726df8bbf376:

Scheduler fixes:

 - Fix PELT tracking bug on delayed wakeup (Chuyi Zhou)

 - Fix LLC scheduling performance regression by expanding SIS_UTIL
   scan depth for small LLC systems (Chen Yu)

 - Fix core-scheduling wakeup latency regression by using
   root cfs_rq to track zero_vruntime_fi for core-wide pick
   (K Prateek Nayak)

 - Fix 32-bit overflow in PELT accumulate_sum() (Jingyi Sun)

 Thanks,

	Ingo

------------------>
Chen Yu (1):
      sched/fair: Expand SIS_UTIL scan depth for small LLC system

Chuyi Zhou (1):
      sched/fair: Use the task's cfs_rq for PELT on delayed wakeup

Jingyi Sun (1):
      sched/pelt: Avoid 32-bit overflow in accumulate_sum()

K Prateek Nayak (1):
      sched/core: Use root cfs_rq to track zero_vruntime_fi for core-wide pick


 kernel/sched/fair.c | 39 +++++++++++++++++----------------------
 kernel/sched/pelt.c |  4 ++--
 2 files changed, 19 insertions(+), 24 deletions(-)
