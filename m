Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048402;
	b=UaDZHMXWP0bpEmDGTQuVYuWwpBWNOtF1ZCGLNnweuPdfdV9apf7RmgMN9JTfXVX3Ahod
	 GrxMpprKqifwsZlzPcftmSPebVa4yZvUejH6mVv7l3W5vTCfUVRXVRBhvRRdt9eLKlfvy
	 7q0jHyFpVNXOQpfSimswUz/wqg+5J57O8vioI0Wk/jdm8PcstibAz4Pi6u50s7fgZH5Yd
	 cySdXmcohsegtQ3NHXaXLps8hj30Ux6mrSXoXJ2JbDCm6sNixCF2NxK841oHpFJpH2QB+
	 mYkZcr7zvd8/N6ABXAD0zEaKicOp7lZLTRFzzfCUsWSMM0Fd25x/p3RXKhbeNA2h50w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048402;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=gawega7pxfJLLklR2ZfoFipVvVP1cK31R4OmLOU3dTs=;
	b=JpP+BtrO1XQyZ59yGaed+VkicK+v0DK3eGPWGcS3Guj1rn5V1JWwwZGU2TXR5VS2WqRv
	 Njv+/aTLsZM29Cwp6zICkhtHGTdgSA8wAFjiJ1xBwQiJ70MCMoycv9KYGe2MbQSPNJUQC
	 26WKfK+qLANNUU1fI1H1j0P9rtSB5HGDVoBfw+ETKe9u+oHQZwkLik8+Hetmiv5XIgvsg
	 fSSBh6GHzP7tc4Fet9f5tcWnxJTC8+cgZ/XPeBEmvFrLsph/hspkY5FXj53vAMrOTJYaA
	 53bUWDLFKhBp1qMfR0nClBw8hDT32zTqxvlWcrEx/8AZuU2Pt+uShlYK9SP6yMqp4mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THs3G9iF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7237E606A32C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THs3G9iF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EFDB1F01572;
	Sat, 12 Dec 2026 04:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797048402;
	bh=gawega7pxfJLLklR2ZfoFipVvVP1cK31R4OmLOU3dTs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=THs3G9iFdZxJddB2gX3Sq/2WhX1oSf3Pu1Jb2fdd16Jto/asvzwu0OuN0W7BHmKXH
	 zdvzI0LdEnoK2k5gWz1VmuGV6kEayPM5731WzUn6CbwNqKeAEY7rd+dClfWaYGjMGf
	 MQ/6OcqZ7Y6pcwx8gRAqDWo2JS51sPoMJY+gbEpwmb4RIt/WqsadiHKblHIRPqrSrT
	 nQq9oe0+m22ROCCYJHmtZMJ3l3oebQckmo/OU5Nf17LAIOP54JkbT91Ir4x7FgElWn
	 uGyBBTmbiURyr8Sslv4oQocEjOmYbCAn9LzFyszj7lhd0l2pspqx81WBBPGxzE4RMm
	 P0gL3uco1BxRg==
Date: Fri, 11 Dec 2026 21:06:40 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
    Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
    Guo Ren <guoren@kernel.org>, Andrey Konovalov <andreyknvl@gmail.com>, 
    Alexander Potapenko <glider@google.com>, 
    Dmitry Vyukov <dvyukov@google.com>, kasan-dev@googlegroups.com, 
    linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] riscv: Always inline on_thread_stack()
In-Reply-To: <20261012204211.3351-1-kmehltretter@gmail.com>
Message-ID: <0c4d8d51-1cf5-2d7d-07ff-436ec6efe42e@kernel.org>
References: <20261012204211.3351-1-kmehltretter@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 12 Oct 2026, Karl Mehltretter wrote:

> With CONFIG_IRQ_STACKS=y, GCC may outline on_thread_stack().
> CONFIG_KCOV_INSTRUMENT_ALL instruments it, and do_irq() calls it before
> irq_enter_rcu() increments the hardirq count.
> 
> Normal KCOV records this interrupt coverage in the task's buffer, making
> results timing-dependent.
> 
> With CONFIG_KCOV_SELFTEST=y, current->kcov_area remains NULL. In QEMU, a
> timer interrupt called the helper before hardirq accounting. KCOV treated
> it as task coverage and dereferenced NULL. Fault handling recursed to stack
> overflow and stopped boot.
> 
> On a BeagleV Ahead, the unpatched kernel did not finish the selftest within
> 120 seconds. Three patched boots completed it and reached init.
> 
> Mark the helper __always_inline to keep it in noinstr do_irq(), following
> commit 1894a4030582 ("x86: Always inline on_thread_stack() and
> current_top_of_stack()"), which fixed the same out-of-line call from x86
> noinstr code.
> 
> Fixes: 163e76cc6ef4 ("riscv: stack: Support HAVE_IRQ_EXIT_ON_IRQ_STACK")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>

Thanks, queued for v7.5.


- Paul

