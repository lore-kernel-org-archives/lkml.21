Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612773;
	b=R9zBdiytqi6TX9we0sOqDVjBtU67orEJJKNDccYpbwiX2pupSZ/GtlPHQuXF59Gou5J7
	 b27/sPkQ+FDIFIJyElzA232L00Q3aNyFTrkryILGjD1EV6BQQnlc7FBgT4loJHJzqPAQU
	 cvCi9qJMZmnBCF25fbgzoOu1LOwTNQkXMcAYbpAhxnIC3wy6YRn2KS+oRImHnfoT6vggj
	 FQ/G6dxubcQvt2IKUYsTdekubKFxxHrmP1JGoZQfV9sXrkqxewa7RiQuxXKJk9RZUhLMK
	 4KbId7ptZN66Uo4/5x7LAneRwrj66zEiw9xwAirj/ILNOKPRiXXK37/F7R0U733qiCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612773;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8TjJ4VxyBZBjRyRErEeJjrWRfTlrATm0n2Fd6ONN2I4=;
	b=DefqsK7FKSjnum93iCCOCXBIeL6ZVWAp7cDnLq+w4Wz7KChx60NR9GmIBI2e6Hos3X3j
	 jBCnEgaILGlXRoDVdggVRbGhd+eNoircnPnq0QuQYhjTUIYUz7inkLHrqqP5ws5V6pDbq
	 Sxt0c1hBIOVYFr1iq5tq0XBsGO4S66Y78sR1rpfmZ2sOg9oMWK0dxXbdt2co7gzrkbABW
	 ujMzKeL6Ux6xSdC1aBae1KeSM2e650xpQBlNXw65MCi93Jzv3T05oY4T6lwX/AjTQ9fOW
	 bVGG+FtwpNX9RVuYJJ3SZ5dZxEXYVnixMaiRw8RdQ4wNODhKrPwgOSjTg8adKhAbJ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rUeQ5CnY;
	arc=none smtp.remote-ip=91.218.175.130
Received: from mta0.migadu.com (out-130.mta0.migadu.com [91.218.175.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B395606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B395606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rUeQ5CnY
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8UWChPlhey2pYiEG7rHt2DksNt81gK8kpILbwfPvg50=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612770; v=1; x=1797217570;
 b=rUeQ5CnYT7n1A7jNM23KNeTFw2E13q1jvjCULGEfotcsnY3hxKjjo20EQ3aq+qUyV5jXFNxG
 RgqaKqArHw2GCdLtOIBEhJ54smnok9l8UkhSXKjrGVdPlLufszqvyFL6RV2SmhRndnjclkHHgyF
 myjyHPOSqmuNElodsiIik1Gc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1bc7545ac060abde;
	Mon, 07 Dec 2026 03:06:10 +0000
X-Mizu-Trace-ID: 1bc7545ac060abde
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
Subject: [PATCH v7 07/13] cpuset: introduce validate_local_partition()
Date: Mon,  7 Dec 2026 11:05:03 +0800
Message-Id: <20261207030509.3673785-8-ridong.chen@linux.dev>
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

Add validate_local_partition() to check the requirements of a local
partition in one place, so that local partition enablement and update
can share it:

1. The parent must be a valid partition root, otherwise PERR_INVPARENT
   or PERR_NOTPART is returned.
2. If the effective exclusive CPUs are empty, return PERR_CPUSEMPTY
   if both cpuset.cpus and cpuset.cpus.exclusive are empty, or
   PERR_NOCPUS as the parent has no CPU to give, rather than reporting
   an invalid cpu list. The update path already reported PERR_NOCPUS
   for this case. The enable path reported PERR_INVCPUS, though the
   cpu list written by the user is not invalid.
3. A root partition is not allowed under an isolated parent.
4. Optionally, the user exclusive CPUs must not overlap with any
   sibling. A valid partition has passed this check already, so it is
   only needed when an invalid partition is to become valid again.
5. validate_partition() for the common checks, including the
   housekeeping conflict and tasks_nocpu_error() checks.

It is marked __maybe_unused until local_partition_enable() starts to
use it in the next patch.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 63 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 8cc1ab94c423..c13a8c0fe037 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2003,6 +2003,69 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
 	partition_disable(cs, -prs, cs->prs_err, tmp);
 }
 
+static bool is_user_xcpus_exclusive(struct cpuset *cs)
+{
+	struct cpuset *parent = parent_cs(cs);
+	struct cgroup_subsys_state *css;
+	struct cpuset *child;
+	bool exclusive = true;
+
+	rcu_read_lock();
+	cpuset_for_each_child(child, css, parent) {
+		if (child == cs)
+			continue;
+		if (!cpusets_are_exclusive(cs, child)) {
+			exclusive = false;
+			break;
+		}
+	}
+	rcu_read_unlock();
+	return exclusive;
+}
+
+/**
+ * validate_local_partition - Validate for local partition
+ * @cs: Target cpuset to validate
+ * @new_prs: New partition root state to validate
+ * @excpus: New effective exclusive CPUs mask to validate
+ * @excl_check: Flag to enable exclusive CPUs ownership validation
+ * @delmask: CPUs to be removed from @cs, can be NULL
+ *
+ * Return: PERR_NONE if validation passes, appropriate error code otherwise
+ *
+ * Important: The caller must ensure that @cs's cpu mask is updated before
+ * invoking this function when exclusive CPU validation is required.
+ */
+static enum prs_errcode __maybe_unused
+validate_local_partition(struct cpuset *cs, int new_prs,
+			 struct cpumask *excpus, bool excl_check,
+			 struct cpumask *delmask)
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
+	if (excl_check && !is_user_xcpus_exclusive(cs))
+		return PERR_NOTEXCL;
+
+	return validate_partition(cs, parent, new_prs, excpus, delmask);
+}
+
 /**
  * update_parent_effective_cpumask - update effective_cpus mask of parent cpuset
  * @cs:      The cpuset that requests change in partition root state
-- 
2.34.1

