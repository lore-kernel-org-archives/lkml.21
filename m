Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=61.135.153.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714796;
	b=rlRlMgfkDZNJQ/5HVWtGnR/c6La/BVsrCUEQ9V1HBSDOjkqnPwKItt1xxcdtrHfBpLe9
	 FnAiDp0IpRFzMIaWD4m6oo6Pi84+YE9P1uTf0ESr/qJ4dNCXQjJTqhruWifcMja2MTyBB
	 VfwxC6mE4DeBqXDc82+0BmfMHFrRp6h5HuW9xqb2k8KlUB07BwjOjeZZFbanW0CVek0vb
	 ebQZKZeQ+pl34hd9KXWiqwQQl3HHuBAeSR4Xaq+qSjqEs7bonsNEw5QiBtqhY4ZSHds8d
	 ZCJJFjFHgUcPLvlopVPId0eFaP7L3BSqn8seOoo7yJTrHZonDHgZZQKDewdyFXNQO+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714796;
	h=DMARC-Filter:DKIM-Signature:X-SMAIL-HELO:Received:X-Sender:X-Auth-ID:
	 X-SMAIL-MID:X-SMAIL-UIID:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x4YqQdBPEXpN+Sp1wmLBI29pnYRXr0PhQFPoalS/gvI=;
	b=5Q0Y2FFHSVvoKpknEunwkPi4wBB1DEoE9NIh/b0Mvfu9s+Asc3bBqwgbvCOw1CA9eLQy
	 uYZFcBF2rhWCLupCR10eEUxiKHmutmYWeS81UYK5B3EdcW4rJJJ14nRIRHt58KDsr8+QH
	 kXl4EKyKzt9X16Ja/5CXUGhOXl91DdHMK/RAVCXLDXhfSyHlx09xYxh0cFMUwKGoFRFUt
	 RVSngOlHtFOuZoSPMXUuH4g9e9HVy+1MJ+j7qCLLBI9KcmHabCqMIQtmQjGeB/1pm6smH
	 BgN1ytcvOIFpEmvC92UfnxaZd58Wx4nOhuoIQGVsQdfsoaIoSOGFwSHk81dIXRxgqlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sina.com;
	spf=pass smtp.mailfrom=sina.com;
	dkim=pass header.d=sina.com header.i=@sina.com header.a=rsa-sha256 header.s=201208 header.b=etk95GL9;
	arc=none smtp.remote-ip=61.135.153.170
Received: from smtp153-170.sina.com.cn (smtp153-170.sina.com.cn [61.135.153.170])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B0C606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sina.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sina.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=sina.com header.i=@sina.com header.a=rsa-sha256 header.s=201208 header.b=etk95GL9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sina.com; s=201208; t=1796714791;
	bh=x4YqQdBPEXpN+Sp1wmLBI29pnYRXr0PhQFPoalS/gvI=;
	h=From:Subject:Date:Message-ID;
	b=etk95GL94RGH+xAdY2X/zAf+FiOgut6AoOvYBsKw+ubCvcgZqOJikPhvZaiazn1Vl
	 z3HsXJCMDbHWjZd9TBcA9eTH+B56nBtF9LG+vB+bbTUc5ioDUPyxhGppFZpynsIx8X
	 dfxg+0CLMNgk8ntreendeDKZ/pzMSXdu75R2ZFko=
X-SMAIL-HELO: localhost.localdomain
Received: from unknown (HELO localhost.localdomain)([114.246.238.244])
	by sina.com (10.54.253.34) with ESMTP
	id 6B17B119000038BF; Tue, 8 Dec 2026 15:26:20 +0800 (CST)
X-Sender: hdanton@sina.com
X-Auth-ID: hdanton@sina.com
Authentication-Results: sina.com;
	 spf=none smtp.mailfrom=hdanton@sina.com;
	 dkim=none header.i=none;
	 dmarc=none action=none header.from=hdanton@sina.com
X-SMAIL-MID: 8643206292066
X-SMAIL-UIID: 5342AB43346E474FB6BF33808378A1F3-20261208-152620-1
From: Hillf Danton <hdanton@sina.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Waiman Long <longman@redhat.com>,
	linux-kernel@vger.kernel.org,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH v2] locking/rwsem: don't let readers retain the lock past a queued writer
Date: Tue,  8 Dec 2026 15:26:07 +0800
Message-ID: <20261208072610.574-1-hdanton@sina.com>
In-Reply-To: <20261126-rwsem-dont-steal-from-queued-writer-v2-1-9772914de49e@kernel.org>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 26 Nov 2026 22:14:43 +0000 "Lorenzo Stoakes (ARM)" wrote:
> @@ -1018,47 +1020,55 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
>  {
>  	long adjustment = -RWSEM_READER_BIAS;
>  	long rcnt = (count >> RWSEM_READER_SHIFT);
> +	bool reader_owned = atomic_long_read(&sem->owner) & RWSEM_READER_OWNED;
>  	struct rwsem_waiter waiter, *first;
>  	DEFINE_WAKE_Q(wake_q);
>  
> -	/*
> -	 * To prevent a constant stream of readers from starving a sleeping
> -	 * writer, don't attempt optimistic lock stealing if the lock is
> -	 * very likely owned by readers.
> -	 */
> -	if ((atomic_long_read(&sem->owner) & RWSEM_READER_OWNED) &&
> -	    (rcnt > 1) && !(count & RWSEM_WRITER_LOCKED))
> -		goto queue;
> -
>  	/*
>  	 * Reader optimistic lock stealing.
>  	 */
>  	if (!(count & (RWSEM_WRITER_LOCKED | RWSEM_FLAG_HANDOFF))) {
> -		rwsem_set_reader_owned(sem);
> -		lockevent_inc(rwsem_rlock_steal);
> -
>  		/*
> -		 * Wake up other readers in the wait queue if it is
> -		 * the first reader.
> +		 * To prevent a constant stream of readers from starving a
> +		 * sleeping writer, don't attempt optimistic lock stealing if
> +		 * the lock is very likely owned by readers.
>  		 */
> +		if (reader_owned && rcnt > 1)
> +			goto queue;
> +
>  		if ((rcnt == 1) && (count & RWSEM_FLAG_WAITERS)) {
>  			raw_spin_lock_irq(&sem->wait_lock);
> -			if (sem->first_waiter)
> +			first = sem->first_waiter;
> +			/*
> +			 * If a reader last held this lock, let a queued writer
> +			 * take precedence to avoid writer starvation.
> +			 */
> +			if (reader_owned && first &&
> +			    first->type == RWSEM_WAITING_FOR_WRITE)
> +				goto queue_locked;

Looks like a bug added -- read waiter keeps sleeping with a read lock owner?

> +			rwsem_set_reader_owned(sem);
> +			/* If first reader, wake other readers in queue. */
> +			if (first)
>  				rwsem_mark_wake(sem, RWSEM_WAKE_READ_OWNED,
>  						&wake_q);
>  			raw_spin_unlock_irq(&sem->wait_lock);
>  			wake_up_q(&wake_q);
> +		} else {
> +			rwsem_set_reader_owned(sem);
>  		}
> +
> +		lockevent_inc(rwsem_rlock_steal);
>  		return sem;
>  	}
>  
>  queue:
> +	raw_spin_lock_irq(&sem->wait_lock);
> +queue_locked:
>  	waiter.task = current;
>  	waiter.type = RWSEM_WAITING_FOR_READ;
>  	waiter.timeout = jiffies + RWSEM_WAIT_TIMEOUT;
>  	waiter.handoff_set = false;
>  
> -	raw_spin_lock_irq(&sem->wait_lock);
>  	first = sem->first_waiter;
>  	if (!first) {
>  		/*
> 
> ---
