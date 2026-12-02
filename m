Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203257;
	b=tF5XpKeC0EPa534y3u6eKLX5NE+vZ+fChLa9B2Et4o/e993JHt6m+ZoFGEe1HQJrgrIW
	 /92CG09196xxQ3U+DG257piAV2cmx//t+o5vYpZ6OKqaHUlzzeQhWsmyqfwnMLHH58I2t
	 4amZXVul+o2rQgp28EAJJHwbzzvBa//TB+sMSc5Ch4k1WHIu28LjLOlrFp+TW2iKooxYL
	 SASY/ZRCPMw1qkuuMiYx0dGpXgSQ9syjJDbb3vG/Ou5ka9Tg5ZldG6LKzxmOsuv1AY02Y
	 GPL7T2VwlM8KmhtSfNYy9J3Mn1CYdOJ2yD3Cb0t7c7n34/SkMOwIyhn9S2kyM82S4Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203257;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer;
	bh=UIhOEzG+xygD+1WqDsrMOV7aaq71Ud/KHzQtixI6maE=;
	b=Abb3hPRgcok1u6AuMpcKgFKlA6nDO7AAG+7LycwUWRZcQWW4bxNxceCx+KJvebK05NcL
	 ve0z23kdnyTbB7h/WWWyg4m7vSGHKRkSd1CxvZJF9dLh9HogC1awag5XBSO/KF5Y4Dekd
	 EWosAC45UuVkj8Uh8yZVKVVWIhqJTU/4K0lEa1N3g/pm3HPtDAk2a/i6heBfksoP6EuzC
	 SAuboBmvSwo2vMiByNnmNg5wSjtxRyjQEcVDp9kpgUgRp8cOXQtI87he1W7EUBkEJ34g0
	 ZwPBxp4Q12BqhUgl2iYUu1b0ljvQn1eyXMi0/Ghep0AZd9RWxW16ulW0Ih3qJU4GaTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WAXOXYFp;
	arc=none smtp.remote-ip=91.218.175.223
Received: from mta0.migadu.com (out-223.mta0.migadu.com [91.218.175.223])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F045606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F045606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WAXOXYFp
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=whDvUrFkcSsGzHxagXHO1MznOuXRme0v52U+06KcQ9w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796203254; v=1; x=1796808054;
 b=WAXOXYFpmUX3HdSK18nM4kBy2OqrGTHfxyJa4+Gw1DLndn6sckEY4tcfi7dPORs3aNfrcZ/q
 P29Q6SElc/hC/bhriri9JrrUybpoZZMzOPOlW9PZpywJeNjvaubfk3C9xXu7LNAXZaEktf0e8T6
 QNPlaTM3T/P2DZj9uvMaAnNs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2bd6105afcade230;
	Wed, 02 Dec 2026 09:20:54 +0000
X-Mizu-Trace-ID: 2bd6105afcade230
X-Migadu-Flow: FLOW_OUT
From: Zqiang <qiang.zhang@linux.dev>
To: paulmck@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	urezki@gmail.com,
	boqun@kernel.org
Cc: qiang.zhang@linux.dev,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rcuscale: Make kfree_scale_thread() exit through torture_kthread_stopping()
Date: Wed,  2 Dec 2026 17:20:47 +0800
Message-Id: <20261202092047.18137-1-qiang.zhang@linux.dev>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The kzalloc_objs() failed returning -ENOMEM lets the kthread exit on its
own, so it's task_struct is auto-reaped while kfree_reader_tasks[] still
holds a stale, unrefcounted pointer to it. the cleanup path then calls
kthread_stop() on that pointer, dereferencing freed memory.

This commit route the failure through torture_kthread_stopping() instead,
so the kthread only exits in response to kthread_stop().

Signed-off-by: Zqiang <qiang.zhang@linux.dev>
---
 kernel/rcu/rcuscale.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/rcu/rcuscale.c b/kernel/rcu/rcuscale.c
index 687249d686a5..681f08e644cc 100644
--- a/kernel/rcu/rcuscale.c
+++ b/kernel/rcu/rcuscale.c
@@ -801,6 +801,7 @@ static int
 kfree_scale_thread(void *arg)
 {
 	int i, loop = 0;
+	int firsterr = 0;
 	long me = (long)arg;
 	struct kfree_obj *alloc_ptr;
 	u64 start_time, end_time;
@@ -831,8 +832,11 @@ kfree_scale_thread(void *arg)
 
 		for (i = 0; i < kfree_alloc_num; i++) {
 			alloc_ptr = kzalloc_objs(struct kfree_obj, kfree_mult);
-			if (!alloc_ptr)
-				return -ENOMEM;
+			if (!alloc_ptr) {
+				SCALEOUT_ERRSTRING("out of memory");
+				firsterr = -ENOMEM;
+				goto out;
+			}
 
 			if (kfree_by_call_rcu) {
 				call_rcu(&(alloc_ptr->rh), kfree_call_rcu);
@@ -874,8 +878,9 @@ kfree_scale_thread(void *arg)
 		}
 	}
 
+out:
 	torture_kthread_stopping("kfree_scale_thread");
-	return 0;
+	return firsterr;
 }
 
 static void
-- 
2.17.1

