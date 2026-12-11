Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974587;
	b=Cnac7cCUkDqjqYEFs5Og6yTpU6VZNadeNhpVKgUhGWXjBhSYtKPzQPq4hpolNDjG/4TR
	 FSYi8FWUCD2vDcpmiPk4Z8Razo6KEjJ9oIvTH1HneRmlVNPgfePlhv56cHTalcihr+QNN
	 aNm/+Uw4FXvojIY1HaO2BpisBM3isKjKWXZEvHfRU4r1gMbfccI68vyQVrv3h+fN01nO0
	 QPj1eFcm9P7o9AfQ4BXe3XFWUo+fwyvcyWYiQyt970QzIZ1eP1yqQ7uw5AmgY0j2O6+Fy
	 kZFlugzUrZu+O7rEnaO8Z6qdyEa/zE1eEasAC/p3MtK2hJqN4MGDyx8OKw7tBUniDKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974587;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SLvC+7dVgy0G6liDQoeGSnv2LzWnHFohud7Yu0JWKeY=;
	b=4tDF7kMarfJlbwsiZG77mNK6kftLMVG+osZPbaM4DRS9zG9EBXukfsyacYvTFSAoLI6/
	 KMVb3tHYaWGB8rrfE8qbDp1O8F+1LsRQ7rdWdMGr/GobN+cYtudDl+RQAgFmu3GOhZBP4
	 qy+KD1iOm2jPNYxiCXkXOXQsSkiXjCp3WfDbyI0FjHeMpfcsKzCqGO8xBpxriM49+Ka7i
	 jQq7lpYZ7bXA0w/al8HMgvRGEwJMOp2X0YX6rnfF4fY2C+/TrbaioAOpD8IXMXPckP2mY
	 TUDChahNJru7q4ueHntBWABRYCqf27ulzQH8BSvtF9qmHQesLw64/k8DHjzOHWBukAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Zin5AV+L;
	arc=none smtp.remote-ip=91.218.175.101
Received: from mta0.migadu.com (out-101.mta0.migadu.com [91.218.175.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCEB606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Zin5AV+L
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aBlOVJgnB1UTGPD6JKcgzkeo7EQwBeWc6oXVruEylUI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796974583; v=1; x=1797579383;
 b=Zin5AV+LKtS5+sIJkBb41oDTbePKIZKGnXrzLGILKYxB1BGmC7QGTTh4dlwrVM1in+SKnZp2
 aW6L1rwNyXlITDZxh0YdjbPAYaw5PldxOgQIXmhVJb3nyX9Ezulv9T/okV74ys11B9+S8Wq5WLC
 u0i+ffLj9KUBaQLO9LO3PqnY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3485dcaae46a4cc1;
	Fri, 11 Dec 2026 07:36:23 +0000
X-Mizu-Trace-ID: 3485dcaae46a4cc1
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Charan Teja Kalla <quic_charante@quicinc.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Ridong Chen <ridong.chen@linux.dev>,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH] mm/mglru: account refaults regardless of the evicting memcg
Date: Fri, 11 Dec 2026 15:36:11 +0800
Message-Id: <20261211073611.3162162-1-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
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

lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
decoded from the shadow entry matches the lruvec of the refaulting
folio.  When a folio is evicted from one memcg and faulted back in from
another, the refault is dropped from the statistics entirely.  This
happens whenever file pages are shared between memcgs, and also when
the evicting memcg has been removed in the meantime: its private ID is
gone, so the shadow resolves to the root lruvec.

The classic LRU accounts the refault to the memcg that owns the folio
now and only uses the shadow's memcg for the activation decision.
Reading a 200M file in memcg A, reclaiming it, then reading it again
from a sibling memcg B gives:

                              workingset_refault_file
                           classic   MGLRU   MGLRU, patched
  A kept                    +48648      +0          +48643
  A removed                 +48648      +0          +48643
  read back in A            +48648  +48643          +48643

Userspace that watches refaults to detect thrashing, such as Android's
LMKD, does not see these refaults.

Account the refault to the folio's lruvec before looking at the shadow,
like workingset_refault() does.  The per-tier refault stats and the
workingset handling still require the lruvec the folio was evicted
from, since they feed that lruvec's PID controller together with its
eviction stats.

Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 mm/workingset.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/workingset.c b/mm/workingset.c
index 1504f91cdca5..475b390977f2 100644
--- a/mm/workingset.c
+++ b/mm/workingset.c
@@ -302,12 +302,12 @@ static void lru_gen_refault(struct folio *folio, void *shadow)
 
 	rcu_read_lock();
 
+	mod_lruvec_state(folio_lruvec(folio), WORKINGSET_REFAULT_BASE + type, delta);
+
 	recent = lru_gen_test_recent(shadow, &lruvec, &token, &workingset, type);
 	if (lruvec != folio_lruvec(folio))
 		goto unlock;
 
-	mod_lruvec_state(lruvec, WORKINGSET_REFAULT_BASE + type, delta);
-
 	if (!recent)
 		goto unlock;
 
-- 
2.34.1

