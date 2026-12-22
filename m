Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797912942;
	b=i9Et0QnDqDBo5MJ8rC7C3W9lsEjiwDhxo+1Nos85dmjDzSg4Rivsg+fjo/O76CdoUSK7
	 3PkIZGeTbrCnQBDd6Pn6EtUnaUcQ6CAwptYqoVLgzVfKKc/vtaZ6H/Te44QbCUX/jLA22
	 SFNklSmfhtIKBvr0gtjZkyPAsv8/mllLMmRIDyPeHHRDuQwbzfFXgTyrxZeqXwHwqB49M
	 3KFFcBJecJ9+8aD7C3pSayKBVYqwqVXMQEqnxx+XeG7LLWOHbqyDqixxrbh0O54SCxDcR
	 FaYmTfJ+IyfDWSSAid75TcCNLPStS1NPloXOvoWJ7m7Sf94rIqXFGLQi1VBE3sQNXQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cLeO7FnoDyCW+k8UiSFg/rOEMQdaeKjOXQTLcUovXRU=;
	b=Ph9PL9aFnQxvgCnM9tGWWXC6Pbigq6BtEskUR7V1wJExCY8XDrWe2XJnuv81OTVc7a/A
	 rJ4ypHE30SH38ysV/eWdhNMC2b+o1EywNXqhOdS5Bk3sOVj7X2KAbgISsXS6ivLkZaZDG
	 +QFi8EHdrxSoqtpPQ6WBa+xDAYDkG6DSUNqgJ7biBzldjQ9tWNChy78RFOVqz+zPnDuA+
	 Vabu64SqEZMrzzqnAdGyCWppiOB4n/HWHQ0CSvOqVcQ454nnPI3BV+Ju5hQsljwrmXild
	 yLY/HubJDw0xIhc87J251qBLi7aFO674+iRZ04de2LQ3cwDKZ2Y2cOVeLth9b/1Xy9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFeCTKP8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5899606A69E
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5899606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFeCTKP8
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b9c205ddb2so80448a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:15:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797912941; cv=none;
        d=google.com; s=arc-20260327;
        b=dqVC/BAwWrJxypS2qM0HmM2gxN3uYz977zqRxDo5sl7g5ll4qC3SbuthwbVttJ/+v0
         zYvnNyqe5tF7JYNCp5MryODyHHfqC2bsCtA6tLht/BuG+H+Rb5x88dLP9s1nCUU+qTXH
         P7SwT8wUfuMaWtdZORmb8k3DP9N+vuyF3PM6Y7KoW2a2z1WqnIrya0Y87l3Q7eMaUorX
         Bq4vz3LhWJr9iXPVAD2AG/R8JmvMa7kW+WSc8ca3IToA+ZoyBtnuFw4+NYK2T/9hyDne
         PxDIQ2AaQovouSadxZ946A1IgKUzZfBykneIr7mtKcX++yjo9po1UYimF45g+JKH58wN
         JtqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cLeO7FnoDyCW+k8UiSFg/rOEMQdaeKjOXQTLcUovXRU=;
        fh=tUG0WF9lAue2QZpkMVd2mjvLujPeDrHtAt7O4kTUNhw=;
        b=A6vj9i0uOjnXYVsOikXyCji6EQevWfhr5YjSTwxld7/G1qt4eRYrSy2NIW2pk7Qa5A
         82vMRAXGKD6M/ybsSnRWFxMqsxaHMeEfls2wmxOuq3elaYBU9XXqxYShngElnnzU7AWp
         Tv0WJtBqfCt8tXOnvxtikfteOPSS+mQALYNQRAkbqj2PD0+JwN1GdM6g4chXXNk5jNcZ
         7VsVHVD9qte7mVt0aC4Nw6TQ77BBlzE97tmWiF8SL84GH9wxLGF5bd/fPU0MQJRY8E+3
         ll3Q1ofTkNwRXD7DGfqojQmifOrPHmVLicPtqOoWXHLSkcxdcp4kMTtr3psJ8cH6wSSx
         FFnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797912941; x=1798517741; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cLeO7FnoDyCW+k8UiSFg/rOEMQdaeKjOXQTLcUovXRU=;
        b=vFeCTKP8JFahT3SFA2iT1HjHQFYCtUX2vJA47jJJwMZUEjPQf1XrgiYJk9Lxd/Hasp
         dE7D6OW3HnTFk5kiT57huk+TSQzSId87k8t6MBT264fivKY8oU3TPAILH7cdbkIHwV4o
         0SyoY8f2nD6Of9XCfrSdM96eJ3UvphMhPZaRlb2IB71ttQsNrC3GzZqhcchnFnGSHMQu
         8tp0m/FCKVXqn1PGAzx3qRPJBKsFkx2AHP7+mZgKJO/FtUEDIXyVx97mqAO+g9hLUn33
         oRh8k/X5okxa6HkiNud9YxpZ7hP4j+8vMt9n1fhBJQCCza4wOwOWVyH/3ymMZ2xg4XPn
         L06g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912941; x=1798517741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cLeO7FnoDyCW+k8UiSFg/rOEMQdaeKjOXQTLcUovXRU=;
        b=seXyMzV6H6Fs1Kyz14jxD7uRsyvkx81OIem+l496qTr+BOjhOrIXr6PD082ZXBkbHA
         gWElItnVqAQZ8AQYVpy+uGtVW+piJWpEu9Ogu+cVAhtK8J+j/YLqUfvEzvP6GU4mVOB9
         cMB3MQqVDR2yiblyas7yFS2jXybMGpwuCDnu0zCtj4nJuAT20xGAD9C7JgCdIc1iInT4
         rgNfPHd8VjlhTEPDlziLKml1n5KQoR7RlDxY+NB6FVu/k9cnAFsinObXCocMaixOkzDz
         LFn2kOFEklblc2ttWPlZQaci3PnQq5GW//h8GLoGPd3SEoR/uoO+5a4k+oKCf1zZzn/x
         osLg==
X-Forwarded-Encrypted: i=1; AL+hErHQRlzlaWIJLVbratl88Q297qDbAueSdA7t/qgKQTjbZD2kyuVOWDZbeP/oOlOtQT6Ol4v1eRNoqQNQZUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLBAQV+J0uC1dTIGIBNdHI52xXLBGbNZHMnka3K+YQWv/ltVVL
	F9bu+FAuuCu2vBaYJhCn9vFoeUz+bX6iP4BhEl92ICWbnZNF52SO93ctmaAjoIw1+hhuF++6eBL
	j/1mCprIFwVTiWZIYBS59NPfoqIJoX+M=
X-Gm-Gg: AZFdTZfYq+02R/jBlswI7lx1Cgvw4OKbTkuQN5KECOVZHC76brvvhzJ6mRl2TjSJB+y
	Ct0IIxhutj61vVf9yqP5xJZY70JVHA6jwi9Cw+fSJZGr7r9OJU7Z5gI/QFTyoxVuzZtITVe/O+P
	jdpyqlniAVA/vB4mz1VScl0vWM2TZUQQeqEiO6OWTZKiiO+FRmVeeg4A4iRQ7w9cvbrCReXE0OZ
	ZB6kKl4c/eAOFiwacYG0Q9Meh+LH2vfphWRMJvXyYbiKET7qELkrxPgUcoT463pA/9PIEUlwx/l
	6iFWwl+XjPhYqzeK+WkgnLVBcN4wRMfNJYDrgUWUe2kDxYFeI5h5rLmMMIHnsdqus1JSX8+5ym2
	2bh9Nen/YT72NHPSgynBvJGDk7RmCtwycdkMoJJ5L/Awa1P8oyBHIuSTdu1p2WxWnTV8x
X-Received: by 2002:a17:90b:1f84:b0:3b0:9deb:d994 with SMTP id
 98e67ed59e1d1-3bbbb7ddd34mr711701a91.64.1797912940681; Mon, 21 Dec 2026
 20:15:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com>
 <dbe26a7de00fa862c09386a507959ddf@kernel.org>
In-Reply-To: <dbe26a7de00fa862c09386a507959ddf@kernel.org>
From: Pavee <pavee.zheng@gmail.com>
Date: Tue, 22 Dec 2026 12:15:29 +0800
X-Gm-Features: Aa3M54rDKzMTEtsk_FZU3PUnjDbYz44eigt5V9vQxvC4OxzxBfpjx879tPPKeIQ
Message-ID: <CA+razEPW-VLb=_YFXBMi1dxLQOaT-ygF4t_eJVssTEddR3KBww@mail.gmail.com>
Subject: Re: [PATCH 0/2] sched_ext: Fix two lockdep-invisible fork/hotplug deadlocks
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Cheng-Yang Chou <yphbchou0911@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mm@kvack.org, 
	Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello, Tejun.

On Mon, Dec 21, 2026 at 08:48:37AM -1000, Tejun Heo wrote:
> I don't think this one is right. Can we instead set the locking order to
>
>   cgroup_mutex -> cpus_read_lock() -> scx_fork_rwsem
>
> and follow that everywhere? Then, the key can keep being flipped under
> scx_fork_rwsem.

Makes sense, that's much cleaner than what I did. Thanks.

One thing I ran into: scx_cgroup_lock() also write-locks
scx_cgroup_ops_rwsem, and tg_set_bandwidth() takes cpus_read_lock()
before read-locking it. So I think cpus_read_lock() needs to go between
cgroup_lock() and scx_cgroup_ops_rwsem:

  cgroup_mutex -> cpus_read_lock() -> scx_cgroup_ops_rwsem -> scx_fork_rwse=
m

Please let me know if I'm missing something.

> The direction looks right but picking the class twice is rather nasty
> and sched_cgroup_fork() becomes a misnomer. How about something like the
> following?

Sounds good, I'll rework v2 along those lines, including the single
cancel site in copy_process().

Thanks,
Pavee

On Tue, Dec 22, 2026 at 2:48=E2=80=AFAM Tejun Heo <tj@kernel.org> wrote:
>
> Hello, Pavee.
>
> On Mon, Dec 21, 2026 at 06:29:32PM +0800, Pavee Zheng wrote:
> > This 2-patch series fixes two lockdep-invisible deadlocks in sched_ext
> > between scx_fork_rwsem, CPU hotplug (kthreadd creation via completion),
> > and cgroup_mutex:
>
> Thanks for tracking this down. It's a subtle problem. Given that CPU
> onlining depends on fork making progress, moving scx_fork_rwsem inwards i=
n
> the locking order makes sense to me.
>
> > 1. Patch 1 moves static_branch_enable(&__scx_tid_to_task_enabled) out o=
f
> >    the scx_fork_rwsem write section in scx_root_enable_workfn() so
> >    static_branch_enable() -> cpus_read_lock() cannot deadlock against
> >    _cpu_up() -> kthread_create_on_cpu() -> kthreadd -> scx_pre_fork().
>
> I don't think this one is right. Can we instead set the locking order to
>
>   cgroup_mutex -> cpus_read_lock() -> scx_fork_rwsem
>
> and follow that everywhere? Then, the key can keep being flipped under
> scx_fork_rwsem.
>
> > 2. Patch 2 defers scx_pre_fork() from sched_fork() to
> >    sched_cgroup_fork() (re-evaluating p->sched_class under
> >    CONFIG_SCHED_CLASS_EXT, scx_fork_rwsem, and p->pi_lock) and reorders
> >    all four sched_ext writer paths (root/sub enable and disable) to tak=
e
> >    scx_cgroup_lock() before percpu_down_write(&scx_fork_rwsem).
>
> The direction looks right but picking the class twice is rather nasty and
> sched_cgroup_fork() becomes a misnomer. How about something like the
> following?
>
> 1. Rename sched_fork() to sched_pre_fork() and sched_cgroup_fork() to
>    sched_fork() so that they line up with sched_post_fork() and the
>    scx_*_fork() hooks. No functional change.
>
> 2. Move the class selection from sched_pre_fork() to sched_fork() so that
>    it's picked once there with __setscheduler_class(), along with whateve=
r
>    else can be moved. AFAICS, nothing in between looks at p->sched_class.
>    What has to stay in sched_pre_fork() is the resetting of the sched
>    fields copied from the parent, TASK_NEW, the prio and reset-on-fork
>    handling and the -EAGAIN for deadline.
>
> 3. Establish the locking order.
>
>    - Fork: Move scx_pre_fork() to sched_fork() so that scx_fork_rwsem is
>      read-locked after cgroup_can_fork() and thus nests inside cgroup_mut=
ex
>      for CLONE_INTO_CGROUP. As the class selection is already there after
>      the previous patch, it stays under the rwsem.
>
>    - copy_process(): Add bad_fork_cancel_sched right above
>      bad_fork_cancel_cgroup and drop bad_fork_sched_cancel_fork. When
>      sched_fork() fails, can copy_process() jump to the new label instead
>      of the function calling scx_cancel_fork() itself? The current code
>      already cancels through the error label in that case and it'd keep a
>      single cancel site.
>
>    - Root and sub enable and disable: Take scx_cgroup_lock() before
>      scx_fork_rwsem as in this patch.
>
> 4. In scx_root_enable_workfn(), take cpus_read_lock() between
>    scx_cgroup_lock() and scx_fork_rwsem, leave the
>    __scx_tid_to_task_enabled flip where it is and switch it to
>    static_branch_enable_cpuslocked().
>
> Thanks.
>
> --
> tejun
