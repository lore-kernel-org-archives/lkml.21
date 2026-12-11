Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998317;
	b=e6/KzkDS1vg6O981whZi3Op5CfJhXecy6iO7xsF40xJOAi3PGkme2wexfnK18BcUSuHo
	 vKSQhoJdf5x3D9lrLDfWFTO6ZS2+q+k7JHLZjPzxvxjQKIMnDRPmgC6c7Q8VTtC68Kr3M
	 FNmvLIIGTlweAAqVlxTNDEosC24psRjXFvfLgfPBO1RwhDsXl2pJ6cOgJujDvAG7XnGx5
	 A/3FXeN+5dqNgMjF6l7AEvMaa9a/mqpXKQw5dwos5/QYllISbVm+JVFxtM6AI3ibuNTjP
	 /JwZTWLeJUYhyEsUcGoNZ8WVg66eTiQJU3qwiAjv99iLWCYvrNUGrSgnIdbrQqzdrzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fr8L1WhA3meJGxw/zsMHjG/BYEscwXGUp2JUjmOx8Gk=;
	b=4Z6xvhjiY8SnbxGk/rfQLb86jIh5KLmEWoPwa/ixn9knXUyrWSI+fv4tvW8FjGHt/YB3
	 GFenU0WUVYZ1M3HXJ3ImuEMqHpUprVOdHOAsgsLnAmzv7Xo7PScxFQ6p9ewDIOiz/WPTv
	 HanyqsyLHx8SG+Z+kFaFhnf8djl7H1byiVC1xedOUk6G6s1s/oEkTSMM1Ptmx44uqMiz/
	 ANmV+GHKwPJVs7d5hQ4DPpakUSPlVFfSX5BblBW6kL+GiSS0K7NgmPgc3CpcgoEhKKrbm
	 cq36ZEDQWJYAmzWlusHY0ePeZxZQicbiVlzWBOwjJvXlNmqLjmkVJ2Rgxja8yuQ+8QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=D1fvyMSE;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C462860A3819
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C462860A3819
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=D1fvyMSE
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so776627f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998315; x=1797603115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fr8L1WhA3meJGxw/zsMHjG/BYEscwXGUp2JUjmOx8Gk=;
        b=D1fvyMSEvKeoq9bJkFTT+SeEXG7fGZkHL/817LoUlXYTnCA5wFJ3Buc+SidfLWO+mx
         kdX+xqLDd4RyLiJZsBhBMVbI4IjAvA51F9cBuHvluSMe1Hys4sYX4ecYmHDudgyCExcg
         8DmkEMnPUh4UTmt3rQGfWWCeOIq0eqlu6i5Ss06vW6oro2jMh0mawb12oEGlXdRUSH6B
         A+71FI+7RFu+BKcQ1MCpC+WtOlb5hHTSwv7cvV0h19A0a1klP7fRRca37To6l7kT7WBz
         AP7BQtgChJ/I2FaskE5Faq/CmtH5ULsC/73gsfficA3DqkIdNwxg0t/fEr0A7ERsIAqx
         OAHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998315; x=1797603115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fr8L1WhA3meJGxw/zsMHjG/BYEscwXGUp2JUjmOx8Gk=;
        b=2pXiA30wpEW5tO2g/5kLE+t38r1v0ZiETGyIxEqvEvQ54g7BXVzDDQFkaSnWKw8+VN
         Y+kwXDR5BqYCwvBAU79FbnoXKFJm9BCAx1fzCBf6ERPG0hMJkqvA621ld9KIroy9x7bu
         w+tlzklAWclJFg1vUFHb37IM/HDKvN8yYi0I5h/yUaAEx6QPxOCx7iegmK6xLFPcFRoP
         ioyvN5d27fBo3jJMzxol4efhDE+rjDca99tUiYc2EO+iweVL/9/qFgsyDOsJnVB05jSX
         jdYyjueYBW0w0A3Cb/C9z0OLwR+Ikku/0sYnK/rKsiOzU7D1cNqRghLK7lSeCPhAOMIx
         iTeA==
X-Forwarded-Encrypted: i=1; AL+hErE9KP/ikenEb0T++nPpdPuNL4o+AYWQWlWDjtp6EfmDR/PE8ciEUPUJX8vnXyqD4Ep9WxsmzH06SV40pw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRXKgw5p4DfPlRy6lpK536l+4VmdHgmJ2Xz3STX/7wgynfGP/y
	W+DpCXDRjB8iQ2/X5GIJJX+Cqirfrj+UwG5QYvW9vqjo6gN9wEc3A7jxHhIOGXrbL9U=
X-Gm-Gg: AZFdTZd58lwMuYhb45ON1eZ0Javbi36T+q6IM2RqBehqkulM27pnMsDkIJDwnPL63h7
	UpZMEfbs58klfs1h4qVoFYrylkWg1t0i6FEZeTfUtvPgYuHNfp2ni+Ql4StVzjU6qIvjQPPNGCQ
	DdEnma2x4UAgJontJSHIxcUwLjFyq45m3VfP4iPoVSzb7KsXy43/yytZNXgNveoWXcV1VbsdzKV
	HFtBZ0UwiJLQVBsf/qiqqigE+SqsK/xMNjZEaGlJnpTNhnr04hH5oxkga35/te9GUJ9Fiy6bepi
	HZoe7oMfOtqOddGgFO+e9gwgb6izBNUk2jyDaUWhhHJJDb/qP/2ZaWzSUDa5E8Gfi65ItCg2+lF
	yp9ySPRV83uWAA+kuQPJik9m7It9bRjJYCvT10GTpSu1im6uLzMU1e85lEJzzQEgpTa1kVF8SKT
	rbtBBfwy/RzPV4BZNGaOhu92U4udhzHeouPfIY06A9mzfT/ZggayCvdR1G+SdHyQ8TGmvkj9hP+
	VHgRBNegOG+NoIOfo+AOuuDY235pL4wzfyEZQiG+GHgoEhsiuXLmup20izNySdb3qA/qbrN/OpA
	Xbs+RXHXq4MhKPdLt9bIaTXpFGobJQU=
X-Received: by 2002:a5d:488e:0:b0:4e1:7006:35d1 with SMTP id ffacd0b85a97d-4e33fac9f50mr3177607f8f.53.1796998315218;
        Fri, 11 Dec 2026 06:11:55 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:54 -0800 (PST)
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
Subject: [PATCH 20/20 v4] sched/fair: Take slice into account in EAS
Date: Fri, 11 Dec 2026 15:11:18 +0100
Message-ID: <20261211141119.1442608-21-vincent.guittot@linaro.org>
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

When the cost is the same, take into account the slice of a task when
selecting a CPU to favor the one where it will run first.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index a2992dd75fef..2f9cbc2005d9 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -9931,13 +9931,22 @@ static bool update_best_cpu(struct energy_cpu_stat *target,
 			    int prev, struct sched_domain *sd,
 			    struct task_struct *p)
 {
+	unsigned long task_slice = p->se.slice;
 	bool target_idle = choose_idle_cpu(target->cpu, p);
 	bool min_idle = choose_idle_cpu(min->cpu, p);
+	bool target_first, min_first;
 
 	/*  Select the one which is idle */
 	if (target_idle != min_idle)
 		return target_idle;
 
+	target_first = task_slice < get_rq_min_slice(cpu_rq(target->cpu));
+	min_first = task_slice < get_rq_min_slice(cpu_rq(min->cpu));
+
+	/*  Select the one where you can run first */
+	if (target_first != min_first)
+		return target_first;
+
 	/* Favor previous CPU */
 	if (target->cpu == prev)
 		return true;
-- 
2.53.0

