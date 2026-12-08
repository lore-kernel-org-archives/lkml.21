Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729414;
	b=hY2nCNLd4qHyYybEo7+o39atO/tBBObuXqBemncofVY1LCCf33ivZe4nfvoGyhabdg8d
	 tn6aquqfFPjbHRANocDMJjqou77iOdtn1XDZXQ++4qV9agJlNpc7m2u2o8Nn6RXMSGpt0
	 sUm7y3LL9V4bbeERVnwZYkFDOR9SF9lEzQMQUf4xzP9B/wRihtGzpk+ih5RXBeGkejXn6
	 /REZiTOiATcDuOLu2zbLOJPw/kkMKjf2sHd9+uykkMRjTg8k3wr8iR4qAMSMvcH20+/6f
	 O5I0dGENEspKOSpdKobk1vUxGRcw/KEa+8ii4Szs/QQdWw1IycEW4bfDbc7r99CJ+ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729414;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GuAetWNkjTVaQ6F98GVTWFGtNGlX+EK8IZ9GpGaDfB0=;
	b=jC9tWQ4wbOZw3LxupFa4Vjn2vE2ztqttNEb0K1GowngjuEPT2hAKiS63k3+p03O2hwgl
	 GTxHJQfmoVmzz7kfAk3Uj1977IVgWdB3nWjrKz3c/uh8n2agNwO962sjLxOiSg0XSd7qs
	 lXg+SzgDGtIS+mBip8MwVUZk2WlG5YVuFSD9RBF/yUlpOrtYZfrc/dfAOXAoewnrfHbRW
	 ufuVK/bcPwLS/Rpqf0cXfJnyGUWCdq6ErH8tglwPTxUjZUOK6UhyFButMp85si5UxNtOB
	 otB++V086Q+6+NnVxEXZ++qejiYebZjssMkgToIDMMn2GZTTUpHcWdn0Ri1ZPZnCgdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I5Z50KxZ;
	arc=none smtp.remote-ip=91.218.175.9
Received: from mta0.migadu.com (out-9.mta0.migadu.com [91.218.175.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0672E606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0672E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I5Z50KxZ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OKajfKM0tHYQ+mMwq7PtEhIV4XC9rY1y3dbkCO6LxBw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796729412; v=1; x=1797334212;
 b=I5Z50KxZGJrzYkD6bHlEkbc51PNob1khHARjFcxYt26pMjKyjy/Q7QYjZisBUf9AvVhORe5i
 nL0GKRgfq7Lsr/l4l+BnRyZuPjNsdvM9m/WYJcw/di+vHZVWp3Urew9iVbB6aJDN1W0X+lnpkZY
 0Os5cvLAwQ7QhlEvc/lm0WFw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 667f2f44e9321a73;
	Tue, 08 Dec 2026 11:30:10 +0000
X-Mizu-Trace-ID: 667f2f44e9321a73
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
Subject: [PATCH v8 06/14] cpuset: use partition_update() for remote partition update
Date: Tue,  8 Dec 2026 19:29:20 +0800
Message-Id: <20261208112928.753766-7-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208112928.753766-1-ridong.chen@linux.dev>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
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
index dc675b6b1ae0..91e09df4adbb 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1854,8 +1854,8 @@ static void partition_disable(struct cpuset *cs, int new_prs,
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
@@ -1958,7 +1958,6 @@ static int remote_partition_enable(struct cpuset *cs, int new_prs,
 static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
 			       struct cpumask *excpus, struct tmpmasks *tmp)
 {
-	bool adding, deleting;
 	int prs = cs->partition_root_state;
 
 	if (WARN_ON_ONCE(!is_remote_partition(cs)))
@@ -1971,15 +1970,15 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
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
 
@@ -1995,22 +1994,7 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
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

