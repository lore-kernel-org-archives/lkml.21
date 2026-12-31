Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732274;
	b=2pdyiR+savErO+av7/Q12Nr8MDcWeTd692JoW/SssWVtRHS+VRz7CVnBu26x+Wam1s/o
	 EgJfWmv2aptIsT3TYl+1aRfCtmRx96meHiqAR8sDCcRlS1jrvLrlpWNFXSrnbk0VafnJ/
	 2FTzkNbQEDoJG7ehGJfn7g/tiT+sHqGEqvmpAFB6X1os9lSZaAEbnsdWZrzt1fZv7gJ5Q
	 7TNQg1JfRmsCrTrjsUMx1ntnDDwwte/tfYvwyhyZIV/wIdCPO9gPyvCPY2rpQPakBZHY3
	 ppUnHET9XRuclRHRIT8Be0Aag1x5LFHRJfsktXi/15wX49d+OlH6Hop47tW6DMjuVDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732274;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Scanned-By;
	bh=mLDHUgIbHSqjqniBvIOMm3Y0YwPYdW0lQeu58N6pj0w=;
	b=yZiEGEiX7M4UnyO7kDLdMAePrPj1AbKuYRnJ7/NcHmGc12FU3mLZFZZUBnRB45sUOOai
	 WBHtpHeKtQ4ELo2smayqZdYj6ERKxheZ1xhqMegtNOTkkGzNlaTles7Rm6mCp9FfST2uD
	 kylfdXcAIvRzJfZN/hD+BA4Rbf5aS6qr1XgIboIrTQK5+n3LZ9XIo0/UHw+YZf3dnaE+c
	 qdasCWCmpWyFowRrHZsQMopbo/gqHKAJNaS5eCZfoSFUCTDPzww8j5UZeiwBJYiXnKerW
	 b6bodPswN67bUfgqWkhq9aJ2nHfudiIG9fjxmXX+WyeLl8ru9w45MWVaxP/LCSEu0Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gWlra5Ty;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E6E606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gWlra5Ty
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798732272;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mLDHUgIbHSqjqniBvIOMm3Y0YwPYdW0lQeu58N6pj0w=;
	b=gWlra5TyybDHvktEoc24cb8owSawDDrWgKghSG4s+40ttnWt9CKf2T69JbMl1mNSGHoESl
	i85QKi98DaJiCda4Et91dQGU4/D/4Wxlq6kYNzO1PgdlE/W4A0YBWHY7sOSrpEcq4r5Ym3
	6kfBx4a5TKuxiwEdRtJ2YxthM9X+40M=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-30-jf9s5L5YPxuxkK86tjmquQ-1; Thu,
 31 Dec 2026 15:51:09 +0000
X-MC-Unique: jf9s5L5YPxuxkK86tjmquQ-1
X-Mimecast-MFC-AGG-ID: jf9s5L5YPxuxkK86tjmquQ_1798732267
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4D2FF180066F;
	Thu, 31 Dec 2026 15:51:07 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id BD06C1956086;
	Thu, 31 Dec 2026 15:51:04 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu, 31 Dec 2026 16:51:06 +0100 (CET)
Date: Thu, 31 Dec 2026 16:51:03 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: =?iso-8859-1?Q?Ey=FCp?= Can Akman <eyupcanakman@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian Brauner <brauner@kernel.org>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org, linux-man@vger.kernel.org
Subject: Re: [PATCH v3] signal: don't wake another thread for a signal
 sigtimedwait() takes
Message-ID: <azZ559Vwr9Zm-zhf@redhat.com>
References: <20261231152316.83997-1-eyupcanakman@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261231152316.83997-1-eyupcanakman@gmail.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On 12/31, Eyüp Can Akman wrote:
>
> When a signal wakes do_sigtimedwait(), it restores the blocked mask
> before it dequeues the signal. If the signal is shared,
> __set_task_blocked() finds it still pending and newly blocked, and
> retarget_shared_pending() wakes another thread that doesn't block it.
> That thread finds nothing to dequeue. If it was in sigtimedwait() or
> epoll_wait(), the syscall fails with EINTR.
> 
> Dequeue the signal first, as the code did before commit b182801ab35f
> ("signal: do_sigtimedwait() needs retarget_shared_pending()"). Signals
> that are still pending after that are retargeted as before.
> 
> This is an improvement and not a bugfix. Spurious wakeups are possible
> anyway, so epoll_wait() and other syscalls that don't handle them can
> still falsely return EINTR. Raphael Bauer's test, with two threads in
> sigtimedwait() and one SIGALRM, no longer fails in an arm64 VM. Oleg
> Nesterov's variant, which sends the signal in a loop, still fails within
> a few milliseconds.
> 
> AI assistance: Claude Code (Claude Opus 5.6) found the cause and wrote
> the patch, the tests and this text. I reviewed it.
> 
> Fixes: b182801ab35f ("signal: do_sigtimedwait() needs retarget_shared_pending()")
> Reported-by: Raphael Bauer <raphael.bauer@atsec.com>
> Link: https://lore.kernel.org/lkml/e5bf3143-20f3-4eff-80de-bff8d40ffd93@atsec.com/
> Reviewed-by: Oleg Nesterov <oleg@redhat.com>
> Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>

Thanks again Eyüp!

Oleg.

> --- a/kernel/signal.c
> +++ b/kernel/signal.c
> @@ -3850,9 +3850,13 @@ static int do_sigtimedwait(const sigset_t *which, kernel_siginfo_t *info,
>  		ret = schedule_hrtimeout_range(to, tsk->timer_slack_ns,
>  					       HRTIMER_MODE_REL);
>  		spin_lock_irq(&tsk->sighand->siglock);
> +		/*
> +		 * Dequeue first, or __set_task_blocked() wakes another
> +		 * thread for the signal we are about to take.
> +		 */
> +		sig = dequeue_signal(&mask, info, &type);
>  		__set_task_blocked(tsk, &tsk->real_blocked);
>  		sigemptyset(&tsk->real_blocked);
> -		sig = dequeue_signal(&mask, info, &type);
>  	}

