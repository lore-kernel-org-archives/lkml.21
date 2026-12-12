Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071084;
	b=xxy3jCp4441JD+pLdAhd9kHQ7yIPAEulYqHq0mx6cnOPmCz23TmmR8h/+X+HAZBhe4KA
	 J2vyLTc2zVTxCG9IIgPLkgdFx7FE6zkS9oZuaHoDbWa2L6CZEhwutxN4wyOJJ6xKcP0tI
	 ZoQuhNNDCI26gD7Gx5InNXw1YDVhW4719/M92XA1qBqLlpnbEbgUTLypT6gPbnnD70qxP
	 sWjMx/mfcTG6cpeb3ya3vUERZupVUDboFQc6NibAkGVDTT64MfAxI1pLrTQcw6XZ1//4v
	 Fb/nynchUbieYo5E6Ey4lTdZnin3fxHeZxHz7ENBCWl8CLMWTMYWwnxa7UW6WSDptYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071084;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DnTxuFs3Z2kikFPoagH0O7/YSCI5evX9jAnDG3Qxj34=;
	b=cTULDmHAQ34kzxAqye3OiFLBM1Whvako7vsisb8yu/qfxVA83qCAuxRURCquBqwnmygH
	 yw5wkhnMNC4xS70r5EiQ/Vc0Bin9ZOyKhsO2VSY/E6I/p9y9ysNgS4m97BXjmCJmJR2w6
	 lp5mLq+NUGMmehHH6uiH4JG1fPGDkAovJ6pwCTbPBqCKS2N3nBg1+SeOhoEkVyBz1MQYw
	 iHPYcotSD5upHEv272OKRz+OVSvJo2jXQ4foc/maHEqtm16wtJkt7EEXHn/ASD0tqLKRQ
	 XkgUs42UI+kRgW0oWAGkeN1ilSU1790t9uGAS97c9kPrncph8+SOgmgUYP7qkJC0Jig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NmG9THNr;
	arc=none smtp.remote-ip=95.215.58.36
Received: from mta1.migadu.com (out-36.mta1.migadu.com [95.215.58.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CCF606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7CCF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NmG9THNr
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eyFBkZQ5J7cH7u10A35yEZ3gO38MpQtQbmixI5MvxeU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071081; v=1; x=1797675881;
 b=NmG9THNrvyaQ+rJsohE3fwxxVyLZxLu+jPyinykoqHmbIyaczM9X8nL8z7DUXmeA2EQEtK3Q
 T/dNQ8OHyEq3MJ0UvWYPDL8/OtGi0r39DXqxcfmC/29M6q/RUm6VtJcci3ACSmZQgTwMJd+TQPU
 J+d+gui0jkkZusf/VJqbt5zo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 910829c9fb241dc5;
	Sat, 12 Dec 2026 10:24:41 +0000
X-Mizu-Trace-ID: 910829c9fb241dc5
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
Subject: [PATCH v10 06/14] cpuset: use partition_update() for remote partition update
Date: Sat, 12 Dec 2026 18:23:33 +0800
Message-Id: <20261212102341.44275-7-ridong.chen@linux.dev>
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

Now that the partition_update() helper is available, use it to replace
the existing remote partition update logic. This unifies the update
path through a single centralized function.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
---
 kernel/cgroup/cpuset.c | 28 ++++++----------------------
 1 file changed, 6 insertions(+), 22 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 2bed7500aebd..d17590da73d0 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1863,8 +1863,8 @@ static void partition_disable(struct cpuset *cs, int new_prs,
  *
  * Return: true if the effective_cpus of the parent is changed
  */
-static bool __maybe_unused partition_update(struct cpuset *cs, int prs, struct cpumask *xcpus,
-					    struct cpumask *excpus, struct tmpmasks *tmp)
+static bool partition_update(struct cpuset *cs, int prs, struct cpumask *xcpus,
+			     struct cpumask *excpus, struct tmpmasks *tmp)
 {
 	bool parent_changed;
 	struct cpuset *parent;
@@ -1968,7 +1968,6 @@ static int remote_partition_enable(struct cpuset *cs, int new_prs,
 static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
 			       struct cpumask *excpus, struct tmpmasks *tmp)
 {
-	bool adding, deleting;
 	int prs = cs->partition_root_state;
 
 	if (WARN_ON_ONCE(!is_remote_partition(cs)))
@@ -1981,15 +1980,15 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
 		goto invalidate;
 	}
 
-	adding   = cpumask_andnot(tmp->addmask, excpus, cs->effective_xcpus);
-	deleting = cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
+	cpumask_andnot(tmp->addmask, excpus, cs->effective_xcpus);
+	cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
 
 	/*
 	 * Additions of remote CPUs is only allowed if those CPUs are
 	 * not allocated to other partitions and there are effective_cpus
 	 * left in the top cpuset.
 	 */
-	if (adding) {
+	if (!cpumask_empty(tmp->addmask)) {
 		enum prs_errcode err = prstate_housekeeping_conflict(prs, PRS_ROOT,
 							excpus, tmp->delmask);
 
@@ -2005,22 +2004,7 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
 	}
 
 	cs->remote_partition_updating = true;
-	spin_lock_irq(&callback_lock);
-	if (adding)
-		partition_xcpus_add(prs, NULL, tmp->addmask);
-	if (deleting)
-		partition_xcpus_del(prs, NULL, tmp->delmask);
-	/*
-	 * Need to update effective_xcpus and exclusive_cpus now as
-	 * update_sibling_cpumasks() below may iterate back to the same cs.
-	 */
-	cpumask_copy(cs->effective_xcpus, excpus);
-	if (xcpus)
-		cpumask_copy(cs->exclusive_cpus, xcpus);
-	spin_unlock_irq(&callback_lock);
-	if (adding || deleting)
-		cpuset_force_rebuild();
-
+	partition_update(cs, prs, xcpus, excpus, tmp);
 	/*
 	 * Propagate changes in top_cpuset's effective_cpus down the hierarchy.
 	 */
-- 
2.34.1

