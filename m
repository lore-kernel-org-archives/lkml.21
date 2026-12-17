Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550375;
	b=YfFa3mgI+osVsoaVgV0QNA1qPXCTg7y7oWgb3RLrK6QAfNfx+d/WUVoWmkcXHZLm2kNl
	 DemF6aWyxhLHN+ezswr1KLANSTSS74zl7LApp5x+Ll8ihJ5n/bUsWSbdkRrv5DqL2pFhl
	 NexG6nGo5j5yX5cFSXXhHEA5+mbS3l6Dark1jgPZEqNFoMQhEX8ETMOdilkDwH6zWNY/6
	 ZbypFxoCrR+o0Lmi9AM8QQqCAfV+LptNzI4Fg91KNWv269Ii8rB8oQng7Qn8fTFgn8dNd
	 IF/VCBUqnES5DBzUrULmk/b9CqS9nTNh2jYHdb8iMFUzvLLKS8WU0I/zftC7q2yzsCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fTnxnAdu3m3cyaZ0Hf7CeexjRYPygpZaxUm5oM+MD78=;
	b=pi1MkNQYOpo7Axpyj131Cwzff29aLjJr3ftO1nco5PnBlia66scpb4jT1Oh6ml3WiXXH
	 UDV9CUnubbAbdCtuGJqwSO1IvKYUYjdj8e6T/KoVdvC3hRJUiU9idrtaKqKRSr3GAx1Cq
	 u0CjFvMdhuqoGlvTa1PGrJqfXfhuzkYbxDz0ZL3LGnNeUnLEdp7V+a903oxgQBAZUPh99
	 ZL010DYRwVSvqjqmRDkccqMSPMcx5rXdWKIly4xfw+XLfmqhgkQKZVgUgZAeKH2du+dQZ
	 njhcNu+yFtOOa/wYJHHzVOIh0rk4PqRv1cobMuqW2ANhd2VsR1KRIab/wEoPHqxARQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GVV4aaBN;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720876076C20
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720876076C20
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GVV4aaBN
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-862b952fb06so976332a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550374; x=1798155174; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fTnxnAdu3m3cyaZ0Hf7CeexjRYPygpZaxUm5oM+MD78=;
        b=GVV4aaBNrRmma8RcoQPPLxMOKOE8YaOEriaN6uu0GmpxgINLb+C504ax5RhFbes0ok
         unOtPphKzV3ASmf4rSH4j4rbd1e1I351KxyzY+Wt4X7p1uILSnRVpWFdBfIwXNKO/dSL
         VtdUFzADGvX8zeyikV8GchUcvgXFflF+/si7xQ5bOqWZQmAkb47b7oJkt6+AZeyufH/4
         5O8R/VxtAfaO7HJQfC1oOaltUT5zcQoz2PKFPRP9O3aDwkMAyFXrbXOQCnPgX+KHJlem
         qC3a8QkNbDdIiNxBx+Msqxp1paek+IRB+YAt5NBz/kG1PWB8lEnXJaToX2ITfv1lxLxz
         fiLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550374; x=1798155174;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fTnxnAdu3m3cyaZ0Hf7CeexjRYPygpZaxUm5oM+MD78=;
        b=p9bBr8RpEER/aVdDQFgde8ROY+Wrh59pt1LlxOzkBG81YZhDHYjZm6c6hzMLs5hPIc
         0Pan37upSyVGT2h6AUhLjMgS5jeTE81IJQbhQxmmRg8gZR/+2X8oyM2QjGQ4mcXtvhW5
         QUqUzlXnpKTxdTA4QguCFcdhtKeTaWXcSTJTf1V+tkQgtZSqtqsmi156WPwn869aXPvV
         zb6T2KQshxWLPs7K475SNEWMygsBw6X2pGJi7+rdGyUmrmoa0QQmdSoPT+FO7lfvtVwv
         h49amJ9Gz7o/vpHyCTOFHs9cXghjMVptHFT1sVuWnpDmmDzcMScj3LijoE/VxNLGB+Un
         snTA==
X-Forwarded-Encrypted: i=1; AL+hErFUEGVkMS3t+JoUzzi/VNf5w3xeMa0aH5Ztg71DdIvcCROMDQ+XaJCcFvqBLpzJtl0nSwCQrqNLBlMe0Js=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhL6wZzmT0+oyAoBcIHyjV6gSPYWQ8JYBkxu8cEuUwmPkkB0P5
	O0bj/0h+DAmLn39lqSMo4q2QLs24yKMXYD+hP0htyVfH7CM5R2V3ZP7IHJRIWUHmFwcwmprQLMH
	6hg4Oav6IJA==
X-Received: from iopp11.prod.google.com ([2002:a05:6602:a1eb:b0:9eb:6433:315])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c85:b0:71e:183:4d37
 with SMTP id 006d021491bc7-725cd414dffmr2486384eaf.2.1797550374152; Thu, 17
 Dec 2026 15:32:54 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:55 -0800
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
Message-ID: <f7267acfaf71a5dd4b844cfb901e908b5333ddae.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 26/36] sched/psi: add cgroup_id field to psi_group structure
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

From: Roman Gushchin <roman.gushchin@linux.dev>

Allow a BPF program attached to a PSI tracepoint to identify the associated
memory cgroup, store cgroup_id inside struct psi_group.

Note that the root cgroup aliases psi_system and keeps cgroup_id == 0.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series.

v3 -> v4:
- Guard cgroup_id with #ifdef CONFIG_CGROUPS and note root/psi_system
  aliasing (cgroup_id == 0).

v3: https://lore.kernel.org/all/20260127024421.494929-15-roman.gushchin@linux.dev/
---
 include/linux/psi_types.h | 6 ++++++
 kernel/sched/psi.c        | 1 +
 2 files changed, 7 insertions(+)

diff --git a/include/linux/psi_types.h b/include/linux/psi_types.h
index dd10c22299ab..597f6fabf688 100644
--- a/include/linux/psi_types.h
+++ b/include/linux/psi_types.h
@@ -159,6 +159,12 @@ struct psi_trigger {
 
 struct psi_group {
 	struct psi_group *parent;
+
+#ifdef CONFIG_CGROUPS
+	/* Cgroup id for non-root cgroups; 0 for root (aliases psi_system) */
+	u64 cgroup_id;
+#endif
+
 	bool enabled;
 
 	/* Protects data used by the aggregator */
diff --git a/kernel/sched/psi.c b/kernel/sched/psi.c
index d89c40902492..571266028a50 100644
--- a/kernel/sched/psi.c
+++ b/kernel/sched/psi.c
@@ -1119,6 +1119,7 @@ int psi_cgroup_alloc(struct cgroup *cgroup)
 	if (!cgroup->psi)
 		return -ENOMEM;
 
+	cgroup->psi->cgroup_id = cgroup_id(cgroup);
 	cgroup->psi->pcpu = alloc_percpu(struct psi_group_cpu);
 	if (!cgroup->psi->pcpu) {
 		kfree(cgroup->psi);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

