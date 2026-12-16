Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451336;
	b=vaQqZlyv5PgT1mvnMm92K1m4WrCtOx/XK7Ar+nTa8w1QWGL72V+rQXLLlsfZCQc87+gL
	 lcyRJ/pHZptQbCcbOGJefmgi9oEUdsDYzGQjfBxDLupLPuns4vbGOZxz14McXZ9gH/+Fg
	 mF2fxahLkcLv/xFOZAV+Nhi0m+uBX2EqH/PUL5DYKPTA6cbjv3/uxT55eQjQNe9oq+Ofi
	 9YEWu8WuobMzn2IuYxOCq8hXz3rUaYGSwAIPpHLHBROkqWFLEsVT5dmUg1f6H7I3ztFZl
	 NFIO5TZuBqOMkNQnODAxO7NwWBzoyiX+UlDQ+Gy0tru1tNdZewhtmX+A12LV6ZxR7BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HvaBE3Z4mN5Qyql/H3Vh6dKJtGe5cRX10Jcb0PsAJl8=;
	b=g/hjygwaOc2jQIV9e2ndCL8cKM4E12kcUV8r64T8PCr/OD+v2R+dtBtE+wxzM9Uk/mic
	 +iOpQxOKdUdbRBpZ4Lusk2MnBoG53i3I+oGG4DqP9XPsJrl7hDaKeJTY6bJRpy7HzMRMs
	 Y0O7UQoB5V78XUh41Sbp5SY4cWhxB9TQ4DxxGOJoWwzOd79hwoR0xCSPCOm8eMiQPnEPp
	 zxUmxrHzI5n+9t88XQ3hD38OMuJtRkQBR6U5VhTZ1BVUbXcyXiXzgHn6qBMjvQdHk1Xr+
	 ORitchGmmtTE0WQgvg8UTelrDfPBUdPdD590KcET5TD2BBO6JixqwnThmDOj0rGZ6bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lr0hoP3l;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8280606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8280606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lr0hoP3l
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so6571059eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451335; x=1798056135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvaBE3Z4mN5Qyql/H3Vh6dKJtGe5cRX10Jcb0PsAJl8=;
        b=Lr0hoP3lzhCyKv5El7N6Vwcqb5NuxQxuIBul5Ewq5AzSgn0zGjYdsA2eSxxCFWacSL
         zMhWt3X7MnkaGhl6Mj6pfQ+zx/iYdCrKFfFkpZABgYv9+ccLmIUutZqP0MGUO8OQLnOs
         eYCu/vrqtAAk07liXLi1iBx+buZQcgyRBYsNoZuY8WukSfzdM3qMY+uF8bQ9zfIliiWL
         sa9ZkRqll2JYoDUfBeA9iJ1aPdzAaGqQOTkfKji4i1yPqlYkXN/v8HqGcemX06c+G4h+
         QojozNJwPh0X+YFwTmyoni/DtjB08QXHlzaU9J19/XUNy3aemPcU3nR5dDHK3Xw6yp8j
         AHjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451335; x=1798056135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvaBE3Z4mN5Qyql/H3Vh6dKJtGe5cRX10Jcb0PsAJl8=;
        b=eovZW3w2d2h/j6ZNKpkLxttlFZcWYbRWIFWomIuDPf/VqtrVA4np7F0Iij7IE4PtWi
         jh6RYwYhqv8yZPESk0UuIiM5RlcRfZnyumZ10Vz9oPFcCZIKl3HN7UrCROkrLGNbClSG
         V684sxnOAwmoBO6pNu1shyFWulUG1mCXvX3615EQmByN6eFUDVrs3p3bYvjLFi3Y/rGZ
         wMwog796TH+5X59DymfknQe8ONH3Ir9uk8c0FnCEP7ILHt82zVqwBnD1qhlFhPucGkDB
         M/majqJVpDTr9MOK7T6TuIQqshIsZmfdtT+oZAYMHqKBcwOFNw+BohcUVu1hFWPCL5jr
         iu0w==
X-Forwarded-Encrypted: i=1; AL+hErHw2OcqFzzrvyHX7Q0e7SQYTzHtaCW6lJNaHHGsQSIDDFilJ8pKeCADXR18HOjt06EEqABj2n6QR2rpuzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uENLItQF1NpRq1iWJs2Tlf7UNBBpcTdSqtRuanD4IwJTzCDyY8Q
	YLfVyDs7x2/9WjTfh3xJ2m6+BhB+u7sz5RQTC3X4HFjYC4wfdAa7v9qr
X-Gm-Gg: AZFdTZf9XHd7VMNFnS4z2DkgXYhntKV0YUIZYcbxqU0I6svSOD9gOqaynpfyM5xgas5
	2yOw4LY40r42bciL4bgAJE9sRmsEoHONYTlR5PUGq0T1hJXRTCSKsZeozxnc9gg6zPdhVmtxszO
	dluynIzagc62llyGAZa0I2E/PsQaruISoJbWu4y3SxP8Z4rK2qII4w8X93aGl+uQCz/72tDcNZP
	AOUPPE7PO06IIUGJuXrDnK+yuFga/wuNewXieR38++MPK9YTjqkYqViYgV5WuU9yhsEze/AqOI2
	RcwO8oR3sB44519urNEr9cwcYODcGLAyQk/zqVN/AR+DyfNEdViP04Fg/mJH6f1AOXMIobEWq1V
	CNSljdooXom8M8flHzLqKwvE1O67AHmZblliZ27N5+ykQ0eP/qRD9e1w+ItvKK0tHn7vbLWbGeN
	zOL08nq7ZssqRl7G1pClhS6fEG/dGndPa3H0I4gHxsG2znLJSBVwNPbT/sE3Iqn0zNUHUukpf1+
	96doqdwRiz7k3wo0CZumU1Sx0gqNpO5Ajni5j6SfoZPSWg8PMSQ4QTuaoSoPq6fPwUMqRLJNR/N
	UN77vOQ/7enCNx5UesfcT1nwE6mJm6xm0DXGiZE8EAHchCg2ZkuacErRRUBtqbr4IWS0jWGfdMH
	hhDu8ds4WHyhhWNnn8/0c5t/HI8plG9YIeDZ3ef3U/MuM/xoIw4WzyWQADEZwYD8VpCfyh2elAu
	cDuzL2bGIu
X-Received: by 2002:a05:701a:cc55:20b0:167:d73a:e994 with SMTP id a92af1059eb24-1b859cca970mr3920222c88.24.1797451334627;
        Wed, 16 Dec 2026 12:02:14 -0800 (PST)
Received: from mx0b-00164701.pphosted.com (68-181-17-225.usc.edu. [68.181.17.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12955554c88.1.2026.12.16.12.02.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:02:14 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Justin Suess <utilityemal77@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	Tao Cui <cui.tao@linux.dev>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] tools/sched_ext: scx_flatcg: Clear SCX_WAKE_SYNC in fcg_select_cpu()
Date: Wed, 16 Dec 2026 12:01:44 -0800
Message-ID: <20261216200145.99303-2-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216200145.99303-1-alizademhdi@gmail.com>
References: <20261216200145.99303-1-alizademhdi@gmail.com>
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

fcg_select_cpu() inserts the waking task into SCX_DSQ_LOCAL whenever
scx_bpf_select_cpu_dfl() sets @is_idle. On an SCX_WAKE_SYNC wakeup,
scx_select_cpu_dfl() can return the waker's CPU while the waker is still
running there, as long as that CPU's local DSQ is empty and some other
CPU is idle, and scx_bpf_select_cpu_dfl() sets @is_idle for it as for
any CPU it returns.

Two tasks that wake each other through a pipe can then keep one CPU
busy through its local DSQ, and dispatch_one() doesn't call
ops.dispatch() while the local DSQ has a task. Tasks waiting in
FALLBACK_DSQ or in a cgroup's DSQ that this CPU would otherwise pick up
wait meanwhile, and a task that may only run on this CPU has nowhere
else to go.

Clear SCX_WAKE_SYNC from the flags passed to scx_bpf_select_cpu_dfl().
A CPU it then returns with @is_idle set was idle and has been claimed
for the task, so the local insert can't land behind a running waker.
What is given up is placing the wakee on the busy waker's CPU.

Found by model checking the BPF program against a model of sched_ext's
dispatch rules, then reproduced and tested on Linux 7.3.

Fixes: a4103eacc2ab ("sched_ext: Add a cgroup scheduler which uses flattened hierarchy")
Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
 tools/sched_ext/scx_flatcg.bpf.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/sched_ext/scx_flatcg.bpf.c b/tools/sched_ext/scx_flatcg.bpf.c
index 1d168d4922..e08b73fb02 100644
--- a/tools/sched_ext/scx_flatcg.bpf.c
+++ b/tools/sched_ext/scx_flatcg.bpf.c
@@ -315,7 +315,15 @@ s32 BPF_STRUCT_OPS(fcg_select_cpu, struct task_struct *p, s32 prev_cpu, u64 wake
 	bool is_idle = false;
 	s32 cpu;
 
-	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags, &is_idle);
+	/*
+	 * Leave SCX_WAKE_SYNC out. With it, scx_bpf_select_cpu_dfl() can return
+	 * the waker's CPU, with @is_idle set, while the waker still runs there.
+	 * Two tasks waking each other would then keep that CPU's local DSQ
+	 * occupied and the CPU would not call ops.dispatch(), so tasks waiting
+	 * in FALLBACK_DSQ or in a cgroup's DSQ could wait indefinitely.
+	 */
+	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags & ~SCX_WAKE_SYNC,
+				     &is_idle);
 
 	taskc = bpf_task_storage_get(&task_ctx, p, 0, 0);
 	if (!taskc) {
-- 
2.43.0

