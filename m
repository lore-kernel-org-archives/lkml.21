Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245473;
	b=3MqX0TuAAtZ85ic5vvRLrwFmIHUzKsCLvSwU6Sl2S6aU3wG5UhB95Mh/yH7pC+9bJfBq
	 6YPT2FXXybHHt8pdDvQaS1YOPFKs+VzYjdUk/SRCDNPnxU/5blV8G4fg2wafwY7BAdqVs
	 BpEKvG2rwOQEBYPJpn4+/sEUNJelpk5/gp/w7E0xaXPKsQH+WW5yag3jcd0yiBG5mxEEG
	 nENXxXmXSDz50pdTFHYEGD10mZ7kSR+OCDP8I9gkXkjTDGE2mBh71ESCn3vgNiZnCQImv
	 yR/7vSao9oxkaCZFIPvSWkCxK92RUQtNLyhoLb6p5dNWDll2zJyuQNUSRp45jJUAh+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wA+pC8+ZH17Demo/cYJtJkF4FMeewR/IZ3shJvcAk30=;
	b=15sBRxAU3fL1agIRrDAkBNvqbDrwvRyPtcvnsrAaQK+ik6XOVh5bxS9VqkW0YQrLo7jH
	 coqoKmXZUUB1T/57XLNowQD/Awc+auHGrDtWJ7vWOR9Kx7KQb32KRzUrwMQbW5yOqNsH0
	 jphJ2AYVGVG7mVZh+O459WjLEWaZwVyVgqhKv8wh0kwNE6g7HjXUxUm7DP3mHV9BnA7E0
	 DC/HDfTQrUE15QdqnGmFgHRaUwYSJ6E/1mR2p9oJsWlX4BVLaSKK4aOAINQJzoK9h2SYo
	 fc4fr2gfkmICAuxbSj0SXvdPZv/qEBHab+45fG/flhrLo1Optyhw3W9pVTBOH8UK+lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ms+NOXZd;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58CF606A6A4
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58CF606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ms+NOXZd
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57eec0f63e8so1934987b6e.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245472; x=1796850272; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wA+pC8+ZH17Demo/cYJtJkF4FMeewR/IZ3shJvcAk30=;
        b=Ms+NOXZdFPrBcTpMhH5aKBVVm0pAz4X1SUCJa3ozAGhOT2m4iJKf/uV5HQb3B1NAlw
         +Y/wQkSnx9RXmXNbtC/EjC3+Bi8UorQkTTpExd9EbSpZaeKW8WFNOF3lyJg49PVQfttC
         7x7AJd8c3JFeUjIlDysQ9JgdOBALWths7ZG5L/2LmiZk8b2imEmV8pRAezTJEY/WZS26
         kHbTpccQ85oL5fcnbZn2TasijN+uGY5DnuW/e9wVESxaUmEY9j9w/BdXUP7+Fe27LriR
         39L+bOCF/nAV6ZSwZ6I5YADcXq6KMXkk90TVL43INoaEruOxvzYxrdGPmqNkXlvd0G38
         yOyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245472; x=1796850272;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wA+pC8+ZH17Demo/cYJtJkF4FMeewR/IZ3shJvcAk30=;
        b=cCYlAZ66RU22E9p4WsjuASHX/c4rMgVPgpskVKKEwX4x5e5rmG5Nsfc+p4VVG8HLLh
         mO3XEIqltK6MqkE6SPFwMbJ90GWUZi769rFmc0hN/8aPzORA94BeiDmwW/aPNjzIh9/+
         ZJ7XQw1u5ZhxgmyNcYdU5ZjIMM+xA3dKYk5VgEZW2uzAkXvjRDieg2TjMK0jttRaO3aa
         2FORsB7WAds9fqjNQEpNtAjGkwWM5g4+MME8o2XJ09RGx7QcZ0nDrETS4HfnmDB5jBen
         iPOXrL74SQhIIvjfybpkPp/aacuc0y2blXAjC3Qs+w7oo6qd0gFs/5nn9nLrpIB8DriF
         HKyw==
X-Forwarded-Encrypted: i=1; AL+hErGNi/2+XMpOAbt9t3Mqn513im0bKMzeKEVQioppKBoNadk/+Af06/o7LvePE45BJ7nQVThGGV1/U1NV71Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8E+RXnlmOpvb1HOcYlhmy32E6XI7Q53UGFaeqwsEAmKblm3F07
	GYOPwVxeTbBKIb6atAnhT6hgCWpqghPqRlIeUV/EPUGBBMLGMT2CbGkb+3g2kVZ1NpkgcEcK/sr
	P791o4q+7aw==
X-Received: from oifn11-n2.prod.google.com ([2002:a05:6808:884b:20b0:567:f1d2:6cb9])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f50:b0:574:9463:551d
 with SMTP id 5614622812f47-57a0c1a707amr47586315b6e.45.1796245471108; Wed, 02
 Dec 2026 13:04:31 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:57 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-8-bgardon@google.com>
Subject: [PATCH bpf-next v4 07/17] sched/psi: add cgroup_id field to psi_group structure
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

Allow a BPF program attached to a PSI tracepoint to identify the associated
memory cgroup, store cgroup_id inside struct psi_group.

Note that the root cgroup aliases psi_system and keeps cgroup_id == 0.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Guard cgroup_id with #ifdef CONFIG_CGROUPS and note root/psi_system
  aliasing (cgroup_id == 0).

v3: https://lore.kernel.org/all/20260127024421.494929-15-roman.gushchin@linux.dev/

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
2.56.1.911.g883d8bcb20-goog

