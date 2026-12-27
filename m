Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414065;
	b=EEFn+au+KuSaD6YlbK24DuT0zCg+8QFGyjRenr16iw6z7jdC13x6Kavh8YZShBmmsRC5
	 TyaoZL18J0lHVdE1mE1BYz5Q3xnic97s6zfEVXyQ81o2bflxvA2YPgS7xqXosOEE46Dwl
	 B45PQJe+IwsfhOe6YdgXp29C734y+EheBpbSUQXipwvEVP4Ud8dQiCeCogUK0ZCCPN++X
	 HXsAgHkpWOTqii8+2Yy7jXzRGK7fudnxXC3ssrs9avImwkwdj812i29vranvlqZ2r7Qhy
	 v11xjaMqWTP+21lx+RQXWxiiMlh0kaZT4bj7PEpvVlUEzQf6CS7cayTYHOz1HnrIvfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cxJ0rrgaxSvWbj/RA4L6z2HcLpsHHCy3xYxFkYDw+4Q=;
	b=ANbq5cxYaY+o4HBHU1m7Pie3bdlwuAr+j6MJSeTrgfMDy2njsy/ILPwEKRMveLwBu9tM
	 JlsOnDFZm7GCHd1qGy/dwC2KEQhi5NDcn6qUdtm/0Q210DUKTVCtDfKjAWxSkXS1SkloP
	 aAPF5BLa0kRMR3+5zUrLgONqfJWKahf9mydJDCsB6M4QMvhjegYhy0flF/QXgZTX9Ehqq
	 FzIVBqWF/0Ja4sm6cmozVgJ09yz5O5HNGgRazU1i1yOAdnUN3Ver/liAs9Y3h9VgtqDbC
	 Tm1itkRXU2H/iK5KirUTbihrjEEIPXdZyx6cXatdebcJfnZ6O/GBqPVBf+m7KRkOxHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sFj2pDmQ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D425606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D425606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sFj2pDmQ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso3580766f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1798414063; x=1799018863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cxJ0rrgaxSvWbj/RA4L6z2HcLpsHHCy3xYxFkYDw+4Q=;
        b=sFj2pDmQpOvYi2ljMiAEPrH22gmvimBRGuNuBASS+oZc+KXWqQlRJIKZHyU66MdUq/
         2ZhSm+yNkOy0N230flLOJ+a7/n2pvRiBLTJKQ2mZoLWmJ3CJNP8XhV/Jh62vWTqcsCm5
         Gb0th3cj1cYJugoIK4tEZIpUvHUx+R2vRoQYhVs1UDJPlLO+P1o1CNr2EqArlfhdyai1
         RQuXlUj7w8RVsLXt3SihsBLXoMm/as6EDk8/83S9PX4K57k0GP0ofix6HlAUz60Pekiw
         7pU34Sx1W4Jp9C6aH4e84xRioQCYm1LCKaJ29su6L3Ii4jBje1k331c6bIwrgaUcynNu
         i2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414063; x=1799018863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cxJ0rrgaxSvWbj/RA4L6z2HcLpsHHCy3xYxFkYDw+4Q=;
        b=hNVX6DzfXojUVYpnUlA/HXjHNMdYdzO8czm2qmv4HqGtQaQaQmC4jCCM25fH6YII+1
         HJpfu62PN4BJpVGSg9bKvOwUSCUSBANMMxOWBkw5UTYCz3bseWqDOhCiVnGPIbLZ4d56
         IifI8T/1+Y3IJI3fE7kwC2saKL4HUFUW9kEuRE6r1Hdh+oqM59uDunuFjO6WHcB6bZRg
         5MXQIi0PmUCIChAX61gWt/hu6w0atiOclGgFraTTTOix4H+9jgU2hWMmJndPn9nPaiQ1
         8fL5otNQPe+QVmGBTOvEpdkefVbzMHNor/RJeZQw10E30BonoJqYdnJbe/0+1QxDH3Mv
         inYQ==
X-Forwarded-Encrypted: i=1; AL+hErEqapCpuCVZckyrkG3Dqrzz6AcknNkIoFA5ozgcs1lv8Xm8P+kcvax869XCJN+xp/vwS8vUEHO1xMTQkug=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdFZdXuwup3bB51da79e2A7U48rS+eOsFns4Wz9O2UoScPgg00
	LZMrKV89JwDOXgNn7DLpB7g12dg26RHYfuUJhZPOUHz24zfk48iofp2WzG6CYJyZi/c=
X-Gm-Gg: AZFdTZfgpVUgMcBRM4QVwKo7yFBc19qYfJC/VKtG3IY19DQD3MFHImpVLIZ6A+Lxq9B
	gl5S49uGQV4qLMvJ/IAGnfr8QmL+SguoF0YjA7dlRQZcaAHBRO7ISs4EfSHLHTfERCvl02nMnaY
	aLeBLzkz8SqxG9b8HS8uW/9GdsN65KbUVq60VXszww96ehLDN7OYKrKee/xqPg+8RQ0syltBuAm
	ZwsjDuYVn9oJBYu5KCtCF2K2kkE/DKnkVCYIb0fFNxwlcMRZweOQtJKR1OEjMkZe2kFugHxbhjI
	5ljUtXFZdgJZyTvH+WcPjL3Z3p38d/OJNfd7F6D28/stTGAjSDWmNZKUdP7/OCcazajLL1jUTU5
	O66+R8c6pz4mgPsoN7WrRnM2F6HqvMVz5FKpZWWF5aW2wx71EAG12uTVYMWuy47OL+c4+qTLfoo
	AnhjsiZZ0V4CSJEs4P2vgeDxosUf1qaTWDnkhLELtsMf48FkZlqLcIu1NfmpiYGOHVDN5U4VKhr
	kix7lrOc0D3GyPnaF0vCFnJngUJJEtKL+pAxd3mcN+J+uORCavUYSIpJ2mBDGDG2z+emb9Ae5NO
	2WLiY7EoX75uBFlgnHwpVv5VBxgZOSPiZfA+x+SP9zA=
X-Received: by 2002:a05:6000:41d1:b0:4ef:df7b:223e with SMTP id ffacd0b85a97d-4f00e1d6275mr29384307f8f.48.1798414062925;
        Sun, 27 Dec 2026 15:27:42 -0800 (PST)
Received: from aerith ([37.38.24.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm33880340f8f.55.2026.12.27.15.27.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:27:41 -0800 (PST)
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
	Qais Yousef <qyousef@layalina.io>,
	Christian Loehle <christian.loehle@arm.com>
Subject: [PATCH v4 01/11] sched: cpufreq: Rename map_util_perf to sugov_apply_dvfs_headroom
Date: Mon, 28 Dec 2026 02:27:10 +0300
Message-ID: <20261227232720.37002-2-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227232720.37002-1-qyousef@layalina.io>
References: <20261227232720.37002-1-qyousef@layalina.io>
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

We are providing headroom for the utilization to grow until the next
decision point to pick the next frequency. Give the function a better
name and give it some documentation. It is not really mapping anything.

Also move it to cpufreq_schedutil.c. This function relies on updating
util signal appropriately to give a headroom to grow. This is tied to
schedutil and scheduler and not something that can be shared with other
governors.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Acked-by: Rafael J. Wysocki <rafael@kernel.org>
Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
Reviewed-by: Christian Loehle <christian.loehle@arm.com>
Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 include/linux/sched/cpufreq.h    |  5 -----
 kernel/sched/cpufreq_schedutil.c | 20 +++++++++++++++++++-
 2 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/include/linux/sched/cpufreq.h b/include/linux/sched/cpufreq.h
index bdd31ab93bc51..d01755d3142f1 100644
--- a/include/linux/sched/cpufreq.h
+++ b/include/linux/sched/cpufreq.h
@@ -28,11 +28,6 @@ static inline unsigned long map_util_freq(unsigned long util,
 {
 	return freq * util / cap;
 }
-
-static inline unsigned long map_util_perf(unsigned long util)
-{
-	return util + (util >> 2);
-}
 #endif /* CONFIG_CPU_FREQ */
 
 #endif /* _LINUX_SCHED_CPUFREQ_H */
diff --git a/kernel/sched/cpufreq_schedutil.c b/kernel/sched/cpufreq_schedutil.c
index 14405a6149911..4d781b394baa8 100644
--- a/kernel/sched/cpufreq_schedutil.c
+++ b/kernel/sched/cpufreq_schedutil.c
@@ -230,12 +230,30 @@ static unsigned int get_next_freq(struct sugov_policy *sg_policy,
 	return cpufreq_driver_resolve_freq(policy, freq);
 }
 
+/*
+ * DVFS decision are made at discrete points. If CPU stays busy, the util will
+ * continue to grow, which means it could need to run at a higher frequency
+ * before the next decision point was reached. IOW, we can't follow the util as
+ * it grows immediately, but there's a delay before we issue a request to go to
+ * higher frequency. The headroom caters for this delay so the system continues
+ * to run at adequate performance point.
+ *
+ * This function provides enough headroom to provide adequate performance
+ * assuming the CPU continues to be busy.
+ *
+ * At the moment it is a constant multiplication with 1.25.
+ */
+static inline unsigned long sugov_apply_dvfs_headroom(unsigned long util)
+{
+	return util + (util >> 2);
+}
+
 unsigned long sugov_effective_cpu_perf(int cpu, unsigned long actual,
 				 unsigned long min,
 				 unsigned long max)
 {
 	/* Add dvfs headroom to actual utilization */
-	actual = map_util_perf(actual);
+	actual = sugov_apply_dvfs_headroom(actual);
 	/* Actually we don't need to target the max performance */
 	if (actual < max)
 		max = actual;
-- 
2.53.0

