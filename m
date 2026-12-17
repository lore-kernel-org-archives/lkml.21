Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526148;
	b=bH9G1Hfo6Xrxbz85ojdiUCa9AI8YP5cR45KsenmPeKp9Xdpi19z6HRIX4qVYP02X6Ick
	 DXPHDFF1VfZSmbTdVnrne1hGwyn+MsrvSj/0AJcBB2uwLqmG+tn75z5m4ERDLVPQn9Pb7
	 U7NekFbGLosBrbKngjArAGX11QKyjtA0JHJUGOxrSsMBerDvjYepkysKb6nPKBWcKXENc
	 dTeRYkVfc+Z9Y4xQMmC//zOsGlSuymXJ7XGVj/JgsAd0f+US89eUu0BXrKOinNlWjsTQB
	 AVZUUEP4BBIfNY5BaHFZKw7eCAFhePpxgYUd2SGSwEHjiEMgwxCLwwae9fu/p2s3LCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=LwbgRBIocuY2r5S6KbOdoFn2D0qPFjq7S3whl0jTuQc=;
	b=KVDuIv0nLQFE4/+gIVtZLOcqY1dDcqnYLHIeS0ObfihdkIfkKtwTPX1TyhWITeZve6tT
	 uUxrEC0Vm9ktu+7eXSY0WT/HNFeAYnwwusy35CksyF7VsAm5aS7bF0wbElbYruirVOSq1
	 ppiT9M1iQlXQAfTkfP5bLpb+170ULa8EOn273+W+B63UShaLxYb7VPC3QvCe7O2gW/t9U
	 514WNzj+cYIAAwZOxTO/p+E+EYR6vwHQ5qASYanlB2f9i2Va03FYikkfRP4q+arlvBPqU
	 kBHHPODeYvOsXDJ4Pg8nAGqkC9s7+xrpv1GHB/FbEFwtdzbPEvtrPIp4borXx89rvFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TZ+clMAW;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55410606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55410606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TZ+clMAW
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5ffcf15feso435565c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797526147; x=1798130947; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwbgRBIocuY2r5S6KbOdoFn2D0qPFjq7S3whl0jTuQc=;
        b=TZ+clMAWIMqg4N9kOfthuX2WVxD4LuysE2vXBbTSps43NvBi5TrZEpmwiuvMrZaVex
         qs5abyqvepDVuw+JUH98XumJi7KNr4PwPnDJZ+g/fKWt4emDQMbR9+vOsnYAdS9xChhW
         JXMzl/qzo84zJiqRMVfUoJ6C1EpjaGd7LeEyi9F8O8xnrtnjUEkEiLFTE7aKiUKc8+4n
         zyEX2bgLLD8aQbGAgUyH+su5b9/ucMre9kQy6iBrS3eiKYueGL/CDgjtSskTNKCsOtk/
         7QY+HISe41CDeEWkFJkZ4FkUgjihsqL1Zd+geP3rwUM85b0tmi68iG95xGKpRgJB5fzy
         j59Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526147; x=1798130947;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LwbgRBIocuY2r5S6KbOdoFn2D0qPFjq7S3whl0jTuQc=;
        b=CTJ9n5R+Gi1szsghyRpPMTkKPk6vp3AnRPSlA6i7nqRS5L6nhekv/ZM8m9bDLSvH/b
         +kL0OCluXZkqw+nx9PTMxR3cEQB1vaT1HA6mW4UnpNU8i0ZG4CZdqY9MBvI9/mh9q8Nh
         Qn1DHjcUdo0EGcsS3DJe3pPxBA5FeW6o5qFkNvFpzdM3n+SpAfus9y7PdJpzJE9viP72
         J15W6SPoqY1Hg3D+VYvXYWZZzHbWm6RDRwJxTCEfW8eKoj1h0lxgeRshPzfYO5+Zucj4
         IrclZDdtkc2vOSs7JdAYdoCxbZwnmzwvh9gJks7/7MD4KoNplsRPsZ24BZg4PqAUSSyA
         raFQ==
X-Forwarded-Encrypted: i=1; AL+hErH9VT4jS99N70S0iTSawFITCFPU8uboZU+vSaXTSNBsPJ61kAGI90lLOTW7W4pdewT4xH+Xq7NT3/8KNe0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNqcJcqbNiHrIU9L1TpocEx9nfAiNrWyYsprd1Q8IFMVY09JXg
	kaE8mRt/gRb8VO+sKT6YHaO+THrFUIE11M5aIEjU8HhbBxCCK50XadITFNXkeG2r1+hjnr9VX3x
	AV8xh7g==
X-Received: from dlbvg26.prod.google.com ([2002:a05:7022:7f1a:b0:1b2:43f5:b296])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:54:10b0:1b7:7637:2543
 with SMTP id a92af1059eb24-1bc038f16e5mr2528147c88.4.1797526147023; Thu, 17
 Dec 2026 08:49:07 -0800 (PST)
Date: Thu, 17 Dec 2026 08:48:53 -0800
In-Reply-To: <20261217164853.3671152-1-surenb@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217164853.3671152-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217164853.3671152-3-surenb@google.com>
Subject: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling is supported
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	surenb@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
enabled, so every percpu chunk gets an obj_exts vector even when memory
allocation profiling cannot be used at runtime. This includes:
- when it was disabled with sysctl.vm.mem_profiling=never;
- when it is not enabled by default and was not requested on the kernel
  command line;
- when it was shut down due to an initialization failure.

If kmem accounting is disabled as well, this vector is never used and
its memory is wasted.

Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
instead of the compile-time check. The early parameter is parsed before
the first chunk is allocated with pcpu_alloc_chunk(), and support can't
be turned back on after boot, so profiling can never get enabled for a
chunk that was allocated without obj_exts. If support is shut down later,
chunks allocated afterwards have no obj_exts, which percpu allocation
and free hooks already handle by checking chunk->obj_exts.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 mm/percpu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/percpu.c b/mm/percpu.c
index 3a42265a79bf..60439d34040a 100644
--- a/mm/percpu.c
+++ b/mm/percpu.c
@@ -68,6 +68,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/alloc_tag.h>
 #include <linux/bitmap.h>
 #include <linux/cpumask.h>
 #include <linux/memblock.h>
@@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
 #ifdef NEED_PCPUOBJ_EXT
 static inline bool need_pcpuobj_ext(void)
 {
-	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
+	if (!mem_alloc_profiling_permanently_disabled())
 		return true;
 	if (!mem_cgroup_kmem_disabled())
 		return true;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

