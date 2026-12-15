Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306287;
	b=tzlkBl9OqnRWy3ZAtTmV3thl7ZfTUjGkyforOQjSw0ty6bmuH2YefYWE6PQlj8eZXOUA
	 9U+WezVehWdRkPqVzYfMLOgoep3DXxRogd0JH/RLgu24IVyEu165EZMgiwsnD76jmhENd
	 kXYl2q7ZwgW8W0S/10cKstOzDjDq7Xdk8zrMaffP4NPzCjYRFmG0fiKHx8ZXsNCZM7yD9
	 hihletSEHUEgws+7ng2l7+xSpGVhYZm3gghjpiOQU2g2u/jdReIe9BfKsk0rREl6uet2F
	 dc0eFL7rh0lZP8cmI2xYcdjGZFsYzXeXyutNqGiGdnfEmcKpAte0qySpDj5NxSvVVMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dslK0RoIdEkerIcnKtXpkhh2E58SK+rMiTPiAsZBAY8=;
	b=FXdxqCn6kkXAZl/ddf+wOR8bohLORqi6+tbJFsQ6R0kTZ9DECEdsUJMXLMBokCWSbCbD
	 zWwsfiIAXUSlzTsGqXUorb/9i7PXOIr+E6oqlXBHUjqDBKSJy/aW0cYGLmduBH9BNbNKN
	 pm2TXoozUPJ57Fc9walcKN8taum2W+SsPhbFHKQFyA/xtjB5kfzXudwHs2UhvRuPZ1K0p
	 Boop1+IgPEp76Zuvwb53czHvkfkmEXCiwRB5XHOR/C2cFnZ7hU1eKSKIEdllzcjHjGtn5
	 rg6r5Sy6RmOA2Gq7GsJF1MEdXeg1Ck2OBoi4LevqlVUIR1fJ0ze7bGTQfyosS1npTrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYVOHCwa;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731AC606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 731AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYVOHCwa
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so154923b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797306287; x=1797911087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dslK0RoIdEkerIcnKtXpkhh2E58SK+rMiTPiAsZBAY8=;
        b=VYVOHCwaDiRIEx1ezXpM7HE6BOLTrB/3/juWek5BcwDyZfsM7TERbq8BMvi9JNUSIi
         0pqw7NRCvOKnBVKh1e3KpKHR2zqIVgbvWC6ExtSjPjelmCwlCBXE6YxuFV1Wry5p/kgl
         XHBx5upxjBm79qBYQnLj1mgbwYhCVvcPvEsRywP/YINECItw47cjpwsd5eu4FScLt5eo
         m2eU0RDr7tc0E5VznMp6jRIOQY6ne7Lg0tRIvvY9jlUHDGEPxW0EgZbQ/7+pkXNZJDnj
         lb1HG+mYLMhLK+KuemwLMZpG9KN9yyw93y5HErBXGIZs61HZ5IGS966+6Cf5vDt8ckWG
         x6dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306287; x=1797911087;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dslK0RoIdEkerIcnKtXpkhh2E58SK+rMiTPiAsZBAY8=;
        b=bD9Lk5ZeJs6R5bbREAX5QtvKjFxvugDjBSaBGJFHeCDpNojJf89EoKLrMPIbYiHFw6
         aB3L/bJsex3YjtAQmxeIv7G9UmYSzkdwl3UrLm+kFY8qJA2IS+89xLEOHQyvLTy8IOEI
         lKNoTxmsPe5+JnVBRsdszHtPTaeMd51sp7c3Jchb8fwGArQTQs/TR35sD43ma1v/KoL7
         +yeYNFkwCc0GKdDTTfOJRCrRHnZu4wZIZV3eRrC22LxHz9wRhdFV6jHwe/zxQ9X6Bil7
         sioQk3XjWrqpNX24WEShOEoxd7ZL3VIyRiV9IiTcq21wrjFZXFF3DZgDbOJC34adoOYC
         uIWw==
X-Forwarded-Encrypted: i=1; AL+hErE7WIBY7a2XoWywnWA3R/1eWgO7XVSGZAqTu1xmQvtzhhc4hWyq4A9fs/yQJJRiSUWXtDkXCF2mv+TLyyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYrreLI0zdDHdy3dtaiC8XV67jkgv3K+gtQa+4yflLF3ZoylQC
	HoyKB7w2jbpyiavbB+A4VEqvqbpYZUzW4ZkWxPvQF8mrWxeXEXfVTq7y
X-Gm-Gg: AZFdTZeBwmrLoqrjASqyjXE2rzhAZB3TlBr5MSh31KFkCOKyuBsXfPGrAa8do9wCxIL
	Wyplx2X724UUw+XY5gnHvEF5bl+OXWKo2yw7/FKLt+uKaHVlmR9bFUtjjm84Uwu42k8xqmsgSRt
	BJNZ+jYoZJDTN4lvSdbqkTQZUYkitA80flXSuns2xqW/6EH5G2ob0N9pIHx3U5y9RXochL7noiv
	G0LWvssfSTKdP+YzJxfm9f/pRLKRilPJhgAKXKDkNv395aDdFy8YNpEoXgpQD/wjY5WDMNCaIg1
	AO7bgraEqewihJ0BGJMw71GdphtG9DnTekIOT2stnzxijFOzxUN4TwnmKyLSvTIVEdwmkNFarzB
	h0HuCaFqxwFb9NF3nVRDT+nTlOPUtODF3ahbUvWdEFZwe06/4r5UkPUlJVZm8yhqjEcOf08qs5p
	wRp8Us/c9vGqyq5LjsVVsS+ysQ+RuSjVfXGr3ikAIGxhxdmMlkXhZgo5o+KginNOgYzhvg1kb0p
	SM4KrsG3Qg29v7uNW2R25nZhIy5VVWEnBmAHW9DSPkwmtlbLo10eu4MDao+THNd9xIg2Zy3X2B6
	YyVK9sP6m0o8ffHePj11uorJtWru9wh+44KZmijI1G+xY/lcp8t42lfKiHh/RuuTrsWXK6a/Cvx
	txXE=
X-Received: by 2002:a17:90b:1e51:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b8e9fd8976mr7335875a91.10.1797306286532;
        Mon, 14 Dec 2026 19:44:46 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3f2333sm12840400a91.3.2026.12.14.19.44.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 19:44:46 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Rik van Riel <riel@redhat.com>,
	linux-kernel@vger.kernel.org,
	Liu Zhenlong <dragonliu2018@gmail.com>
Subject: [PATCH] sched/numa: Score alternate nodes with their own distance
Date: Tue, 15 Dec 2026 11:44:00 +0800
Message-ID: <20261215034400.73866-1-dragonliu2018@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The alternate-node loop in task_numa_migrate() calculates dist from
env.dst_nid before updating it to the candidate nid. A candidate that fails
the improvement check can also update the cached source weights without
updating env.dist. On NUMA_BACKPLANE systems, both cases can produce
incorrect scores and migration decisions.

Calculate dist from the candidate nid and update env.dist before the
improvement check so that it stays consistent with the cached source
weights.

Compile-tested: aarch64-linux-gnu-gcc 13.3.0 (Ubuntu 24.04),
                arm64 defconfig with CONFIG_NUMA_BALANCING=y.
No NUMA backplane hardware was available for runtime testing.
Fixes: 6c6b1193e71f ("sched/numa: Calculate node scores in complex NUMA topologies")
Assisted-by: Claude:claude-opus-5
Signed-off-by: Liu Zhenlong <dragonliu2018@gmail.com>
---
 kernel/sched/fair.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 96e6a3b1b38c..e93fb09edff4 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -3514,12 +3514,13 @@ static int task_numa_migrate(struct task_struct *p)
 			if (nid == env.src_nid || nid == p->numa_preferred_nid)
 				continue;
 
-			dist = node_distance(env.src_nid, env.dst_nid);
+			dist = node_distance(env.src_nid, nid);
 			if (sched_numa_topology_type == NUMA_BACKPLANE &&
 						dist != env.dist) {
 				taskweight = task_weight(p, env.src_nid, dist);
 				groupweight = group_weight(p, env.src_nid, dist);
 			}
+			env.dist = dist;
 
 			/* Only consider nodes where both task and groups benefit */
 			taskimp = task_weight(p, nid, dist) - taskweight;
@@ -3527,7 +3528,6 @@ static int task_numa_migrate(struct task_struct *p)
 			if (taskimp < 0 && groupimp < 0)
 				continue;
 
-			env.dist = dist;
 			env.dst_nid = nid;
 			update_numa_stats(&env, &env.dst_stats, env.dst_nid, true);
 			task_numa_find_cpu(&env, taskimp, groupimp);
-- 
2.55.0

