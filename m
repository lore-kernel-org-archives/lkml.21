Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206405;
	b=wnGkbhr/NSUR6govzc9JvG6Kg02TjP27dXZpOHJ/UC2L7dmXVSrJO9uOo022SCPuig3J
	 1nNKDMFjzYtj/2g7EGvnkUVGtfmnp/P1tY1t4VDbANYzmIuXWQbC0uSWygQ2wQGEa++EL
	 LyjX8pOYZ+p3XLOZFj0fixioKkE7iTuOmdjPTjj09cUMqq0eafrwbxSD2IVnYXphl+NMv
	 aDNgQ+aR8f2CzPhj5MTWb5fEAcKH4RViNwaDZyHxCFSroiJ62g8EVKxZe7XPIw54ut3wH
	 4YvPzd4oyaevIcpAMnIFZCzbQ313PaIbtm2M23ruVNZKo8bipXeIJ2B6JYK6lxw4Bww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dNx67AAOObW3d5q9ZMH0pwBnVMTThkoR60oQWIgX42o=;
	b=McTh8oBBM+xrnBDTsJJNAWnfVMbbxTkIkE1+ITiMfOhIkg4Rp6DFHfanjRMpWQCkrsPl
	 KILfuB5y2nUhiYI9dAvgOv+dgXMIX+DQkJ+o28/UKlRNqpn/4wDnHhrcOQxMDVi49W1DU
	 L1HOUYw0wEEQBlJq+MlXB9UPR2vM8bEg2VOGu92N+B8c25GIZZ141vJBrJIU3kUf7kIvC
	 Xx51H5iz0q0k5VbAxyg2HIPRqDjjMaha50Hhw4PlWcdJefSvxoDK88ftiiW7QKRm2Ulnn
	 bY/VTQMQDaiJ5ebbG8Jq4QtEOB4oDXHJ5GDBlj8dqCfzSY0F1DQ+DvxDmUkImV+lM+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNHcKdRS;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C597606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 13:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C597606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNHcKdRS
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f59c999af7so26021075ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 05:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798206405; x=1798811205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dNx67AAOObW3d5q9ZMH0pwBnVMTThkoR60oQWIgX42o=;
        b=dNHcKdRS+Hwp4tyWfKWz92808mKodkzXTi5m3enDHzG6V8j57be8hVg/HyLn5if+o+
         g/ChGfiIpoEQI9TIPejsYTWGQfBlVshAcNH3mOy2P3o8i/hX2fqhdusltLzMQXT2tBtF
         ilG5zGAu/yht1GxD/1NYPcG7fqeZ3nwgnfWlsL3BR68GoAzxQo5bZ4vOX7I3NbLBeR3p
         JokSu4tqXmXuZ8DdF5NMdfBJ3kSNWo+a0zjv+NILKNg2toQX58XOI3WYeiM0jjSHtIlb
         xxMS0ENrA5Gidg55MQBqhi3JuLU2uI4BNQIWh4HdSE5AEwpILizbFd8XTJ2kjWwUfVs8
         M7bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798206405; x=1798811205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNx67AAOObW3d5q9ZMH0pwBnVMTThkoR60oQWIgX42o=;
        b=lxDDJQZ0uw55+VoaT4knq7ihQkpYf6wpq3OUci+nOaBSkkOsG6hBFb4WsRh32OErfL
         ChOLMIjtueI8cmlsVc5oFGeYzjVm9biWayVIlS4IaMx6RE7RAaFdWuX5rHI+WGyDR5Uj
         hHFjUXIGZv+/dnPsUnGE6KWqzFoqT8lJtqZD9MuvkVa+gOY6r1GslsnfJGyFjveYNAql
         k049dg0HM+3dUxbN8fQkBdCiFPgOnmqMiyBHAhSI6ezAJI0MUYAMAZD54M5TlrZanbxy
         1rtRDYyv5uE+oNeLMBAbFuDYGRIAEEuGZbI75RY7G51cQG8awEo3Glm6bBMKEGhRe3Mx
         5I3A==
X-Forwarded-Encrypted: i=1; AL+hErGgtaJFzyFSZaFUINJyxd9WK1zmzeIegoD8UdccJDmbJCMgsMA8angzsqsKc38iA1896fj9r0cGTUcTyCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHfNtxuNHKa/B4fEg3kEPhc1TU6ylg3eYNTR8T+YgeLegoqEuW
	XJbHS2JsUBdozdQZ4A4g5ZMNH2vDRc6OoGsBYxTsJfIGBBlZv1326DD3
X-Gm-Gg: AZFdTZcbAjMpgJw+9AHP5n3Np0Dj1zI3OhMcKDtAd/nOi0nMGzXAwN6FToMrwMWos05
	PJu9YMYDzSiSzDPAd2mn5A6MsBFOXCJ+qAm3yz1XtKwBcak81n/UtnCwIzRSPBIUCHBnugX/4U1
	ttjNgsVzntHBR6GmQdVl+8+wpnPo6iHuLshJ/cG8YpNGplK/wg77kk0NE/GA5365bX3Ip7+N/HL
	E604p/ZbmTnLipL2e4g+lvcL271QGpzYgqZaQIpQqCHOyXks3lXE7X5DOr3y0xuunES54/kjbAR
	7LyVsMacLFNM6r0C1fu+zF8QQnPc68dtmpN3PufzWukyKlMxNw8pkkjNlRccgyzIdjqxg8X4ltN
	9dc+AKve0I37ok6qNJQ74yhJfdftjezVs/+/nOeDMa7aODyYcC2oXBEQ8z+bfB/Z/+U2skgY85X
	QAXRRBAnjysi0RkSb0KLHaB/2JQhnH99sLJteDcQyE3zG5VRvJ5NkmFGYwGm4fOHB0+Hrk8mvs8
	r/7l3nJD5dGihl/HmpdLIUZB9kJX5hx3qd0uFejesIPEXoL0oVBNf0K7vNfeJOaOm8It4gEPApp
	d0kiBhdk1rjslo8kCzh51pQRa7tb3pHvk2qM5i7RXaV/KzmR+L7ZLUnlRgFaiv2c0CjGRA5D+7Y
	FbXBqq0aKePjt
X-Received: by 2002:a17:902:d54f:b0:2e9:3dd2:a8fe with SMTP id d9443c01a7336-2f7722e886emr107300005ad.21.1798206404616;
        Fri, 25 Dec 2026 05:46:44 -0800 (PST)
Received: from MSI.localdomain ([14.245.68.170])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm131457045ad.37.2026.12.25.05.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:46:44 -0800 (PST)
From: Nhat-Trieu Huynh-Pham <vikingtc4@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Cc: sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH] sched_ext: Mark tasks cancelled when root enable fails
Date: Fri, 25 Dec 2026 20:45:39 +0700
Message-ID: <20261225134540.330298-1-vikingtc4@gmail.com>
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
Content-Transfer-Encoding: 8bit

When root enable aborts after some tasks have completed ops.init_task(),
those tasks remain in SCX_TASK_READY. __scx_disable_and_exit_task() then
calls ops.exit_task() with args.cancelled == false even though the
scheduler enable never committed and ops.enable() never ran for them.
The sub-scheduler abort path already reports cancelled == true through
scx_sub_init_cancel_task(), so the root path is inconsistent with the
documented meaning of cancelled and with the sub-scheduler behavior.

Fix by tracking whether enable has committed in scx_sched and setting
cancelled=true for READY tasks when it has not. The flag is published
before the enable state transitions to SCX_ENABLED (and cleared if the
transition fails) and before sub-scheduler bypass is lifted, avoiding a
window where READY tasks exiting concurrently could observe a committed
scheduler with the flag still clear. Tasks remaining READY on a normally
enabled scheduler, such as partial-mode or non-ext-class tasks, still get
cancelled=false on unload.

Steps to reproduce
==================

On virtme-ng with 4-vCPU, 4-GB VM:

(*) Start stress-ng to keep more than 16384 tasks alive

root@virtme-ng:# stress-ng --loadavg 1 --loadavg-max 17000 --timeout 120s &

/proc/loadavg reports ~17080 tasks.

(*) Run stock scx_qmap with default settings:

root@virtme-ng:# scx_qmap -i 1

Root enable aborts with:

EXIT: scx_bpf_error (scx_qmap.bpf.c:1035: task_ctx slab exhausted (max_tasks=16384)) on CPU 2
[   46.875469] sched_ext: BPF scheduler "qmap" disabled (scx_bpf_error)
[   46.875476] sched_ext: qmap: scx_qmap.bpf.c:1035: task_ctx slab exhausted (max_tasks=16384)

(*) Observe SCX_TASK_READY tasks passed to ops.exit_task() during the
    aborted enable (e.g. with a kprobe on the exit_task call): all 16384
    READY tasks are reported with args.cancelled == false.

root@virtme-ng:# grep 'scx_exit_call:' /sys/kernel/tracing/trace
 sched_ext_helpe-17240   [003] d.Z2.    46.842931: scx_exit_call: (__scx_disable_and_exit_task+0x180/0x230) flags=100663300 cancelled=0

With the fix, the same run reports args.cancelled == true for all 16384
READY tasks.

Fixes: 9753358a6a2b ("sched_ext: Fix SCX_TASK_INIT -> SCX_TASK_READY transitions in scx_ops_enable()")
Signed-off-by: Nhat-Trieu Huynh-Pham <vikingtc4@gmail.com>
---
 kernel/sched/ext/ext.c      | 5 +++++
 kernel/sched/ext/internal.h | 2 ++
 kernel/sched/ext/sub.c      | 2 ++
 3 files changed, 9 insertions(+)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 09e8b0bed..d40c80345 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4826,6 +4826,8 @@ void __scx_disable_and_exit_task(struct scx_sched *sch, struct task_struct *p)
 		args.cancelled = true;
 		break;
 	case SCX_TASK_READY:
+		if (!READ_ONCE(sch->enable_committed))
+			args.cancelled = true;
 		break;
 	case SCX_TASK_ENABLED:
 		scx_disable_task(sch, p);
@@ -9111,7 +9113,10 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 
 	scx_bypass(sch, false);
 
+	WRITE_ONCE(sch->enable_committed, true);
+
 	if (!scx_tryset_enable_state(SCX_ENABLED, SCX_ENABLING)) {
+		WRITE_ONCE(sch->enable_committed, false);
 		WARN_ON_ONCE(atomic_read(&sch->exit_kind) == SCX_EXIT_NONE);
 		ret = -EBUSY;
 		goto err_disable;
diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index 82491eaf3..144e38ca5 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -1782,6 +1782,8 @@ struct scx_sched {
 	atomic_t		bypass_dsp_enable_depth;
 
 	bool			aborting;
+	/* enable has committed and won't be cancelled, see exit_task() */
+	bool			enable_committed;
 	bool			dump_disabled;	/* protected by scx_dump_lock */
 	u32			dsp_max_batch;
 	s32			level;
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 8850894ce..52302b6a5 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -2534,6 +2534,8 @@ void scx_sub_enable_workfn(struct kthread_work *work)
 	ecaps_enable(sch);
 	ecaps_report(sch);
 
+	WRITE_ONCE(sch->enable_committed, true);
+
 	scx_bypass(sch, false);
 
 	pr_info("sched_ext: BPF sub-scheduler \"%s\" enabled\n", sch->ops.name);
-- 
2.53.0

