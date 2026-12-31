Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728955;
	b=KpUNZkkeaJnPtA79l1059TzJgD/+a71lmKZV/NuFeRsU9HLNROkFM2rE0GUPyE4t/VkK
	 AXqQE2iYEaL+I7BGWQ5zd21RDyrJmcrw9cR7ZzqX3F0OFNDlOjFJAzIjuwKdXCNZKdRmH
	 t/9yD0koBIrizwu7jww19QL18Y2R/M6ONhRcyoFBExUFoqmx7GsPwNi7f15GfK/fJ2Sll
	 qxwiY0MegvEza110JUNDdZ3dHXnE+Qfe1f9mxMx5+L0OGXbkB6B8M3wqy3qTsl+c8KFJe
	 O2YPWlfwUroP9lVTtLjIDkysDXV4KQ9TN4Fpe36iDVbcNcuyLzCCbKlZ72Ya2iFHdNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728955;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Scanned-By;
	bh=F9QnVBRMcYX/4B86Fw/o1s/lfYj9f/E2+fd3UyDFh+Q=;
	b=CgZYoVxJHUaAtCDjcnIyqaOQpLP0liOThDe6VKBrrLCOzHhjqF0GHxEdC3z3uxB2I/fC
	 YxmvFwiodige2iSFnihqmaB8fHvbx4iXlLDb86fZ+n3ZzoM6WjUGjJK9Eq8KrJvHE1Pgo
	 FtoCM9AuhSOwI/S1TMgcyc2jVGbvlOdxq5VSxhGfstFJVYKzr9Oa9o3rjg8zr2iAWg59l
	 8E4PEgmIYkXUwKRrs1ZA5ytYUUcWn1l4PKmikYbnUcXgZuLdq57Zy/HMj/wGN3N0v5g3Z
	 bfflRRq+TAL6Jr2V1p4yAJM6AbehcMO7MNnsk/FArHgPZMorZjm0Wf0LwDlh8RTRaAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OoKf9g9m;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45ED5606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45ED5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OoKf9g9m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798728954;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F9QnVBRMcYX/4B86Fw/o1s/lfYj9f/E2+fd3UyDFh+Q=;
	b=OoKf9g9mBx+R/MUcBOoXaYSaw5WOcbVjmD9kP6ppQRlJmjP6QZ7E/1qbjcWgqU993k6vHb
	Nf6SFVNKZy1TeJaxxeUygJjLa0VLTSR2Fbw+lxHJttp8ljB9/LzY58xJQwiu4r/FmciyQc
	ppcFkc4T6umFte5ShJWH499BpMjr1qM=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-507-_C1JV31mOWaxDWiP6E77iw-1; Thu,
 31 Dec 2026 14:55:50 +0000
X-MC-Unique: _C1JV31mOWaxDWiP6E77iw-1
X-Mimecast-MFC-AGG-ID: _C1JV31mOWaxDWiP6E77iw_1798728948
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 75717180054E;
	Thu, 31 Dec 2026 14:55:48 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id F0D491956086;
	Thu, 31 Dec 2026 14:55:45 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu, 31 Dec 2026 15:55:48 +0100 (CET)
Date: Thu, 31 Dec 2026 15:55:44 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: =?iso-8859-1?Q?Ey=FCp?= Can Akman <eyupcanakman@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org, linux-man@vger.kernel.org
Subject: Re: [PATCH v2] signal: don't wake another thread for a signal
 sigtimedwait() takes
Message-ID: <azZs8LzMORWFDc9o@redhat.com>
References: <20261230231401.16316-1-eyupcanakman@gmail.com>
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
In-Reply-To: <20261230231401.16316-1-eyupcanakman@gmail.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On 12/31, Eyüp Can Akman wrote:
>
> When do_sigtimedwait() is woken by a signal, it restores the blocked
> mask before it dequeues the signal. __set_task_blocked() then finds the
> signal still pending and newly blocked, and retarget_shared_pending()
> wakes another thread that doesn't block it. That thread finds nothing
> to dequeue.
>
> If the other thread sleeps in epoll_wait() with the signal unblocked,
> epoll_wait() fails with EINTR although no handler ran.

Or any other syscall which doesn't handle a spurios signal_wake_up().
Not really a bug, and even with this patch epoll_wait() still can "falsely"
return -EINTR if it races with do_sigtimedwait(), but much less likely.

See also below...

But I agree, the fact that do_sigtimedwait() _always_ tries to wakeup
another thread for no reason on success doesn't look good, this should
be fixed, and this is what your patch does.

> Fixes: b182801ab35f ("signal: do_sigtimedwait() needs retarget_shared_pending()")

OK

> Reported-by: Raphael Bauer <raphael.bauer@atsec.com>
> Closes: https://lore.kernel.org/lkml/e5bf3143-20f3-4eff-80de-bff8d40ffd93@atsec.com/

Well... "Closes" looks like this change fixes the reported problem. And yes,
your patch "fixes" that particular test-case. But let me modify it a bit:

	#define _GNU_SOURCE
	#include <pthread.h>
	#include <signal.h>
	#include <stdio.h>
	#include <unistd.h>
	#include <assert.h>
	#include <err.h>

	static void *tf(void *arg)
	{
		sigset_t set;

		sigemptyset(&set);
		sigaddset(&set, SIGALRM);
		for (;;) {
			if (sigwaitinfo(&set, NULL) < 0)
				errx(1, "ERR!! %m\n");
		}
	}

	int main(void)
	{
		sigset_t set;
		pthread_t pt;

		sigfillset(&set);
		assert(sigprocmask(SIG_BLOCK, &set, NULL) == 0);

		pthread_create(&pt, NULL, tf, NULL);
		pthread_create(&pt, NULL, tf, NULL);

		for (;;) {
			kill(getpid(), SIGALRM);
		}

		return 0;
	}

it still fails very quickly with your patch applied. You can even remove
retarget_shared_pending() from __set_task_blocked().

Let me repeat, a spurious wake_up/signal_wake_up is possible whatever we do.
Not a bug, and this patch "fixes" nothing.

So. I like this patch. But could you please send V3 with the updated changelog
to make it more clear that this patch is (IMO very nice) improvement, not a
bugfix?

Other than that: Thank you! Reviewed-by: Oleg Nesterov <oleg@redhat.com>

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

