Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112772;
	b=I+7JHvGvAGXCF7IYpiG4OKT5OJxWPVy/5ez02OeWoVQVPjsBmCYzOyBnoz2BVSdeLopE
	 EiFPwthb4DZTUuDF7NHvo6Zx2f7u2spidM7Pv8ZkZ02Gj+JjoBz9HAXm0noY79lX4u5FX
	 O0SbCVH5ZrBLkgMBM3QLVRsyY1d9QkpSQpuMMdrBYTvgeVNVSL6bPx41tbjAkZKLujDki
	 4f21uxumA3OzuwsTffgBKZvwilcvowSSr2NG4SK5SDGwcmGgdl4ZVdug5BBQYH3oMbveG
	 i6lveBhFNpjOItneoIIR1qiwJitJzrb1rXaxa4UMJmPGa8ZsNiQE6h0kbHwaFUXYAYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hgQ7qD2wn6TQv8uyMdWIQKBMfnc7ZojPa3T+7GBth3w=;
	b=LX8CbN6GqOSvxzcHCkLlOl6DR8ZqxGE6gTbVtiZET11b6iXhEOub0EfHmq4b4CMk3sGQ
	 4Q4/4eZiJqGQSuJlE+K5x2+EQ2HOurYGRfK0U6uyTq1WLiS4dxEG04mPOmORAucriYcbg
	 Zs3B9Vvfy3pBqX8Xanr2wFT6sp7tSR9djnfGgHWN2uWEH8dEZIKe+RbpWayrNeapDmBiJ
	 XS9MVX2ZhHCgU9CCXwDcWN74lA/JmMzUmnU3RZjRKnPeksP0Zwuxv+C1pY3PqH4Bnota1
	 jPpOXGXIUh84tftilTyu9xtD/6e7Dga4w72vZDYYVqZXVEG8C0SyPUmzGD8y7Omwk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQb51aUb;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807E8606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 807E8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQb51aUb
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413f6dda6so1528992a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112771; x=1796717571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hgQ7qD2wn6TQv8uyMdWIQKBMfnc7ZojPa3T+7GBth3w=;
        b=SQb51aUbkRv8NlnnGQUuud5m9hOA4gzd+amQbD+YkUnSZq+BG3f9shc21h80f7sRWi
         4ZaHY7Bur+PdgfIjs9S+qIFj4naf2rSRFdkqrG1n+u1WRyRQJ1SwlwvY39V6R1N8jaF1
         4A56EFCIKvOJkvSACpow5kc5mZSDxNPXfpcJDrUi6ZDHlGFkWLymnEd5h8ooz87XV+Zv
         oRT62y+5i3U3zFy6vNbGERcJDQzn9K7shxQEP+v2BxI7kdEg9A1TcyFTtBbEX7NoWJlt
         LHa6lG08VD+rOlPc+uXaATeniZAPGCy1cVbtUx6evl97XoUlUw84UrsLCvHtYdy4IGGK
         ugRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112771; x=1796717571;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hgQ7qD2wn6TQv8uyMdWIQKBMfnc7ZojPa3T+7GBth3w=;
        b=tVHhPv3ypFJ/JWQsPKis6t/O5Kk4IE11I84dDss6DGR+RtNza7VYo6EKCPrHEYSUga
         H/cTQOro6gkCqLuWNpFpUemZblDr2I4Hkp6CQ9Snf95XklZLI4hPqyEHX03ZeTRNQqmz
         gNPP1HFnBddZUbpWsPXG6Sgu/5ynaym5Khdd/SCcCzxAF9JZQs5GRlNXAx9taw/h9oM5
         tc5SKVCyCLtH14L/pywXlMyRyj6ChlkgXNptskwn0aprD/JnfojE0CcmZYFACjKiG+Xs
         f519Q9E2gaFLu9pJUxnWOs1g/SjiWe35ctdTE20fDDLHfcf2dQG3qEjCZ1JFc/yYYCGL
         haFA==
X-Forwarded-Encrypted: i=1; AL+hErF+sgFrSQDNjqs5cfqbiywOR9M1rPRdt2WMRDSBY0JLh+8fRObffwGoqX5ud3yyWKiU7YdU3c0mIxM7jd0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aRVCd+BaeQb3AVoD7PYXHyhfGoRAN1yo9WNTa11A+UdbfPfty
	TAUI3O0G6YP4NKFY98t/KpavXLrj0BYs0nG02q9rHMOlBg+3srg2r/Y3
X-Gm-Gg: AZFdTZf3P+QLFxVQiYMv2fGPXhlFmBzf5fBeDmDQbqSVh2sloGnjQuFvtOtxMR8/jLa
	/GzBS3NHNSbIyFjugJ8a0wAl4DdFbZvB+piES3h2JowuFMut9t9jqqQ4AmvAOMmrf0/rJg5UApV
	w01GF53WBR4/stZWZVO1aIZUiRVRw+mixuqs93ueMmKO7Ak2aTqavhBHcaap6+L1RcNnbHYb/+l
	vtzuxUjFNyISv9JEfN7mSeOtzboxcAvU3HWZVtKrBQPP7+3vRzly8uM4tPDFrmN9/FNIvVHmFFH
	6quSdhhMX8GloZ4uqWGk5duFwhBVyfWzb7im0FsAhVqAQuql0oN4/GnWaWZ5nnzO3cSzwBEKL7u
	X0ZzEFlttaYAPy0ii70bNIcRJnnSdl+yYRZHvevtN3Y1QRwtLIdA7Y6sKZrU+Ns/5mI8aq4Uxqj
	U8icxjxBKNth3bmUsTUWwfrMSd1IydO+UuFsdLqHO0ICBAZb2qNinp7Lbq72cBtAlnzCA4VeEHw
	zWeQpz/wkH70O3f3i2ZF49qQP2/bFgp1XMCLNksm0dqzx1ogHMfFeiXexHyzRqzQYMzivdy+zyq
	XRIpfEp0fQX9TdkJSFBfrOnU8TfwzWm6DjpgDrcGfD9pvpYrVBB+moM=
X-Received: by 2002:a17:90a:e705:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b41c7e4cf5mr54019757a91.2.1796112771493;
        Tue, 01 Dec 2026 00:12:51 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm59647290a91.16.2026.12.01.00.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:12:50 -0800 (PST)
From: Wenwu Hou <hwenwur@gmail.com>
To: rostedt@goodmis.org
Cc: mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	frederic@kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Wenwu Hou <hwenwur@gmail.com>
Subject: [PATCH v3] tracing/hwlat: Bind the sampler kthread instead of setting its affinity
Date: Tue,  1 Dec 2026 16:12:17 +0800
Message-ID: <20261201081217.3881097-1-hwenwur@gmail.com>
X-Mailer: git-send-email 2.43.0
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

start_single_kthread() sets the affinity of the kthread it just created
before waking it up, but kthread_affine_node() overrides that mask on the
first wake-up. See commit 60ba9c38b931 ("kthread: Comment on the purpose
and placement of kthread_affine_node() call").

In round-robin mode, move_to_next_cpu() compares save_cpumask against
current->cpus_ptr, sees the replaced mask, and switches the tracer to
MODE_NONE on its very first iteration:

  hwlat_detector: cpumask changed while in round-robin mode,
  switching to mode none

So the tracer no longer migrates across tracing_cpumask. More importantly,
tracing_cpumask is not honoured at all, and with isolcpus=/nohz_full= the
thread cannot run on the isolated CPUs it is meant to sample.

Use kthread_bind_mask() to preserve the requested affinity across the
first wake-up. This also sets PF_NO_SETAFFINITY, preventing userspace from
changing the sampler's CPU affinity.

The mask is now computed and validated before kthread_create(), which also
avoids creating a thread when tracing_cpumask has no online CPU in common.

Tested on a 4-vCPU KVM guest, bit 0 of the mask is CPU 0:

  mode        mask    before                    after
  none        0b0101  Cpus_allowed_list: 0-3    0,2
  round-robin 0b1111  mode -> none, no migrate  migrates 1 2 3 0
  round-robin 0b0101  mask 0-3, no migrate      migrates 0 2
  per-cpu     0b0110  2 threads, cpus 1,2      2 threads, cpus 1,2

Fixes: d1a89197589c4 ("kthread: Default affine kthread to its preferred NUMA node")
Cc: stable@vger.kernel.org
Signed-off-by: Wenwu Hou <hwenwur@gmail.com>
---
Changes in v3 (relative to v1):
- Clarify that binding prevents userspace affinity changes, as discussed
  in v2.
- Remove the obsolete affinity check and check for an empty mask.

v1: https://lore.kernel.org/linux-trace-kernel/20261111020755.1422284-1-hwenwur@gmail.com/
v2: https://lore.kernel.org/linux-trace-kernel/20261125084600.2306377-1-hwenwur@gmail.com/

 kernel/trace/trace_hwlat.c | 32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/kernel/trace/trace_hwlat.c b/kernel/trace/trace_hwlat.c
index 5be9031f1ffe3..fbd35f7bfec1a 100644
--- a/kernel/trace/trace_hwlat.c
+++ b/kernel/trace/trace_hwlat.c
@@ -314,20 +314,12 @@ static void move_to_next_cpu(void)
 	struct trace_array *tr = hwlat_trace;
 	int next_cpu;
 
-	/*
-	 * If for some reason the user modifies the CPU affinity
-	 * of this thread, then stop migrating for the duration
-	 * of the current test.
-	 */
-	if (!cpumask_equal(current_mask, current->cpus_ptr))
-		goto change_mode;
-
 	cpus_read_lock();
 	cpumask_and(current_mask, cpu_online_mask, tr->tracing_cpumask);
 	next_cpu = cpumask_next_wrap(raw_smp_processor_id(), current_mask);
 	cpus_read_unlock();
 
-	if (next_cpu >= nr_cpu_ids) /* Shouldn't happen! */
+	if (cpumask_empty(current_mask)) /* No online CPU in tracing_cpumask */
 		goto change_mode;
 
 	cpumask_clear(current_mask);
@@ -338,7 +330,7 @@ static void move_to_next_cpu(void)
 
  change_mode:
 	hwlat_data.thread_mode = MODE_NONE;
-	pr_info(BANNER "cpumask changed while in round-robin mode, switching to mode none\n");
+	pr_info(BANNER "No online CPU in tracing_cpumask, switching to mode none\n");
 }
 
 /*
@@ -423,15 +415,12 @@ static int start_single_kthread(struct trace_array *tr)
 	if (kdata->kthread)
 		goto out_put_cpus;
 
-	kthread = kthread_create(kthread_fn, NULL, "hwlatd");
-	if (IS_ERR(kthread)) {
-		pr_err(BANNER "could not start sampling thread\n");
-		cpus_read_unlock();
-		return -ENOMEM;
-	}
-
 	/* Just pick the first CPU on first iteration */
 	cpumask_and(current_mask, cpu_online_mask, tr->tracing_cpumask);
+	if (cpumask_empty(current_mask)) {
+		cpus_read_unlock();
+		return -EINVAL;
+	}
 
 	if (hwlat_data.thread_mode == MODE_ROUND_ROBIN) {
 		next_cpu = cpumask_first(current_mask);
@@ -440,7 +429,14 @@ static int start_single_kthread(struct trace_array *tr)
 
 	}
 
-	set_cpus_allowed_ptr(kthread, current_mask);
+	kthread = kthread_create(kthread_fn, NULL, "hwlatd");
+	if (IS_ERR(kthread)) {
+		pr_err(BANNER "could not start sampling thread\n");
+		cpus_read_unlock();
+		return -ENOMEM;
+	}
+
+	kthread_bind_mask(kthread, current_mask);
 
 	kdata->kthread = kthread;
 	wake_up_process(kthread);
-- 
2.43.0

