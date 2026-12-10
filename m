Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922464;
	b=Vu0nZWGyALUdQdCoqgWn8mTRd6TA01vFap8Ok1ZJxpbhMs2782Ajy+wH0hX5WcyxAGFn
	 umVT52CouTrMzjflPo3vcl+LBxa6PTn+zzMWdqd4LBpxkIVimNI8f5eakk8cXcAT7tSpW
	 Drgu+5gmPkks1o/1avV2PjezkvPB9KjSsqfyVvPU2iYL0l6yejdYVSPcmFrUSFstiwdDC
	 i89FDdDxR30e4y4qBRfPSGjh2PxgAYqbQt38xvpMjeu/1v7lJwx6L13t8k7ItoVOMoL/W
	 UJbU8HiUvFwj45JHTSKUP5RytJG51H2/UfjYIsKoBokBqu29OS2hQ5+44qY1yld8PUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uY1Klq8et4iCR6AmuccXFmObhHnKjzrBmtfD3NTjrUc=;
	b=xaxTifYNEif18UdzvBIXSKp/8TMoQ3r2fVSkUgeOkQ9pMXmZG79W75oZU866jAV1qTSZ
	 meWZAsgL7tU+MduZO5fPsNjKDyF4asiBaaY6inLH75Smpz7m1r+PrAIGOMyg1oOwYeq5r
	 AgJ5HeYpsJAX1YPT92FoNetGWPe/lYxNcsYbFz41X0UNZEtTnMonXNqEFHcRbL2uYzuKv
	 XfZbwf4Jb5BtaD1xGYaWUCRWE4DdfILeehbktPFoTrExQxZL+d5KtDxGa1iLYVR/+FsbX
	 whnE5t+Zg+ns5WUmI6FukAh31In/Tv+51LmlV7nqm6hW9G3r1+IMajDLAwC7K7A9qsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZpL3z8H4;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21236606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21236606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZpL3z8H4
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1cb35093so499105e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922462; x=1797527262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uY1Klq8et4iCR6AmuccXFmObhHnKjzrBmtfD3NTjrUc=;
        b=ZpL3z8H4Gh75RlTXywGL1gdznPU+eNbp0cTXbmosoW0iU+KpyhzXUDDScClLCOs1x+
         DrHQWjwglUm/sSwi0+3sa9CczbCrJOFjQXLmWlyx+4rCS48FzngeJAR378gq7m2S5B3h
         fi/JEibRX8U9pdkfqxwUh7Ys1kGG0uM2to1fSygC0cByk3Cq+LxzYBeVFp2FVNh4dnhK
         ZbJLPpc1jVtG87Ixh7qncfLdxjb7ODZQ8iVWTxDd2+BYkQvetmteSMKoHfV3AE35ICkk
         DRCZ6HrRpvS7eMzgYMfKYeKzIKUgKJNIyVsKbHAJapDggheEjpOY4+JFgfMCMOwJnf0T
         G66Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922462; x=1797527262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uY1Klq8et4iCR6AmuccXFmObhHnKjzrBmtfD3NTjrUc=;
        b=PxePQ9+mbg7BDDY4wrvXNY7XDTsk0PsSUnFtxDZqGVxf2tNuEArHXRxlduhmbuU3FC
         6P2dfirB4IlxrwxPh+DYil/Wc0/5uXP/2HLEgouOdUQeBNmxflIGXqEgVE9DFzQwUeMd
         Pt19tq56w7MFV4seoGKPOyWTxclGafuchEN0tPKZ1H2gVagYwZETwQR7Jnvqliw8pMOS
         rYrUA+yZWe1nBbUpSCbUVntYXWuNSXGi907nPM9c7fvmojybD6dPGFSwTG2SMLwduwrz
         yt+dm+DClWbC64bAajb2cjnIfusVSZHXOF42IpWwQaA4Y4UqhhWztY/LNnR+J/R4waL3
         4MaQ==
X-Gm-Message-State: APuU4Z9Ztv7Ath0GR0MJ+nrp+LixD1Y/2FGHsApGXcIVX81BmpntfiZa
	aUfaj+cHq2k24SGhSdp4n+1e4Y0SBP3NpMLDBHMCxwHRFMJC4kWoniPGd/ht0RZDyVvlEHBfgNR
	37XXQRkA=
X-Gm-Gg: AZFdTZcUH7Dfdsf9Tw20NEXawmP/eoTkhG5ye2R9k4eKcYMVFOgEP7y1AXPCdyJQUX2
	3/Lq7u2X+5ee30zMNtPzVEfSLAQU7bJWr5UqL1sS+NBO1fgh8eGImNm+RINirQZHZzDkqwvQa8m
	3HKOsT57MJGklD+AIuzyfGZcAH7BILqdCvftL/Lto3D6oDJFedtKpZAKM6G42tStAg28V3FX8pJ
	RL0KTErzEJIo3dqr8PhpXuc/0/9Qm6WissrGoW28Md3x8RNzK3GgR8od0uS6U5R+mHvtfrUIAyB
	Ekf7Cph1VzzdemlHZakG6pI+SNOCKqHoUVjQMSW6HMjbLaKbI1o/fI8hunKNOrCxRsf4SlStBaZ
	yPqpofwGm+qFkf/qtxpnySKFImzo29r8SfbMjaN9PxUiJWyle+ApSoO8Y7qkiaTP/0hScHwMYvo
	kA6R4S/rVmyEBgOJPIyrMNGjWqvB/+6ZWzRLkNhXYoUTI+3dijCxiyyp6OvRKxAES0hEUp15N6f
	zux2U4srYL6SLp9sRlQxam6ZPl719LtjXYQks1of11RZE4OvYFI3DX1g1wlafJrELU8tIUp+Ub2
	BPovJbfjVHWlQX//3KiTol7f6+8aSiqDakJifxom9Qup/JzyH3Kx
X-Received: by 2002:a05:600c:3f18:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bc279a1d08mr260315e9.4.1796922462518;
        Thu, 10 Dec 2026 09:07:42 -0800 (PST)
Received: from localhost.localdomain ([2a00:6d43:105:c401:e307:1a37:2e76:ce91])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc20f09aa8sm29702015e9.4.2026.12.10.09.07.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:07:42 -0800 (PST)
From: Marco Crivellari <marco.crivellari@suse.com>
To: linux-kernel@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Marco Crivellari <marco.crivellari@suse.com>,
	Michal Hocko <mhocko@suse.com>,
	Breno Leitao <leitao@debian.org>
Subject: [PATCH v2 1/3] workqueue: Add WQ_PREFER_PERCPU and system_prefer_percpu_wq
Date: Thu, 10 Dec 2026 18:07:23 +0100
Message-ID: <20261210170725.895691-2-marco.crivellari@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210170725.895691-1-marco.crivellari@suse.com>
References: <20261210170725.895691-1-marco.crivellari@suse.com>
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

Some per-cpu workqueue users benefit from concurrency management, but
don't depend on running on the queueing CPU for correctness. The
workqueue API can't express this today: these users can only use
WQ_PERCPU, which always runs the work on the queueing CPU, even when
that CPU is isolated.

Add WQ_PREFER_PERCPU for them, and system_prefer_percpu_wq as the
matching system workqueue. The flag implies WQ_PERCPU, so the workqueue
is per-cpu and concurrency managed. It is dropped if the workqueue ends
up unbound, e.g. with WQ_UNBOUND.

Link: https://lore.kernel.org/all/20250221112003.1dSuoGyc@linutronix.de/
Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Marco Crivellari <marco.crivellari@suse.com>
---
 include/linux/workqueue.h | 15 ++++++++++++++-
 kernel/workqueue.c        | 15 ++++++++++++++-
 2 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/include/linux/workqueue.h b/include/linux/workqueue.h
index 1caacdb5bc8e..9b42d9933bc4 100644
--- a/include/linux/workqueue.h
+++ b/include/linux/workqueue.h
@@ -403,6 +403,13 @@ enum wq_flags {
 	WQ_PERCPU		= 1 << 8, /* bound to a specific cpu */
 	WQ_RT			= 1 << 9, /* real-time priority, invalid with WQ_PERCPU */
 
+	/*
+	 * Per-cpu and concurrency managed like WQ_PERCPU, for users which
+	 * benefit from concurrency management but don't depend on running on
+	 * the queueing CPU for correctness. Implies WQ_PERCPU.
+	 */
+	WQ_PREFER_PERCPU	= 1 << 10,
+
 	__WQ_DESTROYING		= 1 << 15, /* internal: workqueue is destroying */
 	__WQ_DRAINING		= 1 << 16, /* internal: workqueue is draining */
 	__WQ_ORDERED		= 1 << 17, /* internal: workqueue is ordered */
@@ -459,6 +466,9 @@ enum wq_consts {
  *
  * system_bh[_highpri]_wq are convenience interface to softirq. BH work items
  * are executed in the queueing CPU's BH context in the queueing order.
+ *
+ * system_prefer_percpu_wq is for work items which benefit from concurrency
+ * management but don't need to run on the queueing CPU; see WQ_PREFER_PERCPU.
  */
 extern struct workqueue_struct *system_wq; /* use system_percpu_wq, this will be removed */
 extern struct workqueue_struct *system_percpu_wq;
@@ -472,6 +482,7 @@ extern struct workqueue_struct *system_freezable_power_efficient_wq;
 extern struct workqueue_struct *system_bh_wq;
 extern struct workqueue_struct *system_bh_highpri_wq;
 extern struct workqueue_struct *system_dfl_long_wq;
+extern struct workqueue_struct *system_prefer_percpu_wq;
 
 void workqueue_softirq_action(bool highpri);
 void workqueue_softirq_dead(unsigned int cpu);
@@ -821,7 +832,9 @@ extern void __warn_flushing_systemwide_wq(void)
 	    (__builtin_constant_p(_wq == system_power_efficient_wq) &&	\
 	     _wq == system_power_efficient_wq) ||			\
 	    (__builtin_constant_p(_wq == system_freezable_power_efficient_wq) && \
-	     _wq == system_freezable_power_efficient_wq))		\
+	     _wq == system_freezable_power_efficient_wq) ||		\
+	    (__builtin_constant_p(_wq == system_prefer_percpu_wq) &&	\
+	     _wq == system_prefer_percpu_wq))				\
 		__warn_flushing_systemwide_wq();			\
 	__flush_workqueue(_wq);						\
 })
diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index 8649370d01e6..d533f1efbb58 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -567,6 +567,8 @@ struct workqueue_struct *system_bh_highpri_wq;
 EXPORT_SYMBOL_GPL(system_bh_highpri_wq);
 struct workqueue_struct *system_dfl_long_wq __ro_after_init;
 EXPORT_SYMBOL_GPL(system_dfl_long_wq);
+struct workqueue_struct *system_prefer_percpu_wq __ro_after_init;
+EXPORT_SYMBOL_GPL(system_prefer_percpu_wq);
 
 static int worker_thread(void *__worker);
 static void workqueue_sysfs_unregister(struct workqueue_struct *wq);
@@ -6181,6 +6183,10 @@ static struct workqueue_struct *__alloc_workqueue(const char *fmt,
 		flags |= WQ_PERCPU;
 	}
 
+	/* WQ_PREFER_PERCPU starts as a per-cpu workqueue */
+	if (flags & WQ_PREFER_PERCPU)
+		flags |= WQ_PERCPU;
+
 	/*
 	 * Default to WQ_UNBOUND if neither WQ_PERCPU nor WQ_UNBOUND is set,
 	 * and drop WQ_PERCPU if both are. This must happen before the WQ_RT
@@ -6205,6 +6211,10 @@ static struct workqueue_struct *__alloc_workqueue(const char *fmt,
 	if ((flags & WQ_POWER_EFFICIENT) && wq_power_efficient)
 		flags = (flags & ~WQ_PERCPU) | WQ_UNBOUND;
 
+	/* WQ_PREFER_PERCPU is meaningless on an unbound workqueue */
+	if (flags & WQ_UNBOUND)
+		flags &= ~WQ_PREFER_PERCPU;
+
 	/* allocate wq and format name */
 	if (flags & WQ_UNBOUND)
 		wq_size = struct_size(wq, node_nr_active, nr_node_ids + 1);
@@ -8534,11 +8544,14 @@ void __init workqueue_init_early(void)
 	system_bh_highpri_wq = alloc_workqueue("events_bh_highpri",
 					       WQ_BH | WQ_HIGHPRI | WQ_PERCPU, 0);
 	system_dfl_long_wq = alloc_workqueue("events_dfl_long", WQ_UNBOUND, WQ_MAX_ACTIVE);
+	system_prefer_percpu_wq = alloc_workqueue("events_prefer_percpu",
+						  WQ_PERCPU | WQ_PREFER_PERCPU, 0);
 	BUG_ON(!system_wq || !system_percpu_wq|| !system_highpri_wq || !system_long_wq ||
 	       !system_unbound_wq || !system_freezable_wq || !system_dfl_wq ||
 	       !system_power_efficient_wq ||
 	       !system_freezable_power_efficient_wq ||
-	       !system_bh_wq || !system_bh_highpri_wq || !system_dfl_long_wq);
+	       !system_bh_wq || !system_bh_highpri_wq || !system_dfl_long_wq ||
+	       !system_prefer_percpu_wq);
 }
 
 static void __init wq_cpu_intensive_thresh_init(void)
-- 
2.56.1

