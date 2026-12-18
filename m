Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559856;
	b=nikXl59a7HQe6e6qcRzshiWhCPgiOB8TrUv4rKfhKv5K32URjnjUeWTalz+a67aCgd3U
	 8zkabY7PF10B5t8FN4SYxBFDeYq4hWgy79/l1uL8/+UA1aDKOsPZLD+tUIol8Qa2Xadlh
	 tjSuH+1wdBMCSAMsJ2tv8GlCM9md62iij2hJTcC8GCeApA8kJNOEkKtZLyk9aBucK1OlH
	 CR5kv+ru2NRbz0b69v+Pm8WGVxEP+wuKR/YUQgJEkFiftUUXfDHJge3wrxkI4lRz747yU
	 9zUKklGw3KAEtFo2AKp81+hQLuEm7ZgucLx+F2bt7aq0n48VG0Ng6im5hQFAv46CgrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=roPfhuKZKYUD8AA9O9+Vum2QLQh4Z67Fok4QNpluoCg=;
	b=35vKqlh2ZV6+1bFUcbp27XMg0O0b6hajdTFGZKThee2iGuOFwj7tcsH0NMiwcc3j0vC7
	 Hxu2wncZxRWq1ynYVkpBiXdZvE4Uo81HX6xPmeUl1kxm8Y8/2aXPTDq2a24kVKVdAdilw
	 Jqs3WWVao2odAGxWCJ7XU/1i/wWpDKPMWsSnZIP3u0LfJ7GKVpo4BsIZXc8m+jVjoSqxC
	 9DuaM9B91mp9xNjs+09MIzcjRwIb1cuJEJMVNAIEQJ5zSOYF+STSs8fYdsx9Jr9D8tppU
	 5fASw1vI6n4TLsVHnq9dz7Zt0ndlEGMSYAtDnNXRWyrTMXL4HGqHbJIt09WrNk0REWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FOYQdZhb;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD814606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD814606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FOYQdZhb
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so93820a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559855; x=1798164655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=roPfhuKZKYUD8AA9O9+Vum2QLQh4Z67Fok4QNpluoCg=;
        b=FOYQdZhbzfY+aa7UI31mv6u0Kmdm69EwLKA3Xtsuf2TaAdci4ZZlG6G1YQVi2U1N3g
         KBkkJFdfKlj+ZiIMMuRiC7ntp5RIOUtDOeS+yvs1L6wqspWvYZWrnGx1wvSdipDKwBCR
         Dxw5Cnc3w7vriBKN/dfFsBm3LU4D5BqncdsfiGCgaN6FMy5CTPnCLjHVIcTpt8NCvJfk
         PIH1zf6U0a4CDzQMOm99YBs2Muu8NMcpyRXcIulY4KAIo2JTSS8wfr7oDPQVVJbSskRX
         l7QU2Cz1lxj3ouEn2U7mYeu6ol/8uEc6Z0paP97F/NZerkVVcqre5X1dhR1anbd2U6+S
         4gHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559855; x=1798164655;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=roPfhuKZKYUD8AA9O9+Vum2QLQh4Z67Fok4QNpluoCg=;
        b=inVdNs1J5I/eg5b58ixSh0ocqy1A83K/g1i0Rf6vaErTqDERKQwByke0lAre56R1Rf
         1wRzKMcClLzJtyQTyBJHp30eL+u7/lDIv0q272G7as5USMk++W8Brc89wfE7X7kMPNPw
         1gyQWOLre93yAwkmARJ4fWyTEPhGK1m2ZRol7KMPRxpioFtCyw/Or3BE4KM45EQCLa5e
         AtADLNY8rr8t7nTVqbrnSCGRe/wO3QTrrpN9pNOHagOl2Q8rrmamVwWaDJt80t1vJoNf
         8yBgHYFy6wUc2jYVFeiNPHzzlpxLDPFqj8jmN9+LLDBdnAytTdFTAhc8YH3jjM1rpHVS
         UoZQ==
X-Forwarded-Encrypted: i=1; AL+hErHiWjEvMkCEEUiM/C+9RcYWwmoh7RqpjAH/f/48UxZmMeREYjSMb1scrNCxi0YwZXUqx9FbUwc707z6IIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMDS1PvYpmeb6SPRiPt6fWKbOgk1t9SE7IrnQBHJjb97c6uOCd
	ppu6iVtSay8gBFGBaSh+Yn0yiOTXzpp3xYWlE+0bQlfK5bxNf7Or+zSO
X-Gm-Gg: AZFdTZfrzCTzuGrPk+g5J9tpvOV01J1I7d0QPAe6fZzZH/pLdTMxtcd+qNQyOasDbe1
	gzaeJxtHnDMKFzfbZPHjSLsSrrB34SeR/+zOKPHrCqkhiBMHx3BTaWYZWOFG4Fq0CUDUboTrx6D
	GV7Zaf822QxmhNR5mZuU6rwBMCKQ3SkFfbG4LJr3C0cPNLWvs+yj6/HZkvmFb9o6blAdAL0t1+7
	E0KZWwzlJmo9u4pOmiDmgoy82BQf4eX2jz/BMZpsu3kx3X2EoXKUDd3B3p1+fBlDvLyjiB4yoqs
	AjXfSLU/6r8VrWfjbDAdALG+LD/7FKL057kSH1hi6HYNlKcqMwtuU8ibPjp+ylzAfkhW2ZQBqBV
	jcLXPNkM1ZibV7Lx+4me3vTrgAY41CdyyGd/9mAk6nq9EyUSry2xBlUd2nu+IgkEciVxcnpnngD
	qD/dMO5xla/4X9tuUVYKt1Lmjhv5OMi2pf/0A9uaGtvRZBDAUZk2P5c9Bj+piARHfHWljS8hgvH
	0pFCAuqtm64yWX+sG/SP/tsu6jP04b63hlFkDm3PpkObNHfEpXsgzvaW9IRseFfSeau1cV73gbv
	FVSnWJbiS0Q3I9H2+GydK/ZjhDJdp/TqQqGrzeTmxL2XJJKRBRthS47X81fXH+suO+EMgSh/aLY
	ragR+whnR1RaT47lVZTHpBScwh45pbQcnOS0F5CFi4i5cY9jn6+2lntf56hAihwSdBKnhMlGOHw
	5z5yrAPMo=
X-Received: by 2002:a17:90b:4a10:b0:3b0:a1c6:95ae with SMTP id 98e67ed59e1d1-3b970177f54mr1854350a91.31.1797559855110;
        Thu, 17 Dec 2026 18:10:55 -0800 (PST)
Received: from localhost.localdomain ([2605:bc80:3010:503:f816:3eff:fe99:6bb3])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm19019811a91.16.2026.12.17.18.10.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:10:54 -0800 (PST)
From: Zhouyi Zhou <zhouzhouyi@gmail.com>
To: rostedt@goodmis.org,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: lance@osuosl.org,
	rcu@vger.kernel.org,
	Zhouyi Zhou <zhouzhouyi@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing: Prevent Tasks RCU stalls during trace event updates
Date: Fri, 18 Dec 2026 02:10:05 +0000
Message-Id: <20261218021005.3859623-1-zhouzhouyi@gmail.com>
X-Mailer: git-send-email 2.25.1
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

While running RCU torture.sh (QEMU without -enable-kvm) on PowerPC VM
at Oregon State University's Open Source Lab, I observed a Tasks RCU
stall. The kernel under test had KASAN and full preemption enabled.

  tools/testing/selftests/rcutorture/res/2026.11.25-01.47.53-torture/results-rcutorture-kasan/TREE01/console.log:
  [   33.880621][   T85] INFO: rcu_tasks detected stalls on tasks:
  [   33.884442][   T85] 000000000305f20d: .. nvcsw: 2/2 holdout: 1 idle_cpu: -1/0
  [   33.888292][   T85] task:kworker/u34:1   state:R  running task     stack:26784 pid:91    tgid:91    ppid:2      task_flags:0x4208060 flags:0x00000000
  [   33.898029][   T85] Workqueue: trace_init_wq eval_map_work_func
  [   33.903505][   T85] Call Trace:
  [   33.905300][   T85] [c000000007ca75c0] [c00000000031c7ac] nohz_balance_exit_idle+0x58/0x1e0 (unreliable)
  [   33.908446][   T85] [c000000007ca7610] [c0000000002aea3c] wq_worker_tick+0xac/0x418
  [   33.913225][   T85] [c000000007ca7690] [0000000000000000] 0x0

The eval map worker can spend several minutes walking the event list
in trace_event_update_all(). With CONFIG_PREEMPTION=y, cond_resched()
does not schedule. Preempting the worker does not count as a Tasks
RCU quiescent state, so a grace period can wait for the worker to
finish the entire list.

Use cond_resched_tasks_rcu_qs() after processing each event to report
a Tasks RCU quiescent state even when the worker does not voluntarily
switch out. 

Tested on PPC VM of the Open Source Lab
of Oregon State University.

Signed-off-by: Zhouyi Zhou <zhouzhouyi@gmail.com>
---
 kernel/trace/trace_events.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 49d135bc2fbf..876d40f86064 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3770,7 +3770,7 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
 		/* If not updated yet, update field for sanitizing. */
 		if (!updated)
 			update_event_fields(call, NULL);
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 	up_write(&trace_event_sem);
 	mutex_unlock(&event_mutex);

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
