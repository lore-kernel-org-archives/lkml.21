Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732197;
	b=XcaA+eq6byTfUGho+TFg27e50o0TVUPx2aXf/6sOh40WFY8VS8cj7ceW7F/eBRkUBB3q
	 kIejnNrC+N4eT8RyP1Map8e+Pab6YNDvofWYhlQDkBOjxC0wiwYHYiZqzK5yzwc6NkvkZ
	 ElhUEGE2ugw0SanZ2oNXHO0+tDYWt+n6x50M/pY95s35I6I6alpYOaSWe+M0PZgEZdnE4
	 lpgMkVD0Zu0rxK8aNA01aX/XeNusUPRqZHT66KrBqm3o7/lSHXC62fN1zCf9ZEZiq7BV/
	 dHq9XPBj74QHjHJDaVjQL46yWK+kShZJQLiBFd5aK5mPbG2pRiO8AumN2zu7tBS/YQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732197;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xOCJy+iaiGj8GWaRzzBpQroDqD1Tlx/SHFIGWKz4eY0=;
	b=XDM4iJ2SCbrBGSeamVRJIFZY8G+saPDbAS3lhI7lDjgYcTsK+xGALFbukRp5DJaQOaj+
	 FASgdqXT7TiVJExszYUAXDIg92bsw1d7edvhW20YBH2VYjqfgOmxu3/FIF/nKAsIt1+wy
	 ULmGFdlbUnp16pCLKe5A9str38JE51fQUZDGoL9H8ihwUQN9kqpPcvDkw0+3rM3zv3mSp
	 wC+gKrGD3ElOzKApbjaMZ5cK4Pc+18FKdXdKGgXy7xmWEH+AVavREzgu8ZCmRXrJt4GrB
	 lbd+v5DZ755wPdySz3JDVwQ8EIjUCwrL1PvrJa5rjfTR6KwyeBt0DrOX0+sKpapPdGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sQ1AS2iQ;
	arc=none smtp.remote-ip=91.218.175.3
Received: from mta0.migadu.com (out-3.mta0.migadu.com [91.218.175.3])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D75606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D75606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sQ1AS2iQ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tW/bwviAg+0vM2A73m1mgVFhOhwA5gkMMZ2j2srKRHE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732195; v=1; x=1798336995;
 b=sQ1AS2iQs3+sdxvy5QvKiHiEi5O3UCRx0z78jh29OCurzMrSTa/mWWxUUsWJM6x778q6jOS4
 7jechvD4U6Dcv3OWItYJvTw39h2a4NFCB4WLsLCEQMMjG9QTwSQ1V2jNJ5cB0P0Rlj8W28MHgow
 qS6pY/U4kDAhqDet0jgrRXbc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 57063697ca021f5c;
	Sun, 20 Dec 2026 02:03:15 +0000
X-Mizu-Trace-ID: 57063697ca021f5c
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v5 5/8] cgroup: factor out cgroup_kn_break_active() and cgroup_kn_unbreak_active()
Date: Sat, 19 Dec 2026 18:02:37 -0800
Message-ID: <20261220020240.1706607-6-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261220020240.1706607-1-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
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

Move the part of cgroup_kn_lock_live() that runs before cgroup_mutex into
cgroup_kn_break_active(). It pins the cgroup and drops the node's active
reference. cgroup_kn_unbreak_active() undoes it. Later patches use them in
writes that don't take cgroup_mutex. No functional change.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 kernel/cgroup/cgroup.c | 52 ++++++++++++++++++++++++++++++------------
 1 file changed, 37 insertions(+), 15 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 7c473507576f..22cc475cfa8f 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -1850,6 +1850,37 @@ static u32 cgroup_calc_subtree_ss_mask(u32 subtree_control, u32 this_ss_mask)
 	return cur_ss_mask;
 }
 
+/*
+ * Pin the cgroup of @kn and drop @kn's active reference, so that removing the
+ * cgroup doesn't wait for the caller. The cgroup stays accessible but can go
+ * offline at any time: the caller checks cgroup_is_dead() under a lock that
+ * removal also takes. Undo with cgroup_kn_unbreak_active(), or
+ * cgroup_kn_unlock() if cgroup_mutex is held.
+ */
+static struct cgroup *cgroup_kn_break_active(struct kernfs_node *kn)
+{
+	struct cgroup *cgrp;
+
+	if (kernfs_type(kn) == KERNFS_DIR)
+		cgrp = kn->priv;
+	else
+		cgrp = kn_priv(kn);
+
+	/* ensure @cgrp stays accessible and break the active_ref protection */
+	if (!cgroup_tryget(cgrp))
+		return ERR_PTR(-ENODEV);
+	kernfs_break_active_protection(kn);
+	return cgrp;
+}
+
+/* undo cgroup_kn_break_active() */
+static void cgroup_kn_unbreak_active(struct kernfs_node *kn,
+				     struct cgroup *cgrp)
+{
+	kernfs_unbreak_active_protection(kn);
+	cgroup_put(cgrp);
+}
+
 /**
  * cgroup_kn_unlock - unlocking helper for cgroup kernfs methods
  * @kn: the kernfs_node being serviced
@@ -1870,9 +1901,7 @@ void cgroup_kn_unlock(struct kernfs_node *kn)
 		cgrp = kn_priv(kn);
 
 	cgroup_unlock();
-
-	kernfs_unbreak_active_protection(kn);
-	cgroup_put(cgrp);
+	cgroup_kn_unbreak_active(kn, cgrp);
 }
 
 /**
@@ -1898,26 +1927,19 @@ struct cgroup *cgroup_kn_lock_live(struct kernfs_node *kn, bool drain_offline)
 	struct cgroup *cgrp;
 	int ret;
 
-	if (kernfs_type(kn) == KERNFS_DIR)
-		cgrp = kn->priv;
-	else
-		cgrp = kn_priv(kn);
-
 	/*
 	 * We're gonna grab cgroup_mutex which nests outside kernfs
 	 * active_ref.  cgroup liveliness check alone provides enough
-	 * protection against removal.  Ensure @cgrp stays accessible and
-	 * break the active_ref protection.
+	 * protection against removal.
 	 */
-	if (!cgroup_tryget(cgrp))
-		return ERR_PTR(-ENODEV);
-	kernfs_break_active_protection(kn);
+	cgrp = cgroup_kn_break_active(kn);
+	if (IS_ERR(cgrp))
+		return cgrp;
 
 	if (drain_offline) {
 		ret = cgroup_lock_and_drain_offline(cgrp);
 		if (unlikely(ret)) {
-			kernfs_unbreak_active_protection(kn);
-			cgroup_put(cgrp);
+			cgroup_kn_unbreak_active(kn, cgrp);
 			return ERR_PTR(ret);
 		}
 	} else {
-- 
2.53.1-Meta

