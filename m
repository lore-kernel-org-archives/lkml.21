Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212153;
	b=ftcn1SWVJBj78JJ6vKfb4wzKYNkNg+ibUYkdKerPdR1poKf3suED3+nEVNZ3Sw29pW6l
	 6zf+t9djkAa1vDS7NAsCVjbSnL/r5j4Af08XCTxNMrmqLGzIFuD4dodWfPL0DLqdY2yuX
	 gI0b83osshvsOvYsVwhyx07rG0bb0sdvU6fulu8ZLDsTQPM3L+wVoYHpWVOYhiLMRLeLb
	 k3P9zoN7AMirvmrDPACtO6k2w2Av+DoifkBhRMNY71xcjxTOA4fDZsyKPfQG38iEDe7jc
	 D8ynaq1YmCN59ET7Q1G4ILVY1migT7aiybSxdXYpJzmKGDqFFoyUk0e1SnsTiqFE90g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aUJztgfQ4r5mBBQbt8ENbRFcDxx/FCzOiTI9ZPfaFsA=;
	b=UX/AUdfcI9msXNpwhDswP4fDl0eZZAG/3y8bj22yj41a6PNyLJfOmp2+gHhqYfAko+/a
	 3a00sBP2o1ZBSNVADdoqZKPyH37ZTnzyrS76ZfG1owVx8W+JamGow6TShxB+E8ZnCTGbS
	 R7WNp21tocxtbpK+lhGASf/hEeITdsMZSWdzLt+QdGGmf1C9PQv201V7o6472XjmC031F
	 8iUQDIM3cy+Y4oVvxXfrOANG8D4EjB3SqmWPn9epzYLUwcB+xjilTCQ+ft3In0tzPK1Cs
	 X8dGL50ZYcInh0zx1g6fVC+4JWd6Pc2xSiOvve/zWE9BJ2WoJ6f/v90OZJg36ijU0bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNilVsm6;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537A2606A326
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537A2606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNilVsm6
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so995656eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212152; x=1798816952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUJztgfQ4r5mBBQbt8ENbRFcDxx/FCzOiTI9ZPfaFsA=;
        b=ZNilVsm6Qtx7NvdxzmKlKfGecteBEXR96phBvBvZN/yxb/uaHSQV2ETnv+vGv1V8Q3
         1BLKkEkQ1UT3WqZfogFfXKuWc7TdPUYdllTz9oon1FKVrDuay+WkH2s97osh3+5tNSfR
         O9a4xRmzkVYuIADGr1uR3XKwWfceemLBMFR0qlOdTtHeO2gVFMzXY0AiCCDLDnvpY1Di
         iLveTkBH8/ON6shReek2WlEoFM92MuY5mpnbbl0fJL7ti+XuavXCsUdfGPBgTg1H1HJK
         HVW/Z2oZYrYgNRtK09REw6lb1KRuUTjHJF47ggKPrkMSwYSbsPbROYcxK0EAJXHJT474
         GKyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212152; x=1798816952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUJztgfQ4r5mBBQbt8ENbRFcDxx/FCzOiTI9ZPfaFsA=;
        b=E+cPe9gEsfHv8AOTs+1xYzu8I6Zv8BxcEaWry0nYVOMC3CVKeiQupP2VAB9qN/bLvc
         /W+9ActNCV9hGX9SzgojeqlapbfOb7CphNEJ6siTO5+RB57jJ6ZUi6fm+mZjXiSBcGeK
         7G4fwnjiXvMfKejc9mDpBXK2SA5uOyRvS3MqbQdaoVvLwD0IUOn/33aN8iweFYt5VKM7
         PH1f5moof9GTmH6toAhd725K0yrqZEOdaKm3p6JuNzXnCjU5H+5zjT3mlwpmEh8h0l7T
         X/mRnTMI40qWyw5Vz+un1B/fxJieARNwHCleb6KhRgEvIRmbYc/N/b209ocU9YLhgOOz
         daxQ==
X-Forwarded-Encrypted: i=1; AL+hErEChQ4TTXDegDKj/9dbIjKsaW4oK0GLlC5c59kd00YacPBck7xsdomT68V7yEH3Xv7M1G7BoqkbXU9qKNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uENoVT93sRz0FqKLtfQ+xTZrresXwYF8TnWOTG3xnMvU9QOBoAT
	drIueKZQee6/Ns6HEQG24qPKA3pC7rxcY3bMX3KOHYxvhUqNkpTB+fjE
X-Gm-Gg: AZFdTZfkwfhDmfDBwvedkuxq/PZlvIK7/b6TaER+6wTquIZWcIXs61MvPANeJGI3adM
	Pjak/XfK3/isPEhvXLCDH/HkZpHuJdE7d50hmkFH1rFTyXWyPsFSkRLZqFWj+OXboH3pvlSYKyo
	QbW5cMsF+OZVV54NMQfEovPWGtQY5Uyhbf1lmvp3cCKkvqu+eTsUBmG+TzaNB/eX2gEOvpCnFWH
	yGs89vkw6QIiiChG4Kh6f6XIG/T826hvZJDYu+G/3tDusc0uycopl1O4fZcADmuuo2e1Tlcbo/l
	2nAfxy/KV3caX8XUz6eSFIi7St72egF/jhbO/1P8htjloZhdr+IwWGIZEZQIBmwDh6y5N2CfN9m
	aOjvS4cAP+HgwEzqWuru1nTK2VXuh4FEyGX68PuOR1qun8j9UlSUkKaYjkmyc9afrKZn7VOxVh0
	8tUQAJZ+Qyk3ohjTUHroYhiGXhbR6jpVxin8iunmVAL6K4+8I/c5aSyR4dnW/2SYwnFeNXjHXGz
	TqiXPmaYlw0KECtJecvUuZisntB3USBw0qv/v9SL9JG4NTw3389e0VuyNB+FidxMDTYnAOm8GAi
	Ofpxv/wV6CVKrB3+q2c4ybwxBiEez1J7fLfQ2epElsSY1BGwFvDt+y3+bN1F3j9P5FXVklF9vl+
	xhjgTH+mJd8cgU2MGzG1n9jx3hXFTcf5XaQ==
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr19124496eec.2.1798212151832;
        Fri, 25 Dec 2026 07:22:31 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm60939300eec.17.2026.12.25.07.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:22:31 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH v2 3/3] locking/rtmutex: Remove rt_mutex_wake_q_add_task()
Date: Fri, 25 Dec 2026 23:22:18 +0800
Message-Id: <20261225152218.98595-4-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261225152218.98595-1-jiangshanlai@gmail.com>
References: <20261225152218.98595-1-jiangshanlai@gmail.com>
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

Commit 9321f8152d9a ("rtmutex: Wake up the waiters lockless while
dropping the read lock.") split rt_mutex_wake_q_add_task() out of
rt_mutex_wake_q_add() for __rwbase_read_unlock(), which wakes the
writer directly now. That leaves rt_mutex_wake_q_add() as the only
caller.

Fold the helper back into rt_mutex_wake_q_add().

No functional change.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 kernel/locking/rtmutex.c | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index a74b2704dccd..c0915ad2ceb3 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -548,26 +548,19 @@ static __always_inline void rt_mutex_adjust_prio(struct rt_mutex_base *lock,
 }
 
 /* RT mutex specific wake_q wrappers */
-static __always_inline void rt_mutex_wake_q_add_task(struct rt_wake_q_head *wqh,
-						     struct task_struct *task,
-						     unsigned int wake_state)
+static __always_inline void rt_mutex_wake_q_add(struct rt_wake_q_head *wqh,
+						struct rt_mutex_waiter *w)
 {
-	if (IS_ENABLED(CONFIG_PREEMPT_RT) && wake_state == TASK_RTLOCK_WAIT) {
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && w->wake_state == TASK_RTLOCK_WAIT) {
 		if (IS_ENABLED(CONFIG_PROVE_LOCKING))
 			WARN_ON_ONCE(wqh->rtlock_task);
-		get_task_struct(task);
-		wqh->rtlock_task = task;
+		get_task_struct(w->task);
+		wqh->rtlock_task = w->task;
 	} else {
-		wake_q_add(&wqh->head, task);
+		wake_q_add(&wqh->head, w->task);
 	}
 }
 
-static __always_inline void rt_mutex_wake_q_add(struct rt_wake_q_head *wqh,
-						struct rt_mutex_waiter *w)
-{
-	rt_mutex_wake_q_add_task(wqh, w->task, w->wake_state);
-}
-
 static __always_inline void rt_mutex_wake_up_q(struct rt_wake_q_head *wqh)
 {
 	if (IS_ENABLED(CONFIG_PREEMPT_RT) && wqh->rtlock_task) {
-- 
2.56.1

