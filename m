Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414059;
	b=QdEP7z1Kbybktq7Q5pjh/YOZJSMQClsYNXzaNhOxeOf/t20BfaqwvWGIVGvLeWJdKjRj
	 AltjfBND+8/jM1Kzrl911kukwUHilZaUsilJmt5sggXOuGB9b4wZ8QZrkZ3KsNMlyMc4r
	 IIreJ7eBUxjtbWN8kfzEWDF7M9sHAl8o4evzlVhIkGUhlBhajbsPnRW2Lr9PA7Vft4Yk+
	 +qu3nAI4h/ObPuuDJZ3+UJ9nyTkzaJZYRwj6UktpBogyhzrbQq38DEVKSwluBjun6o6by
	 vQM1KtRbo7qEyAVt9psKa/RUF5kMfujrdVjOVznOW8CfFs0v0Sa8xFoiUVam+t3zx5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ef9zKbNiIdhPkxqI2gV2TopbnW1fbKQdBsISxjRYeeQ=;
	b=L+0+4f3G3ItGBTrJDHaillMwhoq1Wpa7qYGhZXCVaeSGlir6t0t2edtPsmu5wxY3gDx+
	 tow+lGr6VmWntzMpaXMiaTH2PFeh0HT1WDitXYLSRzNQdZhrl/CrAmLK8HvIx125a4IeJ
	 efnTeiiE9TLLkEvZRWBB6voJ0retlGxpsNkzFM9ChXy2YfhLfa2cPPLc16jINW4nvFH1W
	 G4SZe/YmhIzAthVfuInud4TluSwBN5oKEGpGC+TiZgpFjfrmy2ohddRAuvgto2GRH8w2E
	 pJdiCbuU3qcvGaF1HX9hjHUp67a1U1tXJkwqe4d6/6siXHsQW6ofNfnBcRMlgUB0b4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MIXqCVmU;
	arc=none smtp.remote-ip=74.125.225.133
Received: from mail-wm2-f5.google.com (mail-wm2-f5.google.com [74.125.225.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3A9606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MIXqCVmU
Received: by mail-wm2-f5.google.com with SMTP id 5b1f17b1804b1-4bc1e2f10b9so15874095e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1798414057; x=1799018857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ef9zKbNiIdhPkxqI2gV2TopbnW1fbKQdBsISxjRYeeQ=;
        b=MIXqCVmUjNnQswJGpMxfSauk8C7VNgwoH1ndt8x9vkpPT4o5oEql/hAZ99uPf51+LD
         cZjPbv9CXwnaKQyX92caIpH8B2BuvrC6+w0AL1hbeKGDVn/fVqPdPSZ91/1eVv/ijdyi
         bbTm5QCOnHTErj12W2wGfc9p7MvUeg5VmhRWkACDXYpIn2ARTh3YcBBXf6oziGwsUt0b
         C9h7QaFZepurAFLoQAgwVVXSR6OaFjfwQcAAz52FLrBYignJkGLMxd/OuYKlAfcX3tw9
         TrMvGacv9NC0huPeofCzs6yLnmnRk6xH20jgAAmzIsmQlYzV3Aea1FhYnMJ5E2zm5CY6
         8beA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414057; x=1799018857;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ef9zKbNiIdhPkxqI2gV2TopbnW1fbKQdBsISxjRYeeQ=;
        b=hrT/Ba9/RyAC82pZMX/ewfViYQOr5TqeAzpnyiO+fHfdhl94IhnIIJlCW5xlRPlpQJ
         J8Kr9urfVQb3lnD+agtvqkrYiAguS32PHazHmKtMo8/E4VW/3mVYfI/JzStTnubKejFZ
         VK5N8BZPIlm5nVve5Bfwm1BnAak8FiI0BpQDJvTLq43/7u8Drm0OApjOzqdk9YTb4TNz
         dCA5NL5GYVdIH9ItywDwg7mUyPGHqRlK6Z+5yNknE99J0YdwxYCF1F47qH2fasOgTsWG
         mJ0fEQMmHvlpc2/VgM8nXp0JvN/1LRBwU1tLx+IdJUCJnd0QYG3lzIUNsTm+gL/CjJsq
         EuRw==
X-Forwarded-Encrypted: i=1; AL+hErHqJzFonCFh8yQvTHG3LrwhCYTLulK67WFuYFuwRp5huXNWyQkRhq2ElbjZFwnnNDpJVh0T3BPSr62yPps=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNywnOv657zyTPM3t7vNx7KZGlpNGdryEGi8mrpAvHcbaLBA4E
	Bm0kISGaGKUYcqzLq1hrFoCXCDHrd0vq7XiyLu3iISsGox4r5C5l/HzgjQjwX3FnGX8zk3NjQMI
	uSt0DThl6DGrKyJwegx9e
X-Gm-Gg: AZFdTZfAgz67Rg3bbdxszofhuShQNWduGLWs2jmlqCH1LfiTQqEQTd/VCzZFlkQU54M
	k8r/2IUAHh+bNaS3NnJc+dzlQu/ejnvKisxrx8NEWBu00k0+4D/3O97UXYC999IcpyB+kBOxnnE
	+XKsPMaiMCLTloZltRsOr/217/H3y0VnBSERcKVgIsxFDHgkw1CylGAj1i4yL9RPZwNuC0JDm9w
	ejixqZAxGSMnlBiBG+ejdcaIrM5usYRveiMJ/Oa2qXYQrQ7y29XC7IBI8gOZ9aqLf6dhZAdIP9w
	1vnMbYya5skyX8tgep0QXhO9xvkHZRm3LQwEeLeBV0OXt+xfXJAI6ZN/odQvDkwNT3sh28oWdCy
	Et+LQgEJD2fUTOfIFHk0ir8L05iJANyYQyZEOgtVOGhJm3xlsxQwB17PjDQgZcRVB4xxTzCmUH1
	oOBzexPbj4sStzoSP8F0tYdMchoE1DpoVtMID4uQ1sl5TCg7duXRF62XY+7/k/gyvx0ju/Ei1Vb
	RtrABSG6VoSvvSlVLmDIPzCRmYYj9oUCJmxypOrsgoi0d72D9dm3vDdZrl+GGFQStK0J/VNTcy4
	h3j8yyabqeE/Lwop39uIu8cDuc3b30GIfSMjxxVqOIo8
X-Received: by 2002:a05:600c:e546:b0:4bd:ad09:abff with SMTP id 5b1f17b1804b1-4bdcf8b0943mr206404875e9.19.1798414056708;
        Sun, 27 Dec 2026 15:27:36 -0800 (PST)
Received: from aerith ([37.38.24.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm33880340f8f.55.2026.12.27.15.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:27:35 -0800 (PST)
From: Qais Yousef <qyousef@layalina.io>
To: Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Juri Lelli <juri.lelli@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Stultz <jstultz@google.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	"Chen, Yu C" <yu.c.chen@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-kernel@vger.kernel.org,
	Qais Yousef <qyousef@layalina.io>
Subject: [PATCH v4 00/11] Better manage system response time
Date: Mon, 28 Dec 2026 02:27:09 +0300
Message-ID: <20261227232720.37002-1-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v1 discussion: https://lore.kernel.org/lkml/20240820163512.1096301-1-qyousef@layalina.io/
v2 discussion: https://lore.kernel.org/all/20260504020003.71306-1-qyousef@layalina.io/
v3 discussion: https://lore.kernel.org/lkml/20261126051429.14091-1-qyousef@layalina.io/

v4 addresses Sashiko's review (where it made sense) and a request from
Vincent to split the util_est extension to a new perf_est signal.
Functionally it is still the same like v3 + a good number of fixes.

Changes in v4:

	* Handle pressure signals in fits_capacity() by taking
	  min(fits_capacity_threshold, get_actual_cpu_capacity(cpu))

	* Some platforms like x86 and s390 can update capacities without
	  rebuilding domains, so move update_fits_capacity_threshold()
	  back to update_cpu_capacity() with a guard to avoid the update
	  when cpu_capacity_orig hasn't changed.

	* Use a LUT in schedutil instead of repeatedly call
	  approximate_util_avg() every time cpufreq_update_util() is
	  called.

	* Add new perf_est for performance estimation that sets on top
	  of util_est. New tracepoints where added to track it.

	* As suggest by Vincent, handle *_est signals tendency to
	  overestimate causing overutilized and estimation of cpu busy
	  time in EAS to be overestimate.

	* Fix wrong bursty detection when perf_est is higher than
	  util_avg/util_est but util_avg starts to increase.

	* Divide by 1024 instead of 1000 to convert ns to us to match
	  PELT period definition.

	* rampup_multiplier is now an int. -1 means disable perf_est,
	  0 disabled both perf_est and util_est like v3. No need for
	  sched_feature to control this behavior anymore.

Users can retain the old behavior with these commands (except for
fits_capacity_threshold which I think the new behavior is correct)

	echo -1 | sudo tee /sys/kernel/debug/sched/rampup_multiplier
	echo CONST_DVFS_HEADROOM | sudo tee /sys/kernel/debug/sched/features
	echo UTIL_EST_FORCE_POST_INIT | sudo tee /sys/kernel/debug/sched/features

Test results for speedometer 3.1 on chrome and firefox are below. Ran on
a different machine this time, Intel Core 5 with P/E cores. And
I collected RAPL power numbers to show total power for the duration of
the run (avg of 5 iterations). I disabled SMT so that ITMT is disabled
and we use capacity aware scheduling instead. Generally while trying to
collect results on this machine and previous AMD machine, SMT has caused
unpredictability and I found it is better keeping it disabled.

Result are almost close match to AMD system from v3. But intel_pstate
active might have some special sauce as the score and power usage are
too high and I couldn't match regardless of the rampup_multiplier I use.
That said, higher rampup_multiplier can still produce higher scores.
Highest I tried is 100 which produced ~32.7 on chrome. 16 gives ~30.5
and 32 gives around ~31.2. These higher numbers felt like manipulating
something else though rather than countering response time issues
- I haven't dug into the details.

Results still show around rampup_multiplier of 2 we match default
schedutil behavior and 4 is a decent default. With power numbers 8 seems
to be a good candidate too since the jump in score vs power (on this
machine) seems a good compromise for this workload.

As stated in v3, the goal is to provide a per-task control so that
responsiveness is given selectively based on what userspace thinks needs
that. As you can see there's reasonable perf and power differences and
the trade-offs is supposed to be owned by userspace for what they
perceive is the ideal outcome. I am discussing with cache aware folks
how the proposed schedqos interface/daemon can address their use case
too, but keeping this discussion of per-task interface out of this
series so we can make incremental progress at least.

=== vs tip/schedutil [schedutil(passive)] ===
Variant         Gov(pstate)                      chrome            ch_W              firefox            fi_W
--------------  ------------------  -------------------  --------------  -------------------  --------------
tip/schedutil   schedutil(passive)    23.85±0.28 (base)           8.19W    22.72±0.19 (base)          10.82W
rampup/su_rm-1  schedutil(passive)   23.88±0.51 (+0.1%)   8.41W (+2.7%)   22.35±0.37 (-1.6%)  10.43W (-3.6%)
rampup/su_rm0   schedutil(passive)  18.54±0.20 (-22.3%)   7.71W (-5.9%)  18.12±0.26 (-20.3%)  9.14W (-15.5%)
rampup/su_rm1   schedutil(passive)   22.96±0.14 (-3.7%)   8.08W (-1.3%)   21.24±0.12 (-6.5%)   9.89W (-8.6%)
rampup/su_rm2   schedutil(passive)   25.64±0.27 (+7.5%)   8.47W (+3.4%)   23.14±0.17 (+1.8%)  10.50W (-3.0%)
rampup/su_rm3   schedutil(passive)  27.51±0.20 (+15.3%)   8.98W (+9.6%)   24.35±0.26 (+7.2%)  10.99W (+1.6%)
rampup/su_rm4   schedutil(passive)  28.30±0.26 (+18.7%)  9.07W (+10.7%)  25.15±0.28 (+10.7%)  11.26W (+4.1%)
rampup/su_rm5   schedutil(passive)  28.79±0.23 (+20.7%)  9.58W (+17.0%)  25.49±0.19 (+12.2%)  11.49W (+6.2%)
rampup/su_rm6   schedutil(passive)  29.00±0.15 (+21.6%)  9.36W (+14.3%)  25.71±0.29 (+13.2%)  11.61W (+7.3%)
rampup/su_rm7   schedutil(passive)  29.12±0.22 (+22.1%)  9.41W (+14.9%)  25.81±0.10 (+13.6%)  11.12W (+2.8%)
rampup/su_rm8   schedutil(passive)  29.25±0.25 (+22.6%)  9.48W (+15.8%)  25.91±0.31 (+14.0%)  11.60W (+7.2%)

=== vs tip/pstate [powersave(active)] ===
Variant         Gov(pstate)                      chrome            ch_W              firefox             fi_W
--------------  ------------------  -------------------  --------------  -------------------  ---------------
tip/pstate      powersave(active)     37.19±0.30 (base)          12.00W    30.81±0.17 (base)           14.50W
rampup/pstate   powersave(active)    37.49±0.14 (+0.8%)  12.76W (+6.3%)   31.36±0.20 (+1.8%)   14.57W (+0.5%)
tip/schedutil   schedutil(passive)  23.85±0.28 (-35.9%)  8.19W (-31.8%)  22.72±0.19 (-26.3%)  10.82W (-25.4%)
rampup/su_rm-1  schedutil(passive)  23.88±0.51 (-35.8%)  8.41W (-29.9%)  22.35±0.37 (-27.5%)  10.43W (-28.1%)
rampup/su_rm0   schedutil(passive)  18.54±0.20 (-50.2%)  7.71W (-35.8%)  18.12±0.26 (-41.2%)   9.14W (-37.0%)
rampup/su_rm1   schedutil(passive)  22.96±0.14 (-38.3%)  8.08W (-32.7%)  21.24±0.12 (-31.1%)   9.89W (-31.8%)
rampup/su_rm2   schedutil(passive)  25.64±0.27 (-31.1%)  8.47W (-29.4%)  23.14±0.17 (-24.9%)  10.50W (-27.6%)
rampup/su_rm3   schedutil(passive)  27.51±0.20 (-26.0%)  8.98W (-25.2%)  24.35±0.26 (-21.0%)  10.99W (-24.2%)
rampup/su_rm4   schedutil(passive)  28.30±0.26 (-23.9%)  9.07W (-24.4%)  25.15±0.28 (-18.4%)  11.26W (-22.3%)
rampup/su_rm5   schedutil(passive)  28.79±0.23 (-22.6%)  9.58W (-20.2%)  25.49±0.19 (-17.3%)  11.49W (-20.8%)
rampup/su_rm6   schedutil(passive)  29.00±0.15 (-22.0%)  9.36W (-22.0%)  25.71±0.29 (-16.6%)  11.61W (-19.9%)
rampup/su_rm7   schedutil(passive)  29.12±0.22 (-21.7%)  9.41W (-21.6%)  25.81±0.10 (-16.2%)  11.12W (-23.3%)
rampup/su_rm8   schedutil(passive)  29.25±0.25 (-21.4%)  9.48W (-21.0%)  25.91±0.31 (-15.9%)  11.60W (-20.0%)

Qais Yousef (11):
  sched: cpufreq: Rename map_util_perf to sugov_apply_dvfs_headroom
  sched/pelt: Add a new function to approximate the future util_avg
    value
  sched/pelt: Add a new function to approximate runtime to reach given
    util
  sched/fair: Remove magic hardcoded margin in fits_capacity()
  sched: cpufreq: Remove magic 1.25 headroom from
    sugov_apply_dvfs_headroom()
  sched/fair: Add new perf_est to improve rampup time
  sched/fair: Ignore util estimation in overutilized and
    compute_energy()
  sched/fair: perf_est: Take into account periodic tasks
  sched/debugfs: Add rampup_multiplier to debugfs
  sched/fair: Disable util_est when rampup_multiplier is 0
  sched/fair: Don't mess with util_avg post init

 include/linux/sched.h            |   4 +
 include/linux/sched/cpufreq.h    |   5 -
 include/trace/events/sched.h     |   8 +
 kernel/sched/core.c              |   7 +
 kernel/sched/cpufreq_schedutil.c |  81 +++++++++-
 kernel/sched/debug.c             |  35 ++++-
 kernel/sched/fair.c              | 262 +++++++++++++++++++++++++++----
 kernel/sched/features.h          |  15 ++
 kernel/sched/pelt.c              |  44 ++++++
 kernel/sched/sched.h             |  41 +++++
 10 files changed, 464 insertions(+), 38 deletions(-)


base-commit: af472be82873f9e0f184a44ec22aabb3a88c9577
-- 
2.53.0

