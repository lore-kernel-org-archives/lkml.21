Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346697;
	b=vOlk6oQeqxYn6qaLB2gEr6rxlUY2m+UAXSlibdSolABqGiECSbBPac8n3VmbVAZRnsWb
	 xIFBhT3DXYEzezEAnO8xsAbLreGp5A/b08XAz6UYPhrZnDPZPh5OsLI0F2Ix4wx5zQk7q
	 m55mePCS40D7M+v5EgQ8U00rEcRhUs8XKoz7OJwpCfhRCynv3WgMd6glwZyL1LjEyx3au
	 XO2Q4R3e0FGDShnLOOjFSObEVEZ4UYai3MXYb+Kiko+b2uGxgfpJ6sKY1+CUqdgCcDdhr
	 IIk2xfMKnw8j0MDWnQSjL2TAUVkN72SplOy+OXRphbQ5Qgs2CzVSTwEwZFskL63jKxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=kkX0l254CFC54HXv4GcMbll85+MpxOH0iyB4oIJV9hE=;
	b=iHpJXgu9DjMaVmyI5zQleWEONU2tVjhm1oFNwec7w+sKgR9ReU42CqSFl6zIaTv6fFRY
	 RMTP9WnvZ+yNu8Ncb8lXA98MlAlGy2emoFSIUF7ZRthZDuA1GFkHMomZX+k59ehfYLVlp
	 5WHSzd6sqUYIdiOdEaW2JvQJo7dsd3Zcsr1VITdNLtx+OwvsBX9MqfJB3HBux9Q0iIiqL
	 DombkpN40JT6f7cKKLPfDQII6+vsedcqDnfERBlxeNEOpXhTRAxAe3Z0hQkcF8GgxfqdM
	 qaxjH7ZX5R9wjjsJDHV34HlShqS9nhb4rBBMGMfEzNhQBEboHEr+kIjDxZIMzp0QjOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EC0Z3pby;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94ED1606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94ED1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EC0Z3pby
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0481b35c9so5538175ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797346696; x=1797951496; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kkX0l254CFC54HXv4GcMbll85+MpxOH0iyB4oIJV9hE=;
        b=EC0Z3pbyp0Ca5toiSoXSTHd7MTafg5HIMb6LodbgM7+KxZN0FE8shECFi2/B5CvyHf
         65Cxa8xodOOl/P2ELuL3K+MWK6iKkPf44bTTOr2njOVVtZxUtCxY7C4qPZ7ly+Ztlxi4
         h+kBupsHqVFHg7Jq9AIUvnV9PkSszPY+VVVEVLCaUhwvFB3muPFcnJF4xT8UTXShYPPy
         MNM8fZhi7ZJEkyNxhF7+QpwqN9RhQ91V8QmLCvbB3yuQubtesv8ZN570B3NagCMpoiCR
         2rZ6HWKcVOkjPosTULu+IOVCVT6etet9XxUxeDNGLnN4Kv8hiNzoJN/QV4xkG6vL2DKA
         d6Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346696; x=1797951496;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkX0l254CFC54HXv4GcMbll85+MpxOH0iyB4oIJV9hE=;
        b=C8PAElMB/xSgW0Hm1qZoHgd1fR2bOZwryPFvFecscU5RefoZBl9etiOTINCwzjQjXn
         OougAGlRNlmkmX2BuRwYiytcXhhOpybrp5Ya3EVvD5YUUEOwQ/KpSITNbIVvhqQpGJB0
         sdUw+RuufwUKuR7Bk2hbt7O3i58bLLqiqlaHNcL5+ikooMKeoBCpTD+eRlL2XCBtwzuj
         ZWCQ41Zhy7V6lzmXnvmBG8zxs1YmguVepmC+RgHvocw5U9vzipXDWIVLXVvPGAfIZFeX
         xv/w2Qh7NZRVCbFiXztY7z3CsOyTgPK0c9vXU1+hMoQTZZDHNjkyiKkQnQknnXdue3yR
         pXaA==
X-Forwarded-Encrypted: i=1; AL+hErFrWvoaEwjGCquNNeE9jZnf2tlFLCv1k5x4ACo8COyXAmTdcJA+m2oFU3Eu2YXcTTtSELdZZkUJJsrNDvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNlTLm0AwXuRe8d/LWZGAjnf8Te6iTgvYhdP4LFBOV1py75DN4
	8/HcEEgPbSczVaVi+ghpjdRB0YOU9n0wheFhwG5R63bSNUOUcr2Tzd8g
X-Gm-Gg: AZFdTZfukJP44a2S/ldzX785uxEMruSZAo8KE5XTXFNuaD9rLLEQCxY1ZfU6IgfXAgd
	oNQQP/NKL5+xL69ITKygebCUkXQPLjVyG5OTwg98ltsC3/lHVV5+JXDPF6sPkchvevZoJDJGWQy
	JoLuGjQ5gshx4uyQ2wfBaVwj+Ryxm3ojdfJQlZKWR4/0WMVPIx/COmP9n3RqS+RoHaACyHiOS0x
	f8dcaH/Che06SZyraG4+L2dpvqzM8P6H8Q68DlAX2TgyNXpOfSyThXsdWBQvQBA7sAaXJ0O5euB
	H1U02+Q/p0sf/6AMDT+Z3TUvo5Sn3MK6f+Rq6y1e1DIutzaiVz435TYI79GkiOVAvcRjSmTjHR8
	OovwEYzc0ghDz66yD/FSFeW5Gzmytkp1RVfDgXf4sbtWHRkwb305GtWENXGjRianToOIROiSRIQ
	pDtzgmDNojvpwfWLj6vIOpG8c6At/kNeXkZ594/Uxlp/EEefj+dbAaL9E0n8Rs5hwqvS83K/S85
	EvTqTCtIKUCBG/z6l5ow27AayQsUxK6x6PjdJLKdO4I1aigxVYpJCGJi6RHfLrz4TQ6BCx1mWYs
	PylSSpqlmscd3lB0qn62yUe58hf+gnwdI56kZmnreziFsxvJ5RN+
X-Received: by 2002:a17:903:1a10:b0:2f3:eaae:72bd with SMTP id d9443c01a7336-2f5047b96damr19672725ad.60.1797346695842;
        Tue, 15 Dec 2026 06:58:15 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm22885835ad.7.2026.12.15.06.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:58:15 -0800 (PST)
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
Cc: Peter Zijlstra <peterz@infradead.org>, Tim Chen <tim.c.chen@linux.intel.com>, Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Tue, 15 Dec 2026 22:58:06 +0800
Message-Id: <179734668668.2168950.11576230504418038432@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <ayFGYs8LuRNTorAg@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-4-vincent.guittot@linaro.org> <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com> <20261215103723.GA1925483@noisy.programming.kicks-ass.net> <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC> <ayFGYs8LuRNTorAg@scheduler.schedules>

> FWIW, looking at DEQUEUE_SAVE alone is not enough as Prateek said
> earlier in one of the versions. Class changes use it too. And in that
> case we need to really increase it.

Agreed, DEQUEUE_SAVE alone is too broad. I re-tested with the condition

  if (!rq->nr_running && (!(flags & DEQUEUE_SAVE) ||
                          (flags & DEQUEUE_CLASS)))

on the v4 series:

- setpriority() on the only runnable task (flags=0xa, DEQUEUE_SAVE|
  DEQUEUE_NOCLOCK): no idle_seq bump; the sleeping pr/ttyS0 task kept
  vlag=19612 (seq=0, idle_seq=0) across its wakeups.
- a fair->RT class change via sched_setscheduler() (flags=0x4e,
  includes DEQUEUE_CLASS): idle_seq bumped, then sleeping tasks lost
  their lag via reason=seq, as expected for a real class leave.

I also checked the other DEQUEUE_SAVE users: a cgroup group move
(flags=0xe, DEQUEUE_SAVE|DEQUEUE_MOVE|DEQUEUE_NOCLOCK) did not bump
idle_seq; affinity migration and CPU hotplug use the same initial
DEQUEUE_SAVE, and the actual move uses DEQUEUE_NOCLOCK, where the
migration stopper keeps rq->nr_running > 0, so no bump happened either
way (a pre-existing limitation, not caused by this condition).

I might be missing another flag or path that should count as the fair
queue going idle (DEQUEUE_MOVE, hotplug?), but "skip DEQUEUE_SAVE
unless DEQUEUE_CLASS" seems to separate the two cases. Is that the
right direction, or is there a better way to tell a transient same-task
dequeue from a class-leave dequeue?
