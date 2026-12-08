Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729420;
	b=Qhl0dDzwefl6pQQgySNdHMwFKrsL1FIw6kI1BFYD3Gq5DvubvKIgI0YBNkoDfIIrA7kF
	 4LvLnNSB/hNoGRpXwLWHV5z2AdPTr5jpakBSPCcRd+J+sX18L0tW5h6DFQBffbRtE2T+B
	 CvSVkwIHge48WWjr4B+F3YaTRrtQjqImXcOYqndHSSOkf85FXvCMhNmzR1C8haxl2ibQw
	 5nDQQ18zaHSEe614YxDvXGwe/q/jNKesjeOweUtULaPVz5zkzTyE6993udi5W6nwEptpe
	 fpVSjY4SLUH2gFhMcS2lq+Ftl8eyiy3MF6MQuBkwC+PKL7HUpj9+5XAOE+7l22eOivw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729420;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DRb4S26ISIE8bAiKPyNzCHoibadJ7oT5L710/g2qsG0=;
	b=EPmr+h5gJy48iY66ejfUJL8LcFIWBVt3rgtiIwymIC1vSaJR7KwhgTpfMHiJqKISqkL1
	 3aTs+LvKZS6l67PdvKMaXOeL3e0uK1fvsR5pAVW2zGQIVcQJku1gKfk08Fp3EhDbZ0Idb
	 gHeCgYaMF35xPYzWS9KldUcpa+2QZFhn5YE0vxlPJEmkGlndUWQGJeMEIcOJAVUXJKkL6
	 ejUSO3UEBNc/NG+WFK2UOiZ5RnFRr0ibHwkPjEQ1zaSvRC+H2luDHA9l6rJFmEkioRMAn
	 Y7JzhChvbgS7qo3QylKmsNWoZGnirXXiLOGTLRfR4acPMIJtuSXr3xGlKiYXUwcvv0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oPjmgNbv;
	arc=none smtp.remote-ip=91.218.175.13
Received: from mta0.migadu.com (out-13.mta0.migadu.com [91.218.175.13])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00958606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00958606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oPjmgNbv
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=m80BcvXu6ilzJ5/dC41RBgazDCjwtlDA61t4kawVEuQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796729418; v=1; x=1797334218;
 b=oPjmgNbvkiNFhFeuVHJSZRivkFipd+744XQ0SPcH4zfXPp5gdOjYITPzlWD0EclNDUNopeIM
 T8khLYZhvNPtR2vivl6/XCP/qrvmkzJ4hbelPNN/RpSDyLseF8k9CbjhEEZ+CVV6rtmSfy5s7QD
 57Mff2PCjFEipODgYx8y4Vfg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3321dd3a3fd4bedc;
	Tue, 08 Dec 2026 11:30:16 +0000
X-Mizu-Trace-ID: 3321dd3a3fd4bedc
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
Subject: [PATCH v8 07/14] cpuset: introduce validate_local_partition()
Date: Tue,  8 Dec 2026 19:29:21 +0800
Message-Id: <20261208112928.753766-8-ridong.chen@linux.dev>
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

Add validate_local_partition() to check the requirements of a local
partition in one place, so that local partition enablement and update
can share it:

1. The parent must be a valid partition root, otherwise PERR_INVPARENT
   or PERR_NOTPART is returned.
2. If the effective exclusive CPUs are empty, return PERR_CPUSEMPTY
   if both cpuset.cpus and cpuset.cpus.exclusive are empty, or
   PERR_NOCPUS as the parent has no CPU to give, rather than reporting
   an invalid cpu list. The update path without a new cpumask already
   reported PERR_NOCPUS for this case. The enable path reported
   PERR_INVCPUS, though the cpu list written by the user is not
   invalid.
3. A root partition is not allowed under an isolated parent.
4. validate_partition() for the common checks, including the
   housekeeping conflict and tasks_nocpu_error() checks.

It is marked __maybe_unused until local_partition_enable() starts to
use it in the next patch.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 91e09df4adbb..78f2dc58d3b8 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2007,6 +2007,41 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
 	partition_disable(cs, -prs, cs->prs_err, tmp);
 }
 
+/**
+ * validate_local_partition - Validate for local partition
+ * @cs: Target cpuset to validate
+ * @new_prs: New partition root state to validate
+ * @excpus: New effective exclusive CPUs mask to validate
+ * @delmask: CPUs to be removed from @cs, can be NULL
+ *
+ * Return: PERR_NONE if validation passes, appropriate error code otherwise
+ */
+static enum prs_errcode __maybe_unused
+validate_local_partition(struct cpuset *cs, int new_prs,
+			 struct cpumask *excpus, struct cpumask *delmask)
+{
+	struct cpuset *parent = parent_cs(cs);
+
+	/* The parent must be a partition root */
+	if (!is_partition_valid(parent)) {
+		return is_partition_invalid(parent)
+			? PERR_INVPARENT : PERR_NOTPART;
+	}
+
+	/*
+	 * Report the empty user cpumasks instead of an invalid cpu list,
+	 * otherwise the parent has no CPU to give.
+	 */
+	if (cpumask_empty(excpus))
+		return xcpus_empty(cs) ? PERR_CPUSEMPTY : PERR_NOCPUS;
+
+	/* A root partition is not allowed under an isolated parent */
+	if (new_prs == PRS_ROOT && parent->partition_root_state == PRS_ISOLATED)
+		return PERR_ISOPARENT;
+
+	return validate_partition(cs, parent, new_prs, excpus, delmask);
+}
+
 /**
  * update_parent_effective_cpumask - update effective_cpus mask of parent cpuset
  * @cs:      The cpuset that requests change in partition root state
-- 
2.34.1

