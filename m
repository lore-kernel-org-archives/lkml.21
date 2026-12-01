Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157111;
	b=3uDLmzIzulydkUQctnOa71fwMVEfPv3KLstdCVtCBcPQkB8ves+UZopA+rUhptXiVr79
	 mhSR1wWaxQHCXxSR9UyjrjhYi4LRJUTQWLQzXhOjfw/7MLDOpyS5J1ylxVLJpMZX2L/+R
	 zcNpTmn8t76m7H6yzHAklqNtDehZHsc01WZQ2Ww02a8DVmT9fslTG9LF3vMJzl07jC44V
	 kkRusWlEdPmcn1j9qBr570szEYRgzW5qCGQeY2pa0CT2UF+xw3brsy2VQzR6fmdsiRCeJ
	 tT7Mz7SBAnfr7HM69uh93loUnh14SN3ASVSbFIiEBQzakMZrftLZKIjiRfMJ5VnkWyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157111;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fIOPHNHHuLvE9Ile9KA4KdVsSeAvIouMa+OWYAOxfEA=;
	b=Jv7tOEeQOg2rb9cN0YrnTe1VoA1X34UXg1vb7kHZMQJcBneBe+MBje4T1wGVYKfc4jb9
	 uOxWpFIdFlGLcj3QsYwBWqO10zP1HdushpOABxjjm+JmNJ8NY5RKIQhLpryjFauvE37Ob
	 nDKtRr/0+AdVkd/nJNiyYkjEuP5PfCTsxGRF3+GmdZtEa+Oya8D63Mkr/8V00O3W9Q5rY
	 WcasnORIarkoY4kdX52F1xx0o93WY/v5/zH14BzdsIy9lcNWrO7GPsqS40xQ4trBo5UXC
	 0phL/lYVL0TB31jGkbshhv4YNFPS0sbdPv9ek9eutGhZs9xquxgvnD2/5tc2/dheF3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuYZo263;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D4B606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuYZo263
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A83F1F00893;
	Tue,  1 Dec 2026 20:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157110;
	bh=fIOPHNHHuLvE9Ile9KA4KdVsSeAvIouMa+OWYAOxfEA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EuYZo263+eBnRGwoMawttNLdmMfZNZjlruzmXGAOiCiw1fxeP7QlFk03jzNiWxfIC
	 smxIScDi4ln7WAvb3s8ZBjqPh7cULO3VpdG+OYCRqNAiDdVJncqWm+C3ieVaaTes0d
	 U2Ns7DX+Bd0Hqjt+zytaO9ptiwGaM/vAQJOzbnVlQdJj1IAMOqKZPSphX22u1u7msu
	 wWnHHSOR6jWHutx3zFAHs+cQbc3MC1OrEKNBqpiQ0V7vROW7TFPVFuPRnoJIOEWbbT
	 skZ8m+fOBk/6b4yu/dZMDrnhG4mb0pzkx+EcCEPajwAEEyr8DiRuncbJTB0j+YAC0I
	 mwebiFVk+DOWQ==
Date: Tue, 1 Dec 2026 21:31:45 +0100
From: Christian Brauner <brauner@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>, Daniel Wade <danjwade95@gmail.com>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Darren Hart <dvhart@infradead.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>, 
	Andre Almeida <andrealmeid@igalia.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Kyle Zeng <kylebot@openai.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] futex/pi: Reject owners that have no mm
Message-ID: <20261201-fotoreporter-fastnacht-siegreich-312e2a63bbba@brauner>
References: <20261116132622.34793-1-danjwade95@gmail.com>
 <87h5gyqv01.ffs@fw13>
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
In-Reply-To: <87h5gyqv01.ffs@fw13>

On Mon, Nov 30, 2026 at 03:00:46PM +0100, Thomas Gleixner wrote:
> Why putting this into the pi_lock held region? p->pi_lock protects
> nothing here and the access to p->mm is racy in any case and will
> trigger KCSAN splats.
>
> So the below is sufficient.

I'm not sure. I found the same bug while working on cleaning up exec
again. Afaict, checking p->mm before the futex state check breaks exit
race handling. But I'm not an expert so double-check. An exiting task
drops its mm after its futex state went to FUTEX_STATE_DEAD:

do_exit()
-> exit_mm()
   -> mm_exit_exec_release()
      -> futex_exit_exec_release()
         -> futex_cleanup_end()   // FUTEX_STATE_DEAD
   -> current->mm = NULL

and it can still be found by its TID until it's reaped. IOW, a task that
has just exited also has no mm, because exit_mm() sets current->mm =
NULL after the futex state went DEAD. So a dead owner hits the new check
and the waiter gets -EPERM which means glibc aborts. So I think this
breaks things.

Checking under pi_lock means a dead task returns at the state check and
never reaches it. Only state OK with no mm gets -EPERM which is a umh
tha that never exec'ed.
