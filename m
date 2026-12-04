Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386885;
	b=PUaVramioUlAuo2OXNlcippLrjhnGHuCgAPmbx4MGoqPdx382Nz7XWWxZur40bbAI+gn
	 a/9n8AOZheepzSULcjhTnQZ/hSEpsyA9nfI9juUyjIpNSkA6fXEIEPqb20Zk7HZ4k4Um1
	 hlD8UlDjNVlV8PKj358NaL2WVuMLaSBJWllwBSXADeWieI+1a5HQsCTBA4uCS2d3jX2Gz
	 iJTfc1Ab6fgp7fejkuusmIysiZo3rMHXB6N7osmd9Cm9+drOjMrYgO9dQBVYyO/VyVMpI
	 SNBOjxKBG0aS99eTtiFKcWO2eWzTTl0dQ+vOob3uubmf4aEcZSkzk2i5P8JYXVQy+pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386885;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:X-Original-From:To:
	 X-Lms-Return-Path:X-Mailer:Cc;
	bh=kQAUSAFvlKPiJvyVRoMS54HulGVCyGIRocDuGjfQepw=;
	b=BfHAE5VKlsfgz+UEd5dHD77LGkBYjAVqKPBb5CAs0w1Ag2i27N8T1/IN0/J6CnTrLvWH
	 QwdmAQ+KXk1IA0Ni0TZqlmv4qGyoQTg2EDRpf02F1UEdQl9wy5gmj0Cz41fL1VmpUsrOq
	 mUChvz5IuG9CMFljcuFQTXOd64jDLF/2nVInUlWpo9OIYd1d+QUth11Q2GjHzYUW81lt0
	 Lt+y/ip5wtVKccrfeSSlxHuRy3d2xcxgVmpEATGTjv5b6O0DSELMwubW30oWK9YPdRs2g
	 aGPfFekSVIOHLCl261yFl3WjSwe1Lv0usB/KSmkdN7FakVju441+yeXStbbx1UhnmoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=TAMv6exk;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA0B606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA0B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=TAMv6exk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796386878; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=kQAUSAFvlKPiJvyVRoMS54HulGVCyGIRocDuGjfQepw=;
 b=TAMv6exkyVVCnCzqdjk0JhNqDdPxRd5B4fAP50xE0Sp9D46gCHqnR7/AZijk90eO6qb8gC
 Bg2nkt2J76u8xfoeMBaxzqJZGS8LDwCzJUb/W2AawsxD3qhBEu8XGoIyiTKQreQOzF3PVz
 ztPF6nSf9DpqM0sYmImFmW0/9Yp9xHy4HAa/QlLCW0KVLCQw1KPIUfcTUPS2C5NrIRZd5L
 loQsQvlrBO7bBMaF46WeTtoborQFjQcuijMsA4sWj/sw7kfMtPC6Ns8B8Wmdjnrkd0YqW0
 2B9/EkqEMrayOSZhlHrpfbHUJeWIZa+oNnsfsE7pSJ3nOUqk8OCfxJgLo7+sdQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Date: Fri,  4 Dec 2026 20:20:46 +0800
Message-Id: <20261204122046.2745532-1-zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: [PATCH] sched/fair: Use the task's cfs_rq for PELT on delayed wakeup
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
To: <mingo@redhat.com>, <peterz@infradead.org>, <juri.lelli@redhat.com>, 
	<vincent.guittot@linaro.org>, <dietmar.eggemann@arm.com>, 
	<rostedt@goodmis.org>, <bsegall@google.com>, <mgorman@suse.de>, 
	<vschneid@redhat.com>, <kprateek.nayak@amd.com>
X-Lms-Return-Path: <lba+26b12b03c+0e0f84+vger.kernel.org+zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1
Cc: <linux-kernel@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>

A task's PELT averages are tracked on its group's cfs_rq. With CFS
bandwidth control, that runqueue's PELT clock excludes time spent
throttled.

When a task marked for delayed dequeue wakes up, requeue_delayed_entity()
uses the root cfs_rq for EEVDF placement and also passes it to
update_load_avg(). If the group was previously throttled, the root clock
can advance the task's last_update_time past the group clock. The next
update on the group clock can then see a negative delta and reset the
timestamp without accumulating load.

Pass the task's cfs_rq to update_load_avg() on delayed wakeup.

Fixes: 85570f10a4c6 ("sched/eevdf: Move to a single runqueue")
Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 kernel/sched/fair.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 2d9d3d686261..40b8f96b6b4a 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8142,7 +8142,7 @@ requeue_delayed_entity(struct cfs_rq *cfs_rq, struct sched_entity *se)
 		cfs_rq->h_nr_queued++;
 	}
 
-	update_load_avg(cfs_rq, se, 0);
+	update_load_avg(cfs_rq_of(se), se, 0);
 	clear_delayed(se);
 }
 
-- 
2.20.1
