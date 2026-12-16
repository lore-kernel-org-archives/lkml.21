Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415943;
	b=U8NlVsx80pF690q9uLt3PjxSlJAGu114+BeXL2Of8IpPG+IH6YpeCotDnYl0iKtWAQAU
	 ElTfGdXyoReWrWuOM5/k2cwYZ10N+1C6C7M0UfP9T94NQqTAZz9WFIPUkUo6UR1SIF6wQ
	 NiD8dKpB+n4+Rhy8c/dBTP4w6Jfx5D639Xeq4h2h7Afgn8X/BX3yuSWzGiOlkv7spMhB0
	 5ECYc1Z7ILaP6AvKzgTpSD69EE8s+F6pJf+M794TzOTYC3PXi5fDpjv7tCPYiqVj4IQnO
	 qZ9u3Ssg50QaH+syksolCianNhLOe/SfVsSk/TuCl1l4/DHrfrFq6qTJ2OlyMHenjRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415943;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5wUNeOHgRP30fZjQbZRtIoR8rbno/iRjTfUDIHmfVAE=;
	b=lLYBxija5aA3cLs4fmWgOw2TWdqKrrBm78mCT+Q3NCEutx4V64e4JDDc7zWnlscO0n0k
	 z4+6Yi9wuT2eqyBjfuGJaEFo6AFAYmTJTbAkjkVLnuqPqOShS5798WsqxiYPDDmf/NlkC
	 A5mIUeljcIEODTKohVkJCxXmAC6UR8lUnQUXhfRw2DyYmOnkyJHGoyl0rmTZyfj05fjVN
	 lJwGj9j2S9yb0domxf/Gmv5lvCEc9Ck65FuF8muptw2KxXRzULovnh8VGG+J4uHWHR+Wd
	 hreSKaoUDtPC46/gWUm/RKP1svQjnzCJIp2SV5YUUqdO3ohkCcEn/aaZtQcaT9J4cOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qfJKkEy5;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32810606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32810606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qfJKkEy5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5w
	UNeOHgRP30fZjQbZRtIoR8rbno/iRjTfUDIHmfVAE=; b=qfJKkEy5qsBXllpDfj
	Y9BAALv0d7gh98x6Ikj87RxS6exz3KqanYXy2rES4hxStCJI4nxGaM+1hLThsNgH
	psMzxv6U3qLjr+4Hucpgjp637Kj4Nqst53jvt0aqOxQpTmZNZgjSOGdeaNztg0Wc
	BuehmWeNIlJsPpKKw2CDp0Uyw=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDXf4rLYyJrqImoPQ--.41432S2;
	Wed, 16 Dec 2026 18:11:24 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Matthew Brost <matthew.brost@intel.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Philipp Stanner <phasta@kernel.org>,
	Philipp Stanner <phasta@mailbox.org>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>
Subject: [PATCH v2] drm/sched: Use READ_ONCE() in spsc_queue_peek()
Date: Wed, 16 Dec 2026 18:11:25 +0800
Message-ID: <20261216101125.408-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDXf4rLYyJrqImoPQ--.41432S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr45Jw17Kr1xGrW3GF1Utrb_yoW8tF1DpF
	W3JFnxAa4rGFWUKFWDtry2gF43Zr98KF9FqryxK3s5ZF1qvF4rXryF9r13ZFs5Ar4DAw4j
	yrWIkFZ0qr17ZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UWq2_UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC8w1vXWsiY83olAAA3X

From: Yi Lu <amatri@whu.edu.cn>

In spsc_queue, spsc_queue_push() writes queue->head via WRITE_ONCE()
when pushing into an empty queue, and spsc_queue_pop() reads queue->head
via READ_ONCE(), whereas spsc_queue_peek() performs a plain unmarked
load of queue->head.

On current mainline, empty-to-non-empty transitions on entity->job_queue
are serialized by entity->lock and rq->lock (since commit 2ab510e63197
("drm/sched: Fix virtual runtime race")), and no runtime bug has been
observed in the wild. However, as long as the lockless spsc_queue
helper remains in place, leaving spsc_queue_peek() as an unmarked plain
load is inconsistent with spsc_queue_push()/spsc_queue_pop() and relies
on callers never peeking concurrently with a first-element push to avoid
unmarked-access UB.

Use READ_ONCE(queue->head) in spsc_queue_peek() as a precautionary,
best-effort improvement to prevent compiler load tearing or reloading
and keep the spsc_queue accessors consistent until spsc_queue is
replaced.

Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
v1: https://lore.kernel.org/r/20261216043606.505-1-cod2643377464@163.com
Changes in v2:
- Rewrite commit message to clarify current mainline locking (since
  commit 2ab510e63197) and make clear that this is a precautionary,
  best-effort improvement against unmarked-access UB rather than a fix
  for an observed runtime or memory-ordering bug (Philipp Stanner,
  Sashiko).
- Drop Fixes: tags accordingly.
 include/drm/spsc_queue.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/drm/spsc_queue.h b/include/drm/spsc_queue.h
index ee9df8c..39bada7 100644
--- a/include/drm/spsc_queue.h
+++ b/include/drm/spsc_queue.h
@@ -54,7 +54,7 @@ static inline void spsc_queue_init(struct spsc_queue *queue)
 
 static inline struct spsc_node *spsc_queue_peek(struct spsc_queue *queue)
 {
-	return queue->head;
+	return READ_ONCE(queue->head);
 }
 
 static inline int spsc_queue_count(struct spsc_queue *queue)
-- 
2.43.0

