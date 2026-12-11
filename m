Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998313;
	b=pamYlQsNDgwwM3EpJI2MLw/xxyIFOsWl9me06mVQHlLV8n7+G4xtCcyy3k3i0xVAfMUQ
	 uJlkAlUGEMtx+8VVB+Zo5JpIkNug6h2BJIpZnzPqjj130tCARgTmViR+l/9E62ccoYDiY
	 4ajsyhbH+Hfw7n9MeI7mGGv8V4OKQV39T+xTyhCZq1s+oJA6dPtohztZZOBjZnb71dfGj
	 dqn7v1pmu6i8+ruaYDYTLResnOKlG1jA45iwVbcjMBuWcfqxXLQkpj3QmwZkSLSweZN/8
	 ABwJ8YowkMdZ4Q1x8E8CTbggFzR2F5gOgaZ/naY+acwzDAdpoU1HlLmmcjdA36RNT6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xexEqK5TmELmUSBbhB/Y7GmvYJCbmM2O+Mw8UreMeuU=;
	b=44gNYgAPzSLAOYPxnttNSpfGdWbz3ZrOH8706lDsUHC1eZi/uFmhMERqv3fqoDRXj0iK
	 AkYrVCChkneTcLirhJs+Rkcqzw+2P3T6RooVUXrGUAHm91zhxPNhx/BON8yi+a5tKY7mz
	 PihYOvegGgCWzIACMFvZRlrWdEx4FLV+KqF+RYMci4H5L+sR0vXl6FykWkQK6spiyIbas
	 vJXGcJ5FgT53xwqdtlZ1kwbFvSnVICmKv9bSgpBQvIP5vXBLFyKUmJBSXhv2NYh6FfB2o
	 iR2/w3HqyfIO/mttu2811dEDT4FftAKvjx5uBT/TR3WTAOmDtd+0/VZo0IDY+WZlD1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KoKqx+WG;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B39606A6B7
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B39606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KoKqx+WG
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa5103so564528f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998312; x=1797603112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xexEqK5TmELmUSBbhB/Y7GmvYJCbmM2O+Mw8UreMeuU=;
        b=KoKqx+WGLUDygbFx9Pb3pMhRTOobP0Q3Gf3jC05enKw4oUA/vZacsnW6DdkJABiBjv
         G/VDGcREqlxKgeI/RuN1dwIQPtEY7ZXYu6P6TQ/Podmxk+BsQGRa8WBHIbibbdcdNLP0
         /vtioCHzPIt2nhr+eYuSE8YcMaXxYVQawqr5yOgQ39kYmQVtaPkoxunBpaMDOukDMQsb
         pWcWhRiJtL/T40qFYUvkfxUYuCQTNrtdvasXU8Z8gIKkNXOpulUYuuCmfM67OAtnzbAg
         GjjIphBesvG0oK9vhPNLvUOeuq5HVoL5s4il1petvnFiWAVE98+laVL+JtowJ+IjSPIT
         wbng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998312; x=1797603112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xexEqK5TmELmUSBbhB/Y7GmvYJCbmM2O+Mw8UreMeuU=;
        b=CvZQbnWLdZhS/wSi/M6QVJ0sLOrmPIvu59eozj0yu+NNXQMZxUUhyaVyNJ2KpaCcmE
         5Vs05oa5j7bOMKgXw6W+vrQlSR4y+ZXOonVAWcq17bLqKlX3btLJf+/pwz+7wwdoWUhN
         Q1WTjOzvqGx9t9HSDgL68qjNVhess37aFJm4GlydlHlijVr1sZ6SlxikhqYSGZwOOP6S
         Pe4CjAUN7VXUj31wREAbIgbUXtzUtqfskDMDByorCSnMql1Hk2X768P10cZVvULkB1HP
         muiwOiwvySMmtyKwKSxJPRl+CWI+RuIQFG95CTWJgVe+IB5kbQ6NbpNmoMQ3DogI5H38
         zO8w==
X-Forwarded-Encrypted: i=1; AL+hErELLaa5NGMcgvmx51r/HEXW7iR5lfYo2JnopKeHKnKsGWEU6adzTGTNdMJ07ydgSdIGGmKmIkfNIeHttwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoTS5yxji04Z2ejejhf+4Q3v9YwQ/2aMWu4kl5wN88uVhC8pJP
	WDKtJZEIeIlvXSBvER3zDyLFP3L6nH6aNodX/+3T0pWzJ3VZD0cyOd0c4qoVy+B0/Lk=
X-Gm-Gg: AZFdTZc8HLFiPTEGrMOZHlxY9pXgaCK9sBsUB9oJbVIKOZJtue0vcsMRpoKMs0JlLMr
	OPrHve20VJmLen0txkQw2TsCZhDoOR07voRIf9ieUX+6SsTqq4HsIxX3AJdK1XbJcHxMXRMWtE2
	xx7c4aWVp9JR1k83vjg4n0GFVMoryzzLrVnXQtSK/2go89++aIg6dwLRCZoMgiOt9DMH7McPkl7
	XWwHnEgzgzfthJpg73CAuACC5GUnWtklAuWprOfMijQx3a0VcxdIHwVifMLOSQqLT4Gh7sODfEa
	wv6SsK/5pqiq0CJ+7lpGB5yAKOxiZurNqHaIMNuAr8iGdfnTfeomrzUJLXTo06ZBvyMMGyjnlFV
	G43MfJosSSHDSNwRmQEOUnnhHmBX9zZW9v5u3e6riO3pm7uO3Caw2JbGoCdaTOt4/mRBK0H9WoO
	Ok9toB6/AwKXkM3MpQrgL31DfKA7/RBFIz2nP5mQbVcvuqRmOmG8u+kXpYh4Xj0dvAbYxtCH6Ji
	bRb4ferIyEduqZSJMyGUqgbMIRwvM2JG0D++nR+d1dYr6IfmLITp40W0r7bAI8cgcHy/EdP46ae
	2gWYFaKUHQTUW83J6IvEUdUE6VwKImPsHsuJxjhVq3xZxw==
X-Received: by 2002:a05:6000:1a86:b0:49d:78ad:a2ec with SMTP id ffacd0b85a97d-4e33f0346edmr4559691f8f.25.1796998310048;
        Fri, 11 Dec 2026 06:11:50 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:48 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 16/20 v4] sched/eevdf: Try to push misfit task on a better CPU
Date: Fri, 11 Dec 2026 15:11:14 +0100
Message-ID: <20261211141119.1442608-17-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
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

When a task is put back in the runnable list, we check if we should try to
push it on a better CPU, i.e. when fair is preempted by a higher class or
the task is preempted by another fair task.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 9599645b8cb5..1272226c7c3e 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10180,11 +10180,28 @@ static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *
 	return false;
 }
 
+static inline bool check_pushable_misfit_task(struct rq *rq, struct task_struct *p)
+{
+	int cpu = cpu_of(rq);
+
+	if (!sched_asym_cpucap_active())
+		return false;
+
+	if (arch_scale_cpu_capacity(cpu) != p->max_allowed_capacity &&
+	    !task_fits_cpu(p, cpu))
+		return true;
+
+	return false;
+}
+
 static bool fair_check_pushable_task(struct rq *rq, struct task_struct *p)
 {
 	if (check_pushable_short_task(rq, p))
 		return true;
 
+	if (check_pushable_misfit_task(rq, p))
+		return true;
+
 	return false;
 }
 
-- 
2.53.0

