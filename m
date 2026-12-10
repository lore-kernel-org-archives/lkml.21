Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917522;
	b=0tXOn8NR4mgyN6/oy4a2vz99MdTXW+BFWDBafW/1anIjs1vd1Q8cRguVdiieBISln/Xj
	 SKIdUeb5sPMTGRdy5uc/VyVwEGixQRtf5hROQFM8BJJ9DiDvw/iwznRsSkagvPz0MB0k9
	 Bm3xwzTOZy7oil1CMs51ldXExSbaOek21n/sgzYCUx9ybCyy5iP5hvy/3u/pXU+RjR8zQ
	 TJNCw8g56dQJDNiwvJxJB+9MWrCn6IMqM+EaypZbjh7rLjUOUwq7vsw3/fPomRaIx8Jjf
	 +AwHiRpr0UG4E7p9t+ipinwkbCDobfGNZvCol5oEa/rB9ynd8CFLe14gdcV8OF6RYwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HWAf9y8ag0qj/+197wZD2+2RuiXn0J6bs5lgvA+I2f0=;
	b=P2IvK+Faov9vV6yNYyAPZAeJsX8EgfEUa8gOHeVcmI7SDdOqHJVhcnqvpnCmepGhRRcL
	 6E9MaPA+I8yn6MSt+6909AIkSk7AZeOgJByPz18jl0kWzPMLwLhyaIN6LApeYlFtcwr+n
	 Xiz8pEsvzIQ10QoL7v+QW4n8BLb6iOz6isfwFlLP0iLAf3Gha/g0Qh8A+2WauFEIV7ZVw
	 wIJJtLKR50Ep+DA8vwRrjq3KdsDUquhsrD6bB/ZaRT+a+Tv/sYI3SLUAkV2beTfXZTKz6
	 u5g2ne5fMxzFl8+DnmYQHc/8c9lMWQ30Kvwll3RkokcVKuwAv47wJjZnXgAbxoZG+2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LUpYqB9R;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD7E606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD7E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LUpYqB9R
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0918f9e6cso10837935ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917521; x=1797522321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HWAf9y8ag0qj/+197wZD2+2RuiXn0J6bs5lgvA+I2f0=;
        b=LUpYqB9RERL3dX/tw50Kn9gnquPLIWEdLYXqI5m/feOLtjuHADEyTO6urIYY9BdEtj
         gl5WhkfIrP1CFAezPo7kQ7+CMCu0w6J/AgTy6FLBRk2Rq9eLSbPsEFFniu3K4VajHJxs
         /hOJs5mX5Jy+mGK7QtP2sf6zGRTzXz7hykL3C2sRLi1Tk2A/GdSZZmAD3h4YYkvT3u5c
         jwqfXR5sK3nLVDhfBQvHPDk+jNfQdoTliN+H/Q+TlrU0TlQ3JlcMW/L8mF0igaRWW2qK
         U1wF0c7IMD5UR27f7VDLcckq0Y5NXcGx1p5x80CJIVW9/7dvL0EAevi/PYsjTghH1n0l
         jlQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917521; x=1797522321;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWAf9y8ag0qj/+197wZD2+2RuiXn0J6bs5lgvA+I2f0=;
        b=ExadjdYTuiijDE+7wksh8O0knEDc4H4DBL61qrJh2zsCF01R0fN60DxMAc499SnK0I
         A4lU7YbNGDqOOB5WzxZM4RZAPYpc5fJbD3zjraU1pSlu9GpF8wBE+gyLfxiiCkgBhOrN
         Q+g2zaCrOo0NdbQA+2Ir/nVDyYXwxOSm9pzEpS/jU2HHXfI3oVLddA0r++eqxtAm6vlz
         O24Nahvq5Yb/w0qndS+xLhGBzn5DKo0Ph4dKY+mUBncsEwzv72QP/1reZTUFcF4KqhjS
         yOjG8nuXnxabE6eyg/F0cHZeizkNpW9p0D8yGOWpfxxMwMEZ5JyVrsntWMNAWsHsL49o
         G2Jw==
X-Forwarded-Encrypted: i=1; AL+hErHtLU3HNUz6LL5euttSDB/nPKNl8kU7kkF9DyA38QpSJ2qWKbcxqJLrwlJnqRxoUGfnIxXy2h33z6RldvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6N/Ui8LzZILYsecmDalBkkZNNMmUv4TK7CLjix0qAk/brEKOd
	aU5++IkwbFf9XIlg1g6AecR0+9NX1HCMTTQNCJDt0RH6pJM1f1pJuzvz
X-Gm-Gg: AZFdTZcl5OMH0l1aU8FAQNqGqQsku/hH+Ztpzv57jbnWbM7JiMqBn0s127e/LZRtgXk
	lH9DZSe7redMAF7sdBjKZeOG8rw6+1ku1QO3bXEiC7dfAz/z4Jr+DcUHhasoyic2oUiM0SjpDDM
	QOM5TC+qdbV6v+2v5pxVz2ST8YYHTyGm3jryCuuIX0apzCwGW7DoJiFx9E9uBEK1fl0oLlGYq0s
	8ZVxmEElAnHUlV3RjyZh4OJcJFYgS9n4YWqXMA7Mo+OPjN8SIYom0ZMfCeDP9F9N8MENyFRY3Vw
	NlaE+/s2sPgjU25Xk+MRC+l9xyTHFd1kVO2vYgAlsU5vDAds5alQwEabLnPrABheY1wt2axvGQI
	qtadbGcaz3LW13BOjyVRM99Psmae7jeWqhwiTqupuV1I5AEEr22AKo7VNN5fkZ8jcQVlNfjRxAG
	mgoOmIFhJCoAltAaitVArOMIUY3VijnYN8xF2bJ5OJYd3aro8I9PZK79xcxc6YruSerKHpzuTQL
	wtnPG5cPHAB4wW3QLRGZCkuIuLvvapUczbQPGgN24xISZDC5ugCnStc3QY1ol6k7OYhhIxJBRUV
	mAwb/cWIETt/s2b3iApP5lbXQMP0W6eVJpSybBgOLp1wdo414hu7QYtq222WZ8ulrMkfL4FmuJC
	XnDh+jVFE+DPxt5BbEIt/2piBhoYU48zRZxU2u7iKP9Q=
X-Received: by 2002:a17:903:190d:b0:2e9:3dd0:c7d with SMTP id d9443c01a7336-2f42c427199mr70796425ad.20.1796917520758;
        Thu, 10 Dec 2026 07:45:20 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm43375905ad.30.2026.12.10.07.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:45:20 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yiwei Lin <s921975628@gmail.com>
Subject: [PATCH 0/2] tracing: skip CALLER_ADDR lookups when no irq/preempt toggle consumer
Date: Thu, 10 Dec 2026 23:45:03 +0800
Message-Id: <20261210154505.50598-1-s921975628@gmail.com>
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

The irq and preempt toggle hooks compute CALLER_ADDR1 / get_lock_parent_ip()
as call arguments before the tracepoint or the irqsoff/preemptoff tracer can
check whether it is enabled. On architectures where ftrace_return_address(n)
is return_address(n) (arm64, arm, riscv, s390, ...) that is a stack walk on
every IRQ or preempt toggle, even with current_tracer = nop.

On arm64 with FRAME_POINTER=y, IRQSOFF_TRACER=y and PREEMPT_TRACER=y
(tracer = nop), perf showed arch_stack_walk at 10.9% of cycles under iperf3
loopback and 8.7% under fio, almost all from trace_hardirqs_on/off via
return_address.

Patch 1 guards the irq_enable/irq_disable tracepoint and the irqsoff tracer
with one check and evaluates CALLER_ADDR1 once inside it. Patch 2 does the
same for the preempt toggle callers in kernel/sched/core.c and
kernel/softirq.c.

Yiwei Lin (2):
  tracing: evaluate CALLER_ADDR1 only when an irq toggle consumer is
    enabled
  tracing: compute get_lock_parent_ip() only when a preempt toggle
    consumer is enabled

 include/linux/ftrace.h          |  6 +++--
 kernel/sched/core.c             |  8 +++++--
 kernel/softirq.c                |  5 ++--
 kernel/trace/trace.h            | 13 ++++++++++
 kernel/trace/trace_irqsoff.c    | 16 ++++++-------
 kernel/trace/trace_preemptirq.c | 42 ++++++++++++++++++++++++++-------
 6 files changed, 68 insertions(+), 22 deletions(-)

-- 
2.34.1

