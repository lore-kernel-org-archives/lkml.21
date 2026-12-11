Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983784;
	b=EMA5zslcnP1S2ihR3XlhDhGk8OiIYUyqIDQORStesss+08cQ0vhIBskw460SG3jCh8pH
	 lJL/8iCKJVTVkmilz2YIixvX6j0sBj0G+FebaRcp7u48eeI5SZL8+pww6RyfUYi+2deNe
	 RH0l00AQzR3rFXxOo8dwf0+utznrkGclfeM0V9uKtHSSYQmAZN9q6haC2wYXbfiK/KmvM
	 cmpUfIwUz0QkvwqiZHpXj43bt5K70utcaqE5HeagcYXag3vWLNrUfQkpbqb3P8Dr1FH5e
	 kgEWgBUceccnRD0q+kzACInzW/sO2AkQam4vXu92CiRMyCO/CodPMObI7lM623d1pzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983784;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DKMF9BUMtMGhgSe0NmLTsOkH6fLYFJjGJjSFvKYR64Q=;
	b=Cpe0zvd9NRILakoQp4dCpkFNKV6O0dkTjpUsB31pGTShoP1Z0FnJ1Xo2fBFV6drLFGYv
	 zA2DihVk+ZYaD7u+Qpqkottq1jWYV+Rp38ZTp6oY2TnsbRPfVqIESrUhvBc1cw1C5NqKH
	 6pXMRM2aVjCNjAG33UMTxy9M6Rd6s3oiQ/DfXtd5YlGHd/r1AjxWQ2wwjwKamSWFyj2R0
	 B5nDkfkb+EQ/llGFAxtfAVq1TfoJnMBmAl5WKP+Ju6bYprhQnIAcMoHtlUpj3npFK8S+e
	 ljhUyC7yJXVsIXKEEiIgZDaC50WhC0ycCsj8muRu1ItYB/hNCzVZO8+ZQVEGVB2HmJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bCWswWHR;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C51CC606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C51CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bCWswWHR
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 28BC21476;
	Fri, 11 Dec 2026 02:09:31 -0800 (PST)
Received: from e127648.cambridge.arm.com (e127648.arm.com [10.0.130.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 7E3EA3F86F;
	Fri, 11 Dec 2026 02:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796983768; bh=xEQQT99TMDiwZF2e9ggIsHnsKs0+eg5P2ldqz0Mgqks=;
	h=From:To:Cc:Subject:Date:From;
	b=bCWswWHRF7vxoA+kKFSKEXtFPrnzvRq8kCgd1Z4YZOdVWpENHAar82qX1Vwk2DRqA
	 xiNtcB/fk4lIODg+dFPPPvOwQrikVxxWhg4zQI9gQFsXVKpv+DxZ5vQt7580s6sDL3
	 kAQz8g8He6YV3tibk2Y9ZOBRupwN5VizLrQVg6/8=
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
Subject: [PATCH v3 0/2] sched: Make schedutil available on UP kernels
Date: Fri, 11 Dec 2026 10:09:05 +0000
Message-Id: <20261211100907.680042-1-christian.loehle@arm.com>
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

PELT runs on UP kernels, but sched_balance_trigger() skips runqueues
without a scheduling domain. Their blocked averages are therefore not
updated periodically, leaving schedutil with stale utilization after a
task blocks. Update blocked averages on CPUs without a balance domain,
then allow schedutil to be selected on UP.

On a ticking housekeeping CPU without a scheduling domain, this adds
periodic SCHED_SOFTIRQ activity even when schedutil is not in use or
there is no blocked load left to decay. Suppressing the tick stops the
periodic trigger. CPUs outside the domain or kernel-noise housekeeping
masks are excluded to avoid disturbing isolated CPUs.

Changes since v2:
- Exclude isolated CPUs from the NULL-domain softirq trigger (Sashiko).
- Add a Fixes tag for the pre-existing SMP case (Kayra).

Changes since v1:
- Add the scheduler fix for blocked PELT on CPUs without a balance
  domain, with a PELT-period deadline for NULL-domain updates (Vincent).

Christian Loehle (2):
  sched/fair: Update blocked PELT on CPUs without balance domains
  cpufreq: schedutil: Allow use on UP kernels

 drivers/cpufreq/Kconfig |  4 +---
 kernel/sched/fair.c     | 20 ++++++++++++++------
 2 files changed, 15 insertions(+), 9 deletions(-)

-- 
2.34.1

