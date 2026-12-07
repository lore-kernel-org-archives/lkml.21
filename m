Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683211;
	b=hhsakHnAL4xwq47JVeQnEWtthZEeDHi6BkFDIhIWpTt1Ft/dwQGOORh0TLZWfFCANfeu
	 0MNXASqBUih63WyKx9z3vUJhW89NDbfWxaQ+gHPGprfSB0RD8SvMYnQm+Ls5r7TlkvHqr
	 yZPkgOL4553AwqmkUZC6fpyN/LlKecDtFJicWb3frdL9Sh7JnBYomdLbj2qzxtJwzefXl
	 tbV5HEeWBADMbWj1iCkE7muxz4beFc3QPE1wToAd2GT6OXBC2nm2TVouwr70GYejZXG15
	 4bQ6Oi6hMZdtF2+41Pgo5ZM3vqQQcRQ7rx6LrvuN47m721VhqL5Sr33VCisaacqQORw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YGUsYnI6lbqCnN81y4GEmgME+9IRoXneYIHSkMJj0XY=;
	b=YLHIzzxaeRXqmZavBzozZkYQXoglRhpwEUCw8oYrJ6hNPxvzb/V2ZM42SV3vDgj8G6lm
	 yGlTcdzy4YBMGdMHG/smwyHAF3oe6v19YtiV5NuMH9H+uU6eiO7fq47kGItP2R+69JA0q
	 jpfWlfW/M32/457YT8AvpkPbNmEIp661mT9G3R1wA6u4widvbbf+FvW/PZX5CXkkJ8yfe
	 50uEwd4sHbMvQW0ybZ4vuK4eCPVH3dmzlwdULd5aABAye426m/4GS7Ot6pmjas5Ik+V4L
	 PKAvqLlewV+0rTop7XVPOxYa8/oO4w/krwU5L60Tdp6EkVGIeV/izH19BY2zMTvyQJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="E/YEec3s";
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D33606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D33606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E/YEec3s
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f95aadso39790795ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796683210; x=1797288010; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YGUsYnI6lbqCnN81y4GEmgME+9IRoXneYIHSkMJj0XY=;
        b=E/YEec3szkpjUiNaCrVoxBh7J1eFqi2wHyaXgB8KQIvS+58knbaadortLJ40UAP8w5
         yIV5TqlkfjlkdjG9X4NPI4OjPUv6aU8hverywQkkgpXeaTTfYudPYh93TxFz13Dk5j5N
         HDHZmJhrdJ5BTg2khBNmLAHkpmZf0vIj9ZOoIcwoPKNRtf3HQcKzTlfCK5hyxgu9z4nt
         tKs2/W5ggaJ1GeLb3bipERiBRYll6Y7cGTKiBrTJcUzZ5xt/5X935y18K6GY/2UFWCvB
         +z+5Z84HdLZj+rnyY5/sYndDBJAwk//ROWJM19eKcCqg3pexkSKc0gI5M19erC3TGk8D
         R5+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683210; x=1797288010;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YGUsYnI6lbqCnN81y4GEmgME+9IRoXneYIHSkMJj0XY=;
        b=QfHACAr1JcNOS5IyCsK7lHYT59duD/UPIpU+JJR+0HGQQ13u8h3etp0aReub2UTta0
         UYBMfxPMRi610a/tYuFDI/AOOszlKlPFQAWxezc74Kkex69gaa+dW/N713cmmjvIc1R9
         MPJdMv3lpKqIh0FxUAAKEFxKImsl/BDPJSFWwP0V97Q+irRBNXoWEv/h/GnliCHs7GuA
         ZfS+M8sXGOOeynvDetkYBB1Z0UXFGd9U08ZwubyQg/XNifAtklNwiIGqXBjd0rAUOEFF
         uQMgakpuZRjxI2yjDgSOUu+y5Eqngma/iMUrFpauh/yIJXGLtIjJpb11kzr1vkaI8KtO
         aAkg==
X-Forwarded-Encrypted: i=1; AL+hErEYUNTqn0m4Lk3A5ZbobkF5xHPPAQYiuVfHlO0DcKBegZHC4UzQgepm9+LJQeSJZeyy4ofQwJBQ9kshGdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkZh1IJQNVHAhipJsfq0gK2J6B9D+K0RGtvDx3uBHidjh4dzfp
	EE4HLVhPL7/IXXlg+MfGA0OhcVbM6Bu7ZDW7LBpal/QkmOsw1Bf3Oz1HaclRaovJZZzivP/3ubD
	c2hpQDA==
X-Received: from pllq24.prod.google.com ([2002:a17:902:7898:b0:2ee:2d4e:e83b])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:f688:b0:2ef:e5a3:e5c2
 with SMTP id d9443c01a7336-2f1b9d1b135mr116257135ad.0.1796683210367; Mon, 07
 Dec 2026 14:40:10 -0800 (PST)
Date: Mon, 7 Dec 2026 14:40:09 -0800
In-Reply-To: <20261113181053.81779-1-dwmw2@infradead.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <sashiko-outbox-209724@kernel.org> <20261113181053.81779-1-dwmw2@infradead.org>
Message-ID: <axc1ydWTcYwCSDKn@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: selftests: Make the x86 SSE register helpers volatile
From: Sean Christopherson <seanjc@google.com>
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	Paolo Bonzini <pbonzini@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="us-ascii"

On Fri, Nov 13, 2026, David Woodhouse wrote:
> From: David Woodhouse <dwmw@amazon.co.uk>
> 
> read_sse_reg() and write_sse_reg() were borrowed from KVM's
> _kvm_read_sse_reg() and _kvm_write_sse_reg(). The kernel is built
> without SSE, so the compiler never uses the XMM registers itself and a
> plain asm() is enough there. Selftest guest code is built with SSE, and
> there the asm statements have to tell the compiler what they do.
> 
> read_sse_reg() has an output and is not volatile, so the compiler may
> treat it as a pure computation and move it, for example ahead of the
> hypercall whose XMM output it is meant to read. write_sse_reg() has no
> outputs and is therefore implicitly volatile, but it doesn't declare the
> register it overwrites, so a value the compiler was keeping there does
> not survive.
> 
> Mark both volatile, and declare the register each write_sse_reg() case
> writes as clobbered. A read_sse_reg() after __hyperv_hypercall() now
> stays after it.
> 
> That still leaves the compiler free to use an XMM register for its own
> code between a write_sse_reg() and the asm which consumes it.
> hyperv_write_xmm_input() in the hyperv_ipi and hyperv_tlb_flush tests
> relies on that not happening; GCC 11.5 at -O2 emits nothing there.
> Closing that window entirely would mean passing the XMM values as
> operands of the hypercall asm itself.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-209724@kernel.org/
> Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> ---

Applied to kvm-x86 selftests.  In the future, please don't post "new"
patches/series In-Reply-To, it confuses the heck out of b4.

[1/1] KVM: selftests: Make the x86 SSE register helpers volatile
      https://github.com/kvm-x86/linux/commit/245825009940
