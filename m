Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906452;
	b=DDVuCDaS7c6fZ/78xSsb3VoxYflcLe2FVRfldxRVHVqUZjCq16OKAFmWSIf3viZ9MYFO
	 XG9kVB6x1E/Fz4qkld4my1ZUiRhPrsbbot+udbJndONHzIDWalfbr85uUNqfnX7pNCv4u
	 N+qZs00bEYs2cnlyKoPaY41ZI4qIN2Fqfe20mz2esNEkvXEkZUghXWtIQfQw4rBtgXC3E
	 XTHIN71YqJ+ADaAXUDAtcFx/9by6KHEhcczWJjNXBpvtFYPiDmwHBzzbfSJ1OzcQa6+Gf
	 KFGAXJRuaKFSGLbnAx6q7CnWs1lCUR/yIkYHOq+/otj9u8D8h0mpIUfzLXK8ek+nqSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906452;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:X-Original-From:
	 X-Lms-Return-Path:From:Date:Message-Id:Mime-Version:X-Mailer:
	 Content-Type:To:Cc:References:Subject:Content-Transfer-Encoding;
	bh=ZooqGvBDWB6a1qDchHIVzVwVWfRyZPhKnaoU9W4b/oo=;
	b=M6Ks9yZaUXHBZkDaaP0jbYLjWptQ9hDsA0zuYlsCzHZOnfx9wJnDw3bLJ6m5VmWk0AFA
	 zGUx4xJ+oW/Nxnz7I/ZwlaYj1F1o6hnvmKF0QywelFjTNtGA2wlDU8wN9ubvPumsQdKsg
	 rzf7AmK3Kq9LfMRQgCxPSp31iw2yrL/aeOJFz0buUjXyWKTOuZsQ2QW3cIjTBofb2cb+D
	 +bWt8V2UHC2CuvWd7tc+lJSyFFTGQhasCQyMlpginjHbjFHzsF9OXQmaXrAcxjn7kxrwn
	 /v4h9zu0rU18kkPzQqC9A5P6H8yxUIX6/1DYJ5QCYmhhRzBSS/seT/Cj5/BDEbX/unw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=UpGhbEGF;
	arc=none smtp.remote-ip=209.127.231.113
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D730606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D730606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=UpGhbEGF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796906446; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ZooqGvBDWB6a1qDchHIVzVwVWfRyZPhKnaoU9W4b/oo=;
 b=UpGhbEGFquctY7e98OA7xgWnucnNO0Ud9jMNHJ7vnyVmqoTatSlM8LZ5caAnFckj96cecs
 xnTVpppLWtWGv1U0g2W1oU2DqpyuXHn5IcmN7wDtlnQNtBglVTOmwMfCTrTFvAgGXQgh0I
 rdSXPRbotHVpI4xVttDbbhSN131ozT20GrutrQ5v43KDujhtAt60ijsODOxtne57i+NPW0
 hqrLHi1kWh8NK+CdcCTAKWO66AuaURQpVkhA0aJktQ94RoaEAN637V+5BvUlI7/6o/k/R4
 bQNnkkXELGioqeMlHIKfcM4SVe9L3rilX0BVuqynIXz/nrHQ/4XAgFpQoT684Q==
In-Reply-To: <cover.1796886868.git.zhouchuyi@bytedance.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b1a9dcc+8b9c36+vger.kernel.org+zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Date: Thu, 10 Dec 2026 20:39:41 +0800
Message-Id: <54d010a3af6a82e116592f3805c5860f694ae1ef.1796886868.git.zhouchuyi@bytedance.com>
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
To: <longman@redhat.com>, <tj@kernel.org>, <hannes@cmpxchg.org>, 
	<mkoutny@suse.com>, <ridong.chen@linux.dev>
Cc: <linux-kernel@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>
References: <cover.1796886868.git.zhouchuyi@bytedance.com>
Subject: [PATCH v2 2/2] cgroup/cpuset: Skip v2 sibling checks with an empty exclusive CPU mask
Content-Transfer-Encoding: 7bit

siblings_excl_conflict() skips the v2 sibling walk only for members
whose exclusive CPU mask stays empty. It still walks the siblings when
a partition root has no explicit exclusive CPUs or a cpuset clears its
exclusive mask.

An empty exclusive CPU mask cannot intersect a sibling's exclusive CPUs
or contain a sibling's nonempty allowed CPU mask. Skip the walk whenever
the proposed exclusive CPU mask is empty.

For partition roots, compute_trialcs_excpus() still accounts for CPUs
held by siblings when computing the effective exclusive CPU mask.

Suggested-by: Ridong Chen <ridong.chen@linux.dev>
Link: https://lore.kernel.org/r/825c0c94-8565-4c4c-82c7-9c0f5872e6a9@linux.dev
Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 kernel/cgroup/cpuset.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 8dd92b2be967..60fb72efd8f3 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -726,16 +726,14 @@ static bool siblings_excl_conflict(struct cpuset *cur, struct cpuset *trial)
 	if (!cpuset_v2())
 		return cpuset1_siblings_excl_conflict(cur, trial);
 
-	xcpus_changed = !cpumask_equal(cur->exclusive_cpus, trial->exclusive_cpus);
-
 	/*
-	 * On v2 an unchanged, empty exclusive CPU mask cannot conflict with
+	 * On v2 an empty exclusive CPU mask cannot conflict with
 	 * a sibling's CPU masks. Only the top cpuset is memory-exclusive.
 	 */
-	if (cs_is_member(cur) && !xcpus_changed &&
-	    cpumask_empty(trial->exclusive_cpus))
+	if (cpumask_empty(trial->exclusive_cpus))
 		return false;
 
+	xcpus_changed = !cpumask_equal(cur->exclusive_cpus, trial->exclusive_cpus);
 	cpuset_for_each_child(sibling, css, parent_cs(cur)) {
 		if (sibling == cur)
 			continue;
-- 
2.20.1
