Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414070;
	b=vtYSngqxscZlh5dSKStChZhVbKh52RZfTI/eGzNUc+sBpPohgvgHFsEEEHy42N19Uirh
	 nuuF7s/zlmfV1Dg60EF/F7NIO3wEwAXQh7gLBpnjwdLfx2y3Gg8kzxt6+I1lKyqS+2SIO
	 GwVSgC2LxouclcJGdsuY3X0Gz8aOjVvdqJ4om1COu3GTb3JkRxDMcZEnGwKM7CakINMDJ
	 ib9n7HKbjcYZVaVkusJdWrN3DWUlhdrfvMgLQ227oW6gt5YhLh+iHJy/UjHuWmtWGEuQS
	 oglZclVO1k0E2vbGot/tehvhDNPxsenm7AGB/QCJI9mw0HcL61/4Yp7VlzPsc/6l8vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o0cb5hcTEft/4VtUJLZAFfebN0CO/ZZczdMEl+nCas0=;
	b=HVjDc6O8+/NSe1HJeujHDOzbW6hxpr9+PfdL7dxp+6/rOx7gXQF44NvJ3mriWw7KJM5Y
	 8IdhhbQ+EXrq4sM5EeDFXFDBJNjZccNWKMoZe7Gxa94htNveizuXK8x6eTxbuTi9Wmh5H
	 iwCnREdtpu8hUCplItqa853hTGzLRbFBcOMVinN+BhAhkGUvWjzRhEKThpMtM/WMnAGfu
	 5AOohVB1HxRejieNkehC/ZPTPNP9U6gt8MetAfVMy1mYeXbUlS7Z5/tc6h+kBY19WWBPg
	 1v2ZzhPbc3DRHacjZV30nSxPVYyTkcnu4QgT8U8fez46eRBKdpFEdfX0bEAhEGiMiyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mGmCpaPp;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274AE606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mGmCpaPp
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efce145bdbso2869562f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1798414068; x=1799018868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o0cb5hcTEft/4VtUJLZAFfebN0CO/ZZczdMEl+nCas0=;
        b=mGmCpaPp0SwktNH/WFY1Au3dC4mB4NShsjuCv4E8RaEDk2/FJjJHqSXzi1W8nMEPMQ
         kd8de6sp9vAR2fhqif6zcYkgt+LrUEAMxdKmR1n1Cpkg+Ic62uPsdE16XGZNpSnud4gq
         zaRCRayw97OT+dIjpUDQzWEHprITX+3JWhmxX8pJDpUhrgre26fKWsLpr8MflgVRXIJP
         D9VaJWE59NnQYnbQykPedLM+sY47ZLxXNTzRoOxyYWIOHVzUcXYG3Lg4crSAkbExip01
         F8ii/vSeXG231Te4aAfwBUCbNTQBCO+dGm9JgMAP13YWiKC+u1UkXf7NqeHEWWqSkw82
         nPEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414068; x=1799018868;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o0cb5hcTEft/4VtUJLZAFfebN0CO/ZZczdMEl+nCas0=;
        b=gBaxWq7PYUQDL9Dsw+ej1zZ4KHaPZQcKHLCe4mfgifvL/x73OcpT0r9clt2ToAlJBY
         Y2UfMf2mGrEE/M+7xt08JT6AgLyoe7jhMejuqQnfV108QLxY4FZLVnSmRq+nUrV1pkUU
         jbC31mXM0vJaYiZeIsvMtfV8J4rJbdvVUSr9ImsdkP5X8Rpd+mmaMkQscX9drreGCbRE
         87CDQdzCVsp53iKK8wt1rObjcLE99TyVEevnNy9wL6wxIh0ySLxWJ9vIviugvwTepsp1
         4hg6+vKYPVijCkDHDQ1FBI2fiohD0BDRaeT8XaLfM3OpJH1VDW88U9S4CfYNKsB8dqqk
         xJXw==
X-Forwarded-Encrypted: i=1; AL+hErHlZYrxqbp2xUpEHRJKSLVcFwa/Ib56THpWLqDXG/2m9VmqLmkA++K4F6sjRlzcCjFx3rFOelo1tY/7XCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmf5Y+QDDUfCEzDxeDhlFOzlMC6+9qK+gXOUVwOFcopLWmLRSI
	PuFrtOAr5yQie9QlbNNkH7QwSOC35q+xMYCuL6B0BebQORHFTySS8xWbzVKA0XT9Klc=
X-Gm-Gg: AZFdTZcCJ/kuaoBhAxbB7AtkV7F5i0JlO2Kx9lcMZR3TQ78i1yBwefDdOVVJQxkNmFD
	/rr7l3RABbY+OKSvXz+h9XrOlGvl4Q0+2g/dNBaUCtdTGdO2X3NZhhHeNBWHaFc2USrAwiwJZnq
	edy4h4xmOjq7Y3miP2tFDZQ3qRyPzt6t3yk/Sk0A40kpwKt3WxST3Muzc2NeMP9vjXPRzholzbl
	0IJ1gBmeVd2zVIvgJlA3g2gzwX8iJc8SrXKOoEPFvTqFaTKWWHxPGr2QeZT1nEb/V9kd17gFHtP
	DapseUyWzkFyzKHI/IrTU13hZJoTazj+bYFg6Q7E5CvTWTw9lzSdMLLZcmTup17ALHgZHU9wmFk
	59lDVZ90QTRx2gC/kIQV8gwtAsRM+GykmegXOXiowM7giFUN7urYgT5aPcwiyFhJBCHyFxxyap2
	+TveKAmKmlh29iFLEj+gISlomejPDqzokvqG+7Ic58NZJvGOkdpcYpvikoZLK//cIIcwVWZzSX1
	sQz+lbl9/Go89AIQxVeqxq53824njPpGMLJ0enK/q17Zl1UtrXzwayki+82AWFjfAuUdyIZhv9q
	Vmwz41IaYCROubSsXqBYQAPaCOTdhOnbVfCiwMCAahE=
X-Received: by 2002:a05:6000:1a8c:b0:4eb:d1b:e51e with SMTP id ffacd0b85a97d-4f00dc0264fmr26691340f8f.34.1798414068599;
        Sun, 27 Dec 2026 15:27:48 -0800 (PST)
Received: from aerith ([37.38.24.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm33880340f8f.55.2026.12.27.15.27.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:27:47 -0800 (PST)
From: Qais Yousef <qyousef@layalina.io>
To: Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Juri Lelli <juri.lelli@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Stultz <jstultz@google.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	"Chen, Yu C" <yu.c.chen@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-kernel@vger.kernel.org,
	Qais Yousef <qyousef@layalina.io>
Subject: [PATCH v4 02/11] sched/pelt: Add a new function to approximate the future util_avg value
Date: Mon, 28 Dec 2026 02:27:11 +0300
Message-ID: <20261227232720.37002-3-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227232720.37002-1-qyousef@layalina.io>
References: <20261227232720.37002-1-qyousef@layalina.io>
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

Given a util_avg value, the new function will return the future one
given a runtime delta.

This will be useful in later patches to help replace some magic margins
with more deterministic behavior.

Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 kernel/sched/pelt.c  | 20 ++++++++++++++++++++
 kernel/sched/sched.h |  1 +
 2 files changed, 21 insertions(+)

diff --git a/kernel/sched/pelt.c b/kernel/sched/pelt.c
index d10d57b6b8ec7..0870fced6ac04 100644
--- a/kernel/sched/pelt.c
+++ b/kernel/sched/pelt.c
@@ -488,3 +488,23 @@ bool update_other_load_avgs(struct rq *rq)
 		update_hw_load_avg(rq_clock_task(rq), rq, hw_pressure) |
 		update_irq_load_avg(rq, 0);
 }
+
+/*
+ * Approximate the new util_avg value assuming an entity has continued to run
+ * for @delta us.
+ */
+unsigned long approximate_util_avg(unsigned long util, u64 delta)
+{
+	struct sched_avg sa = {
+		.util_sum = util * PELT_MIN_DIVIDER,
+		.util_avg = util,
+	};
+
+	if (unlikely(!delta || util >= SCHED_CAPACITY_SCALE))
+		return util;
+
+	accumulate_sum(delta, &sa, 1, 0, 1);
+	___update_load_avg(&sa, 0);
+
+	return sa.util_avg;
+}
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index c6337416d03d7..476788800b6e8 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -3778,6 +3778,7 @@ unsigned long sugov_effective_cpu_perf(int cpu, unsigned long actual,
 				 unsigned long min,
 				 unsigned long max);
 
+unsigned long approximate_util_avg(unsigned long util, u64 delta);
 
 /*
  * Verify the fitness of task @p to run on @cpu taking into account the
-- 
2.53.0

