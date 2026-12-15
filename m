Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319304;
	b=DmCLCTQygy60P4254zYTVHmnt5dspj8Xj9Ll16ffeemn/aDaHAD/btYFyWGLJ/f/82ue
	 DoOi99Z1+/6mVWEY+vlMZz7Oato9U47JLNlWAGPka2Wu0zYKXIk1dOz1m3dQYpFXmhYOp
	 MiSrmmePx9VGWaBg2ZE7guSO1FKCn8jgmSJAC7NXpk+1kmwFsS/flVrxCsqDlxLajx50r
	 STk79TvQs/5/9cvlcRZgHBJQ3aO4ctqCaQm2X8XqWOQBwLgLheRJ0wApGlgggqDk5+zCu
	 U6pZy7n6EY4oj3ApHZwFa6/S3MpZGCvAuuGqUa1Mn/o/WUOiglYeZxcI06qs6NpMkJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=SHxunfjWSBkigXrQzzw7N89sqJIsdYH+d5S+7kfdczU=;
	b=DNpqguYlo9D63KzBTzNighOeY1Bg0pJWhXvnHLPYPuIG7A2wr3lkomE0aTcj2eiXnV+Z
	 6XJXt9i/wgqQHSwjCBjDw35vuUEwfq2lXLqIUbKK4QbYsLuXTiorAfb/q43Nct3CSuaIY
	 kFgGki1uiKtnIdxSkequr1QjgUMxHF+SWkJ6YkkoN5IAs0rxRnMASzMdFaXyx8DAKfwHF
	 VmpKgVAodis+sm+yrnmnFAcYDDbqciI0h1Z4rXjN1uCMy4X2CJdky1b3JHvCA2xd1OcgG
	 IJ8t9dxLaFhPhNn3aN4gZgnAXADu7VMr5d2XxlHl2jZElm95WvgAPeYh9jWu4NqReSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4fK70UF;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31BF606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C31BF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4fK70UF
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso304719b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319303; x=1797924103; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SHxunfjWSBkigXrQzzw7N89sqJIsdYH+d5S+7kfdczU=;
        b=y4fK70UFrSm0bcNB4ThMSM0Gasm5BME7Mb7e/PUbyGYSbsFhELhpSUJHnyEqlRS5bB
         Oc8+uq9BjgJhatlfBs47ap039ADdkklcUwhTpsN1e0eoGny5woSg1Wq1/J7BkmNABMjD
         7g33gRrn0lf1HymvjVwqjWRZqx7zs7VkXIG2q0k0BK+eTOxMShzYMzevkqZubKPC+L75
         D3UXXxp8lEHTN/TszYZX0l0PIqXWpBQqDlyU248lcUhj7Kplo1Bzkin83yY62GGD3vgV
         wWcbzNSVWhRRaYpexYZRSzH2h/Nvd8fy/btHJ+VXaYJGM7cTbcU0TLQgrFURn2WcqI7M
         Yw4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319303; x=1797924103;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SHxunfjWSBkigXrQzzw7N89sqJIsdYH+d5S+7kfdczU=;
        b=YXeMtxRPmgI73qxOwlr1fdhXQyaKrqM24ZR6+f9INzD5lq52x5i3T6iHyOr2aHqrq5
         KNrXyxHddeJYb3QTYI75B+yPU6gxgE6r73N3ZNN8V2MishRMNlIXsz7k3PPRNCTY+jWg
         bDbCOgtCr02j/+ZnmZrsyE0lmjEEcewOwkHwHL+iWbgB1Nk+0P3Cy07JGheUt9q7bQk4
         XpwYVWZ9O3R73QPdvaHGC9ItQutR1CfY7dM6C/3lPlMWRfWk1rgSqrUzUmWw+mgks7T6
         nvxTljkmITZPCJt9GVVu4HOZ0Cli3cLIoyNj04u1rJFLmbC3C6vZSkUd99sR+F1J/GFF
         8oEA==
X-Forwarded-Encrypted: i=1; AL+hErE7ZgedNuyOJgYCLCArqEzDKMYXQveNw1mEeDeKx2N5M/dV4/BRC1t/XNs0GvE9IKa8LIKzikTrzjzmfiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFThxrJMKmcjbwdbkiOz0Eiy5EiL3Ts+fmXMtlCoQG0XkK6cQap
	PbSKA5zkQ/SxpB7XDPZ8g9Ndsn7mjgtkKC5ScjqRgthyRSNFeh8YGvsa
X-Gm-Gg: AZFdTZcbvmmFV0+PyhN+aVGTkdpTyOfitElaO6BXbWtJTZzSJe15fY9GbdnePNhydxg
	S1pok4/hP0OpgLvAejconAKM2hWwyr9RhNxzqNrozB9opyewY0d6Aw79KRfc7q7+63OFJ5//8cY
	dYm43TBeIrfecmszC5lxyLo86lhvixUQYHykGxXSwrW5tSBc+zhLP9EVPQ4ueAuCxOIWDVDylyA
	R4LCsIFSTv+4iWZcLe/TIG9EAGu1roBJK8Tbl1eL9EA7lSrLQd6vRh99PwUwgkqojazspqlmtL/
	hfDY4PIujtwG2ueKVZa1z6OWamHr2/2Q1MagZE5KLQDqcfus78KLN5X+ywN8tYER80Qc/9jAKUD
	1O5PmF6AJdqdHqajXtWRt0FAbm3PCbZL4z1e0x3VyWc3k745HB7J/HOFkv8BSpiwtbQ2P80XgX8
	IHXNRgbIouRxtJaZse9xeSzBEEphaAzVfKPSYsOjCzU6Pfwe084cZlQu/Yus/paf0WPJnKpCA0C
	mse4gi45h2EehB/MmzcFpbs9bPCQx164oayK6y3Gs5uVa5vd1A6ShSubY6FN3yTEz160oBUTtwf
	ydiKRBiMULmmVHOb7/mIauVxcGCFKwIm1JdBbcuwsRzV0f+p6aMKFuMAp4IQxNsoYsvqluqemg=
	=
X-Received: by 2002:a17:90b:280b:b0:3b7:e592:9817 with SMTP id 98e67ed59e1d1-3b9313192c3mr1377143a91.34.1797319302909;
        Mon, 14 Dec 2026 23:21:42 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm1038794b3a.20.2026.12.14.23.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:21:42 -0800 (PST)
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, K Prateek Nayak <kprateek.nayak@amd.com>, Peter Zijlstra <peterz@infradead.org>, mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Tue, 15 Dec 2026 15:21:33 +0800
Message-Id: <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <ayAUZrRcVaOU1I3L@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-4-vincent.guittot@linaro.org> <ayAUZrRcVaOU1I3L@scheduler.schedules>

> +		/*
> +		 * Do not clear lag in clear_entity_local_lag() for
> +		 * an unthrottled task. It was throttled so it was
> +		 * waiting for CPU even when the CPU was idle.
> +		 */
> +		p->se.vlag_seq = rq->cfs.idle_seq;

Setting vlag_seq in tg_unthrottle_up() fixes the cross-CPU counter
comparison, but it misses the rq->curr == rq->idle path added by patch 5.
clear_entity_local_lag() tests rq->curr == rq->idle before it looks at
vlag_seq, so if the throttled cfs_rq is the only fair workload on the CPU
and the CPU reached idle while throttled, the unthrottled task still
loses its lag. I tried this in a single-vCPU QEMU guest with cpu.max:
the unthrottled task is enqueued with rq->curr == rq->idle and its vlag
is still zeroed despite vlag_seq == idle_seq. If unthrottle should
preserve lag as Prateek suggested, either the idle shortcut has to
exempt this enqueue path, or clear_entity_local_lag() should know the
task was throttled rather than sleeping (e.g. pass a flag / check
p->throttled before tg_unthrottle_up clears it).

For idle_seq itself, Tim's two cases suggest !rq->nr_running in
__dequeue_task() is an incomplete proxy: it bumps on transient sole-task
dequeue (sched_setattr/nice) and misses a fair task sleeping while RT/DL
runs, where the CPU only goes idle when RT/DL leaves. Advancing the
sequence when the fair class actually fails to pick a task would cover
both, though the forced-idle case Sashiko pointed out (rq->curr ==
rq->idle with fair tasks still queued) needs excluding.

One thing I'm not sure about: was idle_seq tied to dequeue rather than
the idle/pick transition to avoid a specific race, or is it just where
the counter was easiest to bump?
