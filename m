Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143538;
	b=23acNSBlNgb6dNSojb8Y1AXravES0e9JPjGLU/Icmw08sm+4GdV7EOo97c24YDnNXVoC
	 E7jhybvlxxfWHzVXOohWFkiP+sEdJLzPswBH98tN1jLLcWfZM/CarL0vQrscodYJRN15F
	 HETfP83LUhF2Y8kxEqp3Xb8aMvmCPQHifHBfG1m/SfZxk8c5HLdehkOZYwKVOfJ03789+
	 SVYvJr3plbMjtTCpFo0rrBKLN0YxJIdwaYEVFjQsASZbC/9nBwA55dWT5YK6do5UkiRy5
	 nTZYNZePqtswNflu1IKCNZTl0RZ+Dd57Qi2qkqEPVpLmtVND1YFNBQybM4GoRWe3A7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5fLpwtYwnqZsWe+Glu7aOtxLy9pZwUHkboacYo2HCjg=;
	b=ECPZiuIvDT3wSWEOhq9633EDmVNj4G+qXXlmdSozti9mJPMaHa5DKpapWrRZKzV1H0hn
	 sW1xJsQj2e8Jg/+Q/MvgnEHsMx9Jw7wALcgM3FU5Mv50wtGE+ar08mrsltPxPqqmLEw/P
	 E7bQZXFbWB7l6K2rwQA8VF150AS1sxQJmGhb5L6ZOYFTBzhVSq3KExAmH9sLav1CqxlH8
	 98pAfjXUyhRvLb/SlgvINkneJ5pPAod6SrIPhMqkz7tIsVxoJAITf9FVDMgkFSnGv0u48
	 vhPIxV4278B4hagggC3YqqQx6HPam3K+GWuprGmTqkhue87vz+r7ssvUFpXyq3D0cwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BORoGYKO;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CB7606A32A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27CB7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BORoGYKO
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso22028145e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798143536; x=1798748336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5fLpwtYwnqZsWe+Glu7aOtxLy9pZwUHkboacYo2HCjg=;
        b=BORoGYKO9+UaHcAoQEIHscg1L2ey3pBr1fnEL+7qTk7SlB4uScPssH61sGYR6aWHwl
         l4hJ92w5/DSQbq/XrcnxSegNRfl/OTpxA0iKNVoHBiRnIUmKPg6t4fyYM8etYRuIs6Be
         gfijDkfT8kTIMRP9nNCCJ1AWipVtI0NRrJkJgXDN3FN3V+vrkQzOpCiSpIJOCqQHnveJ
         jedrjkWZquCERMHFPzwmQh7CQrgN2PIxgmws4Rsvv9L0X0HxEzT8P1MQH337lBIHLwYT
         6CjSU0eXHgd5qY/31BfeXwiOJbWO+pd4bdbsPBjzVUEJHPS2jmD7LFAtMnb99wDP//Hx
         s9Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798143536; x=1798748336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5fLpwtYwnqZsWe+Glu7aOtxLy9pZwUHkboacYo2HCjg=;
        b=gA//XxL0zdhR396jINw2wyNbx2OHgplE/+VpYNXe9BWQKOZaOZ+QvS9oUO3BVzpb82
         f8mORLaduy78JQZynIGHQdfBm8rOmcEYgPaOfI7voIq8nyhd0oqMcrakFFqB/MGqrPBY
         jzZlbUsw6UL4IDTY/Xd8oq4zo+iFCoiVHuHrYqb9odVye2NaxGFncJ8cumVEpXIMvVZD
         prz4P9uXVZUq2cqM4nb92Mjdr/WefJo9+iaVp8m9WPSWJzKr5pxSvJRzCCAj5lnldOP8
         atbfaBy/9NlljAWGt+MeZVmFwOzL+kNT+aVMflmJFQNApZmGpMOkQD2V9us2WkYC8zQu
         g2ig==
X-Forwarded-Encrypted: i=1; AL+hErHxGUdJ5ZVz6VIQRzeb2ASWG8Il0NAbvclTLqVJNyksjTqjvW/ipEOiNquro84ACCCSmQuuLJEhHq/2WWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjG4xBrWQKBoQOTpKk/8qQMaMqFS46NeUicf/pNLZ1/2ouSd0n
	f72vnQh+z5TsRIq7gjU80IudLB6w3J6Gbojy8qJ+0waLZP2fboRqN7A=
X-Gm-Gg: AZFdTZedbHbt8ayhGPMflP3g/rtmvejC/byuGsrinMmaC3qA1sHg915MV6aeIl+g25M
	Hxh4tsLozj/MG64Mr6D5pfRwfKdFN7ZX0vooj+oHoncfIbeX1IeDWe6K1btjp/uxNi4uzsFNMIF
	RQ7vZQcri/1pLTrWY/nlKpp186KDe+KPKTJqQAvdedI3gx880Iu9jvqc3uqc5ZP4OkTyBUkmbCr
	Em6U5ZSEyEzY2IqaDWhr578dNcCI2LLN4ltXN7U/G91etqNP/umIY87ViHMJYBmOl3/WG2jGbuM
	GCCh6KJ51Rqh+8Bc9fL3wd5wu6So+rLoutL0njtYoWI+VUWqTtBLFnvmxsoCHdeFaukZVz+utqY
	lJR59K/UXSRBmilodKc2KCgzjsnKSLnU8g5iZ69rMw/BsAa5yunavJDLWKD/ceFlc5J0Oqwf8cX
	rdhUJocpsxFDOIdHYSLD59ICMCcl0viPcMlYMli/rUSl0kqGjobA8WBcfvVHxT1t8BxGj4/AVW3
	WkSfo77yqR3RrSJCQtMfyZNXk4LNho/g52HyyWMXDS4bWVbZ/Cehz/VdkDE516+qvTf0p5WyWoT
	9c3d7JnwqXVBtFa6NjeAf4KA7TnnMmJfnnVt
X-Received: by 2002:a05:600c:3b89:b0:4bd:cc48:250c with SMTP id 5b1f17b1804b1-4bdcf8a25f9mr156701015e9.15.1798143536487;
        Thu, 24 Dec 2026 12:18:56 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm37489017f8f.30.2026.12.24.12.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:18:56 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2 1/2] perf: Fix use-after-free of ctx->task in perf_install_in_context()
Date: Thu, 24 Dec 2026 20:18:45 +0000
Message-ID: <20261224201846.3749435-2-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224201846.3749435-1-tristmd@gmail.com>
References: <20261224201846.3749435-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

perf_install_in_context() reads ctx->task without taking a reference
and passes the pointer to task_function_call(), which reads task_cpu()
on every round of its retry loop.

ctx::mutex, which the callers hold, does not keep that task around.
perf_event_context_sched_out() hands a context to the next task without
taking ctx::mutex when the two contexts are clones of each other.  The
original task can then exit and be freed while perf_install_in_context()
still passes the stale pointer to task_function_call().  The reload of
ctx->task under ctx::lock has the same problem once the lock is dropped
for the "goto again" path.

Commit 6f85bca6e8f03 ("perf: Fix use-after-free read of ctx->task in
event_function_call()") fixed the same class of issue in
event_function_call() but did not touch perf_install_in_context().

While the pin_count mechanism may prevent context_equiv() from allowing
the swap in some cases, the reference on the task is the correct fix
regardless: pin_count is a performance optimization, not a lifetime
guarantee.

Reload ctx->task under ctx::lock and hold a reference on the task
across each call to task_function_call().

Fixes: 0017960f38a2 ("perf/core: Collapse common IPI pattern")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 kernel/events/core.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index d9fad65f4c40b..ab9334b2847d0 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -3264,18 +3264,33 @@ perf_install_in_context(struct perf_event_context *ctx,
 	 * store.
 	 */
 	smp_mb();
+
+	/*
+	 * Reload ctx->task under ctx::lock and take a reference on it.
+	 * A concurrent perf_event_context_sched_out() can swap ctx->task
+	 * without ctx::mutex when contexts are clones, and the original
+	 * task can exit and be freed.  See commit 6f85bca6e8f03 for the
+	 * same fix in event_function_call().
+	 */
+	raw_spin_lock_irq(&ctx->lock);
+	task = ctx->task;
+	if (WARN_ON_ONCE(task == TASK_TOMBSTONE)) {
+		raw_spin_unlock_irq(&ctx->lock);
+		return;
+	}
+	get_task_struct(task);
+	raw_spin_unlock_irq(&ctx->lock);
+
 again:
-	if (!task_function_call(task, __perf_install_in_context, event))
+	if (!task_function_call(task, __perf_install_in_context, event)) {
+		put_task_struct(task);
 		return;
+	}
 
 	raw_spin_lock_irq(&ctx->lock);
+	put_task_struct(task);
 	task = ctx->task;
 	if (WARN_ON_ONCE(task == TASK_TOMBSTONE)) {
-		/*
-		 * Cannot happen because we already checked above (which also
-		 * cannot happen), and we hold ctx->mutex, which serializes us
-		 * against perf_event_exit_task_context().
-		 */
 		raw_spin_unlock_irq(&ctx->lock);
 		return;
 	}
@@ -3284,6 +3299,7 @@ perf_install_in_context(struct perf_event_context *ctx,
 	 * thus we can safely install the event.
 	 */
 	if (task_curr(task)) {
+		get_task_struct(task);
 		raw_spin_unlock_irq(&ctx->lock);
 		goto again;
 	}
-- 
2.47.3

