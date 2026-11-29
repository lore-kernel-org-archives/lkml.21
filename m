Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920300;
	b=gvPnu+gX9L6xetyzeLGw/ILG9KcbfqWz5Xeu7Dmi9k7yr5hb9u9AIj5YBqRcLAqI1Sn1
	 V8DgsTt19MUYv6Uz4lsHifRRkvz5ihLT93OcSbktA97xtz7wbXWLhQ7xWBCcEy1RjpXwD
	 mPZ8JG7YP8oO842ETxctSZeSHqAF/TF822xUoRgbLpPFqyUoFkBrDbTEeJk/TI/B/FBA4
	 p8VQAwYYSgq7kHfu1xqdlXuVoEZf4SqX0UU7z4BzoR33H2rg3OCIjDKONTa8vg94/1LbE
	 OhcwyIkKK328hwWSyOU72frjUK3tW3XTgGdqUwDLm9rwZBVnu1g8jOGYCw2YV1LBWTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920300;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fl3pr0n9IfTek33bjX9IQS6mIcDZI03XWrohrTpvVIM=;
	b=cd+b/kFi0SQyfHWUWIkD2XsFrAOEjJWV43hNlRQhDd7mZohZbnntHwb9tvBd/ndzYDH3
	 F8PVJOaUfrOL4+L9MhoV8HsbeduBCRJhR/n5xfFaNhzDrfriFCGt+yokdPt+mbWu7My3n
	 oF9fk8QFXHIEcNPVN19Zbyw7Pt4Ib3lbWSIYd5L1HC4u0AB3mq9wI/l3cgoEoTc7BCM/l
	 wRZ9ooBqQaEpnV2VkY0rDSVtv0Z3YQeRRpoSx11EdzGt32kbG9R9XjvEvmRSiprgH8nlL
	 oqsHJ/4GUTteoOa8JEdRg5dvj23IDlQ16yUmocljjLF98gWXpc5z81BgbovN8XfXdmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K25tVbX2;
	arc=none smtp.remote-ip=91.218.175.213
Received: from mta0.migadu.com (out-213.mta0.migadu.com [91.218.175.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F99A606A336
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F99A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K25tVbX2
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=N5hlCn4l1H+aPIaIHoe8Bc4/7JQkZ0HnPmzBlWw3NOg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795920297; v=1; x=1796525097;
 b=K25tVbX2mrAFRJByay+iRSOToXA+kgrnNprk3FzQSgHN4OUbcvlKTgM+aV4bgiFkQlljN+SN
 GumasD6wCclecLjpVH8wQskGJBaKlCOuJDFn6bD0W/1ZNPdb7VXjGPFB2izDOBmJzYeEV7UdPZ6
 J/O8iInOFvC++gZpmLcnKCsc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c60ceaeeeaafcf58;
	Sun, 29 Nov 2026 02:44:57 +0000
X-Mizu-Trace-ID: c60ceaeeeaafcf58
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
Subject: [PATCH v6 04/12] cpuset: use partition_enable() for remote partition enablement
Date: Sun, 29 Nov 2026 10:44:23 +0800
Message-Id: <20261129024431.2485721-5-ridong.chen@linux.dev>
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

Now that the partition_enable() helper is available, replace the
existing implementation for remote partition enablement with this
centralized function to unify the enablement logic.

As partition_enable() also sends the partition change notification,
update_prstate() may notify again at its end. cgroup_file_notify()
rate-limits the notifications, and the one in update_prstate() will be
removed later.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 7efec768f212..895e8aa455c1 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1731,8 +1731,8 @@ static void partition_state_update(struct cpuset *cs, int new_prs,
  * Transitions a cpuset to a partition root, only for v2.
  * It also supports the transition between root and isolated partition.
  */
-static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *parent,
-					    int new_prs, struct cpumask *new_excpus)
+static void partition_enable(struct cpuset *cs, struct cpuset *parent,
+			     int new_prs, struct cpumask *new_excpus)
 {
 	int old_prs = cs->partition_root_state;
 
@@ -1919,14 +1919,7 @@ static int remote_partition_enable(struct cpuset *cs, int new_prs,
 	if (err)
 		return err;
 
-	spin_lock_irq(&callback_lock);
-	partition_xcpus_add(new_prs, NULL, tmp->new_cpus);
-	cs->remote_partition = true;
-	cpumask_copy(cs->effective_xcpus, tmp->new_cpus);
-	spin_unlock_irq(&callback_lock);
-	cpuset_force_rebuild();
-	WRITE_ONCE(cs->prs_err, 0);
-
+	partition_enable(cs, NULL, new_prs, tmp->new_cpus);
 	/*
 	 * Propagate changes in top_cpuset's effective_cpus down the hierarchy.
 	 */
-- 
2.34.1

