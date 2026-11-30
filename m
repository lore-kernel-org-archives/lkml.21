Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040368;
	b=Xg9xdoK5s+5EBHXEAw4wO3lLgExA4hE077mJ/fRSQJipWKObZyu+ewtmMdK4IeGVys/l
	 cVPw8QuQH0ryZACQnzRjnW9/YH9MIV6t8YUoUhEHHs167lUuWNaXGniIk7AGASSirJqx2
	 VLZucoOUd5XZPXTVWLYHvgVgD3X/GACFMBdc8VJYmatZ/tufYaK5HsIf8g0Dx/nTqYCo1
	 MH5CHN57GkXdUIy6CRNqGfu5XnvSOWO2+T1Uweq52Fn+sBkzxpQRgNeU9qh0lmHt8gJOS
	 DaO7OSbIGd3TpajbqxSV7ohMSEKiGRhKMK8y6V+rHBb74cc27NzVis66LbvoUDPpoTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040368;
	h=DMARC-Filter:DKIM-Signature:References:Content-Transfer-Encoding:
	 Message-Id:Mime-Version:X-Mailer:Content-Type:X-Original-From:From:
	 Subject:Date:In-Reply-To:To:Cc:X-Lms-Return-Path;
	bh=V79sd4AbFxa97zuBDG1j63KPDdr1ftrF7MmiNENHfI8=;
	b=uOPh9gJyjjOH0Yyy75ClieWkX293OJ6da6jA08zj/PsbIBMLUMkS8tHe5y/tvnthvsqD
	 ijextSowv+UiDvIzWXL/9H/7cFswdmc+Wjm5ZoGp8z/u544fdZ97dDn9/xip107R5b3V5
	 DPEYJBIAzazLkkEHb4f3vAwtwZ3tcDTfGHOv8JifD+2zPtrlJ/pXXJMEt6Lu7BVS1Ec8F
	 mMhaY0i5pggrKg0Apearf+hdUCT9jcukghE3VXhvnMZ3rdcS7luNSYB/cWDiTrZlU4Wnt
	 ZmRB1aBWS6L2iICKVBhpA32ssrRu0JfNN7HSMm6WVml6YV1PD6ONOZUq55/lyamrdrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=k8BIWm41;
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3784C606A6A4
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3784C606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=k8BIWm41
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796040363; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=V79sd4AbFxa97zuBDG1j63KPDdr1ftrF7MmiNENHfI8=;
 b=k8BIWm41yCuJlqs7MXkuMLwfRIYTOoYVGAF5OUFwo7IacgVlgAMslhpr7FJnaM8mZsMLlo
 lnTGnMWvjSpoNjNTfvzJIKwMyhq4FAkF6K3A/0xujxt97xOTS00vPOXKUh7cckJ3wDMO14
 e+WKsxCXxl4UHGJbwfgU5szz4fXhE8hUwOSlJX0PRgxEcLyfx1sAV+oz4MQwHUEU74LGFU
 2Rcz3SbC5gN8q5m+oFhOeKq2xs81jEm2WykEEUqLZx3txIANC+mq3ykz+/afm4SwMoDILz
 rGDclGACftjhhuwCxKGvQGr/iBXB6Y9iPMw2We0JZZcqFG1VEZiy/F93wvw/7w==
References: <cover.1796039668.git.zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
Message-Id: <7b9ec8acd1d5fbc2e977ac08450aaf5de5952ce0.1796039668.git.zhouchuyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: [PATCH v2 4/4] cgroup/cpuset: Skip sibling checks for v2 members without exclusive CPUs
Date: Mon, 30 Nov 2026 20:04:51 +0800
In-Reply-To: <cover.1796039668.git.zhouchuyi@bytedance.com>
To: <longman@redhat.com>, <tj@kernel.org>, <hannes@cmpxchg.org>, 
	<mkoutny@suse.com>, <ridong.chen@linux.dev>
Cc: <linux-kernel@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b0d66a9+ccddb9+vger.kernel.org+zhouchuyi@bytedance.com>

Changing cpuset.cpus on a cgroup v2 member calls validate_change(),
which walks all siblings under cpuset_mutex to check CPU and memory
exclusivity. The cost of changing one member's CPU mask grows with
the number of children under its parent.

Skip the walk when the member's cpuset.cpus.exclusive stays empty.
An empty exclusive mask cannot intersect a sibling's exclusive mask.
The check for a sibling whose allowed CPUs are all in the member's
exclusive mask applies only when that mask changes. Only the top
cpuset is memory-exclusive on v2, so the walk can also be skipped
when changing cpuset.mems on these members.

On a dual-socket Xeon Platinum 8582C with 240 online CPUs, the target
cpuset contained one sleeping task. A writer pinned to CPU 1 alternated
its cpuset.cpus between 2 and 2-3. Each table entry gives the median
latency of 256 write() calls.

    Children    Before (ns)    After (ns)
           1            861           859
          64           1425           856
         512           5184           855
        2048          24056           853

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 kernel/cgroup/cpuset.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index fb2c08b31b53..fb6359d72b68 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -805,12 +805,21 @@ int validate_change(struct cpuset *cur, struct cpuset *trial)
 	    !cpuset_cpumask_can_shrink(cur->effective_cpus, user_xcpus(trial)))
 		goto out;
 
+	xcpus_changed = !cpumask_equal(cur->exclusive_cpus, trial->exclusive_cpus);
+
+	/*
+	 * On v2 an unchanged, empty exclusive CPU mask cannot conflict with
+	 * a sibling's CPU masks. Only the top cpuset is memory-exclusive.
+	 */
+	if (cpuset_v2() && cs_is_member(cur) && !xcpus_changed &&
+	    cpumask_empty(trial->exclusive_cpus))
+		goto valid;
+
 	/*
 	 * If either I or some sibling (!= me) is exclusive, we can't
 	 * overlap. exclusive_cpus cannot overlap with each other if set.
 	 */
 	ret = -EINVAL;
-	xcpus_changed = !cpumask_equal(cur->exclusive_cpus, trial->exclusive_cpus);
 	cpuset_for_each_child(c, css, par) {
 		if (c == cur)
 			continue;
@@ -820,6 +829,7 @@ int validate_change(struct cpuset *cur, struct cpuset *trial)
 			goto out;
 	}
 
+valid:
 	ret = 0;
 out:
 	rcu_read_unlock();
-- 
2.20.1
