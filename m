Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271952;
	b=CBfBe4DqWyL8Z3bWWs2lmGEM46JUMG6Ae2LJg1H+c10zBPOGrWOysMvHAUHlK4sBX261
	 kKUum8JD2fT9tPdI4thIT0yRYHDaw2PN4v/ruTKnaVRE/ZWWO7Df/Be5KGM6VOERjX/tc
	 mrdUldBCthZAgXdgFvHbXgRDadF5RhteaUizo997tUaptWd2wKqVrkjJTxGUexHqb66/F
	 R9WQT4LjG5m77JumFwc+k/1YLZdS9TYVODh30cyPP48w2tCGG8E/SPq8PZmjiCPN4ejg4
	 dvEzthE/xbWia6+JyDHgQHSX4zax9tS/gycFRLKEXIGb+uHn2GEfMIEDR7MCV6i9A8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=16I/Ux0pbm6Jehuz9UE9aTk8nGBm1TDV99yR7mrV5mg=;
	b=ewBnM+TcQMqia09fSFrt0EW3INgk9IHsMB2VJ59+hDbzhyXbxHpNGKOZ5dy6ragLAj8k
	 XGPFtkt0kAZb72TXTIp8ShhOJ8zvD4KwORP9qJtHM9z8eYiryGSXdBKEVNAYtN5CF90Bo
	 UfHMkKNQwIycx4JxFEKIt9ZH4H2sCIXFyvmYXd89Tni6WesZBrIzk6a9LfCbOVv4kgkGC
	 V79oZ9nDKz8te2UlSKu3X9MafRyiH5lpGrgc3t0TCxv6s7E+WSX8YknaW0QewdejX88jZ
	 rkjmy278LZPg1YMkQIboCkRE11BWn/YUF6n0hYzxsGs53jhsmv5CwxNb27yxD2Or8tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LRU97cIk;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A24606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A24606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LRU97cIk
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso2159818a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271952; x=1797876752; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=16I/Ux0pbm6Jehuz9UE9aTk8nGBm1TDV99yR7mrV5mg=;
        b=LRU97cIk8W9lp2EXUSJ69XqaFT3JPtbu2dsb+3IaPLsVMLk+2jt/pr7Ihu0sJdyCro
         Hx8T2LoGyfD4tZOvCjmBD5xZxphJC4YpPCl3cwuhlldlAPvTumFj4e7tEsxahAz19tFP
         7Upqbzo5vS8Zy//JYku1ftlO1bi3ZEboqGa6Ld67vQtm29CGYV+A+o0juIwmSMw4a7QX
         k12amZH0sgs32w1aKypYCGSS4FPJk/PLUnJS9HzJvbnTWxFGL5wXvd5FfggRHtMda5i0
         ZslllIoyE5j4UawVOwCL3AO9wlNZmpmY4orUiGWtsVk8Me1bX1W4v0adqf2BcX/qbSTd
         R1cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271952; x=1797876752;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16I/Ux0pbm6Jehuz9UE9aTk8nGBm1TDV99yR7mrV5mg=;
        b=KtWhBA5IlJHNtXFr/+qETBpiAUMOj6fpuY9T12wHUx5DjfwY8zfJBOyfm520dPcw0h
         q72BksQ/f3JEH+XROUR3JUuibuZt+mmEfdDQi7kNwBOpLr+imBWG54OMMD2MxLTZbpUX
         W8lKcindBiCfd1ZJsA8C+uzY8m6CXivrgCwsg1/EjX9DYfI+P05M9JaAfACslcZ3z48D
         nMf1G5D4VeXIwMVS3UUA5OBfQDaFFALI79K4i2GVuKbxQsauSBeLz9EofxQHd+hobBK+
         SoRS9z67khNzBZXRsUinSSEKoJa58Yy4LTSviXZY0lJab3c31fp9UQ/vgn9M0eDa32hL
         mVMQ==
X-Forwarded-Encrypted: i=1; AL+hErFgBqTPDGBq/FszBJ45nz/h6E3hAHvnPvm2AA5Z9mxmGYKVLr0JQZCxhj2NO4wWqcrUSHuzwETvLzvqhHY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8y7TYoSefMvx23PxNQL+TT2Q6Suw1xqT+SZQylAe7MDbbfZ5Yz
	FfWLer1dR2+1cR0rd/UB+HKiqUlcoopSG6unB6lIYd5CA4XRcKOJ6iQwMlA6vHrKvYYnMrM2Ccw
	Syx6z+Q==
X-Received: from pgby6-n2.prod.google.com ([2002:a05:6a02:6506:20b0:ce1:5aba:2380])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:6116:b0:424:7898:4828
 with SMTP id adf61e73a8af0-42478986a99mr4219165637.23.1797271951613; Mon, 14
 Dec 2026 10:12:31 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:30 -0800
In-Reply-To: <20261214081221.34097-1-kartikey406@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214081221.34097-1-kartikey406@gmail.com>
Message-ID: <ayAxjk9s6dCtVQwK@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/xen: Fix IRQs left disabled in runstate update
 on PREEMPT_RT
From: Sean Christopherson <seanjc@google.com>
To: Deepanshu Kartikey <kartikey406@gmail.com>
Cc: dwmw2@infradead.org, paul@xen.org, pbonzini@redhat.com, tglx@kernel.org, 
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, 
	syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 14, 2026, Deepanshu Kartikey wrote:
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

Please dedup against lore.kernel.org before posting.  This is a long-known
issue, and is being addressed by switching away from rwlocks entirely.

https://lore.kernel.org/all/20261105020104.2507083-9-dwmw2@infradead.org
