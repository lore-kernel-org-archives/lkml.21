Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571932;
	b=M8RudsqtjiVB/TUHOerOJPdBtIXfPUizgZ6mrnV/EO9XBA4t0+E6AkzvRB65j3ejvq10
	 M+K1Uyn2IfEWWagKFEJQH66R/pN5NqltKiYUvD9lu/5U2Raqt/D2ethfl0GmV23R8kwI+
	 WqgKwNN2MgMcjxZJUynTR9Yu5fPEI2UKvrbVFH4ZjQY53nKuBfNiqsOEi5f2YPEESYDMi
	 hUm3wi/sMDU7Ma1AJ5c9h+bvx4F/wjw60kjBq0cA1vrBteL69nwwusGr0ZChl5fxFeXGK
	 fmRuzzFDTlZ+COwO/oZ/tJ6vt756h7bpua5sTEOkP7eDGdeNKI5l40itrNL1hms73mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fFcaW9gUqlDtu1c7VFjX6sHDhKI8J9SbqxcGFtaPsE0=;
	b=tRfYMMTn7alaVy1InTceF3Yjkdua7KRhfK3WTyPVE5aehcHj+TYFbSfmN0Ac3raLuYc7
	 mJrqxM0t379UMT+f0Ipx3xyuMpkHXMv+x2rFsAqXe/Z+N36THbzx7eSUjpZoyYBqtjhuz
	 h0BpvtSaf4PbRAe57iwPHKKn8Opze//WVdncZ4RO5QNV/qZCuOHqO/ACBwAn9L+0+rLoD
	 WgRppPJLfCysDHcpBsyWMz/owSNJLvXhCd+VxgcmpWGgAR3cHHHO1bSgZne5nRzu8wbEC
	 u5E0c7IU8TU6C7m01V6i6VjB1pDrU8vA+QbWUw6H+z+wsmQCKM4mDWk3QNWKE1z0N/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m0eaXikS;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69BA606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m0eaXikS
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1602368f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796571930; x=1797176730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFcaW9gUqlDtu1c7VFjX6sHDhKI8J9SbqxcGFtaPsE0=;
        b=m0eaXikSHCniFx8c+rO0g+L7b14ik30y+3mmaZNxq2MoTOx//meeGkBZ0Qfq1+hITv
         8DmAitzDGIDSGETUQPqxzdJhtXJyD5zCmjNTc1UjIeJA9YH3WdJiHYniKGnog2DHCV7E
         dOoxP32nhO6Br1TP38GcKYo7mk0V2uvtbxHUwNlCF4qIE0LblwQwfIawh4zQ+sKfrvO/
         mcS04TpW6x+61LBiBJSvyhnHpSyF1fl8VXQf7rBnpSiiVhElZxdggK+yowhAD0ZdAZu7
         aZov1aXMvgnP++dgzcZQr/iVyWHfGnknNS+xpSb6eYm8T8L5VcxcX6UhHyyTEWssLs0r
         OYLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571930; x=1797176730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFcaW9gUqlDtu1c7VFjX6sHDhKI8J9SbqxcGFtaPsE0=;
        b=D2iWHqDz5FRttebYT+KUT603pyRCFdLJB8k9f9s+sZwuEZ6MlCiK1eOs71UraaxDfm
         X2/a4jsF+xaRRVTj3EtMbOAHN1Lhd1/mb6w9SA38J3HW6HnPF6RNHcIexyARfvWmJxSV
         6EGTAEroxGwowh/U8+jN8iCNOdG4qtsgiH6uwnlVV/f+FPwcNYYu44SCuddl1Xmc/q74
         k9YEig05SlJOzMopcTSClrTr3xAyujWRm5o/xK1s/yuhqCt80Ce199ljyWMr7DAsdIOU
         yJbxtSwZ+qOV1VCmaHpQXJW9S8L/sy5eMnocfA5hz4nKPlP+1toV8HlBs0uzCDW4TcQy
         SxOw==
X-Gm-Message-State: AB4q+uFR2XXrbvjxtoRNr7WxFBEaXmsOATwQPg8NxcImWdBZmRLhyv9d
	oejbF/8Zf/pGnYZMygeDLpZUGQvFqWzKz/yy1XO/l2ugR7mi4NHlF3it
X-Gm-Gg: AZFdTZdcI9QL/ZIky43/ixGN1j0vO/xGU0SBLSctSZ/jRVYuLwMZ3fVD6ltXS4Vt9jg
	G+n9CwkgAXZLueFYdfijE9f0vmjH2a5HcRPGiP9wfaDnlIw8m4EWiD/lUG+M1H2B/M1/IhKzaio
	uUK4f07GJdehISdg5a1oeOoELjV4H9488yQuwjzIH4+Gk79M8nLoc8P6awM524XIUQH6ZfwcpRC
	kZiCzAftUJvuJXnmd2PlTq5YunzZNk7Y6UBtVFfKYzJaeo1REoYSH9GOKRbv5WMrU8Ge1/ILbNO
	c90Y4Jeid77DLAJ4c6JgcKxdUttn2Hbo39fYSiF8MBIdPFa/mqcgMU86OoaXYdPx7xRAM1X8NW8
	ID/j1kl34yWoErE/s/WXso2yBEaN817Wn+gVyXIQqhTngcpqQDmGkW6SdgN6Zpehbs1ii9KfC6O
	+XpXrFGjT+npDwn2Wyjpi1i2QdL5gw6mVXZ+FFXPFklBPxWKnGAEP4lD5AOEUjETzNDV2wbMOm0
	1iQ/MTDE0DU8JxJPZKwpMNY0X32LI2geeyIz2DTpyQJKeL3jvIh6Qg0tKA1DPpHh13XLdE/2ZOE
	ylHsf6RICz1cYgh5JAajh46vRMGlfmVKv2fq5xZJhvymePM2oWnuwQZJ3k1QMfEmxQMzyQjzXjs
	=
X-Received: by 2002:a05:6000:480f:b0:4b7:760c:71ac with SMTP id ffacd0b85a97d-4d1e8612016mr16380104f8f.24.1796571929896;
        Sun, 06 Dec 2026 07:45:29 -0800 (PST)
Received: from ?IPV6:2a0d:e487:419d:c934:db1f:58a0:980:8f76? ([2a0d:e487:419d:c934:db1f:58a0:980:8f76])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm18222113f8f.3.2026.12.06.07.45.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 07:45:29 -0800 (PST)
Message-ID: <e6dc72fd-4ff2-43b8-8c98-f7e1f0d411e1@gmail.com>
Date: Sun, 6 Dec 2026 16:45:27 +0100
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

Doesn't this (and all the other rl[i] accesses too) need 
WRITE_ONCE/READ_ONCE to not be flagged by KCSAN?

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

