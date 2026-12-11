Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961409;
	b=d2axdJv5bP/3VVRiHXPp3TtomT2DHvUiwuVkJtMtQfxAoM4pbMSB+G/3LtBqKWdg3VMi
	 hN3xh/cpUtJuzFTcAcJ1NWmwgcoKrI57/Bqc1x6uV7stUyF9ZuWke6GhRj83LDKJRB5iy
	 9ZJgiEYh+III0pwV+Vw2XogFcK6S2/ZdSlwXVVttkzeWfa5/gozlKIAbeCJFO3e4aEMQW
	 v1qPG1eHqEZGB7v5MbtqD57kx7exH207AzbiAmtLVmBkSmKD7Vz6rDvqnhUqmYFXUBXTe
	 y6WySF2UxQc/O38i9WUomsGqqdhjnXAtbMtlDoCujWdo+EjCApwxyjSFgZhSxkXcyEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5Y2s0UBCXplBM6TfjOWZk8lLIdRZm9k2hN0vnMkKytc=;
	b=Q8LGE5H8kIqDg/fzlv2J3OhZvAlXrML9cedmG9iWt0KI6rmx95T9NdMEkxr2LBKWTig3
	 dZNIULbe6op2dtzGAi2+zlq2iHk3/ZRBsHkVQemoV+R99I7b0IqH2cuMLEDHeMjWitV4k
	 gxAGDsYKQNq5dmdooUcycXtgtWCkVCowYslXN2HvwpcCzP0CKAmyKEDsgtYE6t3bhkKli
	 zMidSsPvb0Z9ZiO6NNZ/fRLQrucTvcu7GGI1knxFwtCraP93GZsR21z5AQHyajB3aevmx
	 Y4GL4ZyQCoyOZn59PYzG0EhrbjxyVTDCy9zVk5dIE8JBEh0GkUhPWGTzH/alOW/1h4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XT06ac5w;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9E2606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F9E2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XT06ac5w
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so356934a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796961407; x=1797566207; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Y2s0UBCXplBM6TfjOWZk8lLIdRZm9k2hN0vnMkKytc=;
        b=XT06ac5wqxfTRAx1oARO9rOHXD8FFeA+3CDgUy62dLqM3FMF0dwvJUzaEYfT/TFFxU
         D3aU8OnchPgHEaGxRpUrmxexnb9VLa2h4vGHjG/DerfdAYKPpks9kDOFRkBAvEKpjQfB
         AK+SRqEfsuIh8IsrUmZ6N4BR+bzCtkXnKjeq7FDD1i1Y0M5XAmJ2NbgFtleK0Isbw1/e
         LQdxrx+DCwpnZnxrQSFxkyU80xrgl35hBddwF0ud42Bn1klQTAsTd2LrMGC94hoiGG4u
         oZYWQiiLfuStgNFhma9onF4atsEKlGSpgnA9Et1ey9LTv03EuTuabEn0Ne/a/ev2lYFB
         uq9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961407; x=1797566207;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Y2s0UBCXplBM6TfjOWZk8lLIdRZm9k2hN0vnMkKytc=;
        b=WJkMiK3nGsyLFH1GMD7e/9PAUtXuwM4mNwZDAlx4iq2g3skU5SdRu3nqS2L/of+U9q
         /Dm5TYqQ7Tr3gUIMQLH76u8tf+YyR/p4+QTxHHLkRHhxdx8SFzlmcdRhFo15jTK/t3UE
         6Cr9OrHUbu//wMNpZMuwPjMsj6LqNy29cn1yrvjTXpe/6TjF7uNkXRFiY/nlVeLYWdA0
         XhSZF66OTt+4h5EDhOLs2ZsywtfMT1OOAua50bcxSAWfMQ7Uj9VmU49ohamzpzEE0+oF
         YoerplmUTxsdTvTMNvvDiH4S1obA6+FAnWEVTU2tNPYTCHGnZPgNjNFAOkiCj4ezqAnx
         uMhg==
X-Forwarded-Encrypted: i=1; AL+hErHIvIgIzrHknczEf0VX/c0lb78AUiMJrzaS6lfKI7Qx89g3d8Hgso7R3FKRyxL7vLMGz/ENH6unMMXn4s8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9G3rRrn7mD6xAkhZBZ5+vGeWbygNg4lgqW/zdrWPSbh5C0Nlk
	ENZwCt3Y1Mfah0M7f8T3INaO+nmlZSC6/sQMhGTbsDAWdXnrUUnyJpxZh1wXMEk93LVCtNdeLcP
	sEmAHTdobQnwsKuMpwg==
X-Received: from pgbj5-n1.prod.google.com ([2002:a05:6a02:61c5:10b0:ce1:403b:b757])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:7f94:b0:41d:9393:f529 with SMTP id adf61e73a8af0-41f3299bb5emr1361391637.27.1796961407339;
 Thu, 10 Dec 2026 19:56:47 -0800 (PST)
Date: Fri, 11 Dec 2026 03:56:29 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211035632.2181390-1-tsehanlin@google.com>
Subject: [PATCH 0/3] perf/core: Fix wakeup watermark underflow, race, and drift
From: Hans Lin <tsehanlin@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Hans Lin <tsehanlin@google.com>
Content-Type: text/plain; charset="UTF-8"

This series fixes three related bugs in perf ring-buffer wakeup
watermark handling in kernel/events/ring_buffer.c:

1. Clamp wakeup_watermark as unsigned long (and cap rb->watermark at
   LONG_MAX) in rb_alloc() and ring_buffer_init() so 32-bit kernels
   cannot store a negative rb->watermark when userspace passes
   wakeup_watermark >= 0x80000000.
2. Cast (head - wakeup) to signed long and update rb->wakeup with
   local_cmpxchg() using unsigned addition in __perf_output_begin() to
   prevent a nested IRQ/NMI writer from latching an unsigned underflow
   wakeup storm or double-advancing rb->wakeup.
3. Clamp next up to head - rb->watermark when (long)(head - next) still
   exceeds rb->watermark so small watermarks (< record size) cannot
   drift behind head and wrap past LONG_MAX on 32-bit kernels (or
   trigger repeated spurious wakeups after oversized records), while
   preserving normal wakeup cadence for records <= rb->watermark.

Testing:
- Hardware verification on ARM64 with pseudo-NMI enabled under
  high-frequency perf sampling combining software context-switches with
  PMU events (4 MB ring buffer, 2 MB watermark): wakeup-storm latching
  dropped from 13/20 runs (65%) before the fix to 0/20 runs (0%) after.
- Build tested each patch with W=1 (LLVM/Clang 19) on arm64, arm
  (32-bit, CONFIG_PERF_USE_VMALLOC=y), i386 (32-bit), and x86_64.
- Verified clean application on both tip.git perf/urgent and perf/core.

Analysis and patch descriptions were prepared with assistance from an
AI coding assistant (Google Gemini).

Hans Lin (3):
  perf/core: Clamp wakeup watermark as unsigned long
  perf/core: Fix unsigned underflow and race in wakeup check
  perf/core: Prevent rb->wakeup from drifting behind head

 kernel/events/internal.h    |  2 +-
 kernel/events/ring_buffer.c | 24 +++++++++++++++++-------
 2 files changed, 18 insertions(+), 8 deletions(-)


base-commit: 26ad5e531d98f084752eca22494ebcd320b9ba04
-- 
2.56.1.987.g2ec0ab4260-goog

