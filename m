Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910699;
	b=et9hBLu882at3HVdJ5tXrI9aGiYzEom7Rd5Lr8b8Qiwt4UBfm4g9QmHtYjDeEPsWSKH4
	 epM/3IHGGueKJnKSxujnU0UBYBC7pAXOGEV913DeXw9hN+l509Z6cg1NEvRhb3UI0D4UF
	 QXavqYda/E5fQPaA0J4/Q9SzuuypZlpwfXFbWt1I/gt7JfEF6H+PCnXdFHh3YD5CdEjK1
	 D4aLUZj/XsUvo5rEGXCyYuHe5/EVHTucKTMuPGIYl8+hwWB4djyNMs0xb3DWKUa2rm6gc
	 ZvZsq3gCN5MTS7rjXRnudXTM6pgJuDbNZT3RYVT7eUNpU1e0o7UABvgDRnvmbiXshQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=33OJ6nCvvTXASgjjyn6lYtZgS/Bfu3KZQ5B5pDe67/Y=;
	b=Bi71boMj/3FMzGwwlRhR+9ldnuX7MQhjYYt6+9H7kuDG+MO+FMOeB+3dAteK2YO/6tbK
	 fhSyfz/oeovFHlGOU/C8BZynlUJuP+71GRBbNCDcM8Qgcs4pLe2NpH0ixxsy11plpXbze
	 4ja58HjjIM9meTcCMdTQb9OojiNw2iiqvo3aQtSssnyCoFtQOLKBzrvN/1f+PUBIfp/aG
	 RxxnvSZtx56W1+/mPF5h50B83MSdse3frfwv6CQ7V5vFY1KXr90hYmr7c94PcJJc6tKkW
	 lYkfc8VHtL2dqkmRe3WCBWfmk0sYDSyqTxCn+uWLcgR52n7Z1XVr8MUqNRyfncc8p0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5KIgoKi;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D6B606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5KIgoKi
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b9a67a8c47so14922a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797910698; x=1798515498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=33OJ6nCvvTXASgjjyn6lYtZgS/Bfu3KZQ5B5pDe67/Y=;
        b=D5KIgoKijoYBwHG2Aylm3pOAj3/Es6yb7R9jf81ZVFQQboHKRBQGSA2mAFWVUjnDL6
         gqJvNzjerx9JGTcAZ18xaGhKnQ+Hu/m8B/Efw3DteTjhKfLFlxhysAHk3mcnKST73+OK
         j3F9r44s4ZGRUsW4vTYSE7sesJdxG7rhkaN8vBHYtmTF0YVOs73Ge0ZTXkQA5KR/dFv9
         e9C9UlBLltujbYZd0YcdrlG4kkEu4JucMIq+UcG/TYn3K6mLMbp9BcuZnB6j+2UhvsjW
         ag/69yHtpWD0TjG2cSKbwQN38npCBLdPZ1QYzZXB1aPFgAFXhlx4F4Qm7UFvjPvQBv+P
         PmqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797910698; x=1798515498;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=33OJ6nCvvTXASgjjyn6lYtZgS/Bfu3KZQ5B5pDe67/Y=;
        b=Afejv3gvRpbo9k1sgjlZLWAauZGk0PaWd0ojkS7N3FJPXOB7dZZA0e5VaBWx4vSZTK
         T9cAg2iIZr+jlk9QmY6iawVJVuNSRoFB4JTbJKcJQ16KZVOZPIjf4fDdZyrAo6M08YGu
         rNg4umld7AAyC9ZTNIY+ofAG/eJtOfdYBRehjkyPvfpkILvQWqq2YZpYGZW5/qb0SfLs
         Z231TA7Jv0hV0YVnUywlmSE7IVw3NX1xCnEqVrVewbN+0On7qZrjqnEQ9QJIUZe/1GMp
         4b1pi92ZCwlN0VAuniUUs6RJ80epEZPf1QXJm5eT1FIxS4VN5jd4z9XV7bVjO+LSX1lD
         JIBw==
X-Forwarded-Encrypted: i=1; AL+hErFqijvz2EBnncFfAW5973dIxBnmeKkbtyjDz54UlaPPtYVOAzhMB5iQC+pvscv1Hc3XoBP7155ClBQTSIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkK4zUarKYlORyArcRh7Ji34a01hEchFivTgxSewhJM3/08bCJ
	nKx/R63Q5ruBgGVjwMOEQPbS+d8/XH32zDTmpk2xwXXqA890xjbcmHHb
X-Gm-Gg: AZFdTZfToaMrQ/qHyQ7SKv+Z+fO/msc1A23DxNbOGvgPHVhNqYUNq5ZwMoAwTUWusYN
	QLRgCyIGrPSiXZ6vNCweFXJZi759GzgGIk08IWfDWoVxv608SVQoLnHQhYWV7ovMSFD0Atx49iv
	MTSZJbd9tXqcArjESr1hxWmsd9/GBwdRb5nNDJGzMgKW28VfLXa9svMvJ8bg+XfpY5MxQVeGE8F
	QPrlF0fu2xePKpAr4pP0jk3Tp1qAaor7KVb6weSA5VbExnf4+s2BlBL9vlZVvsQZJhk8AcJtJjK
	Jonjm8DsfKZX5ua9HpQARqXCkDQhG8xMugga4evg5cr84a5W4iEXYiWY0Zf5+lBEETVzsYzJrMF
	mvYcF0hS4VX0mPuNyE+ENrB9UuvENrxTHSNcDtHQUS3In53JsDaWn4fZ84j264BcwvQDUfUAG7X
	7nrcy9+zdNFJDmkXZvI9cZtXBB8xQlwc1Bg9r0UasmYo0sE6TdrVu84MnjIA39HdiOdcfPUviiR
	lpy6syUynn8uV2fVRtPP4x7JtYMVycBdBFBqkNKdJHUOdkCKvTgM6CxHAQSkLDDabtvYMEdNjjs
	cNyzPW/4BIjM2PI08KrOAkK6G1Q5HpCnNI267ZOlEWXEqR4043CAEA0mHWo2Tw39NI8U4PXw5Cj
	hrA==
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id 98e67ed59e1d1-3bbbaead447mr554739a91.4.1797910698197;
        Mon, 21 Dec 2026 19:38:18 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm6578163a91.1.2026.12.21.19.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:38:17 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Qais Yousef <qyousef@layalina.io>,
	linux-kernel@vger.kernel.org,
	Qing Wang <wangqing7171@gmail.com>
Subject: [PATCH] sched/fair: Initialize uclamp bounds for each CPU in EAS
Date: Tue, 22 Dec 2026 11:38:06 +0800
Message-Id: <20261222033806.217756-1-wangqing7171@gmail.com>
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

Initialize util_min and util_max for each candidate CPU in
find_energy_efficient_cpu(), rather than once per performance domain.

For a non-idle runqueue, the search aggregates the task's clamps with
those of the runqueue. An idle runqueue skips that step, so it can
inherit the clamps of a previously visited CPU in the same domain.
For example, a busy CPU with a higher UCLAMP_MAX can cause
util_fits_cpu() to reject an idle CPU that would fit the waking task
under its own cap.

Fix it by moving the initialization of util_min/util_max from per-pd
to per-cpu.

Fixes: e26fd28db828 ("sched/uclamp: Fix a uninitialized variable warnings")
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
---
 kernel/sched/fair.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index da0d9e19c457..cb184c5e62a4 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -9761,7 +9761,6 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 	eenv_task_busy_time(&eenv, p, prev_cpu);
 
 	for (; pd; pd = pd->next) {
-		unsigned long util_min = p_util_min, util_max = p_util_max;
 		unsigned long cpu_cap, cpu_actual_cap, util;
 		long prev_spare_cap = -1, max_spare_cap = -1;
 		unsigned long rq_util_min, rq_util_max;
@@ -9780,6 +9779,7 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 		eenv.pd_cap = 0;
 
 		for_each_cpu(cpu, cpus) {
+			unsigned long util_min = p_util_min, util_max = p_util_max;
 			struct rq *rq = cpu_rq(cpu);
 
 			eenv.pd_cap += cpu_actual_cap;
-- 
2.34.1

