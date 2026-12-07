Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612783;
	b=XjUESicgpbWflr9UEDrKMe5DEkmbnl7StAEfidzU4S1byURPEONe+GFIAdC4JF1IK5a7
	 BV2/BfXDAIgYEd7BXCSI6kKXedcWtzS/5+ysYmLFyptG6uJ37QuTKl6lO6I7/5E+2b9Ry
	 fsj5ex+UVrhBY1SSwCOtSWyxksGQAswMuzlHZ15BMHpM2ompRoxoLpQIzuUG5GuSaQZ1O
	 bURMWv84fS594B+qjH2/IPnd+vm3RkjAkH1MHtALRh6Cuz9hnlI9BBIaYp97KhjqIOBui
	 v3guXL6oGZbWJk1hDeRWjP2XtrZoyv/l331QZ3cNsQQlB/7QPymR1PMAu3hNH++YT6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612783;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=80OuRml0lKF9Lx3IuWmkr7ttITUWfLOHfV0ailoBEa4=;
	b=S6aXMBpxikqRae5sMBPQ/NIKs3haQQeuN3orCUzwhUiiaMI1S7SHhk3VF047vTvwXbev
	 rvvRohvqnnGRchoMGEfJgq/FcRJud2IIfs/r8sTs8sdOHXauRVIgOfpSiO5O9qw+/vUtG
	 sDLsmpF1bBwSBLMQRf32U1VI6IDu9XF/tmBca9SUXQLUEjRqIJueaty5U3aFtkE3zJLos
	 QkxcPPN4KyigiFGkC4i7EYgSTktimJM2GgrDbP1RUx8PN3sp4E1/mfglw2zpG3Y4Ejpma
	 VZZkb/0U5uAJReBCKPC2ppUaaHV1W3jA5Muawt9qSWhw5T0Y9+usbKD/gmxYZh37FeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kVq2qNwo;
	arc=none smtp.remote-ip=95.215.58.146
Received: from mta1.migadu.com (out-146.mta1.migadu.com [95.215.58.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21AC606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21AC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kVq2qNwo
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TuTII3hK2THrxyqAgXAzoyHSh+zVlBIqek+RDBTFuwg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612781; v=1; x=1797217581;
 b=kVq2qNwoD4y5ZVc7KnxvTe0n1dddGlw2GtCDNKAuZQEhGdH9THCGDWWQIJYqi2LA1iSLumIo
 kMQmfRfCrsL0bUowwVlapXn9vMrKu253XDbG8Nwbey+OgoneSpkNqLx3RjsvTYHf2KCAEsTeThh
 Fnk8IBJHfaPnv1x39Rcwpsdw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 341f8fa84253f4b5;
	Mon, 07 Dec 2026 03:06:20 +0000
X-Mizu-Trace-ID: 341f8fa84253f4b5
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
Subject: [PATCH v7 09/13] cpuset: use partition_disable() for local partition disablement
Date: Mon,  7 Dec 2026 11:05:05 +0800
Message-Id: <20261207030509.3673785-10-ridong.chen@linux.dev>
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

Replace the partcmd_disable handling of update_parent_effective_cpumask()
with partition_disable(), the same as for remote partition disablement.
partition_disable() gives the CPUs of a valid partition back to its
parent and propagates the change of the parent's effective_cpus to
the tasks and the other children of the parent.

An invalid partition has already given back its CPUs, so
update_prstate() only calls partition_disable() for a valid partition
and keeps setting the state of an invalid one itself.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
---
 kernel/cgroup/cpuset.c | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index f019fe257233..84dbf852790c 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2204,18 +2204,7 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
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
@@ -3236,13 +3225,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	}
 
 	if (disable_partition) {
-		if (is_remote_partition(cs))
+		if (is_partition_valid(cs))
 			partition_disable(cs, err ? -new_prs : new_prs, err,
 					  &tmpmask);
-		else
-			update_parent_effective_cpumask(cs, partcmd_disable,
-							NULL, &tmpmask);
-
 		/*
 		 * Invalidation of child partitions will be done in
 		 * update_cpumasks_hier() below.
-- 
2.34.1

