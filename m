Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371929;
	b=oBRDhgCMJThm1i2FFN1RYP1cT96Jn5Au3AHm1k8OuEzz/k2LkHwbFgYEvB6sd/9tpYVp
	 tvKcJ9Ui4wP1z7SBcoZ8Z9EMDfW09S5QVgMSVXE1I4urd/j1hH2ZmyamDRqGxGdx5VMyn
	 0mQbDnuRcrvAdb+VB3t4D9r3N2pcsuta4kMYJFWT0r4S01Zbb4jPLd5f6Cb17GFcNGUyA
	 e3AJngkVCsHam9wQtllh/BVix3fNdpSv0g9GRtck9BqXac8K+R30q0kdN6HcZBucKsvpV
	 AMY7Tn1QvwO6fjZBjn/ARhFtgzZ9QhWX04Y3YgTBi6gY9TNLOLcJ2VE+cIC+MBdUCuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+gkDwb7PISvepgr9YROxPIbYVdyrD6XmHugiIEPdo8I=;
	b=U/DpQEYJHUknRLWgYrM0HxdTwjGDUCWe5zw3F3v2SXuDwMiq7KKTmWCrGsIGlmqLx4Cp
	 tW8EK80YGXOFwPOvJDhA7TNW1VhFHU239oSzhlJliQ8WvY9NnvJWYvEelTRhbJ8GqELuq
	 HQlvX30r+jOyWPfiGq/e5Q1BjVOIpXrkUd76aZRln/M+Po3mmIy4nqPhYKk2gPQDYURbC
	 qN+ren2UfzqjcuJXq0eT0flzjAeg2kEjAp4/j9JgJT2aMMv2R77NljKjfkvBhR6KxRwB1
	 /Qhc95XuEBCQ4V0M1vVqx0AQh0k+fSsD49wbgYHM6Mul2xuwSUm/dhBgF7MDgX9wktA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DevcqWJh;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85EF606A33D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C85EF606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DevcqWJh
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ace304021eso12988651fa.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797371927; x=1797976727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+gkDwb7PISvepgr9YROxPIbYVdyrD6XmHugiIEPdo8I=;
        b=DevcqWJhRmBNwt7CH+lKZ/wl7SACvgjT6I1g0amVnl14N22R5p8KEqWuOQ4kFIuE+H
         MsyINam+ZkdJQNXJyQSRItl9RVhtyoLdc6lZS+pg/l8zRYop7QEwyIXFZKlgG2nnOD/0
         V9e2bvgVCP5xcoElbu2YHlqCgmbHNUgsFsrlDrsw7fDjWwm4zqDrdhRy5avOQ9Ad5pjm
         M0i4krWOFKQGMfAeW+OtpiwE0V8nArGSMvj1iYbdev8VBqrjvlEhL8YmJC1o0JXo1Sl2
         qxrxuTrJC6dK/xLtq4KC00OhwxJ3Rs16Vqe3hkRYd2ojS0bOigkIAsnURemmHjEaymj/
         8nIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371927; x=1797976727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+gkDwb7PISvepgr9YROxPIbYVdyrD6XmHugiIEPdo8I=;
        b=U4AYSygNDFUwBObyMKl/XRPDHy7A1JYHlTpQrwyqWzQ61E4UYhI9/eLzJ5QNLGRtBp
         5+oXrWLyg94W3fuuwiRXuvCuVLLPihXBkBba61n3yg2GsG3Zo+7o9luzJAvgYuQ9hfrB
         1Pxs3atJVegbvMlfgNxqj17ofJV5xLBTpgrQjbU0DGbrv5y6edZbK9RetIQunsX0RLqL
         jM4k8l7KrOoCiJCluOEO4Zj7k8v1m0lO8ayyIOS5s38b76KVGHJ9AdHpWBwoGTGvGiKq
         InRbi+ttyivj7nwDrD6/ySoGtfmrKS6YFtPchoU1tPICFPYkA4gNa++baGSwHd3tixJY
         GGwQ==
X-Forwarded-Encrypted: i=1; AL+hErF1sscrg+rdEIQgvUMMULuy+tmOYkwSI6nwBaKzeLXewFfoIQ5ziOM4Tf0MyjrfaKusDNu5o5BUpW47IXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEDq2y8p/O0Hbf5s6KXEVLpOuwLcMssUnEueCyF0N3iTRCXG2s
	d2kd1VcZ+3hEPLuWYQcp+TMUPoruZBQWztV2W826NqQYUWmcwCOEL8Ik
X-Gm-Gg: AZFdTZexCLAi8+uM/tNRGcOf7UFbysM6+5CWawXw4P9JytDEau3lM1XBaz0Iu3kLte2
	VrvJtCt2o2Wrksf2I9UmnDAhA0xuR5Ny6XZcaSdsrhyPbE5gNIX9oT/ekxzUHfpfd5yz09D4H+M
	qo/og4BkLVHcVo1ghiBvVF1mkms7/Ljpwqy88TKgcnsoK8qq/4iXSQ4CC22kTv5p0TCU0RwQ96N
	44uEyoanjKSxbdsiu0TVIoWGq3U98FVg52C+Bcuwk9GBIRAn4tQek6j96PxCXsJQdFRc1Kk20/5
	R+/WcnXSDm1O2zt9BM+slIukbVTYCIUoeLGv5bcEEXdBfKqbIZ/Dfy4qdoa5ulZfD9rvCyjQ2a9
	0QNtjl3cnct9/VcVPQnzwNPzwLcAPVA4eswVTv0BTOrBnAgXHGKWMf/tbwfRisrhMemH7etTiCL
	r0/QopmCMZ9gFfMiX1yMOp/KSA00iDEzhl9TA1/C1z8nURoujhOcPf23NtfomHfat4O3bwhhuiX
	5t2SSj3/8FWJBOH1sqq8WjG/LrfAf+mZPMKNuGWpzgwe7Bh+t+FQTNCVXD5A+Oir/2l+uPlvgFR
	xneDQv+3B57tlYjNFc9GuX8uWcANIFle3FtAyn/1CSAXnaBf9RC7fzJhIZrHedzGBwzR3L7KuvP
	Gefr2GBj+lO+XDtdXNM+niA==
X-Received: by 2002:a05:6512:838b:b0:5b8:9ee1:10fd with SMTP id 2adb3069b0e04-5c54bee07c7mr105657e87.32.1797371926888;
        Tue, 15 Dec 2026 13:58:46 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e4c7sm1245611fa.36.2026.12.15.13.58.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 13:58:45 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>
Subject: [PATCH bpf-next 2/3] bpf: Remove inherited uprobe_multi breakpoints outside the target
Date: Tue, 15 Dec 2026 22:58:34 +0100
Message-ID: <20261215215837.43356-3-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215215837.43356-1-od.bjerke@gmail.com>
References: <20261215215837.43356-1-od.bjerke@gmail.com>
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

A uprobe_multi link with a pid installs its breakpoints in the target
only, but a child forked from the target inherits them. The program
never runs in the child, as uprobe_prog_run() checks the thread group,
yet the child traps at every hit for as long as it runs.

UPROBE_HANDLER_REMOVE exists for this, and perf has returned it when its
filter rejects current->mm since commit f42d24a1d20d ("uprobes/perf:
Teach trace_uprobe/perf code to use UPROBE_HANDLER_REMOVE"). Do the
same, so the child removes the breakpoint at its first hit, unless
another consumer still wants it. Programs see no difference, as they
never ran in the child.

The target must keep its breakpoints, so this relies on the filter
accepting its mm, which the previous patch fixes for when the thread
group leader has exited. A vfork() child shares that mm, and keeps the
breakpoint too.

The filter now also runs at each hit in the target. That's one
iteration under rcu_read_lock(), unless the leader has exited.

Suggested-by: Jiri Olsa <jolsa@kernel.org>
Link: https://lore.kernel.org/all/ahNzlAfUnymDDGOR@krava/
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
 kernel/trace/bpf_trace.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index a098307c63e1..1cf56dce128e 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3225,6 +3225,14 @@ uprobe_multi_link_handler(struct uprobe_consumer *con, struct pt_regs *regs,
 	int ret;
 
 	uprobe = container_of(con, struct bpf_uprobe, consumer);
+	/*
+	 * A child forked from the target inherits the breakpoint, but the
+	 * program never runs there. It's a pointless trap, and we should
+	 * have it removed.
+	 */
+	if (uprobe->link->task && !uprobe_multi_link_filter(con, current->mm))
+		return UPROBE_HANDLER_REMOVE;
+
 	ret = uprobe_prog_run(uprobe, instruction_pointer(regs), regs, false, data);
 	if (uprobe->session)
 		return ret ? UPROBE_HANDLER_IGNORE : 0;
-- 
2.50.1 (Apple Git-155)

