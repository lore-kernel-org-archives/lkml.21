Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643848;
	b=LPU5TcheEC/0pSE+zE6GBWU/ZD3NBBJenIu0S9NXjDG0bTRe8k+hkqaeQsNmrgAIImBT
	 ldh2E1mZolbCCQtkU+u36POO5IQjRlBy09aUfg8uZ1areLX+Uc7VFm1C98AAUw7c6as38
	 Z9N+kVN2wOSjql0X4LeEu56q3KWkNMy/OL7CRtMv5lvoMaGdtqPTcHzAL0AlShxoMhTbU
	 umF93IWudgGORooDEpatCd2+qdb02B9e9PeWoAsCbbQHIWE5JMDl6WAfgeU/Wv80Bo4/z
	 w5TeyQ25EG/5lKY1oy4igu02mfbnsZ0UHnjzk+sDH5UMf3yTjBZ2M9Pfrgtr579AYSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643848;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:X-MAIL:
	 DKIM-Signature;
	bh=NNS+MXA35U/Lju4viL3+DanpSLlkt2+7qk0rGAskzz4=;
	b=A6xE40z6csEfLu1L3Ll6ACJtNGA6QL7kv2KE5XZWFLrYvtCroVCNEW+x2pJ6nbl5oMgs
	 p9zbwPoc1F1/uz1U5PIYk849M4CCMlHHK+T8fiWitGYMre28FSrLBVQ5DnaBORjwgz4uK
	 v7uEMzd5rK8HFiw8YazX5Z8hZKlfKcjsAyFR7QgwdmVD/dwjULxpf2vhx08Wx3KlqNtfa
	 Vi4xYX7Bz3Cif8QsBjuMXvPTIvuLGJjZOyG/qcNh5QvRYMt2H8cPbcjjBnBNkNbIUA0X1
	 tp2Hu9z04pgbPpQKicIQOydm4pjAuMtlHUQsYKqazu0soHaX8/nmY9nDSWU7+QZyZQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unisoc.com;
	spf=pass smtp.mailfrom=unisoc.com;
	dkim=pass header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=EwkIWAZy;
	arc=none smtp.remote-ip=222.66.158.135
Received: from SHSQR01.spreadtrum.com (unknown [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38116606A337
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38116606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unisoc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=EwkIWAZy
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6B7Bhfhc041977
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Mon, 7 Dec 2026 19:43:41 +0800 (+08)
	(envelope-from zhen.wang1@unisoc.com)
Received: from SHDLP.spreadtrum.com (BJMBX01.spreadtrum.com [10.0.64.7])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jjgGK1vJVz1VVX;
	Mon,  7 Dec 2026 19:43:21 +0800 (CST)
Received: from zebjkernups01.spreadtrum.com (10.0.93.153) by
 BJMBX01.spreadtrum.com (10.0.64.7) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Mon, 7 Dec 2026 19:43:38 +0800
From: Zhen Wang <zhen.wang1@unisoc.com>
To: <bigeasy@linutronix.de>
CC: <Hao_hao.Wang@unisoc.com>, <Ke.Wang@unisoc.com>, <Xuewen.Yan@unisoc.com>,
        <bristot@redhat.com>, <bsegall@google.com>, <dietmar.eggemann@arm.com>,
        <juri.lelli@redhat.com>, <kprateek.nayak@amd.com>,
        <linux-kernel@vger.kernel.org>, <mgorman@suse.de>, <mingo@redhat.com>,
        <peterz@infradead.org>, <radu@rendec.net>, <rostedt@goodmis.org>,
        <syzbot+6835d5c11145e4f77057@syzkaller.appspotmail.com>,
        <tglx@kernel.org>, <vincent.guittot@linaro.org>, <vschneid@redhat.com>
Subject: Re: [PATCH v3] sched: Reset cpumask if __migrate_task() failed for migration_cpu_stop()
Date: Mon, 7 Dec 2026 19:43:35 +0800
Message-ID: <20261207114335.724522-1-zhen.wang1@unisoc.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203120548.B3Sd2Vns@linutronix.de>
References: <20261203120548.B3Sd2Vns@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SHCAS03.spreadtrum.com (10.0.1.207) To
 BJMBX01.spreadtrum.com (10.0.64.7)
X-MAIL:SHSQR01.spreadtrum.com 6B7Bhfhc041977
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1796643837;
	bh=NNS+MXA35U/Lju4viL3+DanpSLlkt2+7qk0rGAskzz4=;
	h=From:To:CC:Subject:Date:In-Reply-To:References;
	b=EwkIWAZyI8aJVMNMKGI1RVRICvg5qFe9Pw3MFMk3nDCsiN1vrZhs/y+fDmJ5lydxp
	 Bw3aaw5KUD8Mr+lwj/qGQqaktdOYSv+MyiM+CpVg3o9D/POzzLsUWbWqiuZfqD+Gk1
	 zn0lwgTiNOiqodHxzBuXW/kEpqzCz+V3KI1ZYzbUwcUJ4sr0+10UqhzRabuQWXk+4U
	 wuPQk0KjP7PIvL151Q4R5u+KGfFnfKmlyFujIRi9l687iYWYhcAzvezpZEIVxdHrCP
	 8Ejqeb6zQ2UIJnVp/pLgEU7Jo7bDdkUDuXd0dM3Zf6hbGH3qa8BJC8BeJmn/VNRPDC
	 fC7QDgqktbhLw==

On 2026-12-03 13:05:48 [+0100], Sebastian Andrzej Siewior wrote:
> >  - That breaks migrate_enable() in constrained contexts.  We see it
> what is a constrained context?
>
> >    from a BPF program attached to trace_sched_switch that calls
> >    migrate_enable(): the call takes task_rq_lock() on the runqueue
> >    __schedule() already holds and deadlocks.  With an intact cpus_ptr
> >    the enable takes no lock, so the same program is fine.
>
> So the migrate_enable() didn't succeed in restoring the mask and the
> balanced migrate_enable() with the scheduler does it again. And the
> BPF code does migrate_en/dis so…

The observed trace:

CPU-A                                        CPU-B
rescuer_thread()
  worker_attach_to_pool()
    set_cpus_allowed_ptr(B)                  // installs mask
                                             <hotplug unplug>
    <returns with butchered mask>
  work_fn()
    migrate_disable();
    schedule();
      migrate_disable_switch();              // sets cpus_ptr
    migrate_enable();                        // unplug: cpus_ptr not restored
    schedule();
      rq_lock();
      trace_sched_switch();
      bpf_prog_run_array
        migrate_disable();
        migrate_enable();
          task_rq_lock();                    // !!! re-entry

The first enable fails to restore the pointer, and from then on
every migrate_enable() on the task re-enters __set_cpus_allowed_ptr()
because of the stale cpus_ptr, independent of migration_disabled.

On the backtrace the enable sits below bpf_prog_run_array: it is the
migrate_disable()/migrate_enable() wrapper of a BPF helper called from
the trace_sched_switch program.  The helper runs under rq->lock; the
stale cpus_ptr turns its migrate_enable() into a lock-taking call on
the lock that is already held.

> This does not make it right, it just avoids the problem on enabled. The
> mask still does not match the CPU it runs on. do_set_cpus_allowed() was
> not yet invoked yet so that is nice.
> Do you see the printk where select_fallback_rq() fixes the mask?

Agreed.  My patch was incomplete; your and Peter's code is better.
I will drop the patch.

No, we do not see that printk.

 - The task is a kernel worker, the rescue worker of dm-verity's
   kverityd workqueue, and it stays on CPU-A's runqueue the whole
   time.

   The first schedule() in the trace splits in two:

   + If it is preempted, it remains queued on rq-A and is simply
     picked again by the scheduler -- no wakeup, no select_task_rq().

   + If it blocks and is woken, select_task_rq() picks the pinned CPU
     from p->cpus_ptr (migration_disabled skips the sched_class pick)
     and is_cpu_allowed() passes it -- no select_fallback_rq().

   It is never queued on the dying CPU's rq either, so
   __balance_push_cpu_stop() does not run.

Zhen
