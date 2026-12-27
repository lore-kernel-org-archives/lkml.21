Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798333431;
	b=nSaLYIWu0qa5y5ps5RywaPLahDXt8bIUtkRbHDGASbLmg8FESwm5B7k/zkjDuW7KnVH7
	 0GlNVTkP0Uj8gXxaIwjMNTvTNokSYIsDIpbkISkEk8vh1veBs1vOaoVWTpu4wYKvmkhUp
	 nPZHgUNh0XjPY333gDfCdDYFDUz8OsU8s2PDoweHehFhaVm3aRKIyAOsOuJhuwYTYzrFl
	 sOdUgEil6/ZoFQoiNuwHVHGrzZy8/Q+FBBxjr1ZvaR2UU7jqoNp5Oq7hkVN4By6CrWlRo
	 x0DC0CT0l3ngfDT+FPnBKAJ3KW676vYvjiTElZBFqTIL9a8P7TufOI6GP+I3ntVIRYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798333431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8LZlQn1jTi08HJiicAiisZnJF0kE7xmALdxL0E99JBM=;
	b=iIjfQ6jbVlC5fHsZQBOocOBpKOyz6MRomjB9lyPYwf57rRnM7plAOlslJVBzf79eC8DO
	 6lxQxKwBnfNqcLPjcQZVjr+g+Eb+YTvOFOrGKxs6JjMxE/xE24NQTAaYIdJf4G3CNYNA3
	 2OldQXdGUDWkjsTiHI04iAt+as0cSJApfUiUFOQZVIEdtGyZ8Tho7cmsDhBPPMwVddRQk
	 zWHI4jq/t7OPoyRfqBoyk8kBp0eH28cmY52jxhLl3Ek/5rZEi/UK9QFAmcQprKUE73SYw
	 ETGE7e5iXg6SQ4eFhdRzeJzyylApomIJeo2XWk4QyOcd9UpT1UC21W7w71djsHEkDwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXryI4Cp;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BFF606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94BFF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXryI4Cp
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38abd922fc3so6588880eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798333430; x=1798938230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8LZlQn1jTi08HJiicAiisZnJF0kE7xmALdxL0E99JBM=;
        b=FXryI4CpSivXtkxrXu+unIlSl0Uiw2lynQWwZ0JZ0LAHKZcpKMR+8XLmQdl00jEzy5
         L0bb+ySJb3qVegUrPZHVcJc4K/u1kDkpuo+kgAxtXntSX+tECCH2C6zPUtcC9e1DNuYg
         NCvMqNFXxxzyeQU/qVb7NaE4n9Di5EeVNoMkLxgyTZZq2nakKcwQEUlFUhYJMDPNONID
         qRbSdqCsJQ63SEwOXYTWSqXq+I1oXDIDHG12M+04sCxoxuaE+yvmp3+oOVAcdQ74SEN4
         B5e8VNWoTgGxfFVLDgGMkXqx+XEA/vl5ZK5QWVnolWX0Hg+pjrSTJ1k6KjoWiTs5sp7F
         psfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798333430; x=1798938230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8LZlQn1jTi08HJiicAiisZnJF0kE7xmALdxL0E99JBM=;
        b=tn6xCvAvu3o0Bdyydx7VUijXNGH/T0EHdYEPWc6IYFZI/WKAGoIkI9uTn0EenJXSbJ
         Ly5MLPOLTzFHSpdEgoW8XP7+v5XFxZpmPvegrvh39Im1FlKDJLzUgFG0Mlu+rkadjh+6
         IQAhZgnJ74RoHkwfifhxyIm8qmbzl1fblD0uFircP3iwoCU9e5MIqKI+ogeTAtBGMrZm
         BJN2BTrmFq3VXosT4haV4DBuXm8qU+klytycLYdQMrQ/DVzSrWRD+Y1j4OWmny6VLDNO
         3KGPoHuhOW3MJBU1qIiHWKiv+RFRX/KZR6sRltysUAqxJjLrPlUFbBqQUVtQFEFs573Y
         wXAQ==
X-Forwarded-Encrypted: i=1; AL+hErEUTAEM+t645BECVSPApic6A2RH/ED2mhhXY0SkBDqmut/8C3uf/q80lP9y7ztLdku+VgTr359jwIRKipY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXzrDYYoEy/6xvf3z0eDSkV4C9UK055sHt3J8ejN1gba25jIWs
	f4f9PXQX9uh+T3x3/GhNSF/bFy0/qSj3L+EtBEMlMgL4GLFSowhRlHAc
X-Gm-Gg: AZFdTZcm0yMGZauSsWD2RhQqTaqpAXLvtA5tLY4bxsQ629mC/erL1Og7kywNXYuGcyq
	rBw1loMs5xfaa7Ger/HLornon9lI0BcQJiRmkNRqpzfhJqJTUGFl/WTohvWfQqCXEQDZQa1KtPD
	0FDVIBk9ocB0mLI169Ia0c9ArutafbK1+oPFn2zgWlv+FIPE5GFnrqyL2x5XbsY//Y/oQvmrH9n
	9/UEA7M12qGjB+tooGyI66QbnxFHuOMDUupFmtZ7ieeJrkMGpjzFEgFBWTQKssX07OQGW17H33v
	m0zDQBUe4CG/MgB1j6Agj5CTVnN8oOavG6DqIeo8GSBHn4nLA9cO0BNhQbH5oRAazoyMO6F75u4
	DnJVZRsBIZrHfuNrv3t/mEkgN9nZO5qljzRjEYWE1mOv7QDjrqsUngBvTsZCHl4Dbxn86WiZ/kY
	hH046EFTxerMBwMfTpBdZynuUKoEESJEvigIkCbyf/tJJrN4fvX/+tYQIsPSHrFOHfz7nkcyQmH
	mCa8yoEq8+rulwaQW+KprjDYfkh8KfGv/h+7eSHpIyKUSJGzYwzoE27xZ8VBRiGlZGJ5MOOBzDf
	kx1Wvdd39/BXQYy4a8migvL16o3cDlN7ajwcnsQQYx1mrjYfbX8adlbPRFKUlXeMT6BF9LzHMM0
	KOgYbwt3I5Rmt3j9dzkAhyK52+GW5bcGO7bb5
X-Received: by 2002:a05:7301:1691:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38b278ff3camr22507681eec.27.1798333429527;
        Sat, 26 Dec 2026 17:03:49 -0800 (PST)
Received: from MacBookAir.net ([2603:8000:bb00:6468:295c:251:151c:e556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm13396783eec.18.2026.12.26.17.03.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 17:03:49 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Emil Tsalapatis <emil@etsalapatis.com>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] tools/sched_ext: scx_simple, scx_sdt: Document the sync wakeup stall
Date: Sat, 26 Dec 2026 17:03:45 -0800
Message-ID: <20261227010345.181-1-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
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

On an SCX_WAKE_SYNC wakeup, scx_bpf_select_cpu_dfl() can return the
waker's CPU with @is_idle set while the waker is still running there,
and simple_select_cpu() and sdt_select_cpu() then insert the wakee into
that CPU's local DSQ. Two tasks that wake each other through a pipe can
keep the local DSQ occupied, so the CPU doesn't call ops.dispatch(),
and a task in SHARED_DSQ that may only run on that CPU can wait until
the watchdog disables the scheduler. On Linux 7.3:

  sched_ext: BPF scheduler "sdt" disabled (runnable task stall)
  sched_ext: sdt: kworker/2:0[94407] failed to run for 30.480s

These are example schedulers, and they are meant to show sync wakeups,
so keep the behavior and describe the limitation where
scx_bpf_select_cpu_dfl() is called.

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
v2: Keep SCX_WAKE_SYNC and describe the stall in a comment instead of
    clearing the flag (Tejun). New subject, and no Fixes tags since the
    code doesn't change.
v1: https://lore.kernel.org/r/20261216200009.99151-1-alizademhdi@gmail.com

 tools/sched_ext/scx_sdt.bpf.c    | 9 +++++++++
 tools/sched_ext/scx_simple.bpf.c | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/tools/sched_ext/scx_sdt.bpf.c b/tools/sched_ext/scx_sdt.bpf.c
index a1e33e6..c487913 100644
--- a/tools/sched_ext/scx_sdt.bpf.c
+++ b/tools/sched_ext/scx_sdt.bpf.c
@@ -616,6 +616,15 @@ s32 BPF_STRUCT_OPS(sdt_select_cpu, struct task_struct *p, s32 prev_cpu, u64 wake
 		return 0;
 	}
 
+	/*
+	 * On an SCX_WAKE_SYNC wakeup, scx_bpf_select_cpu_dfl() can return the
+	 * waker's CPU with @is_idle set while the waker is still running
+	 * there. Two tasks waking each other can then keep that CPU's local
+	 * DSQ occupied, so that the CPU never calls ops.dispatch(), and a task
+	 * in SHARED_DSQ that may only run on that CPU, such as a per-CPU
+	 * kworker, can wait until the watchdog disables the scheduler. A real
+	 * scheduler that does sync wakeups needs to keep track of such tasks.
+	 */
 	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags, &is_idle);
 	if (is_idle) {
 		stat_inc_select_idle_cpu(stats);
diff --git a/tools/sched_ext/scx_simple.bpf.c b/tools/sched_ext/scx_simple.bpf.c
index cc40552..77fd75f 100644
--- a/tools/sched_ext/scx_simple.bpf.c
+++ b/tools/sched_ext/scx_simple.bpf.c
@@ -57,6 +57,15 @@ s32 BPF_STRUCT_OPS(simple_select_cpu, struct task_struct *p, s32 prev_cpu, u64 w
 	bool is_idle = false;
 	s32 cpu;
 
+	/*
+	 * On an SCX_WAKE_SYNC wakeup, scx_bpf_select_cpu_dfl() can return the
+	 * waker's CPU with @is_idle set while the waker is still running
+	 * there. Two tasks waking each other can then keep that CPU's local
+	 * DSQ occupied, so that the CPU never calls ops.dispatch(), and a task
+	 * in SHARED_DSQ that may only run on that CPU, such as a per-CPU
+	 * kworker, can wait until the watchdog disables the scheduler. A real
+	 * scheduler that does sync wakeups needs to keep track of such tasks.
+	 */
 	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags, &is_idle);
 	if (is_idle) {
 		stat_inc(0);	/* count local queueing */

base-commit: 94ea9cc2f3c168e53e6eaceeccafd30232a9cb63
