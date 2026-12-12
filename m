Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071061;
	b=WSD+avOFrCSNUB5FyZf0dcUnXO97vfmh5ZcYpgFu/o2XIuWl4pCknVha8BIWwSccEqhh
	 ixGYO/IGmCdcBrbFGjsgr8Q8x3EdVrMpO6NAVOjSOLVO9oBP9mGdGD9SXsiaY7ao/x9wB
	 KbfVU19GKrPu6R+gxIKEvFsTQP4rVAMvGkECU9W+Syk49GvYJMuR2CTq+gNP+X4akYlrZ
	 nbwlJHpvN8RX/qbvdhCWSemxxWQxLpkINbOQtl5KoW25cCheIenbOISU5CXuXckzoBPBX
	 WdNIsMkuvJDxmuEwc0i4MaGwHdA7zdMuZkUV85x2a06Qpyu2An2cCKBCGu8x6DPd+6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071061;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/nC4/e/MxCX/0NvEofr/yK0Rm7EhzPpDfRMx1kuUQnc=;
	b=U6Qiqz+s5WDbFz4JShv+d3TnBymFDJYlx76XHdf627RcOoBjneACc24VDep7ELuTA23F
	 JHi/c9f2k6zSil/jerEu0pqohbeyQnSlufR+cn/NINUuSlRlMDeee03oF59JOEeULbzgV
	 5haKZxZ4t7lX5qAJwJPHFX15p5pPguM/TPhoYjkePkJBuuKpp9O4ra03xBlmjia1izPNG
	 2z/bzejqrxQ5onzJFuaMBCAlXtZ9Rk8TLHxYr6mh9ivFvJASX/lGpfER0A4XpcppIwfJO
	 pIIxUeqApkKctipzvkK7ISKz0aeekLr2tS0Mpcm1DxsYwlPa+KVXVyzDkuS61DE9vVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kk+3FmBe;
	arc=none smtp.remote-ip=95.215.58.23
Received: from mta1.migadu.com (out-23.mta1.migadu.com [95.215.58.23])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B894606A680
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B894606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kk+3FmBe
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=x7oGI7t3ZsKzTMq+g4KZHgQx8G6BBk7Y/40nVxup+FA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071058; v=1; x=1797675858;
 b=Kk+3FmBe341wQiPSKkJPu9qUhumyU44L2+jgr7pGtCY0MUAepT6nFznuY5nzARpSVq9RsOEj
 RMc5+SK/UaOYAzhFt5yB+7FDsek4y1Wz/Lxw2FgxpoV4mSDcfA8mOb9l/8PIA0i8bfO3tjfjEaw
 NtYgpEQcArDYXGFc77TVDeQ8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 41599023a7c9a3df;
	Sat, 12 Dec 2026 10:24:18 +0000
X-Mizu-Trace-ID: 41599023a7c9a3df
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guopeng Zhang <zhangguopeng@kylinos.cn>,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH v10 03/14] cpuset: introduce partition_update()
Date: Sat, 12 Dec 2026 18:23:30 +0800
Message-Id: <20261212102341.44275-4-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212102341.44275-1-ridong.chen@linux.dev>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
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

From: Ridong Chen <chenridong@xiaomi.com>

Introduce partition_update() to centralize updates to key cpuset structures
during a partition update, including:
1. effective_xcpus
2. exclusive_cpus

Key operations performed:
1. Adding and removing exclusive CPUs via partition_xcpus_add()/del()
2. Synchronizing the effective exclusive CPUs mask
3. Updating the exclusive CPUs mask when modification is required
4. Triggering scheduler domain rebuilds

For a local partition, the CPUs to be added or deleted are restricted to
those in the parent's effective_xcpus, as the parent may have shrunk.
The function returns early if nothing is to be changed, and returns
whether the effective_cpus of the parent is changed, so that the caller
can skip propagating the change to the tasks and the siblings.

The partition root state is unchanged by this function, so no partition
change notification is sent.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
---
 kernel/cgroup/cpuset.c | 58 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index cee437506e5c..dc4a273d4850 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1848,6 +1848,64 @@ static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
 	notify_partition_change(cs, old_prs);
 }
 
+/**
+ * partition_update - Update an existing partition configuration
+ * @cs: The cpuset to update
+ * @prs: Partition root state (must be positive)
+ * @xcpus: New exclusive CPUs mask for the partition (NULL to keep current)
+ * @excpus: New effective exclusive CPUs mask
+ * @tmp: tmp->addmask and tmp->delmask hold the CPUs to be added and
+ *       deleted, set by the caller
+ *
+ * Updates partition-related fields. The CPUs in tmp->addmask are taken
+ * from the effective_cpus of the parent, or of top_cpuset for a remote
+ * partition, and the CPUs in tmp->delmask are given back to it. If that
+ * parent is top_cpuset, subpartitions_cpus is updated accordingly.
+ *
+ * Return: true if the effective_cpus of the parent is changed
+ */
+static bool __maybe_unused partition_update(struct cpuset *cs, int prs, struct cpumask *xcpus,
+					    struct cpumask *excpus, struct tmpmasks *tmp)
+{
+	bool parent_changed;
+	struct cpuset *parent;
+
+	lockdep_assert_cpuset_lock_held();
+	WARN_ON_ONCE(!cpuset_v2());
+	WARN_ON_ONCE(prs <= 0);
+
+	parent = is_remote_partition(cs) ? NULL : parent_cs(cs);
+
+	/*
+	 * Only CPUs owned by the parent can be taken from or given back to
+	 * it, the parent may have shrunk. A remote partition gets its CPUs
+	 * from top_cpuset which owns all the CPUs.
+	 */
+	if (parent) {
+		cpumask_and(tmp->addmask, tmp->addmask, parent->effective_xcpus);
+		cpumask_and(tmp->delmask, tmp->delmask, parent->effective_xcpus);
+	}
+	parent_changed = !cpumask_empty(tmp->addmask) ||
+			 !cpumask_empty(tmp->delmask);
+	if (!parent_changed && cpumask_equal(cs->effective_xcpus, excpus))
+		return false;
+
+	spin_lock_irq(&callback_lock);
+	partition_xcpus_add(prs, parent, tmp->addmask);
+	partition_xcpus_del(prs, parent, tmp->delmask);
+	/*
+	 * Need to update effective_xcpus and exclusive_cpus now as
+	 * update_sibling_cpumasks() called by the callers afterwards may
+	 * iterate back to the same cs.
+	 */
+	cpumask_copy(cs->effective_xcpus, excpus);
+	if (xcpus)
+		cpumask_copy(cs->exclusive_cpus, xcpus);
+	spin_unlock_irq(&callback_lock);
+	cpuset_force_rebuild();
+	return parent_changed;
+}
+
 /*
  * remote_partition_enable - Enable current cpuset as a remote partition root
  * @cs: the cpuset to update
-- 
2.34.1

