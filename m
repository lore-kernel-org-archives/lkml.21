Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922465;
	b=nlLlduGMuHMMsiIjEKsC028RjheSEbisoWQK4g+IT0TPjvzNbARpf/8fRAW4FgRYI5CL
	 5JbVVY0zj+AgmWN8i5UCLJgnkbQ7eeaqDe/jqF+/+wpqlPvC6urNBpcGbuzxRsI8uGNft
	 3zTJV6UXoePSt7UYOFSNzHLJMqb1Xs0Vd/0mwUhsC6tmztBcqAG130zQVcUSzLc8vtifG
	 PjQK784UtdrxGCU8JpG3S36SUme23WkC+SHNy9Ha2TtfDrr/lLSsPde9hH2GmJ+JKnYLK
	 waSgceWK8u20/d4to3sNwMytAss73jHMyP/tFeLf14ZWWeF77hZzWwTFbSwP1ydbjpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jx0AjqKto9FSdueDpkEo/FyJCoipLaBVua3SNKr2W2Q=;
	b=trmhFUY/ViWw9eM1lvMkdqv/Dsl6pHANOP5yYaBb4BnunwUB/G8KXtC1tzmdjIEXX51k
	 0FZ0pl/eLv3bAYEw/PqNP5XufjcKehqNIwzE373pAvFJtWLSys3uxI4d6f5TyOlKWSDNR
	 xhaa9Qlm56aB+QPULlKUHonI+UdmATn+FRfkqKYlZFyUsXxOEa9Ghcxo1YEbo++jmd+Pz
	 3kWgrLvrBXWUCWDxkQc4zpBmsPpak146O1r5w8TJn3h0t7agEnlhGgE64isPFGcmOkOw1
	 sETHKe2cVXbp+eRuT14Mtl3ZVhBXwiSTd/KstVJIHen2FuRqJ4zLntVNgikQvKUquHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ALZAaPEZ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A4B606A339
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A4B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ALZAaPEZ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso570355e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922463; x=1797527263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jx0AjqKto9FSdueDpkEo/FyJCoipLaBVua3SNKr2W2Q=;
        b=ALZAaPEZJzi/fZMMnhcmA4BIHIhT2EoVXTk1+SKUI8r2TtuFNmztitqMkHL+HicYob
         W1qj5lCoT0LECaPCsfrDGasBgX+XTEm7I232Aw+ez/M0eKQq3ijbh4LsXi8ZEjG4h4ds
         g0P00W28aKG4erXIJQy8rCIaJVlieZOR/NRgko4+omua8GYQTQTDpMrFNb+tsm33S3KP
         CRWaw4x+//G3rvRJms9hH29kKtAY+G2fIDmfqnx+nW6cYayquAAekWqPUfc3FeLRxk9y
         X7UftwIwxvqvW4ZaRv/hww48R0aQ56k6djUIZJBq3YIihigPbIRvnZ5AvcYF7vEtCpWp
         yx5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922463; x=1797527263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jx0AjqKto9FSdueDpkEo/FyJCoipLaBVua3SNKr2W2Q=;
        b=X47USCa3ijkpgd04LyTBDCaT94jAu2lb5U0lsej/8qwbFG0K3uGZOUnjikfBmzoW1D
         uCvdIL/J9xghMDffqdk6mIrUMLayfpva2ChC65uebskXVqXi8exmcg5HL62/ajNAVDr2
         j8MDLwt9iNQIRP2oEOHSo4RDcMp0mfeaKacZaTLbKHFAykrNyJ6MCYDkbAs2p4fg73TA
         cEtWD5NxWv+0z7GHlCNLbRQ0WU6OH/Sue9cLy8qw83VAILG5OLlenypin3MZ1gYTZke/
         I/v4/iXSB8k+axvquSTQ1z4pbEUG1FtNNst5WRxrbHZ8/bZa3HO8tmXYKerNNCtgbDw6
         y4qg==
X-Gm-Message-State: APuU4Z/Hbw4dE7ErDMIDDY+lNdDQGivwfBwfSQ5JVOzIa83Ajhqk6Aea
	BpHeSms0XRu1ACnFnfD+BYXo1Sws0h/rB4S66mkY9/pwy5Cz6umGx7JpVyCbZfbDpT5Rn8B7phS
	9tMkAyNg=
X-Gm-Gg: AZFdTZfVZDVWoRVu3RJFC1qIdJGg0BzqZiTjR2b6zLjo/NcblaBAVDT2UTa4tw2E28A
	uDxqV4kGainV3oU0SfiWSOFwrOEhtHqAbf+AARu4pe5r/btamTfPdcsNbpWxy3TS3d9kq7zXf7K
	2jcssc4z6v0UrgNbpMrnvYzrKICj1q7JA/MoPBY3xJ+DqSLcu0N7unCvBJcxI8q6HGxOPcYggpv
	1M9GpmUoOZn7SHjhPePorj3CKcu5r/oPuoZlcyizou9T3eiqD0Aidw8TK+rx27OTXWICXqV4opz
	MjOnrvrWLvcrRX9H9ySB9zmJVbYtdweP0VPF9N+SKeKROccpbuRa9xObfOaV9JEg6a8BpPk5o8c
	Wj4SOm/1zPogDt8Shu7LLMgnxKDPCcIvKFnWY4q8gePfv1soRWqVZuLcdhqk8YESDo2l38kScyS
	9lSnlJVNlaY9EEsjtYc+EBO+pzCNW8Js83DPWZtNr2lfUCFjyUrbL3sXjbGJiDKRlYtpqFw4K8a
	q0V4KDIGscBED/rrjEH0J6CcL6RXfXuzv0C7xOVJsTo+oMzbAV0XnGBlRYO+DDphdpOibVW/bNi
	urxO0ouDU5UoRR4/uyQcpEKeH+5M00P9jGPvC8zVSlAGaZkBUhI3
X-Received: by 2002:a05:600c:46cd:b0:4bc:8f7:5e5f with SMTP id 5b1f17b1804b1-4bc0ed5198cmr124106375e9.29.1796922463280;
        Thu, 10 Dec 2026 09:07:43 -0800 (PST)
Received: from localhost.localdomain ([2a00:6d43:105:c401:e307:1a37:2e76:ce91])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc20f09aa8sm29702015e9.4.2026.12.10.09.07.42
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
Subject: [PATCH v2 2/3] workqueue: Avoid CPUs outside wq_unbound_cpumask for WQ_PREFER_PERCPU
Date: Thu, 10 Dec 2026 18:07:24 +0100
Message-ID: <20261210170725.895691-3-marco.crivellari@suse.com>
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

When a work item is queued without a specific CPU, a per-cpu workqueue
uses the local CPU, even when that CPU is isolated or not in
wq_unbound_cpumask. Unbound workqueues already avoid these CPUs, in
wq_select_unbound_cpu().

Do the same for WQ_PREFER_PERCPU: if the local CPU isn't in
wq_unbound_cpumask, queue the work item on the per-cpu pwq of another
CPU in the mask. The CPU is chosen round robin among the online CPUs of
the local NUMA node, or of the whole mask if the node has none. The
work item stays on a per-cpu pool, so it is still concurrency managed,
and no pwq has to change when the isolation or the mask changes.

queue_work_on() with a specific CPU still uses that CPU.

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Marco Crivellari <marco.crivellari@suse.com>
---
 include/linux/workqueue.h |  5 ++++-
 kernel/workqueue.c        | 25 +++++++++++++++++++++++++
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/include/linux/workqueue.h b/include/linux/workqueue.h
index 9b42d9933bc4..bf98bb264f4a 100644
--- a/include/linux/workqueue.h
+++ b/include/linux/workqueue.h
@@ -406,7 +406,10 @@ enum wq_flags {
 	/*
 	 * Per-cpu and concurrency managed like WQ_PERCPU, for users which
 	 * benefit from concurrency management but don't depend on running on
-	 * the queueing CPU for correctness. Implies WQ_PERCPU.
+	 * the queueing CPU for correctness. Work queued without a CPU from a
+	 * CPU outside wq_unbound_cpumask (e.g. an isolated CPU) runs on the
+	 * per-cpu pool of another CPU in the mask, preferring the same NUMA
+	 * node. queue_work_on() always uses the given CPU. Implies WQ_PERCPU.
 	 */
 	WQ_PREFER_PERCPU	= 1 << 10,
 
diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index d533f1efbb58..2febaf7a4001 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -2417,6 +2417,29 @@ static int wq_select_unbound_cpu(int cpu)
 	return new_cpu;
 }
 
+/*
+ * When queueing a WQ_PREFER_PERCPU work item without a CPU, use the local CPU
+ * if it is in wq_unbound_cpumask. Otherwise, distribute among the allowed CPUs
+ * of the local NUMA node, or of the whole mask if the node has none online. The
+ * work item goes to the per-cpu pwq of the selected CPU, so it stays
+ * concurrency managed.
+ */
+static int wq_select_prefer_percpu_cpu(int cpu)
+{
+	int new_cpu;
+
+	if (likely(cpumask_test_cpu(cpu, wq_unbound_cpumask)))
+		return cpu;
+
+	new_cpu = cpumask_any_and_distribute(cpumask_of_node(cpu_to_node(cpu)),
+					     wq_unbound_cpumask);
+	if (new_cpu < nr_cpu_ids && cpu_online(new_cpu))
+		return new_cpu;
+
+	new_cpu = cpumask_any_and_distribute(wq_unbound_cpumask, cpu_online_mask);
+	return new_cpu < nr_cpu_ids ? new_cpu : cpu;
+}
+
 static void __queue_work(int cpu, struct workqueue_struct *wq,
 			 struct work_struct *work)
 {
@@ -2470,6 +2493,8 @@ static void __queue_work(int cpu, struct workqueue_struct *wq,
 	if (req_cpu == WORK_CPU_UNBOUND) {
 		if (wq->flags & WQ_UNBOUND)
 			cpu = wq_select_unbound_cpu(raw_smp_processor_id());
+		else if (wq->flags & WQ_PREFER_PERCPU)
+			cpu = wq_select_prefer_percpu_cpu(raw_smp_processor_id());
 		else
 			cpu = raw_smp_processor_id();
 	}
-- 
2.56.1

