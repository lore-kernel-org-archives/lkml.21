Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974839;
	b=2FcC21lwcPtRugFpIZCdEYQ0pd6IjTR8e9IGXQkbfoB8uEv+66/tbeA8xTzUhk4uJUaV
	 o46ee7Hkc0Wr56RlyTAce/3Qkge5BdVPlaHKqlLSQ9ca+jA+TMChrwlTAwmn5R4UPNYNU
	 cs1YdJ/DVTnNNHIdi2W+rG3suUjnVnF08R7JXxHdeIBzPJhpRYAFNszL1FleqQbhCzEfT
	 ZF9wRGecm0VymvjCvoyaep5M3WcYHawD8/a3No5+UbDEkuu/5nn9U+Z1VHbm+/0W2p+bE
	 iS3hh5iq+cE1Mu7qWcGb8jMe+Cf0xxy6YxZX/vZYNpDpP+JR6ewKtSI/R9sQdhXMb0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=a6JDB46Isk2OmeHEAbchDuFqivV5RF84BGMxmLrqXw8=;
	b=bFEAt35lFRiPQbwF3oYjdxISVUGFxt7Wo4al6nUZsBooBnj8OyXo8dlL53xGqEYi/OiU
	 zjuPikHeE/yDc9/9obJfwV3n3neEykrO1t2zoqDc7MXw+BZnqngpbVjte55Etmq190xzU
	 6ldElK1U4FfYWd9aSN8YpayjTT8h+I/o4YxDuH2cSxm4wt5f8k7lQOWzM5cjEQU+kiy12
	 85PPGkkSR8vEmkitcpLrrXD9Nq0sOYzvKOtG1vD/a+gWpoGBCUYLxS1wJn1NFtYTSQFLk
	 F064VYR66l0F/1Xrq30U8Tx6HY2lfRa11VDL44Vy/SC97BiV//vRIi+WtiA11BxK7Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=webANLvO;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAD2606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EAD2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=webANLvO
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f45de3b78eso1894285ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974838; x=1797579638; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a6JDB46Isk2OmeHEAbchDuFqivV5RF84BGMxmLrqXw8=;
        b=webANLvOdnUjBy4J6tCH0F5iQk1nESn8BW1TWa4V21nYvMb4u/lurqemhiPm1oTHU6
         iAjbD/SY2F3oki9HOOZNKZecveTe37/9as06apLXZgyqheofkvTT7I7vTQgZAKGws1KQ
         Ywj5RaiTCMnOhRuiBVymeRqNf3FVdOxJBYvUk7Z2HVzUT/xOmZP6URCcGwh9eDK1HUR0
         /gEZPbG/QBZhQpocnp7JeIeWpQ+7//plOWPlIr62hVvVPpmcGFcVHH+vy3sG3uI2HJ8Y
         meOBRY/kRYhIOXwHamsyKL+OwfddSPT5NIffoJo/AbpIaY1gQNW5wV9bmT9k9WRmXUIw
         8lGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974838; x=1797579638;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6JDB46Isk2OmeHEAbchDuFqivV5RF84BGMxmLrqXw8=;
        b=VTfccjIo/vr1ifRJwlmWh97ibB5tB6ieeXh4ANuhR0gsNBt/clmMUTyjrU17H27ljV
         5JUv3ES2C5wBtUPrrFjPIYy6BYgTSvHSwhQs3WVZM07PM2r/iuLjK7otYxDzvCt7sN9f
         otZ2YEgAvV7Zn+in5MblY6RAJyx7k3YSqmjB9LiE3r3AVwTvaihyIVYYxB6HlR8gmCs+
         lcWZFGuW0gLcRLhXnI8qpZH0TAUyz6qMGoKNHENNP+hyJ85T/1zNXtwIxpxzrLaQiinE
         KU8nfidqYHOxcd/L9pZgZJbeWieqrYWV/guPLdE7/RwRaFWFcQi8twPkDcv9/2Tyn1w/
         mUxw==
X-Forwarded-Encrypted: i=1; AL+hErGxpWHD+4Shw+bA0PJ9MQpinM8ZV+t0cY//ZnQQhjk8HsdBy1rkRDpyU1MDZ8WwIKXxwBlNC1oUQ+dwYw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+Gt40hClOMRn3pbPCgmmD6FAqx4JUwiDmyJMwuhHKhZSpY37I
	ECtJviXWUicZj7AEmOfbFP4F9HWjbXHIAQ75l6zfKIVyhoUpsTeH4pJm
X-Gm-Gg: AZFdTZcvxKMBSQWzB2WTA2V7Kx3jkRWo2qPzgmyhK7ohXze9urO7FnXJ+Wc9PY9oCSX
	t+F4mAxAuAT758nuoANd5FV54NHFCucy1vqwvbf6A52NVOj6Oqqh42M9wTVePeiCWXcuUByiYLd
	kp9jgNEoQt0dzreD6snqwyqgw9xnJcrqaPzu9e10hbwTpCzq3uMghAMq2cxrEtqeux8NkyRzaWz
	JTqhHqtYZUmj9JUcFqG+ENafof8KDxvo3k4R8xLyGaSbVyCAUIoeeQXZHTsdURLEG2Upt1r6jG/
	HK6dR1ygZilExg9+ApSjndOe3iFNpUqazWJqofGB0O0rBpNGl/Dx8gXrP6ShsV0InSAB1i6pGrJ
	gyVOfh2dsJL3MU+sjfZdDfrowhTVTm+1vUTswvh+VeyVC72c8sDFmmCT8sBTUF6CfuGfF3y751f
	sknB2EsVxoUWiQe3y9mmuE+ulMrCNtuJEvlRV8eQB+3j4/XUtJOHfbZkvyu7/mxQPguPreuBwZ7
	/XptBeDht/Szaei76sbVG8ltHU30z6xnlAt19FYpnc2Ic0e4u24mvZQe/iCHnabYBnmNLkaSMrE
	ufdVQOGpLmI3LC6p2PUB6pZwME5hMmaKuzP+7kRF/fipChNyE1iewHTN69PJHh64OdZ4
X-Received: by 2002:a17:90b:3952:b0:3ae:629:ca12 with SMTP id 98e67ed59e1d1-3b8ba69d025mr2314631a91.3.1796974838258;
        Thu, 10 Dec 2026 23:40:38 -0800 (PST)
Received: from o6.lan ([2602:fce1:44f:115e::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm2211771a91.0.2026.12.10.23.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:40:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm: multi-gen LRU: migrate every mm owner on memcg
 attach
From: Xueyuan Chen <xueyuan.chen21@gmail.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brian Geffon <bgeffon@google.com>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
References: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
Date: Fri, 11 Dec 2026 15:40:28 +0800
Message-Id: <179697482851.480236.883600760611251350.b4-reply@b4>
X-Mailer: b4 0.16.0

On 2026-11-12 01:11 +1100, Aveline Noir wrote:
> When a task moves to another memcg, MGLRU should move the mm it owns to
> the new memcg's mm list.  mem_cgroup_lru_gen_attach() only checks the
> first thread-group leader in the taskset, though.  A taskset can have
> several processes, e.g., when +memory is enabled on a parent, or no
> leader at all if the leader has exited.  An mm missed this way stays on
> the old list, so the new memcg's aging doesn't walk it, and it keeps the
> old memcg alive after its memory controller is disabled.
> 
> Check every task in the taskset instead.  Skip this when MGLRU doesn't
> walk page tables, since lru_gen_migrate_mm() does nothing then.
> 
> This takes task_lock() for every task being moved.  Moving a 256-thread
> process via cgroup.procs got about 2.8 us (26%) slower in a QEMU/KVM
> microbenchmark.

Hi Aveline,

I have an idea to reduce the overhead of your patch. Since threads in the
same thread group share the same mm, could we cache the last successfully
processed thread group to avoid unnecessary task_lock() calls?

Something like this:

	static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset)
	{
		struct task_struct *task;
		struct cgroup_subsys_state *css;
		struct signal_struct *last_signal = NULL;

		cgroup_taskset_for_each(task, css, tset) {
			if (task->signal == last_signal)
				continue;

			task_lock(task);
			if (task->mm && READ_ONCE(task->mm->owner) == task) {
				lru_gen_migrate_mm(task->mm);
				last_signal = task->signal;
			}
			task_unlock(task);
		}
	}


I tested this on ARM64. For a process with 256 threads, it reduced attach latency
by 31.3% (53.4 us) compared to your patch, and all functional tests passed.

What do you think?

> 
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> ---
> Reproducers for both cases pass on x86_64.
> ---
>  mm/memcontrol.c | 21 ++++++++-------------
>  1 file changed, 8 insertions(+), 13 deletions(-)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 84f4a8fd4d16..4590a9bfd9ff 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -4762,27 +4762,22 @@ static void mem_cgroup_exit(struct task_struct *task)
>  	task->objcg = NULL;
>  }
>  
> -#ifdef CONFIG_LRU_GEN
> +#ifdef CONFIG_LRU_GEN_WALKS_MMU
>  static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset)
>  {
>  	struct task_struct *task;
>  	struct cgroup_subsys_state *css;
>  
> -	/* find the first leader if there is any */
> -	cgroup_taskset_for_each_leader(task, css, tset)
> -		break;
> -
> -	if (!task)
> -		return;
> -
> -	task_lock(task);
> -	if (task->mm && READ_ONCE(task->mm->owner) == task)
> -		lru_gen_migrate_mm(task->mm);
> -	task_unlock(task);
> +	cgroup_taskset_for_each(task, css, tset) {
> +		task_lock(task);
> +		if (task->mm && READ_ONCE(task->mm->owner) == task)
> +			lru_gen_migrate_mm(task->mm);
> +		task_unlock(task);
> +	}
>  }
>  #else
>  static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset) {}
> -#endif /* CONFIG_LRU_GEN */
> +#endif /* CONFIG_LRU_GEN_WALKS_MMU */
>  
>  static void mem_cgroup_kmem_attach(struct cgroup_taskset *tset)
>  {
> 
> ---
> base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
> change-id: 20261112-mglru-memcg-attach-fix-20261112-7dc49d84708c
> 
> Best regards,
> --  
> Aveline Noir <jm5905938@gmail.com>
> 
> 
> 


