Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400412;
	b=BES/BARAhfg+zIqbwxOMT+FX6fMrH+lqAITp+o419TjEwlay5X5P+JwItx8VQnX5qvMS
	 qhidL5IaNi9wjemW5ZNyn5t+gDkcUDg4WZI0iAHMvAAORpYkL5i/9IFqJabaQOYrVYkgc
	 5Ea4Z0WrEIPe1AbFJJZHr9MNf6Lbj5sxtR4idERpFX0c4MCAoWg75CYbPVrQeHIoIrF2m
	 gWg52x/kLKadJRPxrDEKKYfArFJwuuS+KIOoUAZ0nCVp8hy08Dq4R6zxZmXfQazgraPkp
	 6Xa7lmuxPRqfXWNwQYG1KlZT3zpZoaLmK06zNLxN/D44s/g5/47hmzEXMwOX9yOtRJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=r6fyCkYvioIi1REdCupESIuRbQa13Sa4lJpjQW+WNwI=;
	b=zs8JHZhK4SUizM+N39k4LXPy1U80OLj7lazUP/dpsUddUb3XMq6eY4AZU4gnzE+9yxzI
	 2w5OcMitF8ALbM0pvz7azxkjwboJAyBOn0Ymm2iyCacJAGiPIgJOrT5FolkVbTmeXEEOS
	 p+rvgj6Wy7bvSGVZMb7Td+2T8IJ9dyzYD11zYmjTXy7EWBKoFAlS10n0gSSQbOP9zIsNa
	 Qwh9d+N/eR1a+xnB3ZDPkatC7qGKBsDE3szTdYRK1vFFO9T0kc/P/ccGgDWq9nYDeulqV
	 mQYxQ1MMx5m25zx5MTCAXLlIJEgWp5e17QKzK+E0W+tJGTBgVRMUGlF4LZmW3vSHrzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Y/AwTwzL";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0438B606A33D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0438B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y/AwTwzL
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so1960025eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400411; x=1798005211; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r6fyCkYvioIi1REdCupESIuRbQa13Sa4lJpjQW+WNwI=;
        b=Y/AwTwzL1F+x0otLSpJd1M/VX7RLtwFUr7zz4XxPdCUKtTLyeJ2DLiXZsXvGodFL9I
         5gnt3wwSVcWHcqolxa8DcSksolsS9K7O6Yui7MF7Ss5S2WJd2P2rax/BBHzMOeNYg1QY
         AHoD6eK+FixsaZOzrhPvYLEC6K/P+UZW7IpdCKElBhQ54LUyfZjWzejVGN6v5WjAIlyh
         rDL7Xe5u1HOnclfjpErkrA+475NprqW9hfwx/Svqw3RdnZxHVMFuC8TZuS9tU/9Gex79
         b/UWWZk1vNfHqlcrYrUMMWzLmkgT74AXgvLWVWCUrrpXbE/J26yc2sz5zwqIbvM+VNhc
         teWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400411; x=1798005211;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r6fyCkYvioIi1REdCupESIuRbQa13Sa4lJpjQW+WNwI=;
        b=okKXjW2FD+Ak5sd4kMTxWRNe7CTjbTpyPEQK7cIUg0pz0LmdoKSsOsCu+Kwhw2jcgP
         y0eXdtBkvtHN/3n96487eeW9KMo/NuSFQ4vS0BOKPUs7wGeHBmqOJEwLGhjCiLr0ZHDE
         WQCQyitYMbi0SlJDN7rYkeYO88we6DR2NRR/gKbgFqfGbG+y3pCxWLhfzUgYWlu8nz4g
         UxdyLlcYecOxPhZyBreLDZRBY29kSVNaoQkWWNf3zkmtgk2Gz8aFqiFKQ4QEXiME44bj
         FJZXH8kHR3Cq3X6hGTyzB0FUhHnITEocfF5OzEIi+1iikHE2zI8/WFRL+jj96vF9Z76U
         Jv3w==
X-Forwarded-Encrypted: i=1; AL+hErEt+F7NVPnJ/JlBx52BX7QewWr6EBPI4WwRJtLfltAt8vW+ro/4O4S2EDELtDqEJOKLgBg5bVcXd6pcYaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvtYFzNasbMFZTzVyeOmBt9O9zJE6zh5QUBAlSN+/5EQ/LTH6C
	+uFnVOTJxufZWhYdn2tMn9AyyiASw21SmAvS/IlH4W1xyJcEk3jlVSkyitTai/WYnAN/gUQhrq5
	R89dG5bbx9A==
X-Received: from dyp21.prod.google.com ([2002:a05:693c:65d5:b0:378:1191:3e95])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:b50d:b0:387:4b48:637c
 with SMTP id 5a478bee46e88-38a53f8f63fmr2368375eec.8.1797400410854; Tue, 15
 Dec 2026 21:53:30 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:54 -0800
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-6-irogers@google.com>
Subject: [PATCH v14 05/24] perf disasm: Fix NULL dereference in lock__parse()
 error path
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When lock__parse() finds ops->locked.ins.ops via ins__find() and the
inner ops->locked.ins.ops->parse() returns a negative error, the
out_free_ops error path previously freed ops->locked.ops to NULL while
leaving ops->locked.ins.ops non-NULL and returned 0.

Because lock__parse() returns 0, lock__scnprintf() only checks
ops->locked.ins.ops == NULL and passes the NULL ops->locked.ops pointer
into the inner instruction's scnprintf() callback, causing a NULL
pointer dereference.

Clear ops->locked.ins.ops to NULL so lock__scnprintf() falls back to
ins__raw_scnprintf(), free ops->locked.ins.name so a stale inner
mnemonic is not left behind, and clean up ops->locked.ops (using
ops->locked.ins.ops->free when present, falling back to
ins_ops__delete()) matching lock__delete().

Fixes: be81908c2289 ("perf annotate: Handle ins parsing failures")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/disasm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
index 724e819f9320..f0dcecfa8679 100644
--- a/tools/perf/util/disasm.c
+++ b/tools/perf/util/disasm.c
@@ -545,7 +545,13 @@ static int lock__parse(const struct arch *arch, struct ins_operands *ops, struct
 	return 0;
 
 out_free_ops:
+	if (ops->locked.ins.ops && ops->locked.ins.ops->free)
+		ops->locked.ins.ops->free(ops->locked.ops);
+	else
+		ins_ops__delete(ops->locked.ops);
+	ops->locked.ins.ops = NULL;
 	zfree(&ops->locked.ops);
+	zfree(&ops->locked.ins.name);
 	return 0;
 }
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

