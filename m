Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890382;
	b=JXiysD7l3sKO2D60twEeNoRsRYGbcv+phlT74KxCeKuDf/FlzGdKJgrDDKXda2ESWmka
	 hK4SpjhbDR2BPsUKbsCsFKWzDBlQuxa3ZC45OebZcEZkex6CpytvC+749Bc+OpGMa0WO+
	 WWnjDL/KLU/p5fJRLvHN/zISpaBHBR1FZG3+p9ToMDvwP54l1VPoJL1tW+CK6XzeCHtwu
	 ifWlazfnwvTqtlcEKfEMZfrqTGXQsrMGnKrv8tlDESZMAgBBo8DYCwmbA7CU45mbi8AGw
	 OZsPtF+Etpu9mlfEZ1DiRg57/9VhHn6KPFqMkE+ym22XKYtndmsg/RKEy/Hyk9Q9Rnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4RqGv1Oxv4n6X/F9vm5zUmVU6DXzmuo+O6fTj/REX1E=;
	b=2NGOvjcfuJQ5CT38J/Fs62NKXZV4UjnxWy3dGU2RZDEMtpZmjDq3rrw1Z+e8RNlaLv6r
	 Z/6fAGQSQF2w65R0QtHFQnU4Gc7qbYkGM6u3MtK0wn/NcSHsMgpfoIf8HW6ZUCT8sgCuZ
	 A5DlyrWDX2nkbNOoMpDue3YET6OvGHvgGgQ8Ada1rAT0uPCJ29vwtBAWpOOWWcD6FNsJ9
	 YXq+8yRYJIJIILLFRbzEzLRn1ndPWFHOu/0zwMOs3vEOXbFQXpQXh6nhK17Q/VpNKZF+y
	 IA7OjvoP4ccGw7/zLpUnJbjYkdcOpULlmFtTfBEzhitmS/Ji5yxnOBOmQMvGS8t1Rjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNoQC4F9;
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C4A606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C4A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNoQC4F9
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce16907a7f3so133691a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890381; x=1797495181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4RqGv1Oxv4n6X/F9vm5zUmVU6DXzmuo+O6fTj/REX1E=;
        b=tNoQC4F9zqh/DWdf7pn97DAzqyHi6Xaa4NoeRA41m1J8i7r1cRPnpzlFmuAnNL84+b
         ulcZ0jqA3VDklWQx2Q6TUorjW0ZDiBYk55hOQM+PjwikRSmvudYOib1N39lGz9Lio3Fm
         FUM7g8133s5cxu/8+Xw1CMcsENh8ANsTeXKdPxSY72JBFYtEVqlc4fSlZGwYqE1cgSUR
         znxD5mGcYyrCuIOjjN/JJ3b0B50Tkfow7I1D19+cPe8/fcgnKI+muCaWywBGGP5aV0Wq
         IKODLTh8omYgXgkK78tWVkCdIC0QIDpGjTsrHb+1DRALI2O+cFSTeJYxAhQou5KAyk+M
         GxOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890381; x=1797495181;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4RqGv1Oxv4n6X/F9vm5zUmVU6DXzmuo+O6fTj/REX1E=;
        b=iV5rg+Pezo0i/AwUQONiA/hF7ZMH514vUwEnEN6w1X0tUFQ2cQAw82AdfUKANvOGKW
         mn26opL36izl3pDpFAaQUjejluXHOwDEk8pgvcT3d5YvU3jTyxcLo4dzsgq1YFaaJBLm
         fcEqWtBgfLsR+uiLK9OlNHPHjBihPJ36VOjwfCQyLTFqI4aLsBxkrMa4RFU5nYy+QuvC
         gAg1XQfbRxWGA8pNCn27eoGQi1RJlSwh6lkzMnK7r1WaJy9A0LA42rfj7GWgQmHVbyXi
         Q2n7ivOR/g0WR8mI4DsgYvew/X4TX6o2w42CjVZjETMqmEM0yv/Ygu4sTsMhnwwBFBMB
         1K8g==
X-Forwarded-Encrypted: i=1; AL+hErF0bI4EpCeVYychCWTGiatyjWSB9/F+RMyHwrjxVt2Rp6sBO/7ttymGz0n95n73Mz3EWZKRfLN11hbkNQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWnt0yxLIzpIMmPCdZxnvVt8TpyHBKmMSSmrKazaRHF/oU2NRZ
	Xke6t5mViT/FYoUMvzzWr24x6iyDQba6YhkBBk5I0uKjP1ldujea9gME
X-Gm-Gg: AZFdTZcFI/jUG1iQ9YPUojFEuZvn9u+oai1llzvnXXH5uS1MW77YaVQjLVZLA1Mgezr
	F7L6WImd3/bGbEjylNh1Wv2yoXhExkFY9xwQEWlirmcvMBP+etVE0uD7eqcn0qB2q6erqQ8sVs+
	+gPxk7na1wne0A6nKoO9pinlQf8Lgk5yAYdHcizhVqJxaDqb35F+csFPA5aKaZTyHrQQH/ys/mW
	Rm+C++jAWvy1Pw3fIdSg137c9iEmBniyN4iCdTXZ5g02udJLUdiqw1eX2xVoYLRMUvx+y/ZMTN/
	wO7H7yZ4Cbs14UF254sLfFjWjPFEAQBs2r6EqUs3Fychc3oDWOFqM8VHlYt32CymIIKkcPOw6Qg
	hhh7azTcTrXm7GdHBaQqrX1gwcW3LGqhM1Bw5NKWmP165x2jJwh4HNBz38w53IQTsSnXNCb+67F
	CIoKLQlf1eL2taCx/yiWQwebyYiKwW7/dhHRocPUE6wYks+nIqCPQBPXF/jUuX4d8zWYhwkZBdz
	YLPPsqslBgygOOpGO5GzpgSL/kNw1C/3bUUINhUH/LI69YsZ6oFBG96JN4PYLLm8zOZnxTBFatA
	8XppDOZrXqSsG14y9fnSvZf5hmDSavDAucxpHtp6y1ZLRf4OAWSmqMrVm7hmvIOrVfh5TOGsG7u
	QHA==
X-Received: by 2002:a05:6a00:b41:b0:8e0:d480:816 with SMTP id d2e1a72fcca58-8e4fa14762cmr5217059b3a.37.1796890381210;
        Thu, 10 Dec 2026 00:13:01 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.222])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d3ad2sm3312487b3a.15.2026.12.10.00.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:13:00 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: Ravi Bangoria <ravi.bangoria@amd.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Qing Wang <wangqing7171@gmail.com>
Subject: [PATCH] perf/core: Only account newly allocated mmap buffers
Date: Thu, 10 Dec 2026 16:12:49 +0800
Message-Id: <20261210081249.3533899-1-wangqing7171@gmail.com>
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

Reusing the existing ring or AUX buffer must take another mapping
reference, but it should not charge user's perf mlock account again.
Beacause no new buffer pages are allocated and the charge is removed
only when the last mapping reference is dropped.

Fix this by removing the redundant accounting from the buffer reuse
paths.

Before commit 0c8a4e4139ad ("perf/core: Further simplify perf_mmap()"),
the buffer reuse paths also ran the accounting code, but user_extra
was zero, so no pages were charged. That commit moved
`user_extra = nr_pages` ahead of the reuse checks, causing those paths
to charge the buffer again.

Fixes: 0c8a4e4139ad ("perf/core: Further simplify perf_mmap()")
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
---
 kernel/events/core.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..a3f64f938943 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -7344,7 +7344,6 @@ static int perf_mmap_rb(struct vm_area_struct *vma, struct perf_event *event,
 			 * Success -- managed to mmap() the same buffer
 			 * multiple times.
 			 */
-			perf_mmap_account(vma, user_extra, extra);
 			refcount_inc(&event->mmap_count);
 			return 0;
 		}
@@ -7453,9 +7452,9 @@ static int perf_mmap_aux(struct vm_area_struct *vma, struct perf_event *event,
 
 		refcount_set(&rb->aux_mmap_count, 1);
 		rb->aux_mmap_locked = extra;
+		perf_mmap_account(vma, user_extra, extra);
 	}
 
-	perf_mmap_account(vma, user_extra, extra);
 	refcount_inc(&event->mmap_count);
 
 	return 0;
-- 
2.34.1

