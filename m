Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235036;
	b=gNvBj0AY9T1eUd9EVTJtsuEJXDbsCx0LQYsFj/F9sDgrsnh1P4ePA09W05ZAlCH/bcpi
	 7WNHTf5XmDEuRm5nUmv0oj4t/T0v/w8kTW/YPJKvnDRXZ6thvKyJW5Sb+XAHsG0bkNnmw
	 UPvoGWc4ntveguXz4gIQkEpRxq5YvxI8whbwbnNcuR1rPRh4GzhdO2ARyERUuGVjNF7rJ
	 WLZVVU7Sp6kkjQ9mVhRAxUiM5nhKRATW9rZkpQYH1uUe0SDHe/cQjD1rZ8ZUDShktnE99
	 nnkJ4Mj6f3R6m9MovuM3adRyl/gM893BYUr45yomiZALoeapfV8Okc6qAhvjJOWR20g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235036;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=KNdNLRmg0Y4AOh0M8Tk0ZPif/PZm5+0XsiGaOQojIps=;
	b=e7UH96uOl0xoOqOPi7L9dFzk4LKDydr5DhwGBcsgStUHf63KuYKRmBWByA15+CA3O5RD
	 hBtcVyXnr1PjW2JliZNQn4yEKWkbnOCs/2sdeXPyEW4/dApIGZBQl6/hFrH7yAqrkC2i5
	 NiK6g6uZRMDTTtvIxXhlby46DZXkCXyhkNq7acqGJtiJCGuqbaGxC7X5IeJKVvb7BgdoU
	 7/D8LoRpPkrGuZbQKbPsiAxiHMQcBvoWjgU5K6nQ7x6MHGHWTJ4VdHAjq12WPHSbH/XwB
	 NvtZYpmwd5MEIB4ikZFdhs8EZhVMh6qRrSnElzBwdgw1Zgnpw9Cr1I5SI5gNBNAFjyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDDE606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CDDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4943ed99826so2621921fac.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:57:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235034; x=1797839834;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KNdNLRmg0Y4AOh0M8Tk0ZPif/PZm5+0XsiGaOQojIps=;
        b=2o6WFItU+8y125AzE3k+gKOsmqGyehn8jjep4mGVmR1OSjUKqQ9QApMtZ4+l9ZTrge
         j8vQaHFnezLcU9g5zi39pp7h8ioWX6BfZWWk7gAs/NHQukMr7rCUxMWqVifIq3dKMEQ0
         3SXAQ58z1Q3eso3xDL3Bi+bFpDICfyQNmZQLYER+JiC4C9QznvJHa3AW84q4b0ypcZYW
         nZEfxA6lMcou0m2f0JLEbmJkqzRMxAWffgPnund+C4DGV5cdJTeLl/uXajBAi0ywXzL6
         Fp0PIC5e5VO4TRLmneOwEt5mZCLLtI2bJHvR4e7fnX+PESE0qdbk5ed2WKFAwsTnUFQb
         oKlQ==
X-Forwarded-Encrypted: i=1; AL+hErEWhE+tX4FczEHr4n2oOWPGwAnEko07Jw1IJdEr8URsgaYLimxd+mMOEqTNEoLCg0Jv3mAd9lg+NTJf5oA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mh8sAdSoey+7+WLHYVM+lEWvJZYTCaFlTwgTpw/Qdo1ve965r
	tOaFEgm0ZLdgpp8sQfet2og/AJ+r9/4B/h5VZ6OmlrGErznBL0v5x/cQEFkA7kyzp8dptgusWXU
	y0XXAhn9lxNPo/iDAM2Ba9Ps6Lo/SAEg8xn8du36ZjBbPYDqHvALsI+zQoNg=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:f025:b0:715:2787:e1e3 with SMTP id
 006d021491bc7-71c62362894mr5137893eaf.14.1797235034579; Sun, 13 Dec 2026
 23:57:14 -0800 (PST)
Date: Sun, 13 Dec 2026 23:57:14 -0800
In-Reply-To: <20261214075651.33862-1-kartikey406@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1fa15a.c93f39fe.28201d.005d.GAE@google.com>
Subject: Re: [PATCH] KVM: x86/xen: Fix IRQs left disabled in runstate update
 on PREEMPT_RT
From: syzbot <syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com>
To: kartikey406@gmail.com
Cc: kartikey406@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
>
> kvm_xen_update_runstate_guest() takes the GPC locks with a manual
> local_irq_save() + read_trylock() when called from an atomic context,
> but releases them with read_unlock_irqrestore().
>
> On PREEMPT_RT, rwlock_t is a sleeping lock and the _irqsave/_irqrestore
> variants do not touch the IRQ state, so read_unlock_irqrestore() ignores
> @flags. IRQs disabled by local_irq_save() are then never re-enabled and
> the syscall returns to userspace with IRQs off:
>
>   WARNING: syscall 16 left IRQs disabled
>
> Add kvm_xen_gpc_read_unlock(), which releases the lock with
> read_unlock() + local_irq_restore() on the atomic path, matching how it
> was acquired, and keeps read_unlock_irqrestore() on the non-atomic path.
> Use it on all exits that previously called read_unlock_irqrestore().
>
> Reported-by: syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=9163f51a35c2f0823135
> Signed-off-by: Deepanshu Kartikey <kartikey406@gmail.com>
> ---
>  arch/x86/kvm/xen.c | 26 ++++++++++++++++++++------
>  1 file changed, 20 insertions(+), 6 deletions(-)
>
> diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
> index 0e8ca3e4681c..22e2a6c1090e 100644
> --- a/arch/x86/kvm/xen.c
> +++ b/arch/x86/kvm/xen.c
> @@ -49,7 +49,6 @@ static int kvm_xen_shared_info_init(struct kvm *kvm)
>  	read_lock_irq(&gpc->lock);
>  	while (!kvm_gpc_check(gpc, PAGE_SIZE)) {
>  		read_unlock_irq(&gpc->lock);
> -
>  		ret = kvm_gpc_refresh(gpc, PAGE_SIZE);
>  		if (ret)
>  			goto out;
> @@ -317,6 +316,22 @@ static void kvm_xen_stop_timer(struct kvm_vcpu *vcpu)
>  	atomic_set(&vcpu->arch.xen.timer_pending, 0);
>  }
>  
> +static void kvm_xen_gpc_read_unlock(struct gfn_to_pfn_cache *gpc,
> +				    unsigned long flags, bool atomic)
> +{
> +	/*
> +	 * The atomic path took the lock with a manual local_irq_save() +
> +	 * read_trylock(), so it must be released the same way. On PREEMPT_RT
> +	 * read_unlock_irqrestore() ignores @flags and would leave IRQs off.
> +	 */
> +	if (atomic) {
> +		read_unlock(&gpc->lock);
> +		local_irq_restore(flags);
> +	} else {
> +		read_unlock_irqrestore(&gpc->lock, flags);
> +	}
> +}
> +
>  static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
>  {
>  	struct kvm_vcpu_xen *vx = &v->arch.xen;
> @@ -429,8 +444,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
>  		read_lock_irqsave(&gpc1->lock, flags);
>  	}
>  	while (!kvm_gpc_check(gpc1, user_len1)) {
> -		read_unlock_irqrestore(&gpc1->lock, flags);
> -
> +		kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
>  		/* When invoked from kvm_sched_out() we cannot sleep */
>  		if (atomic)
>  			return;
> @@ -466,7 +480,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
>  		lock_set_subclass(&gpc1->lock.dep_map, 1, _THIS_IP_);
>  		if (atomic) {
>  			if (!read_trylock(&gpc2->lock)) {
> -				read_unlock_irqrestore(&gpc1->lock, flags);
> +				kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
>  				return;
>  			}
>  		} else {
> @@ -475,7 +489,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
>  
>  		if (!kvm_gpc_check(gpc2, user_len2)) {
>  			read_unlock(&gpc2->lock);
> -			read_unlock_irqrestore(&gpc1->lock, flags);
> +			kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
>  
>  			/* When invoked from kvm_sched_out() we cannot sleep */
>  			if (atomic)
> @@ -580,7 +594,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
>  	}
>  
>  	kvm_gpc_mark_dirty_in_slot(gpc1);
> -	read_unlock_irqrestore(&gpc1->lock, flags);
> +	kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
>  }
>  
>  void kvm_xen_update_runstate(struct kvm_vcpu *v, int state)
> -- 
> 2.34.1
>
