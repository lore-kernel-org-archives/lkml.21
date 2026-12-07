Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612766;
	b=ZfTyPIr8qRasy4ZmuXvHgq/YeIJPWarFXCnh6jFysr9g4ZXsJope1xCqq9odJGWF9Itk
	 oRdxAWmW+KcCx899L3G4L8Ty03eJw46H1Cx/tUDLDYFtwPp/9qOsrAF8he+ZiPz8kv4Hi
	 AqS10qnxUVyX5hr2Wa8MWn0fQj9udPlZJfY5CjT1gM7Kg34LJZo++lxkJ7m7Sl8/DazmU
	 tu76OZ5x/nQAmCdFwMAiXUBpV4gCjLN3HWOv4ZOuQOUdBEFOY6h+HcCoIEstaGFaB4gnV
	 nvWplAKJs2E59jylhVD80p+He9eehSq5tMkpLoVFUIEbACUk5AxW9ECi+BM96JrYU0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612766;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2RwwUuJQZP/TAxWeDthpw14MHGrlapr9f7tlCcb5lQg=;
	b=gnUn2noJ9V2M/jQs4sV19rUJMTZGNPdnpziRwqQUiWevs9lOtr2gIb1cWXca7BIvjDaq
	 ZEyaSb3rtfetjdPGijMStglvdTf21niTM5Lgchy3aPSJtLJe1iM8OFnydautTixyUartj
	 7nlorpjoJ0j2+4+mkFhq3vHtaaX7UtpuZSX+XsDy+zLzNSCpjmmBTYuwA7LLRlGv3LFfg
	 pByaB3g4wvH1x7e33azGu8tl2KLJvP0NkRUmo5Q/PHWJ+qaDYHGvXpklVye+pziACqv6v
	 ZKExa8xDr6lmZsDlOoAKP286Wklvj+ZL4UIVPyfpMMgOXN+kQ0crpp/naj9q/znZixA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NeO1EuUp;
	arc=none smtp.remote-ip=91.218.175.128
Received: from mta0.migadu.com (out-128.mta0.migadu.com [91.218.175.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B9C606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B9C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NeO1EuUp
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gDo+jKIllfGPXtFJwCaZ001WAw9VUFMpjWWsLVuboMw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612765; v=1; x=1797217565;
 b=NeO1EuUpnvuSwSRGcbhcqpy2mYktLENS3M92SmmpBTIjiOunSdPP1Q2S1EinbKtTiM4kXYwR
 Aepky3BIOcAkcEkVLzZ936H4P9xpq8xKG300VkUa90MdfnetKMJK6bPRoWimLSUobj/UWaYNQrV
 rHb9jvrFCVBN/UEkOHuVx9Xw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b668c7603edee6fe;
	Mon, 07 Dec 2026 03:06:05 +0000
X-Mizu-Trace-ID: b668c7603edee6fe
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
Subject: [PATCH v7 06/13] cpuset: use partition_update() for remote partition update
Date: Mon,  7 Dec 2026 11:05:02 +0800
Message-Id: <20261207030509.3673785-7-ridong.chen@linux.dev>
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

Now that the partition_update() helper is available, use it to replace
the existing remote partition update logic. This unifies the update
path through a single centralized function.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
---
 kernel/cgroup/cpuset.c | 28 ++++++----------------------
 1 file changed, 6 insertions(+), 22 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index cf4716cd2779..8cc1ab94c423 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1850,8 +1850,8 @@ static void partition_disable(struct cpuset *cs, int new_prs,
  *
  * Return: true if the effective_cpus of the parent is changed
  */
-static bool __maybe_unused partition_update(struct cpuset *cs, int prs, struct cpumask *xcpus,
-					    struct cpumask *excpus, struct tmpmasks *tmp)
+static bool partition_update(struct cpuset *cs, int prs, struct cpumask *xcpus,
+			     struct cpumask *excpus, struct tmpmasks *tmp)
 {
 	bool changed;
 	struct cpuset *parent;
@@ -1954,7 +1954,6 @@ static int remote_partition_enable(struct cpuset *cs, int new_prs,
 static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
 			       struct cpumask *excpus, struct tmpmasks *tmp)
 {
-	bool adding, deleting;
 	int prs = cs->partition_root_state;
 
 	if (WARN_ON_ONCE(!is_remote_partition(cs)))
@@ -1967,15 +1966,15 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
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
 
@@ -1991,22 +1990,7 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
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

