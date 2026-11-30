Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040339;
	b=zpN7vvYi0BBa3lIJJBfWANf7cvpRRfOBejStNM8t1cfkqzC2xXtz0KecPbxyYkWtK0RK
	 DgoYpuDYp3qbTyPttzF5EUMKoc1yeZv9ZhbXY2AyluBcbVxLcSgECkT1aTfL0pkQfbeu0
	 dkHcZWbe+bdg1Z5CTs1OrNmfpeBUxqKMasrc/lvV+JjGjLGn7/Vdg4Yb+XY7nrmuoAScl
	 bntTM1meVe6hsPSSOmM0Zsc3MWVmFuxxpz6q0J1F/y7pV2/D+j4UQV0D3z/jo2z/Wu0zi
	 wGDLtgxDee/jBNV2YHYk9T+nrbfs01y65AU3Y+NjvfRZqS3KICysYamwLt8SSOc5NWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040339;
	h=DMARC-Filter:DKIM-Signature:Date:Message-Id:Mime-Version:Cc:
	 In-Reply-To:X-Lms-Return-Path:X-Original-From:X-Mailer:To:From:
	 Subject:Content-Transfer-Encoding:References:Content-Type;
	bh=ksN4rYy3UATG5RtXWNhyImKxvH9L3B4WEgo31VZGxdg=;
	b=NpkcdhV1prz3KWtPvZzFHPANVNb2SxKYdm+o0vPrWVkudS35euYKkcfhS/O/X0t7m7sM
	 KE8c/9inAAFqddZn0eIgl/rYxBVMtE9LWRCdvLSPECk77Q1NoKdpfPeHI3mi54U6RbpUd
	 Nar7jj7zE5oQJm1gd7qrKDi2CVh4MpnJjS2zoRpsDAEmMtm+a/12a2VeoObVF7kSAGrSd
	 YdTqlrKIn2/8S1bqObIVhAyqRsg4JpAPflio8O/jNm41QVIYGmg69O8L+0o/JGZFSn8EQ
	 C5Mfs9pbt2pO0l8ArQA5uf308mHt/qq5JLx1ZNCmGOQjEOZXrJZNZM0BtWASCxJMEcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=fwcpjuIh;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E814D606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E814D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=fwcpjuIh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796040334; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ksN4rYy3UATG5RtXWNhyImKxvH9L3B4WEgo31VZGxdg=;
 b=fwcpjuIhS9c49nfu7aNRDww5drGm2+tLJxB47nEdfQwVUz5uWDeAnAlSUazgBxk+msWZXb
 2Bjvq+p+NFqX0id7PZmsL9KeTi0Z/AQcU60QqGDVQ+WIRZG036Q2o4Ch1xm8FjKbrMjr2n
 SAxRfxLGBiGv90WHEBAjqGm2stSPOEMPSRbpDa5avc4VUxm2VPQV8S3dtwrYahaqjh5QN7
 OFqcECEQbvyqkeESiS3LYMR4BZCe0+q7c8oWQ8ZHU6eZN5gMLWY6cYWfuwr9KziYSIipYL
 fjl9zvqlMATXVF3dj9H77owMC+TjS9xHn6hnPrxWjtIf5VK2S+LwM09uwNPBYg==
Date: Mon, 30 Nov 2026 20:04:48 +0800
Message-Id: <5033dad1379435bbc1aa1610245df178b264a278.1796039668.git.zhouchuyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Cc: <linux-kernel@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>
In-Reply-To: <cover.1796039668.git.zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b0d668c+3b8f16+vger.kernel.org+zhouchuyi@bytedance.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1
To: <longman@redhat.com>, <tj@kernel.org>, <hannes@cmpxchg.org>, 
	<mkoutny@suse.com>, <ridong.chen@linux.dev>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: [PATCH v2 1/4] cgroup/cpuset: Skip the sched domain attribute allocation on v2
Content-Transfer-Encoding: 7bit
References: <cover.1796039668.git.zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8

Cgroup v2 cpusets use the default scheduling domain attributes for every
partition. The scheduler treats a NULL attribute pointer as the default
both when matching existing domains and when building new ones.

generate_sched_domains() allocates an attribute array for v2 and fills
each entry with SD_ATTR_INIT, even in the single-partition case.

Return NULL for the v2 attributes. For N > 0 partitions, this saves one
memory allocation and N attribute initializations per rebuild.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
---
 kernel/cgroup/cpuset.c | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 45c6a2c99f20..23348b6b40f6 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -868,7 +868,6 @@ static int generate_sched_domains(cpumask_var_t **domains,
 	struct cpuset **csa;	/* array of all cpuset ptrs */
 	int i, j;		/* indices for partition finding loops */
 	cpumask_var_t *doms;	/* resulting partition; i.e. sched domains */
-	struct sched_domain_attr *dattr;  /* attributes for custom domains */
 	int ndoms = 0;		/* number of sched domains in result */
 	struct cgroup_subsys_state *pos_css;
 
@@ -876,7 +875,6 @@ static int generate_sched_domains(cpumask_var_t **domains,
 		return cpuset1_generate_sched_domains(domains, attributes);
 
 	doms = NULL;
-	dattr = NULL;
 	csa = NULL;
 
 	/* Special case for the 99% of systems with one, full, sched domain */
@@ -927,15 +925,8 @@ static int generate_sched_domains(cpumask_var_t **domains,
 		goto done;
 
 	/*
-	 * The rest of the code, including the scheduler, can deal with
-	 * dattr==NULL case. No need to abort if alloc fails.
-	 */
-	dattr = kmalloc_objs(struct sched_domain_attr, ndoms);
-
-	/*
-	 * Cgroup v2 doesn't support domain attributes, just set all of them
-	 * to SD_ATTR_INIT. Also non-isolating partition root CPUs are a
-	 * subset of HK_TYPE_DOMAIN_BOOT housekeeping CPUs.
+	 * Non-isolating child partition root CPUs are a subset of
+	 * HK_TYPE_DOMAIN_BOOT housekeeping CPUs.
 	 */
 	for (i = 0; i < ndoms; i++) {
 		/*
@@ -947,8 +938,6 @@ static int generate_sched_domains(cpumask_var_t **domains,
 				    housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT));
 		else
 			cpumask_copy(doms[i], csa[i]->effective_cpus);
-		if (dattr)
-			dattr[i] = SD_ATTR_INIT;
 	}
 
 done:
@@ -961,8 +950,12 @@ static int generate_sched_domains(cpumask_var_t **domains,
 	if (doms == NULL)
 		ndoms = 1;
 
+	/*
+	 * Cgroup v2 uses the default domain attributes. The scheduler treats
+	 * a NULL attribute array as SD_ATTR_INIT for every partition.
+	 */
 	*domains    = doms;
-	*attributes = dattr;
+	*attributes = NULL;
 	return ndoms;
 }
 
-- 
2.20.1
