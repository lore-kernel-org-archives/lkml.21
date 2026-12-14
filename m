Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221220;
	b=JyznFgxZSZ6VNHtsqZvz4fto2d5/OPdU6HZdhUm05maG3YinY7e+pnXf7103yTehvbgN
	 FJkUXMarcI7qUe+8emNAsa0+KfbSOOT0XoBF5YHzlQjFbqFx1Zfk7YNz48Vyoxokt5lIi
	 6a/uHR7gG50/vd2G32JGWSqFYgc8HUzIKRZa5tilfsw1/wJ2eeurxabZtmXcJr/30RwEu
	 qFkS22GdPAIHeeGZLsVdmf87YQNrZtaPyysFg3A8cgRQs1etcfkkHe/Ru/HWi8TqQU3cM
	 izekTzr1LzTPraa2m8egux6BcMb3qQ+tSfU/y61DdPvUUdHAbJypkEVMu61wiP4tjGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=388HhDWM0w0sPsuNIDZrE8YsyWqcbMGAX7mpe+KGlUg=;
	b=PATnSAyZFA2lay0tHMvwkZq3Hy7LGpTX3BJr9uenOF4juMD5SPsxq8zR3uAOEkmOq805
	 /jIdQuE6OcAsMZOMbvYgW3lqvwRRXVBAeuDgX+rp/odJg2cdLGQKiCC9OM3vM7Q52+u9O
	 2ftX/bI9qlmil6lA49HS2joDmOW7MkQsIasewpchbyl5CLCCos66AxbBXV4DjtOGO3zf4
	 r+h2IgDpiin+TP3eiNGAeKnG25iU4A2kTYiYHNxVk3L0/7sr4jI4yAFdBKktIcavB641B
	 bO4mkF3mVUHjT+WbG54GPD+g8Y4K/kEWKXY/NVxUJVFHHFoTSw+Yrn0MUUgYDbDtBfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fwN4C+Nd;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9F9606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fwN4C+Nd
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f074b87307so21524215ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:07:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797221220; x=1797826020; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=388HhDWM0w0sPsuNIDZrE8YsyWqcbMGAX7mpe+KGlUg=;
        b=fwN4C+Nd4Fl4VqL7ZpLjluD2jUmjggA5asQxELIL1kz61TfyMBdnca2boIqLDBhlM3
         PhbP1e5n6WRmjFALjWLRHc2dJTsUbR1pAliGKbkeFFjA9jHolBK60No8YzA2A/eg1koP
         KPp+FOgNmC6UqLMt/VWgaf1mD/ukSE29k69+1EYaFdchN8Dl02f8VVDJuhsJUlosbW8b
         P7U8UhFNN1y7s4Lq8uvZuKa6413cgo8avzEO0TREqtX+PCS9iNEzPrx6yEGmApG+USiA
         odVRSJq/DxpB+7bgoDzRZKQuRhZs4paHhfVLyrbMgj+n8xM6s+2BqfOPyRSSBLZHP5rS
         8Ldg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221220; x=1797826020;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=388HhDWM0w0sPsuNIDZrE8YsyWqcbMGAX7mpe+KGlUg=;
        b=kJXkMeSa0yIWQWkCBt08Jx0bw0yTQMaOTiVjK+L4/X0e50EbXEoQ3FKaqxp3HJo404
         y7MQ7bNfAP7jPNXjWRtaJZqwtIFyMSU5IAcfuyFkIgudIjdEh77EEpIXT1A7VUxW2atx
         vzKO9Cde2dmdVd22dAHzPEZThTMQNW0+tw/+LDOgAhHT4yHJL12k6U94mZgFBf9bWALh
         aiXt8u4dK8W0dbleUEcKxzGfisGwX4L3d9B7mKmIQ3GVPzKSEvNZYIwpwdARYL6siaXD
         UQmx6mdeayDrKCgR3aQCnDd8Jc3w2OuuPFAOGmar1FMyxK7Sxze/nigPJYKGQUTIMq5K
         O3ww==
X-Forwarded-Encrypted: i=1; AL+hErFUcijg+TkFoZySnZOJrmcSGYEAWqNI+EEt0U0Nr4u9qUXRKCi/kMdSnSBuvXyD6BpYDKydL49sp6LjpaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMilBMIXF0ndouID5yRcu3cAAqTLx6hliqJC4tcFn8xMaEWNXu
	FYE1IUdF8hyyNIRbosSr+ZTPwVkXOqHh+elfNkYf9xv2GTQ5ues5tZo4mhlF10kUXSHPCh8/IEa
	tAvhbqA==
X-Received: from plcr2.prod.google.com ([2002:a17:903:142:b0:2f3:d229:226b])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:2f83:b0:2ed:fdb:b37a
 with SMTP id d9443c01a7336-2f4a91f14f9mr39395225ad.4.1797221219542; Sun, 13
 Dec 2026 20:06:59 -0800 (PST)
Date: Mon, 14 Dec 2026 13:06:58 +0900
In-Reply-To: <20260108115143.GK272712@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20251222201406.3725665-1-edumazet@google.com> <20260108115143.GK272712@noisy.programming.kicks-ass.net>
Message-ID: <ax9qwy0jONjuQW8z@google.com>
Subject: Re: [PATCH 0/3] x86: Use static_call for three smp_ops methods
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Eric Dumazet <edumazet@google.com>, Thomas Gleixner <tglx@linutronix.de>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H . Peter Anvin" <hpa@zytor.com>, linux-kernel <linux-kernel@vger.kernel.org>, 
	Eric Dumazet <eric.dumazet@gmail.com>
Content-Type: text/plain; charset="us-ascii"

Hi Peter,

On Thu, 08 Jan 2026 12:51:43 +0100, Peter Zijlstra wrote:
> On Mon, Dec 22, 2025 at 08:14:03PM +0000, Eric Dumazet wrote:
> > Busy hosts with RFS enabled can send more than 6,000,000 IPI
> > per second. arch_send_call_function_single_ipi() is currently
> > using an indirect call (because Xen can override the target).
> > 
> > Indirect calls are expensive on some platforms with retpoline.
> > 
> > This series converts three smp_ops methods to static_call
> > infrastructure to remove common indirect calls.
> > 
> > Eric Dumazet (3):
> >   x86/smp: Use static_call for arch_send_call_function_single_ipi()
> >   x86/smp: Use static_call for arch_smp_send_reschedule()
> >   x86/smp: Use static_call for arch_send_call_function_ipi()
> > 
> >  arch/x86/include/asm/smp.h | 23 +++++++++++++++++------
> >  arch/x86/kernel/smp.c      | 19 +++++++++++++++++++
> >  arch/x86/xen/smp_hvm.c     |  1 +
> >  arch/x86/xen/smp_pv.c      |  1 +
> >  4 files changed, 38 insertions(+), 6 deletions(-)
> 
> Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>

I noticed this series didn't land Linus' tree.

Is there any chance that this can be merged if respun ?

Thank you !
