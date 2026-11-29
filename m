Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920319;
	b=U2d0NPvAL6x0qhAT3QKFTZJoBUCQz8thh7P69Avq5buMKISLeX4SKFfy0Vs53VSgRh4c
	 zsdNDaSJEMp/R8jH1eFN1ky0T3HExZvZzzhQPpSqmkXdAqpdR+1k6oyMgqd/nrwU7BMSQ
	 WcTkMjEiKGw5ZUXGNeIPzlyMZ5VduuKGe2OiK/snmo7nrO8thfLcULGDewH0bjzekL/P/
	 8+mEknMXOZ8eSBHAKs6JeFrmqQkamQUCJMCD0Y8y3KhvaCduQFdZV9q07kxD0hWFYkVOS
	 skJSaBn1+BIQ16c2FbiWn8SI72Trv8+matpTwsleLTYoa+Cf7jKTKlRtK5aqksLkqnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920319;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LMldHzowxLSGys6KNft+Nn6XzgTNXRw6LQT+kEGs3Ps=;
	b=okIBtDmeJ4XC4Esmr/NOSXz01BHmUeh2Tq9AJyuCQJK5dWOuS9wFOYnymy95VI3zmPlo
	 H/22XBiidZXbm7L7WnZRRy9Yk9kOAy9ndiybMOxHX3oL3MMDKMu/0C5BVcwrOZ8+q8UIF
	 zl4cUFhCvT/aZ1Ssd5fdGud6Pxuy5102zXzJvyi6lI2Ydvm2ALkgVXc04jZnvHgsy6GPN
	 AP7Wowx4KmVtmkQs/yEk4gcvZXri7bfhCmexHa19Typ+K2L+JLxuJF7iGMd5P9srhCjy9
	 tAzwOX50+fKsFokgvNpdnrWtzMT3PvgkbT5vlrdoO3OkcHE4TTJka7cwE2MFCWDwQrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i0WFWzsT;
	arc=none smtp.remote-ip=91.218.175.228
Received: from mta0.migadu.com (out-228.mta0.migadu.com [91.218.175.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAAD606A324
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EAAD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i0WFWzsT
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=X2qPva/+avzptAUC1ZvIOOJwfiU14BW0qk2bGrpsDvk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795920316; v=1; x=1796525116;
 b=i0WFWzsTb+fb+CVHVujKC35JYbLDKm/XuqZownHstYekz/kBvHezfxdeakd/cJ2+OESMYLcT
 mhmJwWaNZQQcj+/fLcmCvvB87Qh3HIA1C9VF5yt5rD84Q7sTDkGytrikOBw9JWe1dTg0vvodLAN
 vEt7UxLmUYZytZmxGMjVufO4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 54d18bbdab44f772;
	Sun, 29 Nov 2026 02:45:15 +0000
X-Mizu-Trace-ID: 54d18bbdab44f772
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH v6 09/12] cpuset: use partition_disable() for local partition disablement
Date: Sun, 29 Nov 2026 10:44:28 +0800
Message-Id: <20261129024431.2485721-10-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129024431.2485721-1-ridong.chen@linux.dev>
References: <20261129024431.2485721-1-ridong.chen@linux.dev>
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

Replace the partcmd_disable handling of update_parent_effective_cpumask()
with partition_disable(), the same as for remote partition disablement.
partition_disable() gives the CPUs of a valid partition back to its
parent and propagates the change of the parent's effective_cpus to
the tasks and the other children of the parent.

An invalid partition has already given back its CPUs, so
update_prstate() only calls partition_disable() for a valid partition
and keeps setting the state of an invalid one itself.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index ea5fcf583444..e226d89004fe 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2188,18 +2188,7 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 		nocpu = tasks_nocpu_error(parent, cs, tmp->delmask);
 	}
 
-	if (cmd == partcmd_disable) {
-		/*
-		 * May need to add cpus back to parent's effective_cpus
-		 * (and maybe removed from subpartitions_cpus/isolated_cpus)
-		 * for valid partition root.
-		 */
-		if (is_partition_valid(cs)) {
-			cpumask_copy(tmp->addmask, cs->effective_xcpus);
-			adding = true;
-		}
-		new_prs = PRS_MEMBER;
-	} else if (newmask) {
+	if (newmask) {
 		/*
 		 * Empty cpumask is not allowed
 		 */
@@ -3220,12 +3209,8 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	}
 
 	if (disable_partition) {
-		if (is_remote_partition(cs))
+		if (is_partition_valid(cs))
 			partition_disable(cs, PRS_MEMBER, PERR_NONE, &tmpmask);
-		else
-			update_parent_effective_cpumask(cs, partcmd_disable,
-							NULL, &tmpmask);
-
 		/*
 		 * Invalidation of child partitions will be done in
 		 * update_cpumasks_hier() below.
-- 
2.34.1

