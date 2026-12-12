Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040135;
	b=D7Ffi76RXqrAT3oDtjs0pN1tqQSDv62z0JTS/sZLKA9XfWCDXpI5f1fyhzoV57OQeMcy
	 0uD2FF6uFippOHLbSqJ7BjHaUgfg1GjBxuOD9agyHZkGbl3w7KYYAA1vdpafqyLcFjrLw
	 tyiBt5y63vEVRkqdZCuOf7kaPUxCnN2zfEyCBAqQLKhD8CwRKxB7t6GGfgJQr2u83xOOU
	 DNJBompb/1InzXDlU8OyIg8Wwrktk/4DhfJMlNTZwBue7ay2ymUlQJQRSCCuezmmIEndE
	 2mXbSkJc3SMR4NMsC11oP1PATV1Ff3Uk4DPozVwoNNfZ9S7gXqhae2kzTzee66RJcMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040135;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qSmnIEzitihzU0HStMoR6UuwcHNBBuc9NcEVCOyLT6E=;
	b=XeC3f7tz6Sw/WoF6B6/C19KroSKLsBFpnIGv27wv5nrmqGqDN8dZZj5Z+fnheDGxjXOO
	 D/mxd0rPrEEbuKVmgiBAZotB3+3dbYlyz8GoKA0dvHYe2zglmGe961DkmegRP3gNTtadz
	 rTMVJdqMU/8g1dVAGYlr4oCZrupw0IclFSPUtCt/4J9VLi9QGG3vT9xsZ1bYdhtTEufDi
	 /NvS2TSJ05h+YgpFEZ4NWTMZu5FDO8WUhRIM0mu7a3wZv8q4AA72bDSlX5Btz+wvAkPWE
	 kRP7cePEeMHaV4kLVzak9FkGIHfGrtVg7/QRxUb9DPB54zxK37Ya7P2DviFRR+wYQYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=EIcXQGvf;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2697B606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2697B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=EIcXQGvf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=qSmnIEzitihzU0HStMoR6UuwcHNBBuc9NcEVCOyLT6E=; t=1797040135; x=2112400135; 
	b=EIcXQGvfW/kJCjfJVP8IDnezbcT7ZsxpVE1oBvkx8XZi9igzxkXdJnElxgolt4J+Nhg7wgz1pu4
	pqFuWTWrPJGNcTPGc7yKDhmswK5xh5il3uOs+zMTG/3vKBG5GG5Bwl89BRzNgpy6MkCjcIP+UM79w
	KwqDZLZDeICa0b8gAho5KrgXgyN4AK+QJsmeeT54V22wLxZ7ASK3ukq75W+pwTeW+wbPGLcZeHPZV
	EG/1xfQ/O9EP/OAoAz4Y9p1sdw6nEYZK7zynPv4scX5sm0QLtnGDMVyrzMd59igXOxkaeR/Prjto6
	fkXOrNVhif4gvatHjUxgrw1KvCk8Zzv0celA==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xcCEE-000000056N6-03oe;
	Sat, 12 Dec 2026 02:48:50 +0100
Message-ID: <0dfeb730-4c9a-4bda-89ee-449e9ee597a9@igalia.com>
Date: Sat, 12 Dec 2026 10:48:44 +0900
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/7] sched_ext: Add p->scx.bpf_priv for O(1) task
 context lookup
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261209154450.1281432-1-changwoo@igalia.com>
 <5e97c1884d63d5a7336cb1c2c3ef4a46@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <5e97c1884d63d5a7336cb1c2c3ef4a46@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Tejun,

Thanks for the review.

On 12/10/26 5:02 AM, Tejun Heo wrote:
> Hello, Changwoo.
> 
> The following is a Claude-generated review. It's fully AI-generated and I
> haven't vetted the points.
> 
> - 4/7: The staging branch of scx_bpf_task_set_priv() tests
>    current->scx.kf_init_task == p && in_task() but not which scheduler is
>    calling. ops.init_task() can be preempted, and the ops of the scheduler
>    @p is still on then run in the same task context. With a task which
>    moves itself into a sub-scheduler's cgroup:
> 
>    1. scx_cgroup_task_migrating() calls the sub-scheduler's
>       ops.init_task() with current == @p, which stages a value.
>    2. @p is preempted inside ops.init_task(), and the root's
>       ops.stopping() calls scx_bpf_task_set_priv() on @p.
>    3. The value goes to p->scx.bpf_priv_oob, and the kfunc returns true
>       without changing p->scx.bpf_priv.
>    4. scx_rehome_task() installs the root's value, and the
>       sub-scheduler's ops.enable() sees it instead of the one its
>       ops.init_task() staged.
> 
>    This was reproduced with a root scheduler which sets the value from
>    ops.stopping(), a sub-scheduler whose ops.init_task() spins for 300ms
>    and another SCHED_EXT task on the same CPU. It stops triggering with
>    !scx_locked_rq() added to the test. Remembering which scheduler's
>    ops.init_task() is running and comparing against it could be another
>    way.
> 
>    When another task does the move, the root's ops.running() for @p may
>    be able to do the same with current being the mover. This one is from
>    reading the code.

Fixed in v5. The staging branch now also checks that the calling
program implements ops.init_task(), from its struct_ops member offset.
An op that runs while ops.init_task() is preempted or sleeps is another
program, so it takes the normal path. In your example, the root's
ops.stopping() sets p->scx.bpf_priv under the rq lock, and the handoff
replaces it with the value the sub-scheduler staged. The same goes for
ops.running() with the mover as current.

> 
> - 6/7: task_bpf_priv fails if the runner itself is on SCHED_EXT, as
>    ops.enable() then replaces the staged value before step 0 reads it:
> 
>      $ python3 -c 'import os; os.sched_setscheduler(0, 7, os.sched_param(0)); os.execv("./runner", ["./runner", "-t", "task_bpf_priv"])'
>      ERR: task_bpf_priv.c:49
>      Expected skel->bss->probe_priv == INIT_MAGIC (6664667330766546848 == 6664511711216474647)
>      not ok 1 task_bpf_priv #
>

Fixed in v5. The test switches the runner to SCHED_OTHER before
attaching the scheduler, as step 0 checks the value before the first
ops.enable(). Your test passes now.


> - 7/7: scx_test_wait_pid_sleeping() reads /proc/<pid>/stat with a pid of
>    the test's own namespace, so sub_handoff fails in a PID namespace
>    whose /proc is the parent's:
> 
>      $ unshare -p -f sh -c 'i=0; while [ $i -lt 5000 ]; do /bin/true; i=$((i+1)); done; exec ./runner -t sub_handoff'
>      ERR: sub_handoff.c:262
>      Target didn't go to sleep
>      not ok 1 sub_handoff #
> 

Fixed in v5. The target stops itself with SIGSTOP, and the test waits
for it with waitpid(WUNTRACED), which doesn't need /proc. Your test
passes now.


> - 1/7: dup_task_struct() copies the parent's p->scx.sched, and
>    p->scx.bpf_priv from 4/7 on, and the copies stay until sched_fork()
>    reaches init_scx_entity(). A tracing program which sees the child in
>    between, e.g. in copy_creds(), gets the parent's id from
>    scx_task_sched_id(). This one is from reading the code and hasn't been
>    reproduced.
The child isn't reachable through pid lookups or task iterators until
copy_process() publishes it, and scheduler ops see it only after
sched_fork() resets p->scx. A tracing program attached to a fork
internal such as copy_creds() knows from where it's attached that @p is
still being built. All of its scheduling fields are the parent's copies
then, not just these two, so I'd leave it as is.

Thanks,
Changwoo
