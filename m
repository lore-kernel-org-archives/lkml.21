Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283456;
	b=VmLQWoTEQ5/XTap5U+jSLOjUXi6HPoekPnfSY8xj5WGZR7FzZ3vmmo3vDrPEBtbQ4X4w
	 KruAZLb6RpkkctXco2Z1ctfrsAXp/C9Idmj5XAdqRNYodrK36bEUI/5MU/S/Vi0MnOWO4
	 lIlmPP4OV8bnRfZNFKEa2obgW5ucD7A/lq6cBw3E+0ZIG+TiFKLyTAk8Q9FikvVrWhsdR
	 zI9AxffKmrcKOqHK9BehqeQyXNsxA9Fa5rKJqrOYOi8i0WaQU7gITW8i3Ct7r0Jk1ZbEK
	 5zBEc6DL6OzG+Qh36GHPNrhMFHiH/Kugk4h/9ckwfPzThkKriLAvNeQXVsd43BEJ4kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wEZZcD+NtOpVfHc5TNKdJNdeVXGST2OsziRzfURlL8Q=;
	b=i5nbb9GDLDGC1pFJi8Xw1iNYgfZMONFOuZO2ErfBw0swwTmj6vlUi7mXP5Eg8mVtcX26
	 2d6ewytl12sZhLDw4IHSOIfCRFNQzWRQYSK3ZyW+UrPbZAX9HpdJ6La18FFMYuWg46WAk
	 ysck+5Lh8SVKwIdg8FxfZUBLaNx/AqsMl02BCl/dqSaMPrmGG3UBPbwh2fPcD5A4EutnL
	 OsXmrhkCtAcZt+Hrmd8oAKX8+bZd3alI/H6K/rcStP4LsYtX8mSA3S9tuZJzNM2r4aSlm
	 VQyi6dR3R8fp5H2QicDsHjKuUkYVIgeSdEdd+v2ZgLabtVFNZylYWclSAvIYCAzXISg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQ+R6337;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8926606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8926606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQ+R6337
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f066274caeso71961425ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796283455; x=1796888255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wEZZcD+NtOpVfHc5TNKdJNdeVXGST2OsziRzfURlL8Q=;
        b=CQ+R6337MjBfssCYZvOgIiUC9jizxpnwt9Q+U/23hUh8g5ttOZFah4YUuMzwT7fX1d
         tfJJd+6vtACqJA+TYFoiWnNNSRyY0Uw5ldtiQUzVLzDlUFvhpI+BTJqVRiYXlarMd4JC
         dHnNvShZiBsKkeK4J8nRU4in2cp5Ft9vPQMLoHdEEkrjqXz9b12EfEWppCd16wYtEgbt
         SSMT8H3OctfJl19uatadkyFAuZDho3R5EN1gZPmWr1wMtQynuok0g80VX5enW4Hd6CwU
         0ONLuFIUW73KfQrlKsIGlQ4jhvMRKrVdy1NoEHboZOsfhX9Iz0QlmECfN4vgbBG4h8A3
         CLeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283455; x=1796888255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wEZZcD+NtOpVfHc5TNKdJNdeVXGST2OsziRzfURlL8Q=;
        b=KINyQXZ56BSz+AtefEx+G+rfP6fFsl2QV9Yg1UnvflUkWEXUDrXPS85LpnZv3L0SqM
         VouHxV5sqkrc8gvVSFzzDvjtUSiUWzsLqMsaKF4WfeHaFSqqtl241T+DsAmGgpsAP0gk
         p6XtZ1AND9SKp8Ht2qQ0Jkagi9+eW1FT739PUwZ+4BaT0mVIcxPnUW5ce4jTAQC3cPND
         AvvtNXvVuDkoU9CBH98SjaW68T0oFuNbC0swWb8mTjby8eKnqA/3uVeUSAWqGme6VC8z
         j93wTWomSwBgsxPk+olYHLU7oWLg8HDFnN9gOlsZIiE7tgM0YIUDyNJGmDurGIEAcpZE
         OWlQ==
X-Forwarded-Encrypted: i=1; AL+hErFWsfUU0lLK6+Q5yeul8Wv0ZzNB6c3D03OAOv/GrIpIWPCSLG9gwS4/TqA/FJucfMAPW3nIvEus5wxzDXE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/huwlsLbydNvkxtbG77ESAGEjo0e57EFd22f+i7hkYbJDjVo0V
	ZXy4zq/clDJHa+CdAO65BIWrZUTOSVeeVXvojInet1dUUjA/VqxYsgGn
X-Gm-Gg: AZFdTZd490M+4+gGH10OSgwDWQJEz1dGEjg5H+UAsOBh73feXpdhh43D+dPWZRcj+Cx
	sqq91jSYak4bO9XCtqCy6x2K1PCiS84tHXg98/nrCZ/zHRDNFEJkx9lTmCLyBPkDPtzIYpfzOiE
	5dJxFiU9euqetd60v5ZS06CX4h+TuN7pYnNvZT99I+1ZzcQziUvg0+Ibugg9Aq7/ULsBZCc5lEU
	/i1JtfnQ1aVPP7qqMkO0aqHhgWHxhkNSovQeX5UJatg1mMOfnQV8bQnjxtGdPM60ajq57uW/gTb
	oST8ssvc4biasAbmfvJtwVNTkvoT4oiSnRP5tlbsE35bmIaZSNSzT2bIgMQ2F2o/+uc3E6rkqeT
	O6LnEthCfAvF6NS8wFP4peHOlW2eDNcT9vjHcA88/lXVJv+5SMqc2PT1d20LujGA6HXUY55/c6V
	QaU9WxAoEtivw5jLZndtQbki6RpucywHzak1O9HGYzJrhG8fOKv5XmNDC5sVWeQm4HFsuWJ66oW
	73N5oWlAKL4KrBTDAM5wCkM/OQbCNuhVHV3ixAMCDUFlVs3ado4xavwhmaw33s6yoz1hg8bV7DI
	dNLdwFQ1j+CF7PQ0nr/HJeu9QL0YkkXUD3IKk5blBZub/isAubzrr63LetvousuRmOQa2EetcVV
	Xn/TrP8k8
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b636:763c with SMTP id 98e67ed59e1d1-3b41c8fe33bmr44845068a91.22.1796283454591;
        Wed, 02 Dec 2026 23:37:34 -0800 (PST)
Received: from thinkpad.tail59a646.ts.net ([112.199.224.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c731e338sm3122506a91.0.2026.12.02.23.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:37:34 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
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
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] perf/core: Check for a NULL cpc before cancelling its hrtimer
Date: Thu,  3 Dec 2026 15:37:26 +0800
Message-ID: <20261203073728.2470032-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

perf_pmu_register() allocates the per-CPU contexts one CPU at a time.
When one of these allocations fails, it returns -ENOMEM and
perf_pmu_free() runs with NULL entries for the CPUs that are not
allocated yet. The loop in perf_pmu_free() skips those entries, but
commit 35fbc5a85891 ("perf/core: Cancel hrtimer on
perf_pmu_unregister()") put the hrtimer_cancel() before the NULL check.
Such a failure then oopses instead of returning -ENOMEM:

  KASAN: null-ptr-deref in range [0x0000000000000108-0x000000000000010f]
  RIP: 0010:hrtimer_active+0xc1/0x350
  Call Trace:
   hrtimer_cancel+0x15/0x40
   perf_pmu_free+0x1cd/0x320
   perf_pmu_register+0x4e1/0xb40

The allocations are small GFP_KERNEL ones, so this needs fault injection
or a registering task that the OOM killer has picked. Found with failslab
fault injection on the allocations in perf_pmu_register().

Cancel the hrtimer after the NULL check.

Fixes: 35fbc5a85891 ("perf/core: Cancel hrtimer on perf_pmu_unregister()")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---

Notes:
    Tested with a module that sets current->fail_nth before each
    perf_pmu_register() call, in a KVM guest with 4 CPUs, KASAN and failslab,
    on tip/perf/urgent 67b34211a9eb: the oops above without the patch; with
    it, fail_nth 1-4 return -ENOMEM and fail_nth 5 registers the PMU.
    
    I used Claude Code to find the issue, write the patch and run the test.
    I reviewed the patch.

 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e..726ed5538397 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12999,9 +12999,9 @@ static void perf_pmu_free(struct pmu *pmu)
 			struct perf_cpu_pmu_context *cpc;
 
 			cpc = *per_cpu_ptr(pmu->cpu_pmu_context, cpu);
-			hrtimer_cancel(&cpc->hrtimer);
 			if (!cpc)
 				continue;
+			hrtimer_cancel(&cpc->hrtimer);
 			if (cpc->epc.embedded) {
 				/* refcount managed */
 				put_pmu_ctx(&cpc->epc);

base-commit: 67b34211a9eb103aba474bc179fab3dd2912f07e
-- 
2.53.0

