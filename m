Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071068;
	b=qOd+zse0GE9TpRx9xF40RUihoa932SeA2Wt5OLTDpHYWQfSqeN8LT7ATEeSOyeHDafkF
	 74BIm2wq+qrBNIO8oS3Nsnm9eQOhNfXASC9Fv1Wvpogftrd/M9BXRXx8Fo/Lo2NBkhftF
	 MAPmDIx3ZpQs5d/Vj5hte2hzc7ZaJLO+tEflgj5Ou+Sy1ATEcb0LDyvLh7HRuGVK8i+1d
	 gqpZ0hMFIqjFl5UD6awMg2k6VFbuCleDaTEWJOnBzkHd7e/2nIdeHGpmh2TSHTQI/JEfE
	 xEgOsJAIElM/7uaktKQZQ7ZRy5K72jGfsqEN5aUnDI0YdMu656+NWosejxbIismDQLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071068;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YJec4Fz6mGVKLjQJuA+n9aNx2baNNzz/mW8+BeGQLAI=;
	b=dJpDbJRZh7+K3pbsEijXh3B+azQHV2J/vDPre5j70XFMhdrBCf4lnOFg7OCwwAbD8xVS
	 k7/wfoJQIsb41A23IrUeLgRLr1Hggy1zVgqwCq+E+HcWL0xbBP1eS7EU7QJWntd2XuiVs
	 RNgNYt12Ytj3iLaqHIxCP7eX8hg7zZ7yPUGnyVzbMyJtUARGXFnqD1gRBcJnVt+CodnpF
	 9XAcY8KU2XlJGT/fyKzR41PmUEQtd/SZpfLx/rp/AtAsXS7WfydNbZIRzk+JNgXAgZD+0
	 eJ+PGcPzBxy0KZB3p6klm/ckIz0t3B40Mp7FUIySP35teEW4mQ0LNKPiMnguWvE3H8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UmIcyqjr;
	arc=none smtp.remote-ip=95.215.58.27
Received: from mta1.migadu.com (out-27.mta1.migadu.com [95.215.58.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC03F606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC03F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UmIcyqjr
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ci1Eic73cy8+JTd08aTh3VQMAunn3blEsKLuQdWHh20=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071065; v=1; x=1797675865;
 b=UmIcyqjrEiZ4J05BBnxMrpsSvZAm2gOsEJoVuObZXpaWQyVqDeb86gp4FGTYiLe5poTiBGSt
 ayV6AM+8A5EcqKylOKLO5X27SB/PdZichI0l3ZAgW1s1tGL8DqRzLWQVq1fgVlaUhP6cNaAdsMT
 EMfimTPc7P1Bd1SPVHGXpcwQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c3fd589ceefe6424;
	Sat, 12 Dec 2026 10:24:25 +0000
X-Mizu-Trace-ID: c3fd589ceefe6424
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
Subject: [PATCH v10 04/14] cpuset: use partition_enable() for remote partition enablement
Date: Sat, 12 Dec 2026 18:23:31 +0800
Message-Id: <20261212102341.44275-5-ridong.chen@linux.dev>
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

Now that the partition_enable() helper is available, replace the
existing implementation for remote partition enablement with this
centralized function to unify the enablement logic.

As partition_enable() also sends the partition change notification,
update_prstate() may notify again at its end. cgroup_file_notify()
rate-limits the notifications, and the one in update_prstate() will be
removed later.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
---
 kernel/cgroup/cpuset.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index dc4a273d4850..5fc666dcd553 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1750,8 +1750,8 @@ static void partition_state_update(struct cpuset *cs, int new_prs,
  * Transitions a cpuset to a partition root, only for v2.
  * It also supports the transition between root and isolated partition.
  */
-static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *parent,
-					    int new_prs, struct cpumask *new_excpus)
+static void partition_enable(struct cpuset *cs, struct cpuset *parent,
+			     int new_prs, struct cpumask *new_excpus)
 {
 	int old_prs = cs->partition_root_state;
 
@@ -1947,14 +1947,7 @@ static int remote_partition_enable(struct cpuset *cs, int new_prs,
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

