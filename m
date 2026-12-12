Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107674;
	b=mbim+Ud5TZT85AsLMEQWYAhrZcYfslRpwe8JJ5ttlo1jEZbgSm6t3L7N5a0nyxsnMu39
	 sQp8ed8zVpEdJ/s+jcrd8Mc+AV4hAWbPM2pAz03eFxr6PzpJ5Reav1L5JI6Mgd/B6H1g6
	 WBsv1BDRGV122aBEWyli80RkRQmQnVqhJ6NBd/6VSn2aztEqg+Jagci3rkhgXRM+y9DLb
	 m+DEjZEz7EChkFJ+9hYNz3harHCQZ7YEofV/z7dHTwdotWloZHsqati3nZkoatX25fhk7
	 /nXUgNLZ26dCg3obuA6F34WXmO7NSlHIkJtRqZLl2bFpSlJu4Yxoi/KyJ65WVJvs16Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+RjDauUtnaW7NLBdXpAIkpk3nGGuDmoWCxh0LkT7OYE=;
	b=pgn34Gu22QjVxDYYbyYTvA0fuA/Bq/6zw8bEsJTlC4ZpgCmhu3sSkjVvRv6AA0gALZ/r
	 0rnBwy0GbE9lAEnAQT1XbqiUdFhy41hXifm+4BxZFp30QDe3l7g2PbTu8OFdR6k47JWGy
	 hggCZkdnTCKCgeGxkNdACTw/Bhi4P7F8DBNtPaZ/wN28Gi/oXmeIV00E0MJkR/WYFAS7O
	 TqiGcD/hQ4VINRaLSrE6oP4rcOJ8NqP7jGRiM1RlYw6KIxJb+D+2X8bYI8/ruRnUkswJq
	 QeeY3wL3NXDE4oG3wzKWSyyKn6UWM+jIep41PUrnTb0LshpvFi6FmYRIiDAa+2EstDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDbXDfrw;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC9C606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC9C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDbXDfrw
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dee593f18so1547246f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797107672; x=1797712472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+RjDauUtnaW7NLBdXpAIkpk3nGGuDmoWCxh0LkT7OYE=;
        b=JDbXDfrwOBdkKZksuQzBCl5D336Yle9dUUoA++Ka9x+qTkRPzWLfmJcAZr/1S9aFJE
         rHlxRN1MFaZAiXv2e77LFgR0cuEyQMT/EQCel6H3WgcpjaN6WdDp0xYDjwEB0RIhqi6B
         Gz8eN15F13jXybOliHgeYf2OG/1YJim9TzRpmrc9isNC1cUH985sJSrZvyDlnckbD5iP
         2QDJksARwsTVw8KGXGaaLQBk8dehCR3hD8X/Ozgk7zB4gsEAINyohxopZODsGiKdWP2A
         IhlaFaW+9ZXgWKSze24kdbsfxIprh6K+mq1uS7Bt8nx1kLz91BrpJgNcnjP3xDhMx2pc
         4XGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797107672; x=1797712472;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+RjDauUtnaW7NLBdXpAIkpk3nGGuDmoWCxh0LkT7OYE=;
        b=nrYUk+iTK6nKUoFaoPxl1zSn7/wGQT2b6zTqgHcblr5rxv57UuoQdsZ3QYD+DmSihn
         liMiHw26eOQVQoZ2SQu33iG+U1Gc2ys9IReB7F9+GfJLIWlzl6lM7JA36AXPog49RuXR
         2G7LktqXYe+urAmJYyrSdoZx7MddFFK5M0uFMeWx4TAo4Mgfy8rEdBvCOlYFtqT6EKOs
         kAhDbR2Bp6Lu/yfCzrejMj2hmuWG/Sy3rzBr4KLtPg945+Rd626pbEJvWE9+GKKnCIcr
         VACBchfumON+B/XY7v7+iswPhztT0SaTzyA4TrGNYSeIDcKfasUz7k1KWbsH+DbNPqRs
         GZjA==
X-Gm-Message-State: AB4q+uG/cTEY6A3D9eIa3AFU6Ik6FaOf3CgFtizgaVa6ybv7sG26HuO5
	32ywsV3KhE0EPmgFg0jgXPiNvvwecHTFt17Mmxh2Zwp4kEkLgp4gbh3i
X-Gm-Gg: AZFdTZdF++ul7bCiDG6dlLn7NkkGZyOcj0beDFN5i/XML12hjnbOjyffEcupjO2zNXx
	079Mb4wMjBPcyrhLPHV2azFmpLFWOmA/rbSn+rVWc0ZNw+EPmpIQ4C5rNFKMbIYn3UGmJ7N7MQ7
	EsV3n6gsDFbzTghkIHPe7oNFyddr2F39X7F/+MI87EUCmQ65KCYlz4LHyjr8B5axf2gF1jHt4t5
	pEpzsfZ2h1vrj1/diU3k6ltWwClRwfJLtAFQzNGkgdXgZ07dpq6E9FrxV93bbvxaEpuJ6zs92pE
	5ZOVTuQF8d9JtLlQ6MWwiy9p4xsfKdw6BAJkEx69f7ep4MVVQenobbJ/usnxx4YByWar0zpu9Bf
	b/Jjig0RFPylVg113bpGF5OueruUh8hMl/JcAToLpf+UBenRPadt5O4oim3p11aP04cJPVkwvrH
	+/xZyy/ECEYFgpcabi++kry+7OV1FYiLLAUDv4sfqSGwewF3PNos3j6eFkvYsUhUBj8lFYJGrFl
	G53emuITw8i/7TiVllitskqBmPjlQ5eGVGJOVHYIzKeW/55BC2ardSEmLWgEorKy4C+ZsCq0p8T
	gaNhS2nPwNyVCRmT/qGuWBlCyNAQSj79hYmHXhQlVxUi9Zgry/mcLXSQr+43bQ7fH4aUorKclwY
	igl0=
X-Received: by 2002:a05:6000:288c:b0:491:da8f:7276 with SMTP id ffacd0b85a97d-4e5588f29d4mr2965408f8f.26.1797107671406;
        Sat, 12 Dec 2026 12:34:31 -0800 (PST)
Received: from ?IPV6:2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f? ([2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61be93e31sm505232f8f.34.2026.12.12.12.34.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:34:31 -0800 (PST)
Message-ID: <ae007860-5645-4274-abea-f097b3409a16@gmail.com>
Date: Sat, 12 Dec 2026 21:34:28 +0100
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
Subject: Re: [PATCH v10 06/14] futex: Use the multi-robust list infrastructure
 for current syscalls
To: =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>,
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Darren Hart <dvhart@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>,
 Arnd Bergmann <arnd@arndb.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>,
 Florian Weimer <fweimer@redhat.com>, Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-dev@igalia.com,
 libc-coord@lists.openwall.com
References: <20261211-tonyk-robust_futex-v10-0-b67ace9ff926@igalia.com>
 <20261211-tonyk-robust_futex-v10-6-b67ace9ff926@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261211-tonyk-robust_futex-v10-6-b67ace9ff926@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 1:27 PM, André Almeida wrote:
> Use the multi-robust list infrastructure for the current system calls and
> drop robust_list and robust_list32 from struct futex_sched_data, relying
> solely on the robust_lists member. Make use of the reserved array positions
> for the current system call and the compat entry point.
> 
> For the robust_list_clear_pending() functions, walk the array of robust
> list heads checking which one, if any, matches the pop address.
> 
> Syscall set_robust_list() now can return -ENOMEM in case the allocation
> fails.
> 
> Signed-off-by: André Almeida <andrealmeid@igalia.com>
> ---
>   include/linux/futex_types.h |  6 -----
>   kernel/futex/core.c         | 58 +++++++++++++++++++++++++++++++--------------
>   kernel/futex/syscalls.c     | 29 +++++++++++++++++++----
>   3 files changed, 65 insertions(+), 28 deletions(-)
> 
> diff --git a/include/linux/futex_types.h b/include/linux/futex_types.h
> index 3584c59849eb..760fc4e7b717 100644
> --- a/include/linux/futex_types.h
> +++ b/include/linux/futex_types.h
> @@ -12,8 +12,6 @@ struct robust_list_head;
>   
>   /**
>    * struct futex_sched_data - Futex related per task data
> - * @robust_list:	User space registered robust list pointer
> - * @robust_list32:	User space registered robust list pointer for compat tasks
>    * @robust_lists:	List of robust lists heads
>    * @pi_state_list:	List head for Priority Inheritance (PI) state management
>    * @pi_state_cache:	Pointer to cache one PI state object per task
> @@ -21,10 +19,6 @@ struct robust_list_head;
>    * @state:		Futex handling state to handle exit races correctly
>    */
>   struct futex_sched_data {
> -	struct robust_list_head __user		*robust_list;
> -#ifdef CONFIG_64BIT
> -	struct robust_list_head32 __user *robust_list32;
> -#endif
>   	uintptr_t __rcu				*robust_lists;
>   	struct list_head			pi_state_list;
>   	struct futex_pi_state			*pi_state_cache;
> diff --git a/kernel/futex/core.c b/kernel/futex/core.c
> index 977f6cbe4ad7..11039baa838b 100644
> --- a/kernel/futex/core.c
> +++ b/kernel/futex/core.c
> @@ -1226,7 +1226,8 @@ static void exit_robust_list(struct task_struct *curr,
>   
>   static bool robust_list_clear_pending(unsigned long __user *pop)
>   {
> -	struct robust_list_head __user *head = current->futex.robust_list;
> +	uintptr_t *rl = current->futex.robust_lists;

Sparse complains about this.

> +	unsigned int i;
>   
>   	if (!put_user(0UL, pop))
>   		return true;
> @@ -1240,8 +1241,24 @@ static bool robust_list_clear_pending(unsigned long __user *pop)
>   	 * task exits.  Better a few stale futexes than corrupted memory. But
>   	 * that's mostly an academic exercise.
>   	 */
> -	if (pop == (unsigned long __user *)&head->list_op_pending)
> -		current->futex.robust_list = NULL;
> +	if (!rl)
> +		return false;
> +
> +	for (i = 0; i < FUTEX_ROBUST_LIST2_MAX_IDX; i++) {
> +		struct robust_list_head __user *head;
> +
> +		if (!rl[i] || rl[i] & FUTEX_ROBUST_LIST2_ENTRY_32BIT)

This can't ever match a head registered with the compat 
`set_robust_list`, no? I'd think this needs to use 
robust_list_entry_is_compat? (and I assume on the other loop, too)

> +			continue;
> +
> +		head = (struct robust_list_head __user *)
> +		       (rl[i] & FUTEX_ROBUST_LIST2_ENTRY_MASK);
> +
> +		if (pop == (unsigned long __user *)&head->list_op_pending) {
> +			WRITE_ONCE(rl[i], (uintptr_t) NULL);
> +			break;
> +		}
> +	}
> +
>   	return false;
>   }
>   
> @@ -1345,14 +1362,31 @@ static void exit_robust_list32(struct task_struct *curr,
>   
>   static bool robust_list_clear_pending32(u32 __user *pop)
>   {
> -	struct robust_list_head32 __user *head = current->futex.robust_list32;
> +	uintptr_t *rl = current->futex.robust_lists;

Sparse complains about this.

> +	unsigned int i;
>   
>   	if (!put_user(0U, pop))
>   		return true;
>   
>   	/* See comment in robust_list_clear_pending(). */
> -	if (pop == &head->list_op_pending)
> -		current->futex.robust_list32 = NULL;
> +	if (!rl)
> +		return false;
> +
> +	for (i = 0; i < FUTEX_ROBUST_LIST2_MAX_IDX; i++) {
> +		struct robust_list_head32 __user *head;
> +
> +		if (!rl[i] || !(rl[i] & FUTEX_ROBUST_LIST2_ENTRY_32BIT))

See above remark on loop in robust_list_clear_pending.

> +			continue;
> +
> +		head = (struct robust_list_head32 __user *)
> +		       (rl[i] & FUTEX_ROBUST_LIST2_ENTRY_MASK);
> +
> +		if (pop == (unsigned __user *)&head->list_op_pending) {
> +			WRITE_ONCE(rl[i], (uintptr_t) NULL);
> +			break;
> +		}
> +	}
> +
>   	return false;
>   }
>   #else
> @@ -1535,18 +1569,6 @@ static void futex_cleanup(struct task_struct *tsk)
>   	if (unlikely(tsk->futex.robust_lists))
>   		exit_robust_lists(tsk);
>   
> -	if (unlikely(tsk->futex.robust_list)) {
> -		exit_robust_list(tsk, tsk->futex.robust_list);
> -		tsk->futex.robust_list = NULL;
> -	}
> -
> -#ifdef CONFIG_64BIT
> -	if (unlikely(tsk->futex.robust_list32)) {
> -		exit_robust_list32(tsk, tsk->futex.robust_list32);
> -		tsk->futex.robust_list32 = NULL;
> -	}
> -#endif
> -
>   	if (unlikely(!list_empty(&tsk->futex.pi_state_list)))
>   		exit_pi_state_list(tsk);
>   }
> diff --git a/kernel/futex/syscalls.c b/kernel/futex/syscalls.c
> index 4a45bace75fc..495aad96c97b 100644
> --- a/kernel/futex/syscalls.c
> +++ b/kernel/futex/syscalls.c
> @@ -27,21 +27,38 @@
>    */
>   SYSCALL_DEFINE2(set_robust_list, struct robust_list_head __user *, head, size_t, len)
>   {
> +	uintptr_t *rl = futex_get_robust_lists();
> +
>   	/* The kernel knows only one size for now. */
>   	if (unlikely(len != sizeof(*head)))
>   		return -EINVAL;
>   
> -	current->futex.robust_list = head;
> +	if (!rl)
> +		return -ENOMEM;

glibc seems convinced this call can never fail; pthread_create.c in 
glibc appears to treat this as implying robust lists aren't supported at 
all. Then again I suppose this is probably academic given that I think 
the only way this can return ENOMEM ever is with either failslab or if 
the process is literally about to be SIGKILL-ed.

> +
> +	WRITE_ONCE(rl[FUTEX_ROBUST_LIST2_NATIVE_IDX], (uintptr_t)head);
>   	return 0;
>   }
>   
>   static inline void __user *futex_task_robust_list(struct task_struct *p, bool compat)
>   {
> +	uintptr_t *rl, head = 0;
> +	unsigned int idx = FUTEX_ROBUST_LIST2_NATIVE_IDX;
> +
>   #ifdef CONFIG_COMPAT
>   	if (compat)
> -		return p->futex.robust_list32;
> +		idx = FUTEX_ROBUST_LIST2_COMPAT_IDX;
>   #endif
> -	return p->futex.robust_list;
> +
> +	scoped_guard(rcu) {
> +		rl = rcu_dereference(p->futex.robust_lists);
> +		if (!rl)
> +			return NULL;
> +
> +		head = READ_ONCE(rl[idx]);
> +	}
> +
> +	return (void __user *)head;
>   }
>   
>   static void __user *futex_get_robust_list_common(int pid, bool compat)
> @@ -481,11 +498,15 @@ SYSCALL_DEFINE4(futex_requeue,
>   COMPAT_SYSCALL_DEFINE2(set_robust_list, struct robust_list_head32 __user *, head,
>   		       compat_size_t, len)
>   {
> +	uintptr_t *rl = futex_get_robust_lists();
> +
>   	if (unlikely(len != sizeof(*head)))
>   		return -EINVAL;
>   
> -	current->futex.robust_list32 = head;
> +	if (!rl)
> +		return -ENOMEM;
>   
> +	WRITE_ONCE(rl[FUTEX_ROBUST_LIST2_COMPAT_IDX], (uintptr_t)head);
>   	return 0;
>   }
>   
> 

