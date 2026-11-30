Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043381;
	b=s0Vtd82l7l4a5rUoyFzl7ebJW2jmZ6IU8RdHpsVk+NKxEzaKK/J1rA65U0VLbF6H/g6M
	 shqGjj8RBR5Da9uBZTqZMOg0uPOzHibeFMYCSDPzJfKo4+atRSLfcsNvHORL3sFX1GUKN
	 6RXyLbPPymgPAbuvZ4Efsu2Y4HT9fRyxkDwE3yhFZ2g2cTWFgmBmGVDhgSGdKbeOFO1P8
	 g73r1WUD1n8oUJb0mEcZTHS9HRVlY4YOhFVhNeJQhFZO2t+nnmm800blkGvENgyLkelaR
	 W/dh7FkhvSGUKz08n5B+NvklT2mBa8DkI7uphQh99YXTHKR0mFlza9pJadiVsDa8wew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=whbTqgs97oDae/l8VN3rZCe46dPMEQghZjYTdzWQA1Y=;
	b=eMt+vRnO2NMsgH0rQCICGRRwHezxVh5XyHIWs/1iwa7K4keAyp9tkh6bf/RFdxmzoOw6
	 hSo/I7ZX7Xu73CLpcfEx6q+954bfMvMY00CR5FeMhsHMKmKF8pL3dH+KIeEjkhZ3SYHKh
	 XBlMMnEeMSpk6+vqw2VK4TetJMVnjtEnDWW6Wsv5rTUl2yajwkz2Ut7nIi+IRKOUhLq5N
	 frI5w1tp4xjNY5x10FX6OYr0i6XsaQRX1RflHz+erbUxejyNlpi86yMHnpgLvNoHcn3AC
	 amnwuh6jEUrbW1ES8dva+7CiiBkuF6Uumz+i+LBbWYMiir/lT+CYtemNKahViB/E3cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u9zpfd32;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B67660A3812
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B67660A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u9zpfd32
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so75227015e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043379; x=1796648179; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=whbTqgs97oDae/l8VN3rZCe46dPMEQghZjYTdzWQA1Y=;
        b=u9zpfd32NVvCxIaNEzlKfJN2jDvw0YZLAhAU8d7Hh1JR0DsoEIQwdhgqfb+J267bBe
         S3jnQKpqwUYV3ihG6IEKG6p/fruW4hUDa9ek3i987vCQyxTALd55p3sWP8G85gr6mKw7
         itYHz+APnsfsEKXo+vG8UjP00w4b+uWXHocOOyE2e0KaX/Gm8BjG/5LdY+sgUY/cq3II
         nJkiqnpFeP/Ub+8f1ViNQYeoH4ecmJ+7+Yw5Lng13+Ea1oi/3D1JjyDl2myVbl5PZSBg
         rE+DtkxCSTavpD/WtNaum5YUQPkmJqT2KEwlZWWf/7L6JfnCF2Wd5jnEmMvt/pDpqwer
         tmOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043379; x=1796648179;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=whbTqgs97oDae/l8VN3rZCe46dPMEQghZjYTdzWQA1Y=;
        b=Z3ND6xJpLUGrxCFWwA/bQDHLqerzTG1qQYmNu3TZE9DyPhUFDOcivkmt8SVHRrVc1H
         p0iZzACoH4L5s76yjwvtBk8kpu/ee10MFjL9oYgqYc2/3BHzW5v+qfdfTWbqKe/8KCnZ
         ImToVk3804FSd3JYVpc9NVeVmKxEXKEcM+lq40nR9Fq/m/nNuB4v0zR3sDvciDozzJV2
         nRdxI+GgixzryMvmybSstA/C0KKLup3XE2GO8I0YlyGgO3+0u9EstDwDgntYd9WR0ugQ
         5jlm8go6NovkzM+AJAek7uhV0DzFJdQ+ia7c4aiQ5hKR9bc4z6E6JXbgpXbXSO+OhJat
         1tVA==
X-Forwarded-Encrypted: i=1; AL+hErHOhq/XdcpsPQszI8LXJCfLim+HBG7Zgj++deAc0Y+MtO7+7I2ibQ1Cyhnx779xe7HM3m33yq44SmX8xlo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+m7bebP+Ve74rcgljomTfjFMRK6/bllF28zxnNzgTjnxA+lXui
	MRSAWvVOT1CCI28SJYP/vDXnGkhXMcVeWz3JnjpgWlAxcxhJH8yNoFUq0k6ODPGa1Gk=
X-Gm-Gg: AZFdTZdREnHaK0weDKLo563R/+iUDV1PguyieVCti+cn+lWfMnltlCRvNdKLfESRUAT
	UXf5DiWojl++x/u4luD7Lex24p+Fd9JvYRm2IHlnkQy/q+QOOeSDKvw4XUDkuK2BxJFcXIKBlEP
	K7Ev+kr3JSE0GU/vSfvxQH4agDr3wZEQcZXD1j7IecYrd1usB3T18vDWTR9r7toVosxADpo7hfW
	vFNecTckSfrsMYxmwmw7tBBS7Hrds42wQ+jAJYruy9vjqk/VzApgxvgiNUlXYLWV0CjWGu97YI8
	yXpB5OQ0vDITiIc/6z4q7g9IX8DGTz/zAPXqKApt+UygoQCZhlZE3mAulwDXn5T8Act1Po+Hvka
	qtxhSxi4EIvsjt9XR6RoYe0kMvmE95HI/2gPzgIRC8oBqTc8CWlRw+6gyV9UtO4+JaTT8iWvTQK
	Jv6uxHt9jPaqEcPrfpB1aGx2Qg70CC2M4qTav8oPnM7z6qX9vKfHjdROXu08bYKz96KPSkTFsET
	ZZ1b0PCG9OXj5z8upUMFmnSCMXk2ciSbxoXL/p9JzoGdNScikYQmSKULqN1vCR2GSgL3GLlckqi
	hWcMdYlLU9mqVy7H4hgjMfWa0uyVY6n6
X-Received: by 2002:a05:600c:154c:b0:4a2:1364:252a with SMTP id 5b1f17b1804b1-4bb887c28a8mr656669725e9.3.1796043378957;
        Mon, 30 Nov 2026 04:56:18 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:18 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:28 +0000
Subject: [PATCH v5 16/19] perf test: Allow infinite named_thread loops
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-16-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

The following test will want this to run forever, so add support by
treating 0 loops as infinite.

Convert i and named_threads_work to be unsigned to avoid undefined
signed overflow behavior in infinite loop mode.

Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/Documentation/perf-test.txt     | 2 +-
 tools/perf/tests/workloads/named_threads.c | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/tools/perf/Documentation/perf-test.txt b/tools/perf/Documentation/perf-test.txt
index ca58f8d6298f..b5ad77873807 100644
--- a/tools/perf/Documentation/perf-test.txt
+++ b/tools/perf/Documentation/perf-test.txt
@@ -108,7 +108,7 @@ OPTIONS
 		nrloops: brstack, context_switch_loop
 
 	'named_threads' accepts the number of threads and the number of loops to
-	do in each thread.
+	do in each thread. Use 0 for an infinite loop.
 
 	The datasym, landlock, deterministic and callchain workloads don't accept
 	any.
diff --git a/tools/perf/tests/workloads/named_threads.c b/tools/perf/tests/workloads/named_threads.c
index d051d41a3cfe..6672c2f77684 100644
--- a/tools/perf/tests/workloads/named_threads.c
+++ b/tools/perf/tests/workloads/named_threads.c
@@ -11,7 +11,7 @@
 #define MAX_THREADS 25
 
 static int iterations = 500;
-int named_threads_work = 1234;
+unsigned int named_threads_work = 1234;
 
 typedef void *(*thread_fn_t)(void *);
 
@@ -19,7 +19,8 @@ typedef void *(*thread_fn_t)(void *);
 noinline void *named_threads_thread##n(void *arg __maybe_unused)	\
 {									\
 	pthread_setname_np(pthread_self(), "thread" #n);		\
-	for (int i = 0; i < iterations; i++)				\
+	for (unsigned int i = 0;					\
+	     i < (unsigned int) iterations || iterations == 0; i++)	\
 		named_threads_work += 3;				\
 									\
 	return NULL;							\
@@ -65,7 +66,7 @@ static thread_fn_t thread_fns[MAX_THREADS] = {
 
 /*
  * Creates argv[0] threads that run a unique function named "thread[x]" which performs
- * a multiplication in a loop for argv[1] loops.
+ * a multiplication in a loop for argv[1] loops (use 0 for infinite loop).
  */
 static int named_threads(int argc, const char **argv)
 {

-- 
2.43.0

