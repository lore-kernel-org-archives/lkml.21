Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074199;
	b=GFmFA0wd00xlPl0eHNMqgj56+kjplVflgAsYF3/7eC/VXTkTs+5GKvFLzvh9sxAhHC+V
	 9jugfyw/ICGuqaqdEGIBbqTtgLqx3XQpaFVMP8rXgZDKZC19gC6pz3epJ4s/CLN8yZB4y
	 pT4ncWAzXcaUlipML63ly5a/b6otMbWIFrdLrsAL+cE9plv4xn4emedmaNjjTJZhRYMdi
	 8o6t8GttFvcFPvuIbLireN4ws0fTHyFJGb4mDxlyhP6lO2bxfIZXpxXIBdPy/NCXU50Fe
	 mnywmUPG05dF+Ur3lQZSZdfVdHcPcGhqtixH9lU656ESknMgaeAj7vc0EGUlYGkxeEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FVM/jZJ/+oHMVGSczHAW8mexJ4T4qKpbx87yhDCZ1a8=;
	b=e3TA+jdGlyUtjOv9cwvoJSZ2oQ+Y860uyQxz+krO8yOOuRUOV/b6cc4v9h1sJF6OarJY
	 HFmd6thoXm9odUtXySyZMts649jz8wnd30FHS13v2ag/WV4c6Rho+A0KpXurH9sVAu+18
	 n27kOGANj5TQ3JU9n2dTNGt+vZFAxfRN3tzBqn+OSs6Mm0GOr7lKsw8UkMajW2b82bhn3
	 jTP5xHPWXfDFbYSqIFhNxVAUYb6Ap7V4+cQVt8XGbkSuRtjpANQRgW53SpMg0nS52DKW1
	 gZ6Ca07prTMkXfAseQPoCif5sduG9o57oUFQqTWUu4u+GWrD5MFaiHtbbOtlgrV0Qjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpHpFBJt;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35161606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35161606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpHpFBJt
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-5898b2665b2so1016089b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074198; x=1798678998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FVM/jZJ/+oHMVGSczHAW8mexJ4T4qKpbx87yhDCZ1a8=;
        b=bpHpFBJtFycmpEf6ZTWJsGG8ZUacHjTCS062LjT6zgP+NeIIHcARKfZulKrUbi9ZNs
         vrjLRMF29l8sSszRhQufOY25aacrkEeqO+proBk8VodnRQRO0/mBmVpG7af5u74P8UJj
         /O7JMjMH0P3mYHfQSrGMddxX4wxhAIidTSJS4ElAJDGrxdBgpNjtdRNozEfLwYFNp054
         2tR69Lbh01aVIc4g6HZIIzwKs3nHQSAc8cJWkP65n0LDmdMan7Z7RLLjiPdEMCuzG87+
         5i774YZ5b2QlNkjQTvFiYVpq36O+3j+HZrvoY7K4syGpxTmB/1827YCoythR1SsFYEZ2
         cATQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074198; x=1798678998;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FVM/jZJ/+oHMVGSczHAW8mexJ4T4qKpbx87yhDCZ1a8=;
        b=0bmRxcqlTkTysUmOty99I6NodB3ykmutIwOFCf2d1+Ib74ZAxcZ2BXD6NG3cn44PcG
         1nKbvWxojw+tFD2y6rr9zGfcjkrWuz3rBWPSkhkuTScoj7Fs+jflCJziJGDrh6KAu5vS
         tTpEy9vx0sZ325vPS9Wtn5XQDn/YWQ7wbqza8eNqA79TPcbnXOO6fykFohtX4qJP+JGm
         doI/zqMfPF65gDNqMsx+v5xyzZIheSE6YbLS1nlooFNMYVlOk3fAI9Rf8xnORlk/2q4L
         u8lCzLCxfHdezAdPpbM+v1tCpI9gS2CZ+ME+pzjQ0K/xFKLyD4BeiVKZE5qEjz7RnSmG
         lrJw==
X-Forwarded-Encrypted: i=1; AL+hErG36gZ4KpNeMCA2vihiR6TSFpY7RPIxjXYJPTgnFH+ttCdcGoHUJ1Lk5xKGWWnaDAv5KKYr+S3X/lUFprU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEedxQTbrH6BtQThC9TfeIOTiZ0m4M3ef1vrr/L6CxoIvCZo01K
	qHlZ7wXjQ5BdOh5kFOfb++wjCIbpMISTzsmmxy1dw64GASruZ15xmPFt
X-Gm-Gg: AZFdTZd0MgLakcMklC7Ei2dfeehKEp/r2WKkBhm76tCFrJP/AWa3HFs6AieOC0Ly10g
	wWAVoesOQ608GCC/8okCgCaE3LiLNI3sAQCElcJ72f5dJWFuT9FlIsCTeProNCBeCG2RSsNx76o
	klpDlk3qROjHRdnLQNG8pFEEdpq9a31sEXs3RTELJkHCrHZ8z9IXlpkP5grvoYKMh6PcTHXDilE
	x5LQcRPMn14dPChdszBmKl13HGkRXNH0u5fzFSZ9ZU50nzAMgkOiHKsb/gUKExVs6nAXJgN3KHl
	Hc7rSmDEnEYkw8Z1F3+/iXrT5uv9zM4l2VJoChkNJbWfKIjGyYTVKpts6JE86qXm1BktcqkJTBX
	aghuUgqBukUWG3LZD4+1SGFm4nz1uBbIQt+AZWRqhkGhaI5OgUsoWNZTPrGc1IoPMSYj+ChyCnm
	p+QeT7+Z1E3v/ddhqHMe0HdzaMM3t3dTc3p/y1CorAujf6ucmoDz9YK+ATkdIXnrm79dcVEeyZO
	WREXqoUyhWsxpIzN1JTvdvPUSgrma3Q5ibjrUiu/HaOXuo0t+JNTCu6wUJAiytU3gzUArW/eBOP
	i44Txz1zn1q/yS2eJR+MEg/CFFfBkeSQ8UrmVxbxOMt2FJ68GYkVPDf89bOTFNwZFw8SW/Uk2G6
	qjRHn7N6WA4puALI0SQfz5nMlE7GOMmY=
X-Received: by 2002:a05:6808:c2cc:b0:588:9171:c765 with SMTP id 5614622812f47-5899eacb070mr6055093b6e.58.1798074197986;
        Wed, 23 Dec 2026 17:03:17 -0800 (PST)
Received: from rain.luddy.indiana.edu (rain.luddy.indiana.edu. [129.79.247.43])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585664aad72sm10955150b6e.8.2026.12.23.17.03.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:03:17 -0800 (PST)
From: Gengda She <sgd1818520@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Swapnil Sapkal <swapnil.sapkal@amd.com>,
	Thomas Falcon <thomas.falcon@intel.com>,
	Kan Liang <kan.liang@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>
Cc: Luyao Bai <bailuyao1997@gmail.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf header: Free CPU topology on all write_cpu_topology() errors
Date: Wed, 23 Dec 2026 20:03:00 -0500
Message-Id: <20261224010300.3592671-1-sgd1818520@gmail.com>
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

write_cpu_topology() allocates the CPU topology with cpu_topology__new()
and frees it at the "done" label. When do_write() fails for a core_id,
socket_id or die_id, the function returns directly and the topology is
leaked.

This can happen when perf hits a file size limit or fills the file
system. The callers skip the feature and go on with the next one.

Jump to "done" for these three errors too.

A static analysis script flagged the leak. An AI assistant helped
review the finding and draft the fix, test program and commit message.

With perf built with AddressSanitizer, limiting the output file size
forced writes in the CPU_TOPOLOGY section to fail during "perf record".
LeakSanitizer reported a leak from cpu_topology__new() at 40 of 77
tested offsets before the fix and at none of them after it.

Fixes: 2bb00d2f9519 ("perf tools: Store the cpu socket and core ids in the perf.data header")
Fixes: acae8b36cded ("perf header: Add die information in CPU topology")
Signed-off-by: Gengda She <sgd1818520@gmail.com>
---
 tools/perf/util/header.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

The file size limit test covered regular files only. A separate issue
remains in the core_cpus_list loop, where perf_env__read_cpu_topology_map()
overwrites the error after a failed string write.

diff --git a/tools/perf/util/header.c b/tools/perf/util/header.c
index 9eec6deee190..4574519148a0 100644
--- a/tools/perf/util/header.c
+++ b/tools/perf/util/header.c
@@ -732,11 +732,11 @@ static int write_cpu_topology(struct feat_fd *ff,
 		ret = do_write(ff, &env->cpu[j].core_id,
 			       sizeof(env->cpu[j].core_id));
 		if (ret < 0)
-			return ret;
+			goto done;
 		ret = do_write(ff, &env->cpu[j].socket_id,
 			       sizeof(env->cpu[j].socket_id));
 		if (ret < 0)
-			return ret;
+			goto done;
 	}
 
 	if (!tp->die_cpus_lists)
@@ -756,7 +756,7 @@ static int write_cpu_topology(struct feat_fd *ff,
 		ret = do_write(ff, &env->cpu[j].die_id,
 			       sizeof(env->cpu[j].die_id));
 		if (ret < 0)
-			return ret;
+			goto done;
 	}
 
 done:

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

