Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478726;
	b=KFqTSdnOBfzaPnd05DAXiR4BqmApwymt5/t6Ogci9/2pzCgz3tjSNvTtPE9hRYMB4H9z
	 2nbQ/h7C5xVqNDUrEaIBeLPCvAn9G1bMwmpdjplPjanCOPh/qniioccy8tVQDK/td98ry
	 eYwv8qjHS5QNRVj6JaLCkShyz6n9bQoEF/N39vS1xgI88RQIEsdg9ch82dPiz2uK0XhuT
	 QOzIsuu8vBBB5pwELdW0fiV5GlfDDi6j/RzAllkwnfaQL1yq4CHJSHdqIDJrZ7c3QXM2d
	 2aaK58LZv/sCvebDXID9aeduL64ZsJ4edK5oJ6TzciAXCqRNipRD9mtLnwL9mqe7Cjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lOcVOTKdG/PQ1gWvD4IW34GW9ISdZwO992Pslsoy3cw=;
	b=qWx85aYBC2pJlC50lLY2KHtOzM2gLjAWQKjltGyrhoeqZBcQ14LV+UADTx/k1w11e2c2
	 2atVk+17DD70KUjOPsFKHfm8LEFCEY7UlLueu+7wylKl5KkDRzOMdxoL39jfPVmsvIjhJ
	 GsTZovMmPSZ0uI76V5EPj2CAI05Gxda+ywKiTL6obRqOkzaIS4jzRUqbPMPRn+Z8u4gqT
	 5gjamKjefT0x2uEY+kYtaakNnMQZ445TfpcAMD2wX7N6sEf7w4P+AEQBFd8qoczAUssyV
	 RSBIMC9EpZ/h5vK0AWIt18jtTJOrjArxgJTDQ/K5GrmErJl7Fifz40sWOSppTHfZQOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kv5h6l70;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01424606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01424606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kv5h6l70
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso157064a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478725; x=1798083525; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lOcVOTKdG/PQ1gWvD4IW34GW9ISdZwO992Pslsoy3cw=;
        b=kv5h6l70mZvP1d6ZuUUI/3dUsz+Eq0kmlfkwi3kI9UqgID87HopxKWefCx8xIQESq+
         23iy8FYfn/CO4t5tDFmU8upf5y9YqEq1UhbRhYSFYoMWMOaiBaD38uPa5XhZ/c1SU2dW
         DxNIueMN8etc4q2xCVTMcf5sWMrdGPTmOuovr0+d7ElYYIt+jycdJrOJtsOkf6sZDvbk
         xBbZK8EgqyFUzROQK0CPA++zmjr7DGqDQkZesX0LpP+PwvQlcQumNY8wteGP1tqteaWF
         uJ9Jj/l8uassGSLsCxpcfcs4Mu9LqWu337fMIM8XO/KDaiCwspSIcbXq/K/33fXh99qL
         B2tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478725; x=1798083525;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lOcVOTKdG/PQ1gWvD4IW34GW9ISdZwO992Pslsoy3cw=;
        b=c44P3KXTQZYLTWXJ1RXXm+j9wU87iXhMsOthhcpRoEjdpR2gotNXSxb9Ocv+vF+EF7
         0GHU6WOCNK+/6d9cVz7f7h6dOP3qPfAQsEFs5V8PyPwc2lHfb4Ita0JxLa7c0xOaF92+
         sgzgEpDm5nuRnPADGISZyhWqgZnAcr/LK+FG7h+J2DSjBTCnjeNo4lzGZq49nV4J/pkO
         XbmNPCnBBC5MH6+AF6n79qK2lvB7VSdPsp+Dxj5Hpfzbao/n/DI7CRbLFD/QOs3Q/TRF
         BY7OzZbH25WDSsOv9WKW1F6ZWyTszEi+E3sCMIzX+xNaCKj80spPph42bBUga+wKRXYd
         SDWg==
X-Forwarded-Encrypted: i=1; AL+hErEnt64IDUNNEe9LowUuLcsD/eldbHxuCp8sHbySv1xrnCR2OXIdlaR02vzRVk55z/tV7qladCJKRCzzNUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7Zeo5YMirUErK8wXTrcgJ8MVbs8ZbD3aVVFdONZJWSGJgcd9A
	KNiXPy9h/ynqk2M9Dwv5OVV39dkamNmepZCQlRPGcsYWAjYC33lQXBRSjMQtdi1hYdcycFHlvhs
	OvXdoc2myU55yo7FwNw==
X-Received: from plgf12.prod.google.com ([2002:a17:902:ce8c:b0:2f4:c550:f40a])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:390f:b0:2e9:5829:9b48 with SMTP id d9443c01a7336-2f548a007e7mr5572805ad.20.1797478724939;
 Wed, 16 Dec 2026 19:38:44 -0800 (PST)
Date: Thu, 17 Dec 2026 03:38:35 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217033839.4044509-1-tsehanlin@google.com>
Subject: [PATCH v2 0/4] perf/core: Fix wakeup watermark underflow, race, and drift
From: Hans Lin <tsehanlin@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, David Laight <david.laight.linux@gmail.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Hans Lin <tsehanlin@google.com>
Content-Type: text/plain; charset="UTF-8"

This series fixes four related bugs in perf ring-buffer wakeup
watermark handling in kernel/events/ring_buffer.c:

1. Clamp wakeup_watermark as unsigned long (and cap rb->watermark at
   LONG_MAX / 2 as a defensive local bound) in rb_alloc() and
   ring_buffer_init() so 32-bit kernels cannot store a negative
   rb->watermark or rely on max_size staying well below LONG_MAX.
2. Clamp aux_watermark as unsigned long (and cap rb->aux_watermark at
   LONG_MAX / 2) in rb_alloc_aux() so 32-bit kernels cannot pass a
   negative divisor into rounddown() in rb_need_aux_wakeup().
3. Cast (head - wakeup) to signed long and update rb->wakeup with
   local_cmpxchg() using unsigned addition in __perf_output_begin() to
   prevent a nested IRQ/NMI writer from latching an unsigned underflow
   wakeup storm or double-advancing rb->wakeup.
4. Set next = head when (long)(head - next) still exceeds rb->watermark
   so small watermarks (< record size) cannot drift behind head and wrap
   past LONG_MAX on 32-bit kernels (or trigger repeated spurious wakeups
   after oversized records), without causing an immediate back-to-back
   wakeup.

Changes since v1:
- Patch 1: Drop redundant (unsigned long) cast on LONG_MAX (David
  Laight), cap rb->watermark at LONG_MAX / 2 as a defensive local bound
  so strict signed '>' stays well below LONG_MAX (Sashiko), fix Fixes:
  to cite 2667de81f325 ("perf_counter: Allow for a wakeup watermark"),
  and drop James Clark's Reviewed-by: from v1 pending confirmation of
  the LONG_MAX / 2 cap change.
- Patch 2 (new): Clamp aux_watermark as unsigned long in rb_alloc_aux()
  (suggested by James Clark).
- Patch 4 (was Patch 3): Set next = head instead of head - rb->watermark
  in the catch-up branch to avoid an immediate back-to-back wakeup on
  the next small record (Sashiko).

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

Hans Lin (4):
  perf/core: Clamp wakeup watermark as unsigned long
  perf/core: Clamp AUX wakeup watermark as unsigned long
  perf/core: Fix unsigned underflow and race in wakeup check
  perf/core: Prevent rb->wakeup from drifting behind head

 kernel/events/internal.h    |  5 +++--
 kernel/events/ring_buffer.c | 34 +++++++++++++++++++++++-----------
 2 files changed, 26 insertions(+), 13 deletions(-)


base-commit: 26ad5e531d98f084752eca22494ebcd320b9ba04
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

