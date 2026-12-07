Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612760;
	b=qhsnhf8i6PmDaVLri0xDs7gGj2Vw2DMcO32sbMCYrvdqdDGlTGgz8FQIabz+TFzAG3WQ
	 nXY2sKudA3/VpX5Mu7jVT48hubpL8rJ9waJu9UKvyMSNhaCEUAsiW0J00TbBsYuCDsSuG
	 kH1cRYqoZ9TZY3pa4cYo3iwPCekA8kybAioY/uq77jmocoLqHygcEgDVrFmSZex+g2cOl
	 YS0GA6l5CP/zp1smVxQwjV5bL9Ma5Nm6/+NoqKbQ/zPb52miO2m5xDL20E3I1UiyNTdyH
	 tYS7QeIysjJn68xXBxKzAXfBpoPF33/r3pisVqVS7Kwy9LyAJBT9XeonHrBrB0zo2Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612760;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3UChmoVRppukiC2XR5Ceu4QPYtaWRSubcQyX/pu/nDk=;
	b=aIJFmXIhsuv3q9kegrQpYzMr9Jn/A6j5xloNmDR9xUlDT6VQ84wqp9w5YgGEXhc2E/Sa
	 rhiK9fAKCGH9W1dnlhijGAGGzJzqQwNrW6zaqbKLsDmaJk2+w+0wNRg+NK2ErUfZIWlt9
	 aGRGHiS4mpnAlUWWtNE5ZuI/9ToVjrT70rxN9uOQ/unTvmLOEkS4sbB6QBJoT0lfa76ii
	 4Er19Gx6rjog2SaWWVqLKceDJBLDygWYlN7WA+JtvBdR2YnFFZ/RGCzgDISbAyYwVJjf9
	 Vj2+07mtDnMQfN/KaXxl1F3Si66Iy9BouRkhjxTLf9oyF6fo8+iC+eZNnQ9Z1T0lU5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nemaohU3;
	arc=none smtp.remote-ip=91.218.175.120
Received: from mta0.migadu.com (out-120.mta0.migadu.com [91.218.175.120])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265F5606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 265F5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nemaohU3
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=U5vzAfUazf/l6SU6SIQajz7bs5QfiNVOVBomoGvihyA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612757; v=1; x=1797217557;
 b=nemaohU3Ukp9o/QVFKT51i/0w3o4mi2/Lzbn3yP3Zgtfrxm+GxUdeDZgEUyaAa+gQlv/Njji
 JzDQ4rtaYOziqNnxoP+FWQ8YeqbG1zFcLKQkrfkLDPzno+TE6Fz5xWjfrgEuq2hYaNyf98jZnhT
 J4KKkqTsBhi8YJdHXS8hm/X8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e35c3cddbcb71d1c;
	Mon, 07 Dec 2026 03:05:57 +0000
X-Mizu-Trace-ID: e35c3cddbcb71d1c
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
Subject: [PATCH v7 04/13] cpuset: use partition_enable() for remote partition enablement
Date: Mon,  7 Dec 2026 11:05:00 +0800
Message-Id: <20261207030509.3673785-5-ridong.chen@linux.dev>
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
index 7a31621ffc3a..86ca5961c114 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1742,8 +1742,8 @@ static void partition_state_update(struct cpuset *cs, int new_prs,
  * Transitions a cpuset to a partition root, only for v2.
  * It also supports the transition between root and isolated partition.
  */
-static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *parent,
-					    int new_prs, struct cpumask *new_excpus)
+static void partition_enable(struct cpuset *cs, struct cpuset *parent,
+			     int new_prs, struct cpumask *new_excpus)
 {
 	int old_prs = cs->partition_root_state;
 
@@ -1933,14 +1933,7 @@ static int remote_partition_enable(struct cpuset *cs, int new_prs,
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

