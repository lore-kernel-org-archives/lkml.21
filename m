Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071144;
	b=Za42yvvGd3Cug40cnNniRby5+30AhWG+Tb7agDTHY7T9AP9BdsduUpUwkeoPIcnOREkK
	 PysnzxgDOcfM6QT7BUVfZAWzAvsBrMY6TociP0oqWmF9I/sP880WbnstCKiUzKs7rgqCj
	 afZW6leN1FYIE9T+YsJVN8VVSg1u8Sbei1HqYjv+jkqTLjxSyorTMWp7bv1twKkEQY3Qy
	 2vH62lUDsH2TB1gYruhj8APn91rDJW2d2+yQsNx/gP/ZhiLVfS6rDemTfzPysNFzYlezT
	 Se4NysWylqVY/tmXmQGDwHcFrfOlO2Ipt8uTK8omJUdeueZxuRlKq5IjdbvUcQs/RdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071144;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ngUx6P6LDX6U+wBAFY1Tah7JyFDoPUhSm+H1rLyaSpk=;
	b=VnqOMOTmS8Fdjt9Udwb8gN27Eync9VQTCCTj69biP+qLOcmnnUukL20JoCpY8mOFCLbG
	 QPIszdCEKmNA9reFXCnrA3dOh1bUmDzu+EbJRa4gIBs7uaQzZTDmvKpGyW4NGJfunyfx3
	 mAPFZecgicnE6Ud4eb/ykGSO9qiY/zHH+/uEEPbhnnsRa0LqHkuSoNnOfjQ7dKqK6FXBV
	 t+HKORhOeYoIxuys6qSn2OAj4Ze6cZoOFfqAX764o/hppl3eW0DKCMUIp5ZOApc561Zp8
	 0rbKGDC4u7nEBwJ44TiTjS8l8KnOKu/vWK3zyImhtkWFKBkovz4GXwx+ACjzZzcRRyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KFcSQr7g;
	arc=none smtp.remote-ip=91.218.175.61
Received: from mta0.migadu.com (out-61.mta0.migadu.com [91.218.175.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAECE606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAECE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KFcSQr7g
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+SgMfZA8nhBzU5nfyYSYWe45C4R+pp41j92Qfnkcw9U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071141; v=1; x=1797675941;
 b=KFcSQr7g41uRZfFzDDS4pMRCYu+MYp+x2GH9dy+PVNNyoVNpJXurxVuDOvmnKYeMBwqAJojo
 rNtXI7UgdHTgqRosP5sqRS0ox070Uk3GK8U86a8aHYY9UFXgjHhvqwm7B0holk5j5mb8K0kAGah
 mQvADzdDZGDcx38Xz4RFYjHc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c1a52f8f364ced8c;
	Sat, 12 Dec 2026 10:25:26 +0000
X-Mizu-Trace-ID: c1a52f8f364ced8c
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
Subject: [PATCH v10 12/14] cpuset: introduce local_partition_update()
Date: Sat, 12 Dec 2026 18:23:39 +0800
Message-Id: <20261212102341.44275-13-ridong.chen@linux.dev>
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

Introduce local_partition_update() to replace the partcmd_update
handling of update_parent_effective_cpumask(). It is used in the next
patch.

local_partition_update() validates the new effective exclusive CPUs,
computed by the caller, with validate_local_partition(), the same
checks as for a new partition, then:

 - if the validation fails, a valid partition is invalidated with
   partition_disable() and its load balance flag is updated, while an
   invalid partition only has its error code updated. The error code
   is kept if the parent is not a valid partition root, e.g. for a
   remote partition invalidated by hotplug, as the cpuset can't become
   a valid local partition anyway.
 - if the validation passes, an invalid partition becomes valid again
   with partition_enable(), and a valid partition has its CPUs updated
   with partition_update(). The tasks and siblings are only updated
   if the effective_cpus of the parent is changed.

An invalid partition owns no CPU, so tmp->delmask is cleared for it.
Otherwise the housekeeping check would count its CPUs as released and
skip the check for the remaining housekeeping CPUs, as the old
partcmd_update path did not pass a delmask for an invalid partition
either.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 61 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 6b7adf4e7364..5c3e74bd73fa 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2099,6 +2099,67 @@ static int local_partition_enable(struct cpuset *cs,
 	return 0;
 }
 
+/**
+ * local_partition_update - Update local partition configuration
+ * @cs: Target cpuset to update
+ * @xcpus: New exclusive CPUs mask for the partition (NULL to keep current)
+ * @excpus: New effective exclusive CPU mask
+ * @tmp: Temporary mask storage for intermediate calculations
+ *
+ * Validate the new CPUs, then invalidate, revive or update the partition.
+ *
+ * Return: Partition error code (PERR_NONE indicates success)
+ */
+static int __maybe_unused
+local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
+		       struct cpumask *excpus, struct tmpmasks *tmp)
+{
+	struct cpuset *parent = parent_cs(cs);
+	int part_error = PERR_NONE;	/* Partition error? */
+	int old_prs, new_prs;
+
+	lockdep_assert_cpuset_lock_held();
+	/* For local partition only */
+	if (WARN_ON_ONCE(is_remote_partition(cs) || cs_is_member(cs)))
+		return PERR_NONE;
+
+	old_prs = cs->partition_root_state;
+	/* An invalid partition is validated with its valid state */
+	new_prs = old_prs < 0 ? -old_prs : old_prs;
+	cpumask_andnot(tmp->addmask, excpus, cs->effective_xcpus);
+	/* An invalid partition owns no CPU to give back */
+	if (is_partition_valid(cs))
+		cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
+	else
+		cpumask_clear(tmp->delmask);
+	part_error = validate_local_partition(cs, new_prs, excpus, tmp->delmask);
+	if (part_error) {
+		/*
+		 * An invalid partition only updates its error code, and
+		 * keeps it if the parent is not a valid partition root.
+		 */
+		if (is_partition_valid(cs)) {
+			partition_disable(cs, -new_prs, part_error, tmp);
+			update_partition_sd_lb(cs, old_prs);
+		} else if (is_partition_valid(parent)) {
+			WRITE_ONCE(cs->prs_err, part_error);
+		}
+		return part_error;
+	}
+
+	/* Revive an invalid partition, or update the CPUs of a valid one */
+	if (is_partition_invalid(cs)) {
+		partition_enable(cs, parent, new_prs, excpus);
+		update_partition_sd_lb(cs, old_prs);
+	} else if (!partition_update(cs, new_prs, xcpus, excpus, tmp)) {
+		return PERR_NONE;
+	}
+
+	cpuset_update_tasks_cpumask(parent, tmp->addmask);
+	update_sibling_cpumasks(parent, cs, tmp);
+	return PERR_NONE;
+}
+
 /**
  * update_parent_effective_cpumask - update effective_cpus mask of parent cpuset
  * @cs:      The cpuset that requests change in partition root state
-- 
2.34.1

