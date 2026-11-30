Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040363;
	b=o+X7ukMqpxpenz0qLAIDfoBDBTa+uwAU4l9bD5BqyVwBLyAWdniw8Usa/HBE9UZH7tCH
	 7ASoPa6f+AtAB039qPG/cJumPKQx8rJFVWXo1kgjJLRJ8YepiZfWjDPsbbrAQ5HFqWKxD
	 Qsr88CTtYoMUQ/ems1ykXAgFISVzwFJYKT+AEGA8OPDjKw3zxZJJv4taKMmCWRXj/jAqq
	 jUkArBqx0bS5i6JBMHZsFCBruJTLVpynsJtQhxUfynS7QROu5Wd3juB7KYYluAwHwrYQj
	 Wm5PzDDH9Na2VrpSt2TkPboL81aNmvUVy87hhGRyHUrOVq3wKJONTWCRfPoJKrlHouw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040363;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:References:Content-Type:Cc:
	 X-Original-From:Content-Transfer-Encoding:From:Message-Id:
	 Mime-Version:X-Mailer:Date:X-Lms-Return-Path:To:Subject;
	bh=QmlDeJHdEa5mZGb8XZ5GEuPU0zLecJVND29RtTQ/PHQ=;
	b=jA+/RowX8Az3lsxPoP0ZmL+yZrUEtQFz3fFKGQXRwOOvL7DxeVpJGdXv5fOCfIKmReVv
	 uJ4HK7jtXJ4dEbN04jjYOfp9VX2aN7lfbp9VBo8SDpOmaQAqn0IY3SHl62/mPmwJD0x9J
	 bofFxQTykkK0w5otfuVu6R0ObB2LNQicRKpQ+18RVPxLBvAQHSxTdTyLd5X0sLRTR/0/s
	 ZjIodtxqyEPX0pvPBzjwNIf/STXTATPpyzLJEfcMLPgHD4a0lM4U+867B/M8UwU6NGWH1
	 brxBML57giJM8xvBzjkGLBa8e7KytI58Fmpiq8jDIIDP15mjjA0On/axI+pKKvkSPLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=SVrzeFAn;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE833606A333
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE833606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=SVrzeFAn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796040353; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=QmlDeJHdEa5mZGb8XZ5GEuPU0zLecJVND29RtTQ/PHQ=;
 b=SVrzeFAndV71mfO7cOJyj85p3m5sky7RSQ+q/TuhyRjySosSM6RRbhHQAbVABdMM0kXUxa
 cKigutmiA+lhungMlHL7+zt2OH8rKLKeeb2uWT5M8LYBvlYCIkd/c+aM3zDLzzFPBqCoH0
 mMu80xyXbK2OQ4LJ5YVO3kznmGjIbkYNQwpisrdPSwr3e6xl8JQ2Ef6sewvGu6MersKqzT
 txelemnLiBh5LFqvNSrDDdwrWr9OdH0Uh8ZkMXaGLGJAinRd0lesLpGDMTli+bAnAMGi8n
 XCXsoAmU36bwW8/CR6PJ5RwIDlrs4mCFlUTtZuPlR35AQrp2H/M8CHWzxKaVCg==
In-Reply-To: <cover.1796039668.git.zhouchuyi@bytedance.com>
References: <cover.1796039668.git.zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: <linux-kernel@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Message-Id: <ccdf18901e44c405ff5f42475dd901688ecf6f17.1796039668.git.zhouchuyi@bytedance.com>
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
Date: Mon, 30 Nov 2026 20:04:50 +0800
X-Lms-Return-Path: <lba+26b0d669f+44f2b6+vger.kernel.org+zhouchuyi@bytedance.com>
To: <longman@redhat.com>, <tj@kernel.org>, <hannes@cmpxchg.org>, 
	<mkoutny@suse.com>, <ridong.chen@linux.dev>
Subject: [PATCH v2 3/4] cgroup/cpuset: Drop cpusets_overlap()

cpuset1_generate_sched_domains() is the only caller of cpusets_overlap().
Call cpumask_intersects() directly on the two effective CPU masks and
remove the wrapper from the shared cpuset header.

Suggested-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 kernel/cgroup/cpuset-internal.h | 9 ---------
 kernel/cgroup/cpuset-v1.c       | 3 ++-
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
index 5c80f2798825..b1c8f8fc2edf 100644
--- a/kernel/cgroup/cpuset-internal.h
+++ b/kernel/cgroup/cpuset-internal.h
@@ -257,15 +257,6 @@ static inline int is_spread_slab(const struct cpuset *cs)
 	return test_bit(CS_SPREAD_SLAB, &cs->flags);
 }
 
-/*
- * Helper routine for cpuset1_generate_sched_domains().
- * Do cpusets a, b have overlapping effective cpus_allowed masks?
- */
-static inline int cpusets_overlap(struct cpuset *a, struct cpuset *b)
-{
-	return cpumask_intersects(a->effective_cpus, b->effective_cpus);
-}
-
 static inline int nr_cpusets(void)
 {
 	/* jump label reference count + the top-level cpuset */
diff --git a/kernel/cgroup/cpuset-v1.c b/kernel/cgroup/cpuset-v1.c
index 7c7f2887dfaf..e64bbf181faf 100644
--- a/kernel/cgroup/cpuset-v1.c
+++ b/kernel/cgroup/cpuset-v1.c
@@ -756,7 +756,8 @@ int cpuset1_generate_sched_domains(cpumask_var_t **domains,
 	/* Merge overlapping cpusets */
 	for (i = 0; i < csn; i++) {
 		for (j = i + 1; j < csn; j++) {
-			if (cpusets_overlap(csa[i], csa[j]))
+			if (cpumask_intersects(csa[i]->effective_cpus,
+					       csa[j]->effective_cpus))
 				uf_union(&csa[i]->node, &csa[j]->node);
 		}
 	}
-- 
2.20.1
