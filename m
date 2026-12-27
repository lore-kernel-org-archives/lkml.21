Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414116;
	b=HWpLa2rM+OuyOx40IdQxSIQrH/DL9HFHFhEjoyGa4e+Q3/S97nmR6+e4TsXO10F68t8l
	 9C12T550J67XLXW9SdsXRrTtmCExbqWOyUDq8dP3+27RZe0bgR/Ah4sx4GMMPRbmBuFET
	 kcFBW7VcQ+GiT99YDrWPCntzMtRuBb6mIOtkDJHHO6Bc6WeaFGM3gfj/rvdOCdpgXNeZd
	 tpIpYCOJmk3mCvHP6OZxQJ2x3xv5hFDyvOvOka6GE4B6z7mF59XBHcN91OXFCLO/nSKiM
	 bTnSRK8TFSV8ND7JtzmBqMb2o0ao87ICiYJR83xlGbqjkjDEMyS+tUBYRGtDJq+ulFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hHpn1tbo+R72tyRRwZy7VnBR9rROSYBAfShKXRrnUu4=;
	b=oG5BiTl0xrJaGihayP2kH9M4ocr338XS/HuRpYoJEgCCxrWWU0X13vHzQgyLxX/qDmcc
	 QCo7D7YXn0UKR1yQ0Dfc77sy4RJ0LHemEXGrynYzk2vpnzaqCQGA/WZt+GIeuXhFQilnM
	 QGuaT8gQFK6VB6qxPBJZAr8SU1zn1G4PDwgyjP2PfE7Q0zCH4to5bA6VrlMJ8s3diWd2Z
	 GYHrBVcNMNLOqcvKGgoMRJKszHuqRTORCmuIHH4zjsrFLkXNVRTWmOLZ2YuOw1OFKu2lF
	 h0tHzM0KIv8MMUjasoAI3kKaRMM8wNKIdTHa0V5+giGyVb0LIUMaGbtyj4FT+612MqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DDDr0NqS;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EE5606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55EE5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DDDr0NqS
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso4415722f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1798414115; x=1799018915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hHpn1tbo+R72tyRRwZy7VnBR9rROSYBAfShKXRrnUu4=;
        b=DDDr0NqSbH3NG6NV8Lqe4jm+9wz9RTfIJ/l6Gjiw/veFFBFDzDSsrhlp0g74eUTFoJ
         7knYCOVQ9+IjEi6xcECY67RUpYGn8zHhGxRPAxpyDm/8CJozhHryKG6HHGA+JA0m1PwK
         +kajr4RhUSm3F0mgfYMMjxaJXwxzpwuaGJP9V8/NAkwvO13iqr42le9rzzOV0A6aKT8s
         3xlnr9xTc8QRl0ocQisX8FIJTWte7KqD0Lfi1hkUwhAKABzJgxfiCfhBJ31zv7eDcqSQ
         j3DEmG0f2ZVXJ63uwyzS1MQnp+8PToOYHDrnAVO9/EGeptZKMc++xNW3ahLLrFdv1Wy9
         JxxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414115; x=1799018915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hHpn1tbo+R72tyRRwZy7VnBR9rROSYBAfShKXRrnUu4=;
        b=er/2NZuWg7VufadhxPi9EEXg5G2bI/wMIi+QLsVrMDgbCQqdtUBGpHjRJ8vcsQMgDd
         T7+ITl0JDl6NyH5ptdkdxvum8CatL6k6JUDqZacZRRRsP9t4hQhK7IqNwTNA0a7snD59
         /mj6zj96qjIU59LJ7SsM1v+J26uIOC5S6LnO41jD/ZOABF0Wb2bH0zwXLZ+BZLf1lZrP
         e857ixy+18Vd2+qsBNsyGDTBfJDuJuq9LgFfBJDsz6pMcLmFFW07w0NjQjDhv7c7+ErU
         e3shZObINMs3WeKZeiiVAosYFFppITcMfs87RDnEeHjIVTO64kAhfRSXl4rmnnIS7OEV
         5C4A==
X-Forwarded-Encrypted: i=1; AL+hErEZN5kl0Jnlia64pW88jvsBGQoRzI8CbVYE4iJ94hXosh3Lg4I0lBDx93rqcAB8IDzjMUeTYm52Jn8n4zM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGmg9UfKbxU92CUtVfSnIoqO9VUNAlXnc3ayUFO1wyV3HXMtRa
	HBd7X2hnChJ6lUSimwAxIOn2ZcM5GZCYWIU+yXklThKXWT2nc0h3rVig+znJAZQbTOM=
X-Gm-Gg: AZFdTZcnqp8LCJf/5VjUFlTFvXOAZ+oo3XzMFu3+Nzq9CsBUWBpcOnrTqgIccKWPFS8
	bRvlyr8Kh+q8S0XGL4oh9Uy9KQbF7aWP4sAfbxo5oN+lfBCRgxNk6Y5oaxmHSZ4GGnzjAY76Xs6
	S+YU7s03GsVzx1VIGQ22yMty09q3Z4tGV4ooojnNtdgASexYR7NKrVkWihW9ngrIlSuFhuKEqdg
	6KQsn/nyxYDovGbRMShJbPhyfpX22urLpH5z5Foq+f+AauZOpj5PPYkIg/6mIR4kaezlMUUEq/e
	eYgyHuyv+YlsIhrKIsCcC8pg7GEAMcpWSwdKbySrTpwvkEUfFcLjvE0a91G0S82vmKcjorAoIQp
	5V0qaVPoy9nEq/BKEdBAQtb4q6bOWHkVY1WS5BlKe0QWDvm1hqd0zxcPAn1VjZTeOkxheZmuuAP
	7F+pPQ4Wxjsgr4DzpCCc+YuINyBoPOzi1dfWMdO8XKUsSE4PJs9ARk0bhMeFLTtSvyQmxhkJ65A
	qC4CUZBG3apJlOV2O+K0Mchj9oybN7dqZlGosAmb5LY1HhG3e5gFfwc7A7MAfUUZiyxYQTbeeVF
	KGD3Y/X8ToN73u9bfpExX8idsvvTmYV0EUV96jHSxa4=
X-Received: by 2002:a05:6000:240f:b0:4f1:5b2b:5a52 with SMTP id ffacd0b85a97d-4f15b2b5ebamr12554801f8f.8.1798414114797;
        Sun, 27 Dec 2026 15:28:34 -0800 (PST)
Received: from aerith ([37.38.24.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm33880340f8f.55.2026.12.27.15.28.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:33 -0800 (PST)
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
Subject: [PATCH v4 11/11] sched/fair: Don't mess with util_avg post init
Date: Mon, 28 Dec 2026 02:27:20 +0300
Message-ID: <20261227232720.37002-12-qyousef@layalina.io>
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

The extrapolation logic for util_avg for newly forked tasks tries to
crystal ball the task's demand. This has worked well when the system
didn't have the means to help these tasks otherwise. But now we do have
util_est that will rampup faster. And uclamp_min to ensure a good
starting point if they really care.

Since we really can't crystal ball the behavior, and giving the same
starting value for all tasks is more consistent behavior for all forked
tasks, and it helps to preserve system resources for tasks to compete to
get them if they truly care, set the initial util_avg to be 0 when
util_est feature is enabled.

This should not impact workloads that need best single threaded
performance (like geekbench) given the previous improvements introduced
to help with faster rampup to reach max perf point more coherently and
consistently across systems.

The logic can be forced back on using UTIL_EST_FORCE_POST_INIT
sched_feat.

Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 kernel/sched/fair.c     | 19 +++++++++++++++++++
 kernel/sched/features.h |  9 +++++++++
 2 files changed, 28 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 6f69eeea6ac85..1ef6a621274b9 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1307,6 +1307,19 @@ void init_entity_runnable_average(struct sched_entity *se)
 }
 
 /*
+ * When util_est is used, the tasks can rampup much faster by default. And with
+ * the rampup_multiplier, tasks can ask for faster rampup after fork. And with
+ * uclamp, they can ensure a min perf requirement. Given all these factors, we
+ * keep util_avg at 0 as we can't crystal ball the task demand after fork.
+ * Userspace have enough ways to ensure good perf for tasks after fork. Keeping
+ * the util_avg to 0 is good way to ensure a uniform start for all tasks. And
+ * it is good to preserve precious resources. Truly busy forked tasks can
+ * compete for the resources without the need for initial 'cheat' to ramp them
+ * up automagically.
+ *
+ * When util_est is not present, the extrapolation logic below will still
+ * apply.
+ *
  * With new tasks being created, their initial util_avgs are extrapolated
  * based on the cfs_rq's current util_avg:
  *
@@ -1356,6 +1369,12 @@ void post_init_entity_util_avg(struct task_struct *p)
 		return;
 	}
 
+	/*
+	 * Tasks can rampup faster with util_est, so don't mess with util_avg.
+	 */
+	if (sched_feat(UTIL_EST) && !sched_feat(UTIL_EST_FORCE_POST_INIT))
+		return;
+
 	if (cap > 0) {
 		if (cfs_rq->avg.util_avg != 0) {
 			sa->util_avg  = cfs_rq->avg.util_avg * se_weight(se);
diff --git a/kernel/sched/features.h b/kernel/sched/features.h
index 500ece3e341fe..a451c202f98f0 100644
--- a/kernel/sched/features.h
+++ b/kernel/sched/features.h
@@ -135,6 +135,15 @@ SCHED_FEAT(WA_BIAS, true)
  */
 SCHED_FEAT(UTIL_EST, true)
 
+/*
+ * Force extrapolating util_avg on fork.
+ *
+ * When util_est is enabled the extrapolation is not necessary since tasks can
+ * rampup faster and can be controlled with a rampup multiplier to get better
+ * responses making the need for the extrapolation moot. Switch this on to
+ * force the extrapolation logic.
+ */
+SCHED_FEAT(UTIL_EST_FORCE_POST_INIT, false)
 SCHED_FEAT(LATENCY_WARN, false)
 
 /*
-- 
2.53.0

