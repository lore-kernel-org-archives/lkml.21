Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842121;
	b=2aN/xgNAHYRJOm1Kd8aJVEf5cOyKQxiVPnZg7lxDFOBomxnCudqKgmy5G9iOGFpFwCvX
	 n71VVhTnxpcQ9noVFF4Fx6iU0xvW23f8wbBa6hkT4/F1UOSiIULwQ+TVBixrWM28KZ27d
	 rrWvIFVQhWMZOVxHpQtsgB4EhUKF2wogsZ6r2Q1pL/HtTtLjLT4hq5e3lmzFHQKAR53R4
	 N7cE/3sX3yGPkurbg0w4syWLEpoHyLxqphav8csf/Sue1fBhacWc0/xgxevaLQNYkldVP
	 rZZeMznCbQrNFQXes2Ojsh9FVpus2WZrzDXLWl6dYRCj0/RFtjLDv6n8Awozs69Zofg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wq1/uJTHhrwutNtNPUk6ehdzWdTFv6+dHiE1yxAkhOY=;
	b=HLp99DBB3eHXJNXCx7CxtXCy8uMtuIDueTKoKOlgF4ZdndPjfQBkV4lJuVNnqdFnp7C8
	 2aH9JWW6rvXi1zCCeaZbXIfiafMaq6uMgdmLlQtcMzTR8WIKhuH2NO6jA5jNIBGAqlGgZ
	 bbRTXFpkEyOgpMnfFgiL49cXwI8nUObJlQDn+NSMY9FvYZmwJ57SDpgj4MZJdy7fruZI8
	 AUBvaH5+i2lJfZHBCFIAJiCTkheGPN9+NTUl9dAeyuZ+fyCfQIkCIpab38Mq0VooPSME5
	 0FlRtuk3KAzEBZ/deof7STnQXvEyj1bP/Ubo+2HUBWwMn/TJBNFUDscQuvOC5/bBZ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="NkQVz/fZ";
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD761606A329
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD761606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NkQVz/fZ
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a4654add56so7846625e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842119; x=1797446919; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wq1/uJTHhrwutNtNPUk6ehdzWdTFv6+dHiE1yxAkhOY=;
        b=NkQVz/fZCA3lrQiHP0z9kY296CCbCludmUV0O+kMj896F8IVKZq010xAa5antsjXQR
         sqigfYTznsnOiLzdWLqqZ/YxiYresASX4d2CpWhAH0EG0ZxuyawbiOJBgK1sdqlqK+0O
         AAQ0fR/MflvJSEGbgcR/EjCRDBT6/fT5cj1Io3fijfCmKB6ud7nbPmepKOIDmkv1WAPO
         ZnQykE9XjVEQaARqLogqj0Ts6mwdxNOWT0v+s5EeRo+qQOyJywdOlhmJsLlj1e6KYgfN
         l+V+yKl+JLWuOsGFpp55a9ZQklnQ6ZBtgEZGgo+Nr6vr3kz1Fsx8DOHM3529Nluk0bIN
         6r6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842119; x=1797446919;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wq1/uJTHhrwutNtNPUk6ehdzWdTFv6+dHiE1yxAkhOY=;
        b=2tGSyUviG9lzP+27xUwnTmr6MqdoP99Z9L0+q13KdUft/snwSGXdFi7dOBHNmMRnYw
         xa9JukVYiJfON/Q/ROf/tKmTM5Rx10JE9wWpD1xSSu1MC+a7kS49A2sqXQG4YtPVwCK3
         8RalOlE+Fv5E3AX0PirelKROpLb6flViHIq65TgxGDXn+J3eg7kHSSkonZA69Rmo9p1E
         WZaL3ppkIhbG+nHjSqIBSIIFNiAqql3kxkrJ3BaD8/dFd+t9EZ3RrmlBDsELpyPoQ550
         VqOkkFj7YNKElVWMXHs88Gvs6aO1SwL7nQPZxb0QZmhV7MbM3RxmzIv8AbeC5YeFTbm2
         ZiLg==
X-Forwarded-Encrypted: i=1; AL+hErGcBWVk6SWKP51ma9K1ORHRrLfdAeqd39fi4ge0fOo/5fUgoKU79ahK09cvwxFFR3Zc9lN1GCgGN55HXcY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/QOpRJzUbdRJG87XnmUySjbdzkO4X+5o4ZtJIm0r6CmvBPnku
	Lu6CliJEcM5JrklCJj7SCEW3E3h2FZeiPP3CosZ2dq3NyqJlFlAbreSWFBi5liWn6G2pKkpgUDW
	2mRaSD4uYCRCAMA==
X-Received: from wmaq25.prod.google.com ([2002:a05:600c:6c99:b0:4bb:76bb:3497])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a309:b0:4bb:a9f7:681 with SMTP id 5b1f17b1804b1-4bc0ecc7b29mr57502605e9.3.1796842119179;
 Wed, 09 Dec 2026 10:48:39 -0800 (PST)
Date: Wed,  9 Dec 2026 18:48:36 +0000
In-Reply-To: <20261209184735.68735-1-jpiecuch@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209184735.68735-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209184735.68735-2-jpiecuch@google.com>
Subject: [PATCH v2 1/2] sched/core: Don't count voluntary idle picks as forced idle
From: Kuba Piecuch <jpiecuch@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>
Cc: Kuba Piecuch <jpiecuch@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Josh Don <joshdon@google.com>, David Vernet <void@manifault.com>, 
	Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, 
	Sashiko <sashiko-bot@kernel.org>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In pick_next_task(), the per-sibling loop increments
rq->core->core_forceidle_count whenever p == rq_i->idle and
rq_i->nr_running > 0. That conflates a sibling forced idle by a cookie
mismatch with a sibling whose pick_task() voluntarily returned idle while
rq_i->nr_running > 0.

Voluntary idle with nr_running > 0 is legitimate whenever a scheduling
class keeps queued tasks off the CPU and returns NULL from pick_task(),
such as sched_ext tasks parked on a non-local DSQ. Counting those
voluntary idle picks as forced idle has two effects:

- If all siblings pick idle (occ == 0), core_forceidle_count becomes
  non-zero while core_forceidle_occupation is 0, triggering
  WARN_ON_ONCE(!rq->core->core_forceidle_occupation) in
  __sched_core_account_forceidle() when schedstats is enabled.
- If another sibling is running (occ > 0), the voluntary idle time is
  spuriously billed as forced idle to the running sibling's cgroup and
  triggers forced-idle-only paths (queue_core_balance(), forced_idle_rq(),
  sched_core_idle_needs_pick()).

Increment core_forceidle_count and core_forceidle_seq only inside the
!cookie_equals(p, cookie) branch when sched_core_find() returns NULL and
replaces a non-idle pick with idle. Since cookie_equals() always returns
true for rq_i->idle, voluntary idle picks are never counted as forced
idle, and entering the mismatch branch guarantees a non-idle @max so
core_forceidle_occupation is always non-zero whenever forced idle is
recorded.

Fixes: 4feee7d12603 ("sched/core: Forced idle accounting")
Cc: stable@vger.kernel.org
Acked-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/core.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 514c4b529024..05c29669bff2 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6483,8 +6483,12 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 			p = NULL;
 			if (cookie)
 				p = sched_core_find(rq_i, cookie);
-			if (!p)
+			if (!p) {
 				p = idle_sched_class.pick_task(rq_i, rf);
+				rq->core->core_forceidle_count++;
+				if (!fi_before)
+					rq->core->core_forceidle_seq++;
+			}
 
 			/*
 			 * Neither a core tree pick nor idle comes through a
@@ -6495,15 +6499,8 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 
 		rq_i->core_pick = p;
 
-		if (p == rq_i->idle) {
-			if (rq_i->nr_running) {
-				rq->core->core_forceidle_count++;
-				if (!fi_before)
-					rq->core->core_forceidle_seq++;
-			}
-		} else {
+		if (p != rq_i->idle)
 			occ++;
-		}
 	}
 
 	if (schedstat_enabled() && rq->core->core_forceidle_count) {
-- 
2.56.1.987.g2ec0ab4260-goog

