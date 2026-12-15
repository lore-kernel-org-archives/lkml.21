Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339092;
	b=iCeQaugLB7ZgVGsYyCxJs6XOA3FhtQ6hgLrnSmeibk9MtBJ+ihZpFlCOVeiT9cT0X5RG
	 RUrMl1Cmqm1bBnM7dflqF2MMMjPjddMjJmTw/VIYrGpDXR2aWxGuSebpkFNxRdk11rq6j
	 H3bZ0lHTCiRGXL8af57EQaIsJsSYCufMK1Cv/Y9Jnx8t9VIDmbea/mecbv/j3YSQSvScp
	 2PQ9lHiGQQV4DGbeYOJRJIi6pngp5CuT0Sm9u57K125idIKyBlrq0lOKWggy24LvmFD7l
	 0V5eCkyg9Wvh+/kj55U1mneMKyAgnmYnNk0+Pekpk+XoF/6EuxzL+rxtLQiOozW6MiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=zqwHDgwoWUaDAM6wFys9zin+mcicCEfmY1pUvES4kt8=;
	b=h2Z3SbQ3scuHcmnt7ZO/hbLsJfsI99MRC290D1Nxl/xL/BzfmwtG2LkYljDnRlhhI1R3
	 BArMrCYTVxq3YxBlYJrYDer3VY6J08pN8vh2k4wWb93pbXJpSiPaIOE1L1MDOcNIjnsjz
	 L6GBqGiH4yDaAahVKBWUbLx0blVbjot0A+zFcfzfaj1d5jQJXG4cY8JB+OgLRZFj1w6JL
	 hX/ER+AOGubpuTK0Nz9jQVfkvbZxBepOcEClwwSXUCs63Ms0c3vQrnVj76Lkg0uzdBVvX
	 W4mUo8ktCGxwxtUK45fuvWLsegRWaSka1yUBtBJ1TUpwGZtxkm6lQ8cQT9ZnPMLpO3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhqwmoPD;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A789606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A789606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhqwmoPD
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso329466a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339092; x=1797943892; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zqwHDgwoWUaDAM6wFys9zin+mcicCEfmY1pUvES4kt8=;
        b=nhqwmoPDDn5a+3gWlxtjJFmna54khkRE63bR8CnrhVcvMWiUBd6b6h62sJtare4nm2
         97coAxmyn1bf9qOnPslJhCyBq+rsM71aXsCU+nt3PBXweu5mKRCMmkUANs/oo0J3wqW3
         zEvfU2t+cwvsoOBdZmJwpFSCMcKRSaq8gAby6Rao6dyrIyYraijXd9JnKb2dt1QunN4s
         TK7/MlCCULMzDMbMz3ZC8LP6OiEG2QrmP/RXPbbxJ3YZt/H2Qxh6+ZnjuqMRzbb5Hs3D
         sehUqJuRIQCPWx2di6HkS1tTSaz6ZZp4w8tSMe080bRPwgNjsWY64Qx5q9VQYi7sX7Kv
         pnWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339092; x=1797943892;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqwHDgwoWUaDAM6wFys9zin+mcicCEfmY1pUvES4kt8=;
        b=acHckM3Ysmoq8PsDf7jZgD8DfFEgYqUlB6nIe5y/czNMf3RfcgN53Znd4X62/cMF/U
         urCaABrQgLzPvbgLvwq1vgNS3eMcj0WoFSr04qZsk9OLJCYRbX+NwNmO1lwD4+lCMAVW
         9oHCHZmDk/sJzncFp2LttbmG5OyCcVUemuJLN0EOlvcTsGZr02qYkGx6n2ttLP3Bw8n7
         DAr0EQMaVoaXDdNrYC/uRAk2PKi3iAPrxvtKJT1VLtH5lnFwAAJzn9TxnN3GSEIScMtu
         CZKg7CF2pe4VKADOERjkh8c6yoi4EtxWn9WrlCyCKjE+dJwCg1CzQYN24zfMPjP+BQ6u
         KfdQ==
X-Forwarded-Encrypted: i=1; AL+hErGAJJVDw0j8g+likixOv66w0qym/3vpuCaWG/l7oQlbk3jQQv3YKHFETq1ZgvWFmk/eInSWqacbZqKmoGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZr1vSm40pmlCBlTelrLUKsDcysFaF2RkK3jH0h3TfXI3bdHAR
	tQIp9M+bk5e52LRycvTCebzCWZ8GhXy5V+uzNPzvlpS1S+xEcoi2uVAl
X-Gm-Gg: AZFdTZdPrT3g0BF+tZhfcuchqKnXQpNpjupeSSAlVBcnDaznYCx4V+oeoNI/3S9osxe
	Io2br0jFSOOl0OQMwPH8TFMQQSasjTlpagHBXOw3q7KD2WsTnFIQe7mOa6hthsacdETmpHt2a5R
	SZf+rUk8ewOKgBAdUFNLq1PWXlQAd3EMuSAIjjrNZtJcdaRXibRmDU0Ej9mMx6jbBXXdceIAE+5
	gQuvCpmVah7dy9rnO3t4oqYS8Zu+JqtovWlr8vuS62GdCQ4WJmIcO768YErSkW6BITYb9BWdX47
	UKoFjNmGkDHekUD/POUiI0BdqFmHzmfbO6u1/O6CA53OH7fG/Y7T1Ltss/zfELencYRA91zlXbE
	eCQgHUtJuutONaMm5FNX2MaR5Lm206gry/A9VVJygIVIbdLEQnniLpwBp2R0scew2UzSKzj5Yp+
	3NvYp/AqiqgfmBjplHogQ7P6s1xpmP3kfG2kFXiuak1JFzF9Zs0ohbDVCMQDIz22cJKsrVkItPB
	41MEd3RSaQn9bPFbM4ogxERFbE0JtmkNHHvI5OM3UmcWP836Inyv8jQ1z3/VIiO5QdxsfsXeEKA
	Vzb3Twv/H3achPwg7+D+SovbGIbS+PTM+Zq76RdVYO7s7R3vpyMMQbyNkh27jctB67FBbA9Ksg=
	=
X-Received: by 2002:a17:90b:224c:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b93137bfa3mr2236089a91.25.1797339091734;
        Tue, 15 Dec 2026 04:51:31 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703a0esm2142220b3a.17.2026.12.15.04.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:51:31 -0800 (PST)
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
To: Peter Zijlstra <peterz@infradead.org>, Tim Chen <tim.c.chen@linux.intel.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Tue, 15 Dec 2026 20:51:21 +0800
Message-Id: <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <20261215103723.GA1925483@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-4-vincent.guittot@linaro.org> <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com> <20261215103723.GA1925483@noisy.programming.kicks-ass.net>

> Strictly speaking, a single fair task will, per definition, not have
> lag. So resetting lag on a change to the only remaining task is no-op.

True for the task being re-niced, but what about other tasks sleeping on
the same CPU? They hold the previous idle_seq in vlag_seq:

  - the only runnable fair task calls setpriority() (DEQUEUE_SAVE)
  - __dequeue_task() sees rq->nr_running == 0 and bumps idle_seq
  - a task that slept before that wakes with vlag_seq != idle_seq and
    clear_entity_local_lag() clears its positive lag

I reproduced this on the v4 series in a 1-vCPU QEMU guest. Three
setpriority() calls by the only runnable task bumped idle_seq each time,
and the sleeping pr/ttyS0 task lost its lag:

  DBG idle_seq_bump cpu=0 pid=67 comm=test seq=0 flags=a
  DBG clear_local pid=28 comm=pr/ttyS0 reason=seq vlag=19612 seq=0 idle_seq=1 flags=9

I also ran the control with the idle_seq increment skipped for
DEQUEUE_SAVE; the same guest run kept the sleeping task's lag across
its wakeups:

  DBG keep_local pid=28 comm=pr/ttyS0 vlag=19612 seq=0 idle_seq=0 flags=9

This transient dequeue doesn't look like the CPU going idle that patch 3
describes, and v3 explicitly skipped DEQUEUE_SAVE here. Shouldn't
__dequeue_task() skip the idle_seq increment for DEQUEUE_SAVE, or is
dropping sleeping tasks' lag intended? I might be missing a reason this
transient empty rq should count as idle.
