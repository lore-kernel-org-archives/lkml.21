Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998298;
	b=fD+PAYtepbgOWV4opEdF6o3ok+ivCsXXowWSV/lxeG33a1EjvV0PSWY9RiUzwktHRP0N
	 WlRuzsYqxzR6cQOt/hcU8U/F1Y76Hg6XzxcXv88pTS9IwgAIOvTQ/+gMbr+4cf/PLBvmn
	 GcXLcx8+hbJBF45hNHLe1Bg1qnJTuWPF13QqNx2onIfHJXtEaq//xyXF3pJ1KfPEF5c7J
	 cOzgqBK0upDBR/Daii5JS2AANFf9ZAaVitVcpAdBLhcnhTQ92jIhhfTe/Unql1sg9VKaC
	 hXcZ91q6y3yBvFhiJlIiBceSoKyg8xFBUDNhlTVHDmZdsPjwvhF1CzJL30zl+6+3V/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lVpX7txGL7j/vz9WaZzhiUzkZXBp1eQcfNhte5kDo6o=;
	b=GBBKE1hHzxTxkOtjADV1rRhnAyx/Z2+8pTXe66OYJSBmHwJ/IWnkXhIluT2eeJ+4kyzh
	 8J0KYFH4R0s2eu8eYQ21rgYxXnMgOIN9IJbnP386TOgP5TDbL35Gu5ecqgcMhqwb6Hz+V
	 oCiIGacpV2G3kAl+5qDs7TC8+lvCkrDxad6eu1sPYt0hLC8cgbsAOys6y0TuoSJ+bdxnT
	 aUAic1osPmgnvH3NJp7uhtJm5zMpdnfnj1PCJyNevW+6Cis8P1I/mBSh+3l1gylGwjVAg
	 2F8WmVlrgKZtfPAtz/3svN8KKJ5cSVu4zbbyQqLdQdDoQgdeA56b9nR+2dLTZkFiECA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Xz1vCS+8;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D06660A2621
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D06660A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Xz1vCS+8
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a42b34e930so546897f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998296; x=1797603096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVpX7txGL7j/vz9WaZzhiUzkZXBp1eQcfNhte5kDo6o=;
        b=Xz1vCS+8qwqB0J1nwOad0Dra9UHNXxLa+FsncuK5PYCuhmsQ0+B5I+OOdNLobmE3+q
         syLBSp7ih3NUMLg5CWXQxiw04lxHzKBaeSedmnx0zl/9HWZsartVQabf0Txb7Yimix2h
         M1J7c0LfZUk27F4f1Gb629PXN1QyEan/L94XeRsHT36SHAA8Jol1RGBKW4fCtu5wM163
         8+rfY22suxES5jSfUjdEzopMryNfElSCWDA9ayn5rtg4Vm52UaI7pyDNUjgK8CaSvLnE
         gALbK4b72PR1K+AdjHwPCCmpRkMw2eC++byyaIvr4NukZjQmVEoAIx49AkbA8/XgWDt0
         Hrkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998296; x=1797603096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lVpX7txGL7j/vz9WaZzhiUzkZXBp1eQcfNhte5kDo6o=;
        b=Moe9f8fYF6nWyjqfeypKnInPHqdrXY3/+sCdxFWglxoFZgNrNBLXHp+SkCKoahkyFy
         JcBhlWtr7gNZaFP3bOcLhf9XybhnoPIPqGclUGymNF5cjQbckwbU8i8qech9eXoi8PDR
         2jtAsfgONkb7EfUeWBw1rRhjWdM9nqkaiPMA7YnD+k5Lw1cKuYrrTXwfjxGRGQ3X9SjZ
         val7rC98d4WL5rOnPIVoaMzBXD8thIa+iQuJtR8PbgYu47dug2TwEXjVHz0m9GXnCs9b
         gWQyy82Yk+GwUj0SGRwjEVkbk67Oz7HMQKopQua+ywADNmP6JA4Wz54tqgt/OlBJSD5Y
         haDg==
X-Forwarded-Encrypted: i=1; AL+hErFasdcKSq9luJhTW/mOPysrnXjmemBEgdv51sDLpQyea8Im3ZesMaNMZnHeE+UR/uANo+GNVt9ik+S59UU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqVwzcs1E62m5d6lqX1yDB2NNEQ3EigA5xTb6s/xp8/UscVsV6
	/ZhWivh1lCrXZo5L7/4EPcBIe6tEBX4X7oZRQJF6uxMjAdz1gx8BtIhS80Wl/TyuvaA=
X-Gm-Gg: AZFdTZcf+hCASKvO/aGhKStj0hzwpBsECJngX+HpX7TjNkEZSM5zgQ0nb7yeOjtsGHU
	toxjqxvyzeca8wQWixfdFvxiM567wqvVTAF/g5TwKYVwEDXxIDPIrhe/5jjPVhgwl4oWJLA6P7p
	YejaehWK7iwKmn/YkyjpbudQZ8R5Ykf3WNtUvgxM3Zhn/Jd0hegj3fMFgnWZWZW6vGkJMJvHbCu
	rvMLmlwENXCyp3FjaM29kVfUyhzbCSKJDXSexfquwjYcevQ7JpFm/KAiEpdzYHgrCra4nWBk2L/
	QDeTmmQ0jyiFjk6eBXzwAh2pvkTV7zRbuluf0ldfJyK8prflFrJiKyqQkLWzw9NLiwoscR6bOAI
	3Sa5Rvm91zzx9/ou+3fK4hJkeeuylqfmo6F3iW8bCgnDF67vqI9/BQu/MhPBt/JdhlHcSL8qpIr
	WDMI7bal98iwr8TXBy1HIbW08xITIVzTCnwBb/n6P+mD499gKdRToO8kxuHtQumiVMlLuxk3gwB
	oHtLZem29dXR/niSN/BTiJGKGtmHcriLCV7BKpHHQJdW+CENIXgS+ekArori4FoIguyHTTwtbua
	kahV90qWH2BvnI5/FrHfjCysBSwC1whsoDT1GWwRHiXBPtuWptDGWGusAoxKShrjjr8=
X-Received: by 2002:a5d:5f50:0:b0:4e4:3cc1:d565 with SMTP id ffacd0b85a97d-4e43cc1d5f9mr1263708f8f.15.1796998295933;
        Fri, 11 Dec 2026 06:11:35 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:35 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 08/20 v4] sched/fair: Prepare select_task_rq_fair() to be called for new cases
Date: Fri, 11 Dec 2026 15:11:06 +0100
Message-ID: <20261211141119.1442608-9-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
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

Update select_task_rq_fair() to be called outside of the 3 current cases:
- wake up
- exec
- fork

We want to select a rq in some new cases like pushing a runnable task on a
better CPU than the local one. In such case, it's not a wakeup , nor an
exec nor a fork. We ensure to not disturb these cases but still go through
EAS and fast-path.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 75 +++++++++++++++++++++++++++++----------------
 1 file changed, 48 insertions(+), 27 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 4021ff44a1be..3d34a708a22c 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -6212,6 +6212,18 @@ static void sync_entity_load_avg(struct sched_entity *se)
 	__update_load_avg_blocked_se(last_update_time, se);
 }
 
+/*
+ * Synchronize task load avg of dequeued entity without locking
+ * the previous rq.
+ */
+static void sync_task_load_avg(struct task_struct *p)
+{
+	if (task_on_rq_queued(p))
+		return;
+
+	sync_entity_load_avg(&p->se);
+}
+
 /*
  * Task first catches up with cfs_rq, and then subtract
  * itself from the cfs_rq (task must be off the queue now).
@@ -8854,7 +8866,7 @@ static inline int sched_balance_find_dst_cpu(struct sched_domain *sd, struct tas
 	 * prev_cpu's last_update_time.
 	 */
 	if (!(sd_flag & SD_BALANCE_FORK))
-		sync_entity_load_avg(&p->se);
+		sync_task_load_avg(p);
 
 	while (sd) {
 		struct sched_group *group;
@@ -9367,7 +9379,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
 	 * that the task fits with CPU's capacity.
 	 */
 	if (sched_asym_cpucap_active()) {
-		sync_entity_load_avg(&p->se);
+		sync_task_load_avg(p);
 		task_util = task_util_est(p);
 		util_min = uclamp_eff_value(p, UCLAMP_MIN);
 		util_max = uclamp_eff_value(p, UCLAMP_MAX);
@@ -9961,7 +9973,7 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 
 	target = prev_cpu;
 
-	sync_entity_load_avg(&p->se);
+	sync_task_load_avg(p);
 	if (!task_util_est(p) && p_util_min == 0)
 		return target;
 
@@ -10109,46 +10121,55 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 }
 
 /*
- * select_task_rq_fair: Select target runqueue for the waking task in domains
- * that have the relevant SD flag set. In practice, this is SD_BALANCE_WAKE,
- * SD_BALANCE_FORK, or SD_BALANCE_EXEC.
+ * select_task_rq_fair: Select a target runqueue for the task.
+ * There are 2 ways to select the target runqueue:
+ * - The fast path which only looks for an idle CPU in the LLC or the smallest
+ *   asymmetric domain (i.e. the lowest domain with all compute capacities).
+ * - The slow path which looks for the idlest CPU in the highest domain with
+ *   the relevant SD flag set.
  *
- * Balances load by selecting the idlest CPU in the idlest group, or under
- * certain conditions an idle sibling CPU if the domain has SD_WAKE_AFFINE set.
+ * In practice, WF_EXEC and WF_FORK uses the slow path whereas WF_TTWU and no
+ * flag (Push) uses the fast path.
  *
- * Returns the target CPU number.
  */
 static int
-select_task_rq_fair(struct task_struct *p, int prev_cpu, int wake_flags)
+select_task_rq_fair(struct task_struct *p, int prev_cpu, int select_flags)
 {
-	int sync = (wake_flags & WF_SYNC) && !(current->flags & PF_EXITING);
+	int sync = (select_flags & WF_SYNC) && !(current->flags & PF_EXITING);
+	int want_sibling = !(select_flags & (WF_EXEC | WF_FORK));
+	int new_cpu, cpu = smp_processor_id();
 	struct sched_domain *tmp, *sd = NULL;
-	int cpu = smp_processor_id();
-	int new_cpu = prev_cpu;
-	int want_affine = 0;
 	/* SD_flags and WF_flags share the first nibble */
-	int sd_flag = wake_flags & 0xF;
+	int sd_flag = select_flags & 0xF;
+	int want_affine = 0;
 
 	/*
-	 * required for stable ->cpus_allowed
+	 * Required for stable ->cpus_allowed
 	 */
 	lockdep_assert_held(&p->pi_lock);
-	if (wake_flags & WF_TTWU) {
+
+	if (select_flags & WF_TTWU) {
 		record_wakee(p);
 
-		if ((wake_flags & WF_CURRENT_CPU) &&
+		if ((select_flags & WF_CURRENT_CPU) &&
 		    cpumask_test_cpu(cpu, p->cpus_ptr))
 			return cpu;
+	}
 
-		if (!is_rd_overutilized(rcu_dereference_root_domain(this_rq()->rd))) {
-			new_cpu = find_energy_efficient_cpu(p, prev_cpu);
-			if (new_cpu >= 0)
-				return new_cpu;
-			new_cpu = prev_cpu;
-		}
+	/*
+	 * We don't want EAS to be called for exec or fork but it should be
+	 * called for any other case such as wake up or push callback.
+	 */
+	if (!is_rd_overutilized(rcu_dereference_root_domain(this_rq()->rd)) && want_sibling) {
+		new_cpu = find_energy_efficient_cpu(p, prev_cpu);
+		if (new_cpu >= 0)
+			return new_cpu;
+	}
 
+	if (select_flags & WF_TTWU)
 		want_affine = !wake_wide(p) && cpumask_test_cpu(cpu, p->cpus_ptr);
-	}
+
+	new_cpu = prev_cpu;
 
 	for_each_domain(cpu, tmp) {
 		/*
@@ -10182,8 +10203,8 @@ select_task_rq_fair(struct task_struct *p, int prev_cpu, int wake_flags)
 	}
 
 	/* Fast path */
-	if (wake_flags & WF_TTWU)
-		return select_idle_sibling(p, prev_cpu, new_cpu);
+	if (want_sibling)
+		new_cpu = select_idle_sibling(p, prev_cpu, new_cpu);
 
 	return new_cpu;
 }
-- 
2.53.0

