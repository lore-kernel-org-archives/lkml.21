Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958553;
	b=ov649JKqEQmj8V5Y4vMstH7aWA7jn9HhY9UWj3Ow3pbVGRN+Q1see8klVrixDC10LfPo
	 m56WVxMaCjifO/T6RGAJd891B+g58AZ6VJHQs228U59zoVtWGLhidMCDUVAnY2Q9tk68Z
	 nQ4VQ8/qAchgod4zuLNGr5yibE3ew6oT635XFUSb4GN2I1FQdbeI4WuSzNoF8+WrGOuP5
	 Yy27hYOQnRXlf3qDz5dw4xKoDDZgl5ifAPGTxVryxOAho98Q4ERnp/2nsqkppiYBK8dZt
	 6LB5QlcvZpA0UIrH9EUP02tZRZlr7jMnoEwt2kZwzqxKmJA7hIuxjNc/SWu+OWV0Ykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958553;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=aflc3LrO7W7yTHROG1DP1yaC76mOWaWWcPl4lRLSKgY=;
	b=cYb6T2FjzqAGGH0Ar/4VK6Hyx1Xn/0+ja5OBckZIhPaLA5t1sk4Y4iE8kqODyvr36bLn
	 oWbU3kiw0TMHl0m/O1rfoQ3GP5YE72P8mYthMmrK3CPzpOC9b2sjH1/0O7UygqUIz0i0J
	 nlg9fAqbL/nQtveB5zFsmzOHt6u0fNAKDxQ0nmYr0IXFHkszR81y9rGi5H0v2xxpZENUl
	 QGyyqhakL7fH6Bw1Vs28Z2exyyBVgW+a2m9kDRbn5s7BW55EUlkACR/ejjo0DOxKToYLx
	 0Mb8CV3P17fMNyoQFo3GC+OHPbxmTS5f6plZ9JXx/JvqPCvJtkz0lnb7pygMzXsPU4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xu09gnXN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4BF606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xu09gnXN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D4C91F00896;
	Sun, 29 Nov 2026 13:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795958553;
	bh=aflc3LrO7W7yTHROG1DP1yaC76mOWaWWcPl4lRLSKgY=;
	h=Date:From:To:Cc:Subject;
	b=Xu09gnXNEWersOtzfAGZMIAY5sIUG2KG3NZeBD54duTCTi/3/5AYNvfXhylrD9SkN
	 9U3L0lXWadMEP/dN3xwtgYUORaLX3omr5TlErOjQHTWz5+jXL8RkY/tQCPXXFSM4cK
	 3CHeNT4B+vJ2hZUKGtZErUKNOarwa1soLTzqdwhzqmyqDOvCsSMU3Yy4axHe5X/vVs
	 ugMQLla4LmAqlAGLy1Kv6rYZG6c1gTfsnj9WHpQgZmyACLSJSeuG/EOX4IG8Zt1ljV
	 yxWZP6PGGdbFMxM3GfJIw5gNCluGI/LIaUWXkaW6TlfYuBcmNS4GkvR+4Ac5J1wGdg
	 BnVtQLKYt7NQg==
Date: Sun, 29 Nov 2026 14:22:29 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Namhyung Kim <namhyung@kernel.org>
Subject: [GIT PULL] perf events fixes
Message-ID: <awwnFWhIeR_2-Pdt@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Linus,

Please pull the latest perf/urgent Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-urgent-2026-11-29

for you to fetch changes up to 67b34211a9eb103aba474bc179fab3dd2912f07e:

Performance events fixes:

 - Cancel hrtimer on perf_pmu_unregister() (Peter Zijlstra)

 - Fix perf_pmu_register() sysfs race (Peter Zijlstra)

 - Fix UAF from remove_on_exec with perf_event_open() (Phat Dinh)

 - Fix perf_sample_data reuse across software events (Usama Arif)

 - Don't let BPF programs read an uninitialized sample addres
   (Usama Arif)

 - Prevent duplicate sigtrap task work enqueue (Tengda Wu)

 - Fix sigtrap for software events (Peter Zijlstra)

 - Fix sigtrap vs fast-switch (Peter Zijlstra)

 - Don't allow extended register sampling for Intel BTS events
   (Jiwoo Kim)

 - Use the elapsed period for frequency-mode period adjustment
   (Jay Hilton)

 Thanks,

	Ingo

------------------>
Jay Hilton (1):
      perf/core: Use the elapsed period for frequency-mode period adjustment

Jiwoo Kim (1):
      perf/x86/intel: Don't allow extended register sampling for BTS events

Peter Zijlstra (4):
      perf/core: Cancel hrtimer on perf_pmu_unregister()
      perf/core: Fix perf_pmu_register() sysfs race
      perf: Fix sigtrap for software events
      perf: Fix sigtrap vs fast-switch

Phat Dinh (1):
      perf/core: Fix UAF from remove_on_exec with perf_event_open()

Tengda Wu (1):
      perf: Prevent duplicate sigtrap task work enqueue

Usama Arif (2):
      perf/core: Fix perf_sample_data reuse across software events
      perf/core: Don't let BPF programs read an uninitialized sample address


 arch/x86/events/intel/core.c |  10 ++++
 include/linux/perf_event.h   |   1 +
 kernel/events/core.c         | 109 +++++++++++++++++++++++++++++--------------
 3 files changed, 85 insertions(+), 35 deletions(-)
