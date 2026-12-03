Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310837;
	b=EySWDwXfp7P5bWI8FldsBsCDnP1JIKIR4IppasIT9sTnKoCw0XqNlzXDAu4SYsj73df8
	 g+2wx8pu4Jy06a6Dgpw8bARuHiOkk11RnoFhp7C9NJQ9L0KPnZkD6u9zXxRLs8E2lnG1e
	 JI8i5wQTrVu+bzs6NPRQ4uze3vBbqWp7I3Aw3ICMSrr/b+9+CLtJyIKzPG0PEh7QqkDim
	 zXhmH6pRSKv5k252oIWOQymHFL9Zpq+vPbKwJymy8j45CXYEBwra/wWaiIJf2RgCsAnEb
	 HT8rFQQpJ+VUFsp0miyyx6raRQTh9kMmpOwiY02DvFS/9PjPFtVCTqbbELxSdyZhlVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=DLxuzt0HSyXi+xl6G8LgQOw93JiU1smsu0M+bK9EVvQ=;
	b=pdcHogKqES3GPcO/RKIrrKKsBHLgyMkfuihtnMXzvcitwyYPNRyuLSxqz5Y8BicdsnRA
	 PfsTItwQEYG7UpCF5F8XtGYk9HM0ninsy9eJVLKmbA/mlY2KQmzMrBfi5Wxzs3ow7/t3f
	 z0O4nVBMtXo8DMPXqq8A8E+EKzt0C7MjEMZApLeoSxNPLz+vroDIPdA5lp+BVTwr3pTpm
	 GoOiUIV6YsY4UvbuY2grfAFR1oUEYOsYIhbmBjM3xeG00sOeeyCIi0CWJM3GLO5Q6Vj/a
	 p1ipf+Jl5ib1BCZereNnnwzdh/ccX9ZZ5eVvBcwYub8FdTA3iGeHbvbNh7QdmJsSacw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Ycw/J3fR";
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770AC606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 770AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ycw/J3fR
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso191410665ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796310836; x=1796915636; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DLxuzt0HSyXi+xl6G8LgQOw93JiU1smsu0M+bK9EVvQ=;
        b=Ycw/J3fRfxdpEwggVyr2sJubjuntwbqqzrNCMP3ZhPjGM4ynBSZxpCitlwFaJtq6hG
         /5P59in2kwCxXZY+yrLK9IpesQpFte75c/UKEKACsitr2YaMNagir4GpGXm/OABCbrd2
         uULKpj9elAk7DmTG1Ubr7zKZd6MsIUUFzAI6l/nODeLMQyHLYbPW1cljlfYV50SjXlKY
         N1RLNmsth6x8fvt8xby3ifbKp6hVXfIQ8kQuTepIPRv0ELJiU3qwcG6Xrih/P5LyS45q
         SHk+KByMtV/glkC9NoKzWuw2Hn5y0X7KLPLCYddtuDHvsQR6gTeKBITivotkXZbyaWIk
         lIag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310836; x=1796915636;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DLxuzt0HSyXi+xl6G8LgQOw93JiU1smsu0M+bK9EVvQ=;
        b=E049W3X7seWpgoyOSpeEbRENlIP08PnOWPwx5hFT1dGqXXl9eRThhxFnU2/geQMuRf
         pV7MnKgfqWI7JZrvrHcfoFsaJM9+7Av+l1cquYe/hW3hXO+pJxxAMwicIeuZ6H7fGFxi
         S6VTy4nPsyaeJbC14VtsXnvalwKWUgJ2Dpv5PcIzlFmuasYelvq/at2p8Iini4zH84p5
         /YO/5z9VvqqbJWu6MybdpEp0V2QgyXWkf5lwKF+UPHSErSpcIYWrRLq+ZdJnixSXCZ6v
         uZfhEHyJGTsIQI6z+UoGhDyyrx1HaX5YHXciENeY0DARPf2WpNaTmupSYkf/E9aV7vb3
         avog==
X-Forwarded-Encrypted: i=1; AL+hErGKbkZG1IT9duPWcTXXPMyU5CotE5sYqsOPGOqpIl9de9MAXJCV+27fYSCiubTACo3Q3mZdy4fc4AB5O9s=@vger.kernel.org
X-Gm-Message-State: APuU4Z++TbxfL+n8Es//KTe5PsPWT6Ed7nZ61EGsQUfXJVu6sy/3nnYN
	TiSWBZWamOh5HQHpRRFVTpbTvIu1PGIkkI8wygJfCM5u8H3KY2g1k5MshsY0RGoRRgkLHR+58/5
	DVDRwrA==
X-Received: from plse12.prod.google.com ([2002:a17:902:b78c:b0:2f0:3c6e:a74c])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:41c2:b0:2dd:b795:9cb6
 with SMTP id d9443c01a7336-2f03f1cfad8mr479142925ad.21.1796310835461; Thu, 03
 Dec 2026 07:13:55 -0800 (PST)
Date: Thu, 3 Dec 2026 07:13:54 -0800
In-Reply-To: <179629562424.2309.16534864585011503528@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179628948570.2061.8987479680072097733@gmail.com> <179629562424.2309.16534864585011503528@gmail.com>
Message-ID: <axGHMlz7L4FQ_pi9@seanjc-mac.roam.internal>
Subject: Re: [PATCH v2] KVM: x86/xen: defer timer event delivery on PREEMPT_RT
From: Sean Christopherson <seanjc@google.com>
To: Yang Luohan <ylh440104@gmail.com>
Cc: kvm@vger.kernel.org, David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Thu, Dec 03, 2026, Yang Luohan wrote:
> xen_timer_callback() runs from an hrtimer, so it executes with interrupts
> disabled. It calls kvm_xen_set_evtchn_fast(), which acquires gpc->lock with
> read_lock_irqsave(). On PREEMPT_RT rwlock_t is a sleeping lock, and taking
> it in that context reports:
> 
>   BUG: sleeping function called from invalid context at
>        kernel/locking/spinlock_rt.c:248
>   in_atomic(): 1, irqs_disabled(): 1
>   kvm_xen_set_evtchn_fast
>   xen_timer_callback
> 
> The callback already handles -EWOULDBLOCK by recording the pending timer
> and raising KVM_REQ_UNBLOCK, and the delivery is then completed from
> vCPU context by kvm_xen_inject_timer_irqs(). On PREEMPT_RT, skip the
> fast path and let that deferred path run instead of taking a sleeping
> lock from hardirq context.
> 
> Fixes: 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer delivery")
> Signed-off-by: Yang Luohan <ylh440104@gmail.com>
> ---
>  arch/x86/kvm/xen.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
> index 6aa00f7..5440b96 100644
> --- a/arch/x86/kvm/xen.c
> +++ b/arch/x86/kvm/xen.c
> @@ -136,7 +136,11 @@ static enum hrtimer_restart xen_timer_callback(struct hrtimer *timer)
>  	e.port = vcpu->arch.xen.timer_virq;
>  	e.priority = KVM_IRQ_ROUTING_XEN_EVTCHN_PRIO_2LEVEL;
>  
> -	rc = kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
> +	if (IS_ENABLED(CONFIG_PREEMPT_RT) && !preemptible())
> +		rc = -EWOULDBLOCK;
> +	else
> +		rc = kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
> +

This is a long-known issue, and is being addressed by switching away from rwlocks
entirely.

Thanks!

https://lore.kernel.org/all/20261105020104.2507083-9-dwmw2@infradead.org
