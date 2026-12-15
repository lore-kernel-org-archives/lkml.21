Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345683;
	b=M6vD9Di/Kmp1fDqyEvNy71MzWgI7HubOdOR16J83jDif65oi1bX6UCHbRygSeC+PcejL
	 CetCQLJncXmZS3G4DahCK3gccLiZLWagiJ4kltsNKSO/48dznWQePVpnkwwttPLZoggPm
	 AhxSEv422TBw9+VGzxtUWcGBNEBN2TcIbviE3FcqD66VEeIdYyiBbynCKVzWjqcdNJwpt
	 7KlVmI6E6kStzGNFNPDyENcCLWKkXu6G5GM28LxzjGarkA8XXzBGVLIQrrcnyLimv2VaC
	 oY10Ot0GSfy3GXizSTLYqNz5DapLAnfF9d3y6Agdewr20lI+HKaXOvzrHZ1Fyn1b9ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345683;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VqlXxP+OspdZOQ2R0ClqEm2iknXapB9Ao6y9FhiKTUQ=;
	b=I9oFXJ6cCQUH9R+Yno5zUk5vkO0eMTbwF+CIWjpdZ0GnVmvo+ASErxcq+rPyWwvDU64p
	 jMrAJcQgeOyIKg24rBBehKWeQqSSGViqJ3BvNxnrLGUrlLtKU7tCGtOSWGeAcAu7DuwJU
	 13PAEjdDFaG3F27Vffj0Rv5i5abyEBmviE2PzrUuEnFbITGBweGRnoYDMR+pgez9Jr2M4
	 yY5yMWRsAehhfjWyj5cBvGbxBQzml+ujx6I5ZeoKapFiBNQFSdl6ayFhG5I2i6esxqb+w
	 wEj74nS3NGQ1wz3VfmzMVvj9+PYlWsb763jCawPH2oobOE6QPu080HBk0EvWb1XmqYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EPE9hBPx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bB7QKi3O;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3157606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3157606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EPE9hBPx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bB7QKi3O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797345681;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VqlXxP+OspdZOQ2R0ClqEm2iknXapB9Ao6y9FhiKTUQ=;
	b=EPE9hBPx+XsBgFFRuHXBN6kdKGBrqyf/VrRnM3Z7N0s5UHIHNeTKI2V2GFRKae7e7yF3VN
	gj5AF8es7DmeDUWXS64/13FcgfJLCIYXiW+z5lJKDAnopztl4T5cmqO3nRbNMjWsJ9Fl9J
	3i2gtIUltK+DpKZN74OLZvmtVb4KN24=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-315-FXtYBtC8PMWOK3MjHcRhig-1; Tue, 15 Dec 2026 14:41:17 +0000
X-MC-Unique: FXtYBtC8PMWOK3MjHcRhig-1
X-Mimecast-MFC-AGG-ID: FXtYBtC8PMWOK3MjHcRhig_1797345673
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0461e040so641835f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797345673; x=1797950473; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VqlXxP+OspdZOQ2R0ClqEm2iknXapB9Ao6y9FhiKTUQ=;
        b=bB7QKi3O4/ep0yqwwvqtZvKJisXSiOiwgBl0xkAz0ezxrzW8cKdNyd9ZJwsegnZe/c
         tqlzImD72FprkYSO9my+NCUbRO9Gqr384zA2NGQqeTAEQ4tNOeCMDGbf9rz6dK+ZJQP2
         iLJalXrBVKPCblqlFyRoZhO2awGLggtP40ediDxWA3sRXTflZTQ7lr6Pez1siUlWVaXy
         9oPwgcrdJGRqd0bEDv7fmO+AJxa1IwAtBdkCRrBm4ODUnCGRlZhHN5YVs3lbRbquJoy6
         A+sCvKCKqk8iPG5VlTw9ZpQk1/dQ719gqN11CmTV/eCVwYzGIq4AyTMv/lwp/YHBP1fW
         Xq+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345673; x=1797950473;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VqlXxP+OspdZOQ2R0ClqEm2iknXapB9Ao6y9FhiKTUQ=;
        b=JGum37MKptdT7CbbTGiGuBngWNML9XJdt6TSre4SEDG/gs1fnZkAwEdSklylHFxbXF
         FUy0kYtTPrl3MhaNYGioMOyY142yKkRnafzR18oVR6VSpd6dlST3pMGfexcdfUfpt88B
         CL0bo3DqoukB3c6i0LbC+2oXQEK1RO6Er84/+fsAbQEB5U736ApCJzAEKz+Yz8ULpZKB
         1yttLeTiAnBPHm7wDFagfV1szos6NP6uaG0CDg8GBcmGd9DBJCToeBmRDyqdnLT46WuI
         XU3niyoTvTOP0XbtkrdfYRd5qaXPMflQUrB4S5uJfV+7CfUoUcHiaZKuypAto0ll2gqs
         LsiA==
X-Forwarded-Encrypted: i=1; AL+hErFPl1oTbNVsno8V5VSiA7/fNLCS7TP+vf9FCW8tBJdSDtgZaI8RS+rFfgOzjo0FnqCAMGGHesOhCocBM78=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeyVkkJyjSLGXMvJvRsjW8XCLthnw/mcvA7EVzV7sWmpNcypKH
	sdIlsfOBZGgkqNakq2mn/kCeEPk3hm26rjeOEJFjNPZLfLp6DbXbEPgC7R34FXTNbP1M91OBxdd
	/cxx/gxpcdDfuRnyYsEAdn7Yep7atp1iTp8kVwLVWtxhcEOTxId6XN0QyPh+5GDdRqg==
X-Gm-Gg: AZFdTZcaEyDLtskK5670fw1sKh2GJmUE46CNC+AhBeDnlW2nFePDgi2xpCdqsQOX1Oa
	1V4EvovdRfehJFvH4uWS/Zte0Sd3+ZkvsNmEl4ny9DcNN80q4AD4b9y3pQ92eIBDpMkrydOXU68
	ip9e9ZbSlQiUh/fco0TEZBo/PDjou4f/6up45nHxY82jyKrXolbE0MC4i8nVOpl8ozzHoqilr7J
	dxlxW5LlS2aPGtvLuBL/xchcQJaEzhyM4bb4mO5Z4VYTOvW0H2/zVGAPumCKPxZDOMv4XVW0ozD
	FoRI+gwUHm4FU2Z+a4op1tAUxxjYeGBKfoId8olSiA/J60tdwfu2aun98rSRqT24NK9hr8b7+ER
	YNq+ayd9kt9sbVphdBtymJ5kG0HErpO5aL37wBGuFINOd6uORx4dxDtCG748oiO+gIpQ1K0VJRT
	TDexl3mTY+rgl3gw==
X-Received: by 2002:adf:e006:0:20b0:4e4:203:5ab2 with SMTP id ffacd0b85a97d-4e55aca4e03mr12885182f8f.51.1797345672710;
        Tue, 15 Dec 2026 06:41:12 -0800 (PST)
X-Received: by 2002:adf:e006:0:20b0:4e4:203:5ab2 with SMTP id ffacd0b85a97d-4e55aca4e03mr12885105f8f.51.1797345672176;
        Tue, 15 Dec 2026 06:41:12 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fde7sm4123274f8f.7.2026.12.15.06.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:41:11 -0800 (PST)
Date: Tue, 15 Dec 2026 15:41:08 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 02/58] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
Message-ID: <ayFRhPKS_LTS0dRm@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:
> A task boosted by a SCHED_DEADLINE waiter runs on the parameters of a
> donor, dl.pi_se. The top waiter can be a boosted SCHED_OTHER task,
> with no deadline parameters of its own. So
> commit 2279f540ea7d ("sched/deadline: Fix priority inheritance with
> multiple scheduling classes") made rt_mutex_setprio() copy the donor
> of the top waiter to the owner. Each owner along a chain then points
> at the deadline task at its head.
> 
> rt_mutex_setprio() keeps the top waiter as a plain pointer, because a
> blocked task cannot exit. The donor further up the chain can exit. An
> owner keeps its donor until a chain walk reaches it, and that walk can
> be preempted.
> 
> M, O and P are SCHED_OTHER tasks. W is a SCHED_DEADLINE task. L1, L2
> and L3 are rt_mutexes, such as PI futexes. A task points to the lock
> it waits on, and a lock points to its owner. At the start, M, O and P
> run on the parameters of W:
> 
>     W --> L1 --> M --> L2 --> O --> L3 --> P
> 
> Then:
> 
>   P                   M                         W
> 
>                       times out on L2
>                         O deboosted
>                         walk from O: preempted
>                                                 times out on L1
>                                                   M not blocked: no walk
>                                                 exits
>   runs out of runtime
>     replenish_dl_entity() reads P->dl.pi_se:
>       W's freed task_struct
> 
> P would read freed memory until the walk of M reaches it. If the memory
> was reused, P would run on whatever values it holds. By reading, it
> could run before every deadline task of its CPU, with no limit. Only W
> needs CAP_SYS_NICE. The FUTEX_LOCK_PI calls with a timeout need no
> privilege.
> 
> KASAN reported this use after free through the case which "rtmutex:
> Pass a deadline donor change down the chain" fixes. The preempted walk
> was found by reading. No test covers it.
> 
> Fix this by holding a reference on the donor, for each task whose
> donor is another task. P can still run on the parameters of an exited
> W, but they stay readable. Once they are cleared, replenish_dl_entity()
> gives P a deadline of now and no runtime. It already does so for a
> donor which left the class.
> 
> The comment of dl_set_donor() explains its lockless read of the donor,
> its bound of 8 tries, and its fallback when they all fail. In that
> fallback, a task can run with a deadline of now, ahead of the deadline
> tasks of its CPU. This lasts until the walk of the CPU which changed
> the donor reaches the task.
> 
> Stable trees need these with this patch:
> - "rtmutex: Pass a deadline donor change down the chain".
> - Before v6.17: 8671bad873eb, named in the Cc: stable tag. From it on,
>   put_task_struct() frees every task through call_rcu(), and
>   dl_set_donor() relies on it.
> - Before v6.12: tryget_task_struct(), added by
>   commit a8532fac7b5d ("sched_ext: TASK_DEAD tasks must be switched
>   into SCX on ops_enable"). Only that helper is needed.
> 
> Fixes: 2279f540ea7d ("sched/deadline: Fix priority inheritance with multiple scheduling classes")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org # 6.16.x and older: 8671bad873eb: sched: Do not call __put_task_struct() on rt if pi_blocked_on is set
> ---

The changes since v13 look good to me: no WARN after DL_DONOR_TRIES
(as Peter asked), the narrower fallback, and the old donor now put
after the rq lock is released.

Nit, not blocking: I found the comment above dl_set_donor() hard to
follow. Maybe start from the big picture and then go into the details?
Something like:

/*
 * Make the deadline donor of @pi_task the donor of @dl_se, and hold a
 * reference on it: a preempted chain walk can reach @dl_se after the
 * donor stopped waiting and exited.
 *
 * pi_task->dl.pi_se is read without @pi_task's locks, so another CPU
 * can replace it and put the last reference on the old donor. That CPU
 * stores the new donor first, so if tryget_task_struct() fails, read
 * pi_se again. The rq lock holds off the RCU grace period, so the old
 * task_struct stays readable meanwhile.
 *
 * Interrupts are off, so give up after DL_DONOR_TRIES reads. This is
 * safe: the CPU that changed the donor also walks the chain, and that
 * walk will set the donor of @dl_se.
 *
 * Until then, if @dl_se is already boosted, it keeps its old donor.
 * If it is not, it needs one now (enqueue_task_dl() would not queue a
 * non-deadline task without it), so use @pi_task: it is blocked on the
 * lock and cannot exit.
 *
 * That gives @dl_se the parameters of @pi_task itself, not those of its
 * donor. If @pi_task is not a deadline task (it is only boosted), they
 * are all zero, and replenish_dl_entity() handles it as a donor that
 * left the class: the task of @dl_se gets a deadline of now, and runs
 * ahead of the deadline tasks on its CPU until the walk fixes it.
 *
 * Called with the rq lock and the task's pi_lock held. Returns the old
 * donor, to be put after the rq lock is released.
 */

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
