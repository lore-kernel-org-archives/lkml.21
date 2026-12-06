Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796570335;
	b=glzLGHtXFomIj9oRYLRT3b0UQLfOrvASxENAs+8zdUdTKK/zZmmGT45CuCFHNV4cHZWI
	 j41Ez0XUyVuti/l04iFZDGc/3X7jv/PblRszyv/Vbo+meZo4ZDFC8bFbURr8OgnwJK1YF
	 br5//8+lbEdIjDWnTFX1YVwGum3bVGDrCS5PEcna6N3ODbXinNKgbCu2+NorTb7qelPr5
	 3L99WJQMkuK0CB3cF8fJx4rKe6ZKssZJVn4wA4jcSxDu7phkJYotusMFaM98q3d+m98yn
	 elc6P612OJGgRPu/jAFq2FrHPXI34xTYCuVRqqpXUfnwZnKJM+G6GKoFfccMaY5Sv9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zCSUfr8kvncNCXxrKyg2x6qRB3X6AdX6qOtWIkxlio8=;
	b=ET8isLv1f7Q7WuslSmfB1qISY/jCPfafVyNUE5M2xtQwCP47lT+BsZ6wWjWFiR4alqIo
	 TgR2N3ti+ROQNaHRkkmWbbCptAjIomO5Rbuhgn9rRcWOaxOSa8cSEwKAUwo4VVSjMbG1Q
	 ascc8T3XG1u8kby22/1tHia7IbtxaZwpI825Um+s70ttConpQoin+ISxKE2Hdyf7zL5vO
	 Wadm6xn9VHfzpGYyfGTvI6zeJGPf35rWcUsFmrajeMcVrEM4oyOeZN/m7DelZaIq6UCOU
	 MlVIY5bSUzukkqI2Syys5rvZGd5vj4TYAat72m0yTb/6CrhOAYiCalE4/O/BD9KPeng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6CTVBiV;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F95E606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F95E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6CTVBiV
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1452776f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796570332; x=1797175132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zCSUfr8kvncNCXxrKyg2x6qRB3X6AdX6qOtWIkxlio8=;
        b=K6CTVBiVIKuyCWNHllCL2w5OSluxzUojt/2ALOsTTXUew9SqyRFp5MKJLJ4+cROsD8
         1D/DN4OCpZWc3qF7e50AG0N7+MiH2JbWiXtFRMQqm8VwAdCtJ+gJaxqXtsFkoR2PbSAw
         Phh8/pg2XdEBbTnqRFV/nnBKcI4U+/FFMo19enqXa7VfSe9Joc6wInauhZWhikNI9UhH
         ep34H9Jg52oAR7HJNGTDrMjWJxbsMsQpgsXnZ8X5mzzn06c0yC8CBxDqHZxmlTlLtwo7
         R6Ns80ByHMa+MjqnVzygdc1eACq9pwwlfnOmgjw3uDdGM0jKJujcO70e5uOSLovd+eEC
         FsHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796570332; x=1797175132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zCSUfr8kvncNCXxrKyg2x6qRB3X6AdX6qOtWIkxlio8=;
        b=oR+opTTeHUysQX4j5aHGEcAd/xk0khv9jDqdOybN+o9DawI+k0QmZQ14e8szAjUGpt
         pEvPzRFt/hml2I1fm/fwWS7oGkP8FfrLY6H0gocHw0bOH9mJ/XBD8jl0Tpt40V+XWw0k
         7W8PHahHsFBd0wbG0FjvNueCd6qchglFcGfpfFRb/mwEeVXacDpmoWMfazQBFwvuf6dp
         Baewzh1iSxRy5wlrP+qwUlukKNevARs6Dn/k4qJq9EC79A+atrYzLt2ptSA0YCG0aMoC
         ndN40ANAE4BQqdGyMBgth54YAhOamebzM3Juw61zt1woSaZxOv8clJ0wUKIYzaY0+zpI
         HalQ==
X-Gm-Message-State: APuU4Z9amwH5a/UtPGsWMwPfX8DbBrZ/gK9KRt/6GaibzAyPwZoXnbrn
	9w9cswYztwYQgxMC/OHwMxkklXxIadeSB0Oee1brJ8RpOy2gSDwpVogzszw/NcRfUs6EKg==
X-Gm-Gg: AZFdTZcxdKaNMHqkqp2i1eVRYhfFbcVoJIelFYaWZR/Om6pBfQgezdHqLA00ohlZ+aB
	+k2k3hAbeFwgZztv51qvr7MV5YN8mTZ4u63QRI496Hq5yZpWkdFiyJBXPB97RZ+AmI13lxRRsJq
	1ZyopX1Q91/w3on5dCW73v0v04VPBI6ouq+H2jOQtwPJNxsGYWI+oShzGKjUoLrboXAsCaSd2h0
	7VjcZn1z01jMhdlTvdYK+ItvKbR8z7zSKb6zGsLZ3Sd4Bzq93zWz4Ej/P9hlB3LO6Lv70N1396x
	L1z7MvhcN9qwNsuFVwVelH7lY+6DZy1njrS6K7T7XcOtE9A8uj6Uy90hQdROtdmu+aMh5qB3nli
	x5cj/19OX9inQIvECVfnFWItHJsh+7QzDg0W8G/O0hF2fwosLmfqER6Ce0fbsTCNQNZgQESqlTp
	AnyPXE3DROfgaYLl7EsLL0TxZWG+9qmEdHflGt0O1R0gt7y2Ux1CJCimvx2Z/xyCxqsruuO7jP6
	g9nqsvg6/ZuwfzZqZSHPamfr58Ov5aqSyp6X+M4EgQNSQreP3tfrIl3VNWiPJbXFbr8ltWaIWOw
	BFzYxGppzXNN36h/4CGfPe9sCHlqwpxBMVCxFb+4StKu9pkPc66c4HLEF8AnCLkkZbl31zJnQzA
	=
X-Received: by 2002:a05:600c:3ac5:b0:4bb:647d:dabe with SMTP id 5b1f17b1804b1-4bbeb6fc0e2mr155501855e9.3.1796570332273;
        Sun, 06 Dec 2026 07:18:52 -0800 (PST)
Received: from ?IPV6:2a0d:e487:419d:c934:db1f:58a0:980:8f76? ([2a0d:e487:419d:c934:db1f:58a0:980:8f76])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm214535095e9.11.2026.12.06.07.18.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 07:18:51 -0800 (PST)
Message-ID: <e841aa9a-2deb-4904-9bbb-2eadf8636881@gmail.com>
Date: Sun, 6 Dec 2026 16:18:48 +0100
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
Subject: Re: [libc-coord] [PATCH v9 06/14] futex: Use the multi-robust list
 infrastructure for current syscalls
To: libc-coord@lists.openwall.com, =?UTF-8?Q?Andr=C3=A9_Almeida?=
 <andrealmeid@igalia.com>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Darren Hart <dvhart@infradead.org>,
 Davidlohr Bueso <dave@stgolabs.net>, Arnd Bergmann <arnd@arndb.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>,
 Florian Weimer <fweimer@redhat.com>, Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-dev@igalia.com
References: <20261204-tonyk-robust_futex-v9-0-743d68d488b5@igalia.com>
 <20261204-tonyk-robust_futex-v9-6-743d68d488b5@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261204-tonyk-robust_futex-v9-6-743d68d488b5@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/4/26 5:15 PM, André Almeida wrote:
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
>   include/linux/futex.h       |  4 ----
>   include/linux/futex_types.h |  4 ----
>   kernel/futex/core.c         | 58 +++++++++++++++++++++++++++++++--------------
>   kernel/futex/syscalls.c     | 24 +++++++++++++++----
>   4 files changed, 59 insertions(+), 31 deletions(-)
> 
> diff --git a/include/linux/futex.h b/include/linux/futex.h
> index 0da95f94cfe9..75a83f262d1c 100644
> --- a/include/linux/futex.h
> +++ b/include/linux/futex.h
> @@ -72,10 +72,6 @@ static inline void futex_init_task(struct task_struct *tsk)
>   	INIT_LIST_HEAD(&tsk->futex.pi_state_list);
>   	tsk->futex.state = FUTEX_STATE_OK;
>   	mutex_init(&tsk->futex.exit_mutex);
> -	tsk->futex.robust_list = NULL;
> -#ifdef CONFIG_COMPAT
> -	tsk->futex.robust_list32 = NULL;
> -#endif
>   	tsk->futex.robust_lists = NULL;
>   }
>   
> diff --git a/include/linux/futex_types.h b/include/linux/futex_types.h
> index 20123110c80d..a2b4ec0cb125 100644
> --- a/include/linux/futex_types.h
> +++ b/include/linux/futex_types.h
> @@ -21,10 +21,6 @@ struct robust_list_head;
>    * @state:		Futex handling state to handle exit races correctly
>    */
>   struct futex_sched_data {
> -	struct robust_list_head __user		*robust_list;
> -#ifdef CONFIG_COMPAT
> -	struct robust_list_head32 __user *robust_list32;
> -#endif
>   	uintptr_t				*robust_lists;
>   	struct list_head			pi_state_list;
>   	struct futex_pi_state			*pi_state_cache;
> diff --git a/kernel/futex/core.c b/kernel/futex/core.c
> index d15906f3c80c..a0a391330408 100644
> --- a/kernel/futex/core.c
> +++ b/kernel/futex/core.c
> @@ -1223,7 +1223,8 @@ static void exit_robust_list(struct task_struct *curr,
>   
>   static bool robust_list_clear_pending(unsigned long __user *pop)
>   {
> -	struct robust_list_head __user *head = current->futex.robust_list;
> +	uintptr_t *rl = current->futex.robust_lists;
> +	unsigned int i;
>   
>   	if (!put_user(0UL, pop))
>   		return true;
> @@ -1237,8 +1238,24 @@ static bool robust_list_clear_pending(unsigned long __user *pop)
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
> +			continue;
> +
> +		head = (struct robust_list_head __user *)
> +		       (rl[i] & FUTEX_ROBUST_LIST2_ENTRY_MASK);
> +
> +		if (pop == (unsigned long __user *)&head->list_op_pending) {
> +			rl[i] = (uintptr_t) NULL;
> +			break;
> +		}
> +	}
> +
>   	return false;
>   }
>   
> @@ -1342,14 +1359,31 @@ static void exit_robust_list32(struct task_struct *curr,
>   
>   static bool robust_list_clear_pending32(u32 __user *pop)
>   {
> -	struct robust_list_head32 __user *head = current->futex.robust_list32;
> +	uintptr_t *rl = current->futex.robust_lists;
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
> +			continue;
> +
> +		head = (struct robust_list_head32 __user *)
> +		       (rl[i] & FUTEX_ROBUST_LIST2_ENTRY_MASK);
> +
> +		if (pop == (unsigned __user *)&head->list_op_pending) {
> +			rl[i] = (uintptr_t) NULL;
> +			break;
> +		}
> +	}
> +
>   	return false;
>   }
>   #else
> @@ -1514,18 +1548,6 @@ static void futex_cleanup(struct task_struct *tsk)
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
> index 4a45bace75fc..8e7aec8fe03b 100644
> --- a/kernel/futex/syscalls.c
> +++ b/kernel/futex/syscalls.c
> @@ -27,21 +27,31 @@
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
> +
> +	rl[FUTEX_ROBUST_LIST2_NATIVE_IDX] = (uintptr_t)head;
>   	return 0;
>   }
>   
>   static inline void __user *futex_task_robust_list(struct task_struct *p, bool compat)
>   {
> +	uintptr_t *rl = p->futex.robust_lists;
> +
> +	if (!rl)
> +		return NULL;
> +
>   #ifdef CONFIG_COMPAT
>   	if (compat)
> -		return p->futex.robust_list32;
> +		return (void __user *)rl[FUTEX_ROBUST_LIST2_COMPAT_IDX];
>   #endif
> -	return p->futex.robust_list;
> +	return (void __user *)rl[FUTEX_ROBUST_LIST2_NATIVE_IDX];
>   }
>   
>   static void __user *futex_get_robust_list_common(int pid, bool compat)
> @@ -76,7 +86,7 @@ static void __user *futex_get_robust_list_common(int pid, bool compat)
>   	up_read(&p->signal->exec_update_lock);
>   	put_task_struct(p);
>   
> -	return head;
> +	return (void __user *)((uintptr_t) head & FUTEX_ROBUST_LIST2_ENTRY_MASK);
>   
>   err_unlock:
>   	up_read(&p->signal->exec_update_lock);
> @@ -481,11 +491,15 @@ SYSCALL_DEFINE4(futex_requeue,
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
> +	rl[FUTEX_ROBUST_LIST2_COMPAT_IDX] = (uintptr_t)head | FUTEX_ROBUST_LIST2_ENTRY_32BIT;
>   	return 0;
>   }
>   
> 

Can't this UAF?

As in:
- Reader holds exec_update_lock plus task ref
- Does rl = p->futex.robust_lists; if (!rl) ...; then references rl[i]
- In the meantime, the target task does exit/exec and goes to
   futex_cleanup() (exit never takes exec_update_lock, and exec cleans up
   in exec_mmap before down_write)
- Reader now dereferences rl[i] simultaneously to a kfree(rl)
   (exit_robust_lists in patch 5) -> 8-byte heap info leak to userspace

Patch 5 says robust_lists is always empty, which, sure, at that point, 
but this patch populates it :)
(patch 9 makes futex_task_robust_list take an index but the 
load-then-deref pattern stays the same)
