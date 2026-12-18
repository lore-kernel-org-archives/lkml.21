Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614210;
	b=iqckTq4q/QtVb/ouGRbccLfXjxbizH6W7f3jcbdhs80+Zd4YG2PJkOi/VFVh+v/jPEXj
	 qa4gyoyGrZxj5LjjTvusyD9jYlJOb6Zzd+lJC0DKzbOWWj2+4lSzJUFujAT3lEyPRFzGz
	 QyXnSt3Y0aErqZ589FUSHNBrk6SHtWh6WiXGgsxJSG0G9qYmqHxNMAMhlxTYtelY/lY9Z
	 ILlykSUL/FBTSozj7z7naJlkfJROoItQDuCF9AgnDw3ldp3MxjFlAm5yRNMdTGdwKOjtl
	 FRxSRA8T+k8OM86xqwwH6XuakQydAuNvzD85guAX4JEKdZ1cQIXBkejopU7T9Wv5D1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614210;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1tY+LDIE16kfcIhiCAYc98b8Fed88Gn/q4gOQk2bSaE=;
	b=miATEVuAEkJKjVmO97VzaaWy6z2+9SLx7BP46zwz755DVr/7j6Y3PnqWa6ixCGdDcW4I
	 ZpbhfATCMuFlERE1SQ3jSHbHtPBi0TGTDgDPoPjBSiilju2c1sN07LNAZs8EOwBIYCecr
	 IO4fXTcXm9jB58yEbekMRqHycrakPet9E9YZAFgR4nQiHv9A8dD6w0BM7pFTSuojYnHnC
	 JrD/kclRW31iFTCVjYbK1t02OGGhuMcfUfgd8P8GWYQr+y8AOpOsliXcnwH7HLVUm7HhL
	 4JYQs2xBi2zWc3bo1rqxatPh9QZAm/o/Am9VAPE1VvLftbZd45fopDBF46WRdZO7kmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=hX3fEpby;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADB2606A6B7
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ADB2606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=hX3fEpby
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614208;
	bh=1tY+LDIE16kfcIhiCAYc98b8Fed88Gn/q4gOQk2bSaE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hX3fEpbyIPw6aqMQUJgC+diQtp732OJG30brswALyF55wEOrhGSyBQQ+fmZn7K62g
	 7v7HoYVu2nxqAPFNHwzSJpMgbVrmFVzhX36QLL02G1gKGOmZgla2vCVNPpLv19sOdN
	 nmrB1zW4tv3+WUPCTIrwHcVBz2aIDOmGKr3YUikfASFMGdZtTrLybdk66IFWS45A3v
	 kP8xZP12loSEw8Q4XpBLfQ5TrfMSeeRJck4iwK12ck3kN4tPpzSAY8+nfBcKI5YWxb
	 1c30P6yaeAWAnG6KzfFLKGyM26R0xavcfKCxyksC5tSQZGvo+VLra/fELtItkdHDc5
	 lEsuNtD2tCEKw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ8032XSzhv4;
	Fri, 18 Dec 2026 12:16:48 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 22/51] sched/deadline: Use HK_TYPE_DOMAIN_BOOT for the isolated CPUs of a rebuild
Date: Fri, 18 Dec 2026 12:16:14 -0500
Message-ID: <b5fd326d1a35eda28a23eca6dca6778057ab3a8c.1797611986.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

At a rebuild of the sched domains, dl_get_task_effective_cpus()
assumes that every CPU outside HK_TYPE_DOMAIN is in the default root
domain. The rebuild counts the bandwidth of each deadline task again,
and dl_get_task_effective_cpus() gives the CPUs whose root domain
counts it. A task whose mask holds no HK_TYPE_DOMAIN CPU is counted on
the first active CPU outside HK_TYPE_DOMAIN. Any other task gets the
CPUs of its cpuset. Commit 318e18ed22e8 ("sched/deadline: Walk up
cpuset hierarchy to decide root domain when hot-unplug") added this
rule.

Commit ca174c705db5 ("cgroup/cpuset: Call rebuild_sched_domains()
directly in hotplug") broke this assumption. Before it, commit
03ff73510169 ("cpuset: Update HK_TYPE_DOMAIN cpumask from cpuset") had
made HK_TYPE_DOMAIN also leave out the CPUs of isolated cpuset
partitions. These CPUs are in the default root domain too, and cpuset
updated HK_TYPE_DOMAIN before the rebuild. The hotplug commit then
moved the rebuild before that update. It switched generate_sched_domains()
to HK_TYPE_DOMAIN_BOOT, and missed dl_get_task_effective_cpus().

So during the rebuild, a CPU that just left an isolated partition is
already in a new root domain, but still looks isolated. A deadline task
allowed only on such CPUs can be counted on a CPU that is still
isolated, in the default root domain. The root domain that runs the
task would admit deadline tasks beyond its capacity, and they would
miss their deadlines. The default root domain would refuse with EBUSY
a task that fits. One isolated partition is enough, with no boot
option.

Fix this by using HK_TYPE_DOMAIN_BOOT here too. It leaves out only the
CPUs isolated at boot, which are always in the default root domain. A
task of an isolated partition then gets the CPUs of its cpuset, which
are in the default root domain as well.

Found by reading.

The CPUs isolated at boot can all be offline while an isolated
partition keeps the default root domain active. A task allowed only on
CPUs isolated at boot then gets the active CPUs of the default root
domain. With HK_TYPE_DOMAIN_BOOT alone, it would get no CPU, and
dl_add_task_root_domain() would hit its BUG_ON(). HK_TYPE_DOMAIN gave
it the CPUs of the isolated partition.

Fixes: ca174c705db5 ("cgroup/cpuset: Call rebuild_sched_domains() directly in hotplug")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 045c8b643405..e92c4e016466 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3976,14 +3976,29 @@ static void dl_get_task_effective_cpus(struct task_struct *p, struct cpumask *cp
 {
 	const struct cpumask *hk_msk;
 
-	hk_msk = housekeeping_cpumask(HK_TYPE_DOMAIN);
-	if (housekeeping_enabled(HK_TYPE_DOMAIN)) {
+	/*
+	 * Use the CPUs isolated at boot, not HK_TYPE_DOMAIN. HK_TYPE_DOMAIN
+	 * also leaves out the CPUs of isolated partitions, and cpuset
+	 * updates it after the rebuild. During the rebuild, a CPU that just
+	 * left such a partition is already in a new root domain, but still
+	 * outside HK_TYPE_DOMAIN.
+	 */
+	hk_msk = housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT);
+	if (housekeeping_enabled(HK_TYPE_DOMAIN_BOOT)) {
 		if (!cpumask_intersects(p->cpus_ptr, hk_msk)) {
 			/*
 			 * CPUs isolated by isolcpu="domain" always belong to
 			 * def_root_domain.
 			 */
 			cpumask_andnot(cpus, cpu_active_mask, hk_msk);
+			/*
+			 * These CPUs can all be offline while an isolated
+			 * partition keeps def_root_domain active. Take the
+			 * active CPUs of def_root_domain then.
+			 */
+			if (cpumask_empty(cpus))
+				cpumask_and(cpus, cpu_active_mask,
+					    def_root_domain.span);
 			return;
 		}
 	}
-- 
2.47.3

