Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798062330;
	b=nJwlzjGqE8rwp5HQhKKyoefeBJuNU1umt3xIX4HXwVPMlx9UcPaHeM9O6lYLSQZmzYwo
	 SNG4nodyBl4qLUCdzmWIaNZiZELl47gI/Jx1nJpmTtK05oQjBxxgyel5n49j0y2i8n4YE
	 dnLTGhyaNxq4Eb6hi7d8w7To4QLOHgZIZfdYdhC0cNcjCgWNyQvEkIZWGgsGMWb1nakuC
	 7tABSan7vbohfxFPVbCxQLOVRhb7dRcA7OMioqWggBqZy9LYc4clNmzzLR6UELULm8ysg
	 jg3v2fNxVso9tQzk6SxsythrB3pTxZoowjZTzfU8zOct2JfgXNMRjshxeG8qPVLMLRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798062330;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Pi9dNV2h55IRzk1HTAxAad4/hftbp+oF0MWWUGE+Sg8=;
	b=caHfvml0wyNf/JxM7hNbU/GB5zD2xzd9Vui9cbiW/rq0x/H9A+a2247EIvPWQliTaC4S
	 13+tAnyi9tGeD0XKATR24fpSzuikBwwXaEBLNqsbm8uwcGuTLeCm4QeK8UtnahxeKYxq5
	 eGVL4gMB+U3y5t7m0IgCCQIhNicPufL3wXo0Cvr2q9K26ZHosE4n3ajGtZxHoX4WJqupI
	 8ds7bY+PZcOoApMMqv9r9UZrLLx7Tb9vLtaU33yaH2brK0HxP/XSIoi1BPTPsY5K64hUI
	 1/Zx1US0WNhsmQGf/M7llQF6s3zc6b/H1biPP9LgOFFVymIBA6c55mqA43L9jf32f6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="H8/kPnOd";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T8Y5+QIn;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6537E606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6537E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H8/kPnOd;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T8Y5+QIn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798062328;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Pi9dNV2h55IRzk1HTAxAad4/hftbp+oF0MWWUGE+Sg8=;
	b=H8/kPnOdNc9kT1sweWX98Vwqtv0uJlKXYAb3IS6ygT9GoVobrkly00wWeg4RJaPfIXVa+U
	6qupJPXxqbiI9/oIgx7fOmI453HxOuMqwK4UfDa2HQ4vgHxlOXGR7OhbMXQcYVGQK0+yY7
	b0Qgil1THPwXMTlWU2+Obom16Wrblio=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-659-hRek05zUPa-CFKM8ljM-dg-1; Wed, 23 Dec 2026 21:45:26 +0000
X-MC-Unique: hRek05zUPa-CFKM8ljM-dg-1
X-Mimecast-MFC-AGG-ID: hRek05zUPa-CFKM8ljM-dg_1798062325
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e09c4d687so335091685a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798062325; x=1798667125; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pi9dNV2h55IRzk1HTAxAad4/hftbp+oF0MWWUGE+Sg8=;
        b=T8Y5+QInOhFK3YDjeFmFYDZPJVC8YMXT03VDqkDfKhRlPGsro0BAVnUgEEp6lhjRXs
         ZaBDJQ2cumcco/wTlaIKyqc1CvgbywRy2AG3/ueuSF4DSXcsI3vcJM/kg7S+s4bXcx7d
         iPCh/YXuQvZ4JAgxyEWx8LE47pFxDsQIs+uS/05FlfjCmy40EHKZP5JX0ibd+tCGqXwH
         EylR/v2ldiLAydCm1vDZVFXxzSUO1v2iNIFGfaAsUWiIFChHV5dxH3rDeBYBzRi+/2R1
         GzEZ8FOaG9Wv5RRgvzgeBnRwicRS06cDn2wAd1EOx+mRAZj40xHyfTFBdd84XpVToFSP
         aR3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798062325; x=1798667125;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pi9dNV2h55IRzk1HTAxAad4/hftbp+oF0MWWUGE+Sg8=;
        b=YIfW48IGZto/WyFdw694OYMwVP1Jl/k+mdABYBYLj4qU4VGzTwemilb9e0l59WLHqE
         77fDKXlm1E2CzLRRZrrvH4Iis5uKAykX0DRhFH6U2I6eJLUkmcM5cjtwNDOccXCCW7Ys
         vha6UDYWormQUzcbijrmdurtT1YZEDrwSdgSmL8HcWFxgk2nGB//p4XfOAM6k+uRLk5N
         MJdFWgF7LKLBRvelOMd4FiwuUkJ1bmUiKuZRgwqOqR2z0PbH28gu33i2z9J5bA9qRCpp
         7kG9mcW7eWNW3zciZoMq5R5ZUL+xpKY0zKVL1HY0PYT3WtoWulQmZLxUFugxMgVc3HID
         A2Qw==
X-Gm-Message-State: AB4q+uEN0VNFyT9czSyZhWPwM9hjVpvYaaK1Mydb7RP+oTMthGdIUlZM
	rxHoV4qcKyd+xWuznJUACKMrtwC2IEWc3VHWpt28CIlMNGHNtEPbKva8FGacp0p1GRYQFmbo9qq
	MuK8M7XvZcFRsc+OEurW48cMc398SfHEjYNz+2nIDdwjYK8fcIUDFC8WGkYVlk4ws0A==
X-Gm-Gg: AZFdTZcEPOEwOaEPnh7MIDKgd3TXtrI8ABx/R2szsLPtQestnNMU8a8ZYdcgSRUUnEv
	CylEAre8uBwcwos5H5Xj6yT1CnK/BOlSh2aQI5UMpFLerP6xbc/Q8hFRki/jehdrD8eIZODVp1L
	ES56U6M+OomevWI6GqOzQrryC2ZKraAB46aEsIsKG5Alx6yo0Dpe8w4lsPkk7v8BWUx/PmR1ntj
	p0pFbLr5o/+bu0HmECygBXaTNbfdtdLx2uo5GTO2rInNNY1TzHl3s5CU/OY74wGlgHlmcbRJjnu
	8AxS0aHJC48+h2mGIQNuGF6Gac5SZLuJc3rANuO0WBZzl+VvKl+cdkDcD476T2KslqRHAqMcCPI
	kI36URTKEohj9JzgtB/7Rbi/YYz9D3BVQCi/dPK42Ef1IVDnaMJlneO4=
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr1330011885a.61.1798062325221;
        Wed, 23 Dec 2026 13:45:25 -0800 (PST)
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr1330006285a.61.1798062324551;
        Wed, 23 Dec 2026 13:45:24 -0800 (PST)
Received: from localhost ([142.188.212.246])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34be93sm1136766385a.2.2026.12.23.13.45.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:45:24 -0800 (PST)
Date: Wed, 23 Dec 2026 16:45:23 -0500
From: Peter Xu <peterx@redhat.com>
To: Lai Jiangshan <jiangshanlai@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-doc@vger.kernel.org, Andrea Arcangeli <aarcange@redhat.com>
Subject: Re: [PATCH 2/2] userfaultfd: keep unread faults on a separate list
Message-ID: <ayxA88_sfQibLBTy@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261207151400.91251-1-jiangshanlai@gmail.com>
 <20261207151400.91251-3-jiangshanlai@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207151400.91251-3-jiangshanlai@gmail.com>

On Mon, Dec 07, 2026 at 11:14:00PM +0800, Lai Jiangshan wrote:
> From: Lai Jiangshan <jiangshan.ljs@antgroup.com>
> 
> Reading a fault moves its wait entry between two queues. A concurrent
> waker can see both queues empty during that move, so it needs a
> sequence counter to retry the lockless check.
> 
> Keep each fault on one wait queue until it is woken or withdrawn. Give
> the stack waiter a second list entry for unread faults, protected by
> the same lock. Insert faults at the head of the unread list and read
> from its tail to preserve FIFO delivery. A read now removes only the
> unread entry, so range wakeups can check a single queue and refile_seq
> can go away.
> 
> Unlink the unread entry before publishing removal of the wait entry
> with list_del_init_careful(). The faulting task can then use
> list_empty_careful() to tell when it can release its stack waiter.
> 
> Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>

I didn't see anything wrong, and it looks like a good cleanup to me, feel
free to take:

Reviewed-by: Peter Xu <peterx@redhat.com>

I also cced Andrea in case he has things to say.  Only one nitpick below,

> ---
>  Documentation/admin-guide/mm/userfaultfd.rst |   2 +-
>  include/linux/userfaultfd_k.h                |  14 +-
>  mm/userfaultfd.c                             | 243 ++++---------------
>  3 files changed, 52 insertions(+), 207 deletions(-)
> 
> diff --git a/Documentation/admin-guide/mm/userfaultfd.rst b/Documentation/admin-guide/mm/userfaultfd.rst
> index 783d969f0e28..a3bf14f1b2ec 100644
> --- a/Documentation/admin-guide/mm/userfaultfd.rst
> +++ b/Documentation/admin-guide/mm/userfaultfd.rst
> @@ -532,7 +532,7 @@ never traps on its own ::
>                        off, len);
>              /*
>               * Wake any vCPU blocked on the RWP fault for this range:
> -             * fallocate() does not iterate ctx->fault_pending_wqh.
> +             * fallocate() does not wake userfaultfd waiters.
>               */
>              ioctl(uffd, UFFDIO_WAKE, &(struct uffdio_range){
>                  .start = (uintptr_t)guest_mem + off, .len = len });
> diff --git a/include/linux/userfaultfd_k.h b/include/linux/userfaultfd_k.h
> index 5768a3902c7c..5ecb3dc981d2 100644
> --- a/include/linux/userfaultfd_k.h
> +++ b/include/linux/userfaultfd_k.h
> @@ -36,13 +36,9 @@
>  #define UFFD_SHARED_FCNTL_FLAGS (O_CLOEXEC | O_NONBLOCK)
>  
>  /*
> - * Start with fault_pending_wqh and fault_wqh so they're more likely
> - * to be in the same cacheline.
> - *
>   * Locking order:
>   *	fd_wqh.lock
> - *		fault_pending_wqh.lock
> - *			fault_wqh.lock
> + *		fault_wqh.lock
>   *		event_wqh.lock
>   *
>   * To avoid deadlocks, IRQs must be disabled when taking any of the above locks,
> @@ -50,16 +46,14 @@
>   * also taken in IRQ context.
>   */
>  struct userfaultfd_ctx {
> -	/* waitqueue head for the pending (i.e. not read) userfaults */
> -	wait_queue_head_t fault_pending_wqh;
> -	/* waitqueue head for the userfaults */
> +	/* All waiting faults, including those already read by userspace. */
>  	wait_queue_head_t fault_wqh;
> +	/* Unread faults, newest first, protected by fault_wqh.lock. */
> +	struct list_head pending;
>  	/* waitqueue head for the pseudo fd to wakeup poll/read */
>  	wait_queue_head_t fd_wqh;
>  	/* waitqueue head for events */
>  	wait_queue_head_t event_wqh;
> -	/* a refile sequence protected by fault_pending_wqh lock */
> -	seqcount_spinlock_t refile_seq;
>  	/* pseudo fd refcounting */
>  	refcount_t refcount;
>  	/* userfaultfd syscall flags */
> diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
> index 086eb9f75481..e0466f94c1b7 100644
> --- a/mm/userfaultfd.c
> +++ b/mm/userfaultfd.c
> @@ -2434,6 +2434,7 @@ struct userfaultfd_unmap_ctx {
>  struct userfaultfd_wait_queue {
>  	struct uffd_msg msg;
>  	wait_queue_entry_t wq;
> +	struct list_head pending;
>  	struct userfaultfd_ctx *ctx;
>  };
>  
> @@ -2485,6 +2486,15 @@ bool userfaultfd_wp_unpopulated(struct vm_area_struct *vma)
>  	return userfaultfd_features(ctx) & UFFD_FEATURE_WP_UNPOPULATED;
>  }
>  
> +static void userfaultfd_remove_fault(struct userfaultfd_wait_queue *uwq)
> +{
> +	lockdep_assert_held(&uwq->ctx->fault_wqh.lock);
> +	/* read() may already have removed the pending entry. */
> +	list_del_init(&uwq->pending);
> +	/* Publish removal of both entries before the faulting task returns. */
> +	list_del_init_careful(&uwq->wq.entry);
> +}
> +
>  static int userfaultfd_wake_function(wait_queue_entry_t *wq, unsigned mode,
>  				     int wake_flags, void *key)
>  {
> @@ -2502,20 +2512,8 @@ static int userfaultfd_wake_function(wait_queue_entry_t *wq, unsigned mode,
>  		    start + len <= uwq->msg.arg.pagefault.address))
>  		goto out;
>  	ret = wake_up_state(wq->private, mode);
> -	if (ret) {
> -		/*
> -		 * Wake only once, autoremove behavior.
> -		 *
> -		 * After the effect of list_del_init is visible to the other
> -		 * CPUs, the waitqueue may disappear from under us, see the
> -		 * !list_empty_careful() in handle_userfault().
> -		 *
> -		 * try_to_wake_up() has an implicit smp_mb(), and the
> -		 * wq->private is read before calling the extern function
> -		 * "wake_up_state" (which in turns calls try_to_wake_up).
> -		 */
> -		list_del_init(&wq->entry);
> -	}
> +	if (ret)
> +		userfaultfd_remove_fault(uwq);
>  out:
>  	return ret;
>  }
> @@ -2541,10 +2539,9 @@ static void userfaultfd_ctx_get(struct userfaultfd_ctx *ctx)
>  static void userfaultfd_ctx_put(struct userfaultfd_ctx *ctx)
>  {
>  	if (refcount_dec_and_test(&ctx->refcount)) {
> -		VM_WARN_ON_ONCE(spin_is_locked(&ctx->fault_pending_wqh.lock));
> -		VM_WARN_ON_ONCE(waitqueue_active(&ctx->fault_pending_wqh));
>  		VM_WARN_ON_ONCE(spin_is_locked(&ctx->fault_wqh.lock));
>  		VM_WARN_ON_ONCE(waitqueue_active(&ctx->fault_wqh));
> +		VM_WARN_ON_ONCE(!list_empty(&ctx->pending));
>  		VM_WARN_ON_ONCE(spin_is_locked(&ctx->event_wqh.lock));
>  		VM_WARN_ON_ONCE(waitqueue_active(&ctx->event_wqh));
>  		VM_WARN_ON_ONCE(spin_is_locked(&ctx->fd_wqh.lock));
> @@ -2668,7 +2665,7 @@ static inline bool userfaultfd_huge_must_wait(struct userfaultfd_ctx *ctx,
>  
>  /*
>   * Verify the pagetables are still not ok after having registered into
> - * the fault_pending_wqh to avoid userland having to UFFDIO_WAKE any
> + * the fault_wqh to avoid userland having to UFFDIO_WAKE any
>   * userfault that has already been resolved, if userfaultfd_read_iter and
>   * UFFDIO_COPY|ZEROPAGE are being run simultaneously on two different
>   * threads.
> @@ -2910,19 +2907,16 @@ vm_fault_t handle_userfault(struct vm_fault *vmf, unsigned long reason)
>  	if (vma_is_hugetlb(vma))
>  		hugetlb_vma_lock_read(vma);
>  
> -	spin_lock_irq(&ctx->fault_pending_wqh.lock);
> +	spin_lock_irq(&ctx->fault_wqh.lock);
> +	__add_wait_queue(&ctx->fault_wqh, &uwq.wq);
> +	list_add(&uwq.pending, &ctx->pending);
>  	/*
> -	 * After the __add_wait_queue the uwq is visible to userland
> -	 * through poll/read().
> -	 */
> -	__add_wait_queue(&ctx->fault_pending_wqh, &uwq.wq);
> -	/*
> -	 * The smp_mb() after __set_current_state prevents the reads
> -	 * following the spin_unlock to happen before the list_add in
> -	 * __add_wait_queue.
> +	 * Order queue insertion before rechecking the page tables.
> +	 * In wake_userfault(), wq_has_sleeper() orders the page table update
> +	 * before the queue check.
>  	 */
>  	set_current_state(blocking_state);
> -	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
> +	spin_unlock_irq(&ctx->fault_wqh.lock);
>  
>  	if (vma_is_hugetlb(vma)) {
>  		must_wait = userfaultfd_huge_must_wait(ctx, vmf, reason);
> @@ -2941,26 +2935,13 @@ vm_fault_t handle_userfault(struct vm_fault *vmf, unsigned long reason)
>  	__set_current_state(TASK_RUNNING);
>  
>  	/*
> -	 * Here we race with the list_del; list_add in
> -	 * userfaultfd_ctx_read(), however because we don't ever run
> -	 * list_del_init() to refile across the two lists, the prev
> -	 * and next pointers will never point to self. list_add also
> -	 * would never let any of the two pointers to point to
> -	 * self. So list_empty_careful won't risk to see both pointers
> -	 * pointing to self at any time during the list refile. The
> -	 * only case where list_del_init() is called is the full
> -	 * removal in the wake function and there we don't re-list_add
> -	 * and it's fine not to block on the spinlock. The uwq on this
> -	 * kernel stack can be released after the list_del_init.
> +	 * Pairs with list_del_init_careful() in userfaultfd_remove_fault().
> +	 * An empty entry means the waker is done accessing our stack waiter.
>  	 */
>  	if (!list_empty_careful(&uwq.wq.entry)) {
> -		spin_lock_irq(&ctx->fault_pending_wqh.lock);
> -		/*
> -		 * No need of list_del_init(), the uwq on the stack
> -		 * will be freed shortly anyway.
> -		 */
> -		list_del(&uwq.wq.entry);
> -		spin_unlock_irq(&ctx->fault_pending_wqh.lock);
> +		spin_lock_irq(&ctx->fault_wqh.lock);
> +		userfaultfd_remove_fault(&uwq);
> +		spin_unlock_irq(&ctx->fault_wqh.lock);
>  	}
>  
>  	/*
> @@ -3323,15 +3304,8 @@ static int userfaultfd_release(struct inode *inode, struct file *file)
>  
>  	userfaultfd_release_all(mm, ctx);
>  
> -	/*
> -	 * After no new page faults can wait on this fault_*wqh, flush
> -	 * the last page faults that may have been already waiting on
> -	 * the fault_*wqh.
> -	 */
> -	spin_lock_irq(&ctx->fault_pending_wqh.lock);
> -	__wake_up_locked_key(&ctx->fault_pending_wqh, TASK_NORMAL, &range);
> -	__wake_up(&ctx->fault_wqh, TASK_NORMAL, 1, &range);
> -	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
> +	/* Wake any remaining faults after detaching the VMAs. */
> +	__wake_up(&ctx->fault_wqh, TASK_NORMAL, 0, &range);
>  
>  	/* Flush pending events that may still wait on event_wqh */
>  	wake_up_all(&ctx->event_wqh);
> @@ -3341,37 +3315,6 @@ static int userfaultfd_release(struct inode *inode, struct file *file)
>  	return 0;
>  }
>  
> -/* fault_pending_wqh.lock must be hold by the caller */
> -static inline struct userfaultfd_wait_queue *find_userfault_in(
> -		wait_queue_head_t *wqh)
> -{
> -	wait_queue_entry_t *wq;
> -	struct userfaultfd_wait_queue *uwq;
> -
> -	lockdep_assert_held(&wqh->lock);
> -
> -	uwq = NULL;
> -	if (!waitqueue_active(wqh))
> -		goto out;
> -	/* walk in reverse to provide FIFO behavior to read userfaults */
> -	wq = list_last_entry(&wqh->head, typeof(*wq), entry);
> -	uwq = container_of(wq, struct userfaultfd_wait_queue, wq);
> -out:
> -	return uwq;
> -}
> -
> -static inline struct userfaultfd_wait_queue *find_userfault(
> -		struct userfaultfd_ctx *ctx)
> -{
> -	return find_userfault_in(&ctx->fault_pending_wqh);
> -}
> -
> -static inline struct userfaultfd_wait_queue *find_userfault_evt(
> -		struct userfaultfd_ctx *ctx)
> -{
> -	return find_userfault_in(&ctx->event_wqh);
> -}
> -
>  static __poll_t userfaultfd_poll(struct file *file, poll_table *wait)
>  {
>  	struct userfaultfd_ctx *ctx = file->private_data;
> @@ -3388,19 +3331,9 @@ static __poll_t userfaultfd_poll(struct file *file, poll_table *wait)
>  	 */
>  	if (unlikely(!(file->f_flags & O_NONBLOCK)))
>  		return EPOLLERR;
> -	/*
> -	 * lockless access to see if there are pending faults
> -	 * __pollwait last action is the add_wait_queue but
> -	 * the spin_unlock would allow the waitqueue_active to
> -	 * pass above the actual list_add inside
> -	 * add_wait_queue critical section. So use a full
> -	 * memory barrier to serialize the list_add write of
> -	 * add_wait_queue() with the waitqueue_active read
> -	 * below.
> -	 */
>  	ret = 0;
> -	smp_mb();

Removal of mb() is implicit and not mentioned, but IMHO worth mention
commit cacd9ae4bf80 ("poll_wait: add mb() to fix theoretical race between
waitqueue_active() and .poll()") in commit log to be clear.

Thanks,

> -	if (waitqueue_active(&ctx->fault_pending_wqh))
> +	/* poll_wait() orders registration before these lockless checks. */
> +	if (!list_empty(&ctx->pending))
>  		ret = EPOLLIN;
>  	else if (waitqueue_active(&ctx->event_wqh))
>  		ret = EPOLLIN;
> @@ -3442,59 +3375,25 @@ static ssize_t userfaultfd_ctx_read(struct userfaultfd_ctx *ctx, int no_wait,
>  	LIST_HEAD(fork_event);
>  	struct userfaultfd_ctx *fork_nctx = NULL;
>  
> -	/* always take the fd_wqh lock before the fault_pending_wqh lock */
> +	/* Always take the fd_wqh lock before the fault_wqh lock. */
>  	spin_lock_irq(&ctx->fd_wqh.lock);
>  	__add_wait_queue(&ctx->fd_wqh, &wait);
>  	for (;;) {
>  		set_current_state(TASK_INTERRUPTIBLE);
> -		spin_lock(&ctx->fault_pending_wqh.lock);
> -		uwq = find_userfault(ctx);
> +		spin_lock(&ctx->fault_wqh.lock);
> +		uwq = list_last_entry_or_null(&ctx->pending, typeof(*uwq), pending);
>  		if (uwq) {
> -			/*
> -			 * Use a seqcount to repeat the lockless check
> -			 * in wake_userfault() to avoid missing
> -			 * wakeups because during the refile both
> -			 * waitqueue could become empty if this is the
> -			 * only userfault.
> -			 */
> -			write_seqcount_begin(&ctx->refile_seq);
> -
> -			/*
> -			 * The fault_pending_wqh.lock prevents the uwq
> -			 * to disappear from under us.
> -			 *
> -			 * Refile this userfault from
> -			 * fault_pending_wqh to fault_wqh, it's not
> -			 * pending anymore after we read it.
> -			 *
> -			 * Use list_del() by hand (as
> -			 * userfaultfd_wake_function also uses
> -			 * list_del_init() by hand) to be sure nobody
> -			 * changes __remove_wait_queue() to use
> -			 * list_del_init() in turn breaking the
> -			 * !list_empty_careful() check in
> -			 * handle_userfault(). The uwq->wq.head list
> -			 * must never be empty at any time during the
> -			 * refile, or the waitqueue could disappear
> -			 * from under us. The "wait_queue_head_t"
> -			 * parameter of __remove_wait_queue() is unused
> -			 * anyway.
> -			 */
> -			list_del(&uwq->wq.entry);
> -			add_wait_queue(&ctx->fault_wqh, &uwq->wq);
> -
> -			write_seqcount_end(&ctx->refile_seq);
> -
> -			/* careful to always initialize msg if ret == 0 */
> +			list_del_init(&uwq->pending);
>  			*msg = uwq->msg;
> -			spin_unlock(&ctx->fault_pending_wqh.lock);
> +			spin_unlock(&ctx->fault_wqh.lock);
>  			ret = 0;
>  			break;
>  		}
> -		spin_unlock(&ctx->fault_pending_wqh.lock);
> +		spin_unlock(&ctx->fault_wqh.lock);
>  
>  		spin_lock(&ctx->event_wqh.lock);
> -		uwq = find_userfault_evt(ctx);
> +		uwq = list_last_entry_or_null(&ctx->event_wqh.head,
> +					      typeof(*uwq), wq.entry);
>  		if (uwq) {
>  			*msg = uwq->msg;
>  
> @@ -3622,48 +3521,11 @@ static ssize_t userfaultfd_read_iter(struct kiocb *iocb, struct iov_iter *to)
>  	}
>  }
>  
> -static void __wake_userfault(struct userfaultfd_ctx *ctx,
> -			     struct userfaultfd_wake_range *range)
> -{
> -	spin_lock_irq(&ctx->fault_pending_wqh.lock);
> -	/* wake all in the range and autoremove */
> -	if (waitqueue_active(&ctx->fault_pending_wqh))
> -		__wake_up_locked_key(&ctx->fault_pending_wqh, TASK_NORMAL,
> -				     range);
> -	if (waitqueue_active(&ctx->fault_wqh))
> -		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 1, range);
> -	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
> -}
> -
>  static __always_inline void wake_userfault(struct userfaultfd_ctx *ctx,
>  					   struct userfaultfd_wake_range *range)
>  {
> -	unsigned seq;
> -	bool need_wakeup;
> -
> -	/*
> -	 * To be sure waitqueue_active() is not reordered by the CPU
> -	 * before the pagetable update, use an explicit SMP memory
> -	 * barrier here. PT lock release or mmap_read_unlock(mm) still
> -	 * have release semantics that can allow the
> -	 * waitqueue_active() to be reordered before the pte update.
> -	 */
> -	smp_mb();
> -
> -	/*
> -	 * Use waitqueue_active because it's very frequent to
> -	 * change the address space atomically even if there are no
> -	 * userfaults yet. So we take the spinlock only when we're
> -	 * sure we've userfaults to wake.
> -	 */
> -	do {
> -		seq = read_seqcount_begin(&ctx->refile_seq);
> -		need_wakeup = waitqueue_active(&ctx->fault_pending_wqh) ||
> -			waitqueue_active(&ctx->fault_wqh);
> -		cond_resched();
> -	} while (read_seqcount_retry(&ctx->refile_seq, seq));
> -	if (need_wakeup)
> -		__wake_userfault(ctx, range);
> +	if (wq_has_sleeper(&ctx->fault_wqh))
> +		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 0, range);
>  }
>  
>  static void wake_userfault_range(struct userfaultfd_ctx *ctx,
> @@ -4396,11 +4258,7 @@ static int userfaultfd_set_mode(struct userfaultfd_ctx *ctx,
>  	if (mode.enable & UFFD_FEATURE_RWP_ASYNC) {
>  		struct userfaultfd_wake_range range = { .len = 0 };
>  
> -		spin_lock_irq(&ctx->fault_pending_wqh.lock);
> -		__wake_up_locked_key(&ctx->fault_pending_wqh, TASK_NORMAL,
> -				     &range);
> -		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 1, &range);
> -		spin_unlock_irq(&ctx->fault_pending_wqh.lock);
> +		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 0, &range);
>  	}
>  
>  	mmput(mm);
> @@ -4726,18 +4584,12 @@ static long userfaultfd_ioctl(struct file *file, unsigned cmd,
>  static void userfaultfd_show_fdinfo(struct seq_file *m, struct file *f)
>  {
>  	struct userfaultfd_ctx *ctx = f->private_data;
> -	wait_queue_entry_t *wq;
> -	unsigned long pending = 0, total = 0;
> +	unsigned long pending, total;
>  
> -	spin_lock_irq(&ctx->fault_pending_wqh.lock);
> -	list_for_each_entry(wq, &ctx->fault_pending_wqh.head, entry) {
> -		pending++;
> -		total++;
> -	}
> -	list_for_each_entry(wq, &ctx->fault_wqh.head, entry) {
> -		total++;
> -	}
> -	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
> +	spin_lock_irq(&ctx->fault_wqh.lock);
> +	pending = list_count_nodes(&ctx->pending);
> +	total = list_count_nodes(&ctx->fault_wqh.head);
> +	spin_unlock_irq(&ctx->fault_wqh.lock);
>  
>  	/*
>  	 * If more protocols will be added, there will be all shown
> @@ -4766,11 +4618,10 @@ static void init_once_userfaultfd_ctx(void *mem)
>  {
>  	struct userfaultfd_ctx *ctx = (struct userfaultfd_ctx *) mem;
>  
> -	init_waitqueue_head(&ctx->fault_pending_wqh);
>  	init_waitqueue_head(&ctx->fault_wqh);
> +	INIT_LIST_HEAD(&ctx->pending);
>  	init_waitqueue_head(&ctx->event_wqh);
>  	init_waitqueue_head(&ctx->fd_wqh);
> -	seqcount_spinlock_init(&ctx->refile_seq, &ctx->fault_pending_wqh.lock);
>  }
>  
>  static int new_userfaultfd(int flags)
> -- 
> 2.39.5 (Apple Git-154)
> 
> 

-- 
Peter Xu
