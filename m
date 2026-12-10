Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922463;
	b=q9YBltKPCr6DLvP0BtBMP8jIjtg7CgDVahVqhF+8ZfJCx39W2IoXEL6OVfL6bb7czfS6
	 +W9ZTklxN2xXp7DC6J1Q9mYDxh1fXp+iWsQPUbzWsr0ipXl3q1jqIGK0Aw0W4SH9hLgP4
	 Y8Mj410stO6082fAcV7kzlNm2t5ehhLbHSVsOuuYNuXq2Kis40VYEwrpwSyuOwYE4iZpX
	 zmuuxc0LOVQNQarngrSmDJFAoxppXvoiAxwfRozEj/Yvc1m840Vyu6JcHl20yNkTLCwuf
	 imi+AWC79z4PSHA/pCT615TnBFlwuAgGQBTV7DFHBt2qu1ypFiNi7XASY7U/MvIR/DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XAnZE13RJgUXyG0DlrcD+YLKCl8Nf7e8I4dZ+OiEXA8=;
	b=FYDDeM/YjjbKMIiWKWxQAFkRrGRZUFoAQ9qZKPpOoSJQoiE2MgVMso2ofdOGlGkUtO41
	 tjT2MVvjuVC1c3s118TQ9dHpyNr7o/nbFp1UEYw2QVfGyg7dVAwR3gNi1uGTUbYxVU+cr
	 K7SMtuM3fPdqPSIdsh96nBf14YbSRycgYBaY9tzPIbCWFcHXkKvNNV78mF04h0QqrdDqG
	 Brc9spxtPzQGPW295ZYP7BCkEU65lbm60xNnsdsLM6hzoqp91yW0QP/2LdhMcHUdKtBpj
	 hhmQmGrAuqBWnHuNKblRZSUHzaUdF8InTigSfdEsmS6O7vA49EUb4IJ8a4iqMHTglHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Hk3rZ0FN;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4818E606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4818E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Hk3rZ0FN
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso239735e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922462; x=1797527262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XAnZE13RJgUXyG0DlrcD+YLKCl8Nf7e8I4dZ+OiEXA8=;
        b=Hk3rZ0FNIgvPeSicbdJp9KoJ10igtN0vZKlPEO7CmoLMh6HmBBSC9bQJy0uoXRI9ne
         BkwnTAsP/Y742NhmA8Y7pIUr3jY9RX0dcG2iyqurr8xm9VNtar+RmW8CiG/rHMM+Xx9U
         QbnGPoexB1uUsmyqJdbXAR2HKvVhHfZjRNDisd6ZyP1JIXx0AaJRPd1WhuqRsVBEEegl
         S1+aYyXvNyujRg1CIRiNK711N/3dl4X6LlhNJfCTUB07u5bnfyEvba8Niujee6UgpRB3
         glFV654bBNgoH9CZSuoyLzVQLFTzF8gOyTivR24+J55rvaoWZYIMs00CkHK4Nd5k01Ua
         eyhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922462; x=1797527262;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAnZE13RJgUXyG0DlrcD+YLKCl8Nf7e8I4dZ+OiEXA8=;
        b=Vr5TZUI0eOs3nZoP+Y677DvmED7VH0YmLTZRy6Qxh6NmQFS9odV4zxWEUJ6rFwXQJJ
         e7CQfXbHKxc31VvFaVmpE8KerBl6wk1rfl2RFTCVYHGRi6NMaySmdKLFRuuSfrCL6ddv
         sVCmZClTcaqzqDAqr6w4FYtSre+/QPjapIG0i4L7bhZk2ik/hhI4pzcZ06/9GKVKXkpv
         mUheHHz4yX+dHtLIQhmgSkQKwr9gT9rfKD4A+Kh3hTpjdRncl7tdrh9GfYaKGD7NPlX+
         ySfAJLXWGeN+gDxekUClfBllMuA1oA1Wto2UHdgr5K6TMfQBZkafcvA4cnN3Nu7D6Bo5
         HnQQ==
X-Gm-Message-State: APuU4Z8Xe54qpAWDn9EIjLeBMH/9jrzmx22ccijWI+RSM5+36JLTV0wR
	m33kUmRkIgMqbecnNXAqOGr50wP0sB9P4ZDT0jzJTqBnZg/V+IHakEBR4/t8IUAthhve/htEScn
	Vrnc2u1E=
X-Gm-Gg: AZFdTZdBywoHir9ybBz381ZMEQo9LQnQdlBodibMQP88bVCJOZDibeOkeuKt02wwVPK
	+hEVpLcCUT1qKItaRHexndBMgaQQb2RtdC9Ema8RL1OMTf91S0hpR1HkXkMml5mql0GrvBrdMAH
	yz9a+PdJGQbH5WzeH9OI/hzM4yTFzaehjjmhviDRLebR5I3oYYMPYcv8nSUs2IAb1fWk9tAXmu8
	7ekqhSwdlNXAUA25NWEAr2MIDMN9C8zxjI6dNG9V1SqxrpvXLklFru9gr+Vi60s8/X8AwtW0qpO
	AOQK6YMpxFLiX9s+4jtYgYqPWYJ4k3xT4L3ee+bOoreov+K22SX1gxsvG1OX3AAK/6dk1N8yU5F
	aUeevdterMq+PSwJm6x3TrwXQdQ8Uv71RTkHsp2X78T3QgDXiUTzCkWiURTId9e9MLH+8a486pH
	jFabDp2/87Y75r4it4DRjtpYzHgk4Clb2NIPHUGWKmoLLqRWWp9Y3m8QrmE5fh/AT/U9ehi4dBR
	YOcOWZvqsxQlKtKVPparDDJ0O1D/XIsehbRLVAABblNyidBUEtNAjmZgJLhpoTulpu4wAc4IqXW
	Xjvz2hZlzooZReUQ2Jqpdcxqzz++/GNrKlg/OMacjNpeFaG0wB4f
X-Received: by 2002:a05:600c:a203:b0:4bb:a5e1:74ac with SMTP id 5b1f17b1804b1-4bc279a18e4mr166725e9.4.1796922461633;
        Thu, 10 Dec 2026 09:07:41 -0800 (PST)
Received: from localhost.localdomain ([2a00:6d43:105:c401:e307:1a37:2e76:ce91])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc20f09aa8sm29702015e9.4.2026.12.10.09.07.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:07:41 -0800 (PST)
From: Marco Crivellari <marco.crivellari@suse.com>
To: linux-kernel@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Marco Crivellari <marco.crivellari@suse.com>,
	Michal Hocko <mhocko@suse.com>,
	Breno Leitao <leitao@debian.org>
Subject: [PATCH v2 0/3] workqueue: Add WQ_PREFER_PERCPU
Date: Thu, 10 Dec 2026 18:07:22 +0100
Message-ID: <20261210170725.895691-1-marco.crivellari@suse.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

Today a workqueue is either per-cpu or unbound. A WQ_PERCPU workqueue
runs the work on the CPU where it was queued, and it is concurrency
managed. A WQ_UNBOUND workqueue runs the work on a CPU chosen by the
scheduler, and it only uses the CPUs in wq_unbound_cpumask, so not the
isolated ones.

Some WQ_PERCPU users benefit from concurrency management, but they
don't depend on running on the queueing CPU for correctness. Because
they are per-cpu, their work also runs on isolated CPUs: when a CPU is
isolated with isolcpus=domain, or at runtime with a cgroup v2 isolated
partition, the per-cpu work queued on it still runs there and disturbs
the isolated workload. These users can't move to WQ_UNBOUND without
losing concurrency management.

This series adds WQ_PREFER_PERCPU for them, following the discussion in
[1]. The flag implies WQ_PERCPU, so the workqueue is a regular per-cpu
workqueue, concurrency managed. The difference is in how the CPU is
chosen when a work item is queued without a specific CPU: if the local
CPU is not in wq_unbound_cpumask, __queue_work() picks another CPU in
the mask and uses its per-cpu pwq. The CPU is chosen round robin among
the online CPUs of the same NUMA node, or of the whole mask if the node
has none. queue_work_on() with a specific CPU still uses that CPU.

All the work items stay on per-cpu pools, so they are always
concurrency managed, and nothing has to change when the isolation or
the cpumask changes: the next work item queued just sees the new mask.

Notes:

- Work items already queued on a CPU when it becomes isolated still run
  there. The same happens to a work item that requeues itself with
  queue_work() while it is running there, because of the non-reentrancy
  check in __queue_work().

Changes introduced:

- [P1] workqueue: Add WQ_PREFER_PERCPU and system_prefer_percpu_wq

    Adds the flag and system_prefer_percpu_wq. The flag implies
    WQ_PERCPU, and it is dropped if the workqueue ends up unbound.

- [P2] workqueue: Avoid CPUs outside wq_unbound_cpumask for
  WQ_PREFER_PERCPU

    Picks another CPU when the work is queued without a specific CPU
    from a CPU which is not in wq_unbound_cpumask.

- [P3] workqueue: doc: Document WQ_PREFER_PERCPU

    Documents the flag.

I tested it in virtme-ng guests with a test module that checks where
the work runs: runtime partitions, isolcpus=domain, the sysfs cpumask,
CPU hotplug, the NUMA node preference, delayed work and a stress test
that queues work from every CPU while CPUs are isolated and released.


Thanks,

- [1] https://lore.kernel.org/all/20250221112003.1dSuoGyc@linutronix.de/

---

Changes in v2:

- Mention CM for WQ_PREFER_PERCPU reasons (Tejun).

- P2 rewritten: instead of switching the pwqs of isolated CPUs to
  unbound pools, pick a different CPU when queueing (Tejun).

- Documentation updated.

Link to v1: https://lore.kernel.org/all/20261126152458.742942-1-marco.crivellari@suse.com/

Marco Crivellari (3):
  workqueue: Add WQ_PREFER_PERCPU and system_prefer_percpu_wq
  workqueue: Avoid CPUs outside wq_unbound_cpumask for WQ_PREFER_PERCPU
  workqueue: doc: Document WQ_PREFER_PERCPU

 Documentation/core-api/workqueue.rst | 12 +++++++++
 include/linux/workqueue.h            | 18 ++++++++++++-
 kernel/workqueue.c                   | 40 +++++++++++++++++++++++++++-
 3 files changed, 68 insertions(+), 2 deletions(-)

-- 
2.56.1

