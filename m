Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901784;
	b=u4YNYOD3+XuT/4lJ7kpoVVI7OYwYAoGyTXO3elmulUEPFGv379s8+MUo9bd2L29ZyYax
	 KeMhRsrb0B+EuBTOnIUPezWryI2/y6i5LJXrW7JEXvLh/0zbvpEa0aQ5DnxbXCMtkoO+C
	 Cr2Q+uDTVqF3DHTD+OyJ9KcBXGR8gJ1XYDhuPZFq2GAduzQZJras7RUiKIriTHZPD86dh
	 Zntv2HAf9Rjmost28xHVNPd357C2VMIiYRio7T+CtGRuohLOcxX2TjQEGPUPgReXJBQHO
	 eyb3dKeURYkHClQ6+Iu9V4T/jLZCGQrDEyagR7YSVPLYFVdD9uaQ7C1KsVNWiW8/LRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901784;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b/PEpWgvRKf+bP6CcguOSWH6+Y2fZgHXIPlXCPXG47Y=;
	b=KUtnSUrhwPTKFpIC8wIjrqVY7AdHDA6QYYoBGkHL/jVsIZX1AnMFGBU82tS7DyCazHuB
	 FlB8WZLnYn+djX9aXFDg0ug0ItoZSubpEHHx0urepTmAzhDwzUuAe3qNLhNdHHiNuGze0
	 Mua/B8jFsoDlTabuepmEmWTQvKWUY1gc5ohuY8S64KSMDJSs3uYO1QstyFyyL0rV9rolG
	 oku88Fs4ETRxD+59/fBf3vmfinOSfASsrP/c1FJrMQI6V8wLgMhhPEUsnBxRI8W50A0gs
	 HDPW4HwkDpJFmNm+wNs30VCFfVPPuFolK/NRM4xGuQYafR3X8v/deE5QtgQitd9dfVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Q+6ASvC7;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A867D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A867D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Q+6ASvC7
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 360E11476;
	Thu, 10 Dec 2026 03:23:00 -0800 (PST)
Received: from e127648.cambridge.arm.com (e127648.arm.com [10.0.130.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 1BB383F7B4;
	Thu, 10 Dec 2026 03:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796901782; bh=KtmoOCo6CZKmFgKL3SZPWfzS5PWPcDgdYArWTTFjoUI=;
	h=From:To:Cc:Subject:Date:From;
	b=Q+6ASvC7ooC64QlsYinVJaLJGXAsLtsXJwljvUPoBCOFYOI2bKASJ6cpjTY7670Uf
	 Jf44Ze7Up/tglN1C3lAf//v+EN069rz78qgBrViC/gAx6Wo6pKLEsDZKafbCnAYkvj
	 GPL+exmysADGSxaqXSy56kgMau5qm6jyxhCV8GIc=
From: Christian Loehle <christian.loehle@arm.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	mehmet.fide@gmail.com,
	linux-kernel@vger.kernel.org,
	Christian Loehle <christian.loehle@arm.com>
Subject: [PATCH v2 0/2] sched: Make schedutil available on UP kernels
Date: Thu, 10 Dec 2026 11:22:49 +0000
Message-Id: <20261210112251.143643-1-christian.loehle@arm.com>
X-Mailer: git-send-email 2.34.1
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

PELT runs on UP kernels, but blocked averages are not periodically updated
when a CPU has no scheduling domain. Update them through SCHED_SOFTIRQ and
allow schedutil to be selected on UP.

On ticking CPUs without a scheduling domain, this adds a SCHED_SOFTIRQ
about every 32 ms (rounded to ticks), even when schedutil is not in use
or blocked load has decayed. HZ_PERIODIC does not maintain
rq->has_blocked_load to gate these updates.

Christian Loehle (2):
  sched/fair: Update blocked PELT on CPUs without balance domains
  cpufreq: schedutil: Allow use on UP kernels

 drivers/cpufreq/Kconfig |  4 +---
 kernel/sched/fair.c     | 16 ++++++++++------
 2 files changed, 11 insertions(+), 9 deletions(-)

-- 
2.34.1

