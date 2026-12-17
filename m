Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550348;
	b=WkfLbJorWsmtuh2vHWmqVuPz25a4KtuehBIYKPDyUxWJ4jaO/jLpuqZm9g5+UYtpEhkF
	 ZxnvP3eQZSXLaBP37wWOZQrTRVayiXayChUFCqzBEbDG6ri0thQKkmziJnOkPrFLttbRX
	 dtGhLmVz0CsVy8JE/Wc4ta/TBShyOKrOU3ivvduISc8oH0aDYyYftkwY8WvWCMxlR1nhg
	 x4g9gdewhBGxl84ZF3IXt/bY/gc/lBC+1eqaCvEAsYtlimSOr1etxjXvKmzESHvzL0Z56
	 cbCaHdjiTShMv4vzu8/x0r/8abUgCPFMgC6cFm4c3b70y/7Y1PDZVQ9UHIBImSdmnTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Y83U5vloix3/eIFoeZM9zMa5M5Ax8M8E0fHgcoOwJqU=;
	b=dwIqeFl0cheJMKkHpjC2MBK0UK2J5DZQ4wlCuYz4DPO+wcX/G/30/xY73cLZLmfXqLt0
	 a2TOBiUlAEGqI9zFW3QEILwrB38brGgnnkKh56oKauCaYEtmoOWrSdwgCaLlMcl6DKJ1K
	 eAMasQvCPUjyjBAYhXfV7A0U7SyHi3zsMKeCuEuId4tGXUCovEhLBzMWTN39l/N9JWx6F
	 tWHUfQv8gVl1dveVMgbnOxk9MQcM6bPkMkDkrjuymCMcPC04Apj6W8pEUR5WqjO+1UBSG
	 BwGjXiVsorZMrcxyRGxmqyx9gFBrVTK4nJnoHgxBNu5JdBojf5MZMAqUdsyxRSyc0/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UrC3ZUCD;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA702606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA702606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UrC3ZUCD
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-466d41a1d9aso1898031fac.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550347; x=1798155147; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y83U5vloix3/eIFoeZM9zMa5M5Ax8M8E0fHgcoOwJqU=;
        b=UrC3ZUCDIJFRlOi0g4KwNLB/r4SpG6JP2roqNJFb1b96JhcQ6STH4dtFIWD+4eF8y9
         3EHKQAuePotESVSMgzG+0iCjNVIzOdq/KREGU4e027zZfqZt5LIARHgAoXUY0kZRHg9n
         FisRVqpRghQtQxcAz3MeiKuhlqMvWxHlkIRyt0x/5Xy7gKzs12qogPc9hzY46Ak3USB6
         +FyBBHdM/I89So4rN7Tnk1rwvF0agK6F+Y1gf0mbpYCxWaKIRiZ6Lv3dgtfgLbu+CgwF
         TfTds1IpJLd4GJxH6ISrIUqONui4AKkBnBD7mO3IA3wn1dgh90Tdd005Y6uOnBOH7PEW
         XMPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550347; x=1798155147;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y83U5vloix3/eIFoeZM9zMa5M5Ax8M8E0fHgcoOwJqU=;
        b=MbCJnJXpS7qt9HFYEN+5PHbr1pdr1r/rOkN3FnXkcZMWg3AAlV2F/YpSfFhtnh0DGZ
         L477jI9oyDedDnLlLh1v1IA71SZUssvpUdgM+/+ShRPQechZsqkzeogtd20VL5fRW4Ji
         yiU3epGy+10tfv/xVY/td6Y3KtvoZpdMxtgwRB7h6bKpGZ8ko0nBlYK+OQZSiax9upYN
         Fc5v0Eyk5n/Dy+wX80CuZpgaJm7gufrvdIidmK8OemKFiQ3oKwTCfXrrea/r1siYq6w9
         fw4CJ4SbwVFfoADQ7lMLTZKqoDEAjUcbjzj9wI8B66ZmuHrLqWc/hsLF0InrOCN5WNgt
         pNdQ==
X-Forwarded-Encrypted: i=1; AL+hErH2w3z6rWZraQHQPKww6zzK5aISHvPxopgTjfs4jBbIxYp9ZZ8UygBUu2k56AeQCWKUp4X+JQ8FPV40byY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV79fJC8REHco0+0AOVC1eCw0CMaMko5w7V783oxVMxHr1A4Tp
	0lNcfuu2c59mLSTIjVwa7+3SV8G8Ma0suw9hESmiFjxd1bn4yaegG7Pw/7ofUpuFbnHaLyESiMW
	1WPfuzmUHxw==
X-Received: from oigs27-n1.prod.google.com ([2002:a05:6808:68db:10b0:4f3:479c:2cd8])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6713:b0:503:8f9d:f11a
 with SMTP id 5614622812f47-582716db06amr3074877b6e.29.1797550346502; Thu, 17
 Dec 2026 15:32:26 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:33 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <1cf3734e49c7f41e7367467eb93b15cd5ee58775.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 04/36] bpf: allow CSS_TASK_ITER_WITH_DEAD in bpf_iter_css_task_new()
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

Allow BPF css_task iterators to pass CSS_TASK_ITER_WITH_DEAD. Policies,
such as BPF OOM handlers, can observe PF_EXITING tasks with
signal->live == 0, when checking whether a cgroup already has an
exiting OOM victim in exit_mm(). This matches mem_cgroup_scan_tasks().
Also reorganize the flag validation to make the additional flag handling
a bit easier to understand.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch allowing CSS_TASK_ITER_WITH_DEAD in
  bpf_iter_css_task_new() and simplifying flag validation.
---
 kernel/bpf/task_iter.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 89661d74df92..ccd2f08efd97 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -1083,14 +1083,14 @@ __bpf_kfunc int bpf_iter_css_task_new(struct bpf_iter_css_task *it,
 	BUILD_BUG_ON(__alignof__(struct bpf_iter_css_task_kern) !=
 					__alignof__(struct bpf_iter_css_task));
 	kit->css_it = NULL;
-	switch (flags) {
-	case CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED:
-	case CSS_TASK_ITER_PROCS:
-	case 0:
-		break;
-	default:
+	/* Check only valid flags were passed */
+	if (flags & ~(CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED |
+		      CSS_TASK_ITER_WITH_DEAD))
+		return -EINVAL;
+
+	/* CSS_TASK_ITER_THREADED should not be set without CSS_TASK_ITER_PROCS */
+	if ((flags & CSS_TASK_ITER_THREADED) && !(flags & CSS_TASK_ITER_PROCS))
 		return -EINVAL;
-	}
 
 	kit->css_it = bpf_mem_alloc(&bpf_global_ma, sizeof(struct css_task_iter));
 	if (!kit->css_it)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

