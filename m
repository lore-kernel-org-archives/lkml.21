Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612753;
	b=yoTmhQew3h5A5pMhAhsZbxlIU/RCOh1f93qTDxR414KWaVAc8vGSzsGIamGnnZ/fDJCl
	 N6cqXeJilO+Ev9ZO0WETfIeEzPKV4lRU0LgJKEwoGLD+O516sWsHW4nkbDDKvMwnUxLtQ
	 YQ2O1lZI2IvaI1cwHavMWlo3X+pa3l0Xdwg1o6Q1hNKzBK+ek/NoJ+nyGuiA+aqOZqJgt
	 z8wP/1mPeAEUwUDxB5XRPfRIkBcDOyVJ95fSMCPKXOVzjZxXshtUWQ1YcWd9oY06ulWCX
	 m9YTZn07mhr6AruOLamQ9j7nH99HnUe4RFNclFqyGdHh4fjDtwgiEc2HwgMExWJFSpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612753;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=884UKaEY0OMxACTJaztb9Q6mcS/XbGt7yTsGtDSZexk=;
	b=WUcqisqaV48DvF59oyNmsS2kTL7GIU+EWE30QoebOgXjuT9rwe2LRYxj8GOATKxxbfAd
	 vemoZx6uJQJ3as7nMcjW15LGnBnzht4CZKt5NE29Gsuqv6ISpXkkIUpBEz1BUYJAS0lnt
	 pzQDxdLc1itJ1vkyLNXSrzjSB/Ahq6+y0tiW7WxTjYk+ql588SXkD5vkyrTEr/XUDyg8L
	 r9PRb0FPQ1fkZV/NXZPqJlmZ7N22m7+7IqIs8DpYiC23Ycfdhq5LQS+gAcnJ0hw/s5IhO
	 P/0zKnNIl/cqFZa/yicRDKu/v8HczWfBrFMVvLIsbrQ+Z7ZKvK6bfsafo2no93F1fiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vV90MeN5;
	arc=none smtp.remote-ip=95.215.58.124
Received: from mta1.migadu.com (out-124.mta1.migadu.com [95.215.58.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483DE606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vV90MeN5
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=O4Ju5TAobwvmsMgiSj2kDANlSSnuR7Hx815pxfKKBuA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612751; v=1; x=1797217551;
 b=vV90MeN5sI1wMfrTk5Z2766siF2pY/zJ6T3zCWAnfaCXgWxYd8emznlFrT8ryy1GWOn2qqsM
 CxONP7B+Phu2+A+YRGha8sHpYfD54okmrj18r7D3GKiYT+1UOIC9unypdoapKmFn3Ak2lQ4DYx+
 AzmOINsahdLgIIv2C4STcbLE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1fd93c11d2cbe169;
	Mon, 07 Dec 2026 03:05:50 +0000
X-Mizu-Trace-ID: 1fd93c11d2cbe169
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
Subject: [PATCH v7 03/13] cpuset: introduce partition_update()
Date: Mon,  7 Dec 2026 11:04:59 +0800
Message-Id: <20261207030509.3673785-4-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207030509.3673785-1-ridong.chen@linux.dev>
References: <20261207030509.3673785-1-ridong.chen@linux.dev>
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
 kernel/cgroup/cpuset.c | 56 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 683cee16e831..7a31621ffc3a 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1836,6 +1836,62 @@ static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
 	update_sibling_cpumasks(parent, cs, tmp);
 }
 
+/**
+ * partition_update - Update an existing partition configuration
+ * @cs: The cpuset to update
+ * @prs: Partition root state (must be positive)
+ * @xcpus: New exclusive CPUs mask for the partition (NULL to keep current)
+ * @excpus: New effective exclusive CPUs mask
+ * @tmp: Temporary masks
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
+	bool changed;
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
+	changed = !cpumask_empty(tmp->addmask) || !cpumask_empty(tmp->delmask);
+	if (!changed && cpumask_equal(cs->effective_xcpus, excpus))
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
+	return changed;
+}
+
 /*
  * remote_partition_enable - Enable current cpuset as a remote partition root
  * @cs: the cpuset to update
-- 
2.34.1

