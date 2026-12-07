Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681733;
	b=UM2H8MomsH0Ww/jC5vdlRkjlqwLF3DT2LXBS0PGucZa18cqZllWIbVEzpGH2BD1FIm06
	 H6TsByRRewKd64yCbyUdZLYfQqg3xYaooQff2h4P07xVmFWMpy0mgsjyZ2lLTWKwUKIcc
	 ZG+LAXENCAgmhujBRBHuFtTbYVbsiw2AYQdYX8B8U/+G92CUOyS/UFQrqSmKhYhe8D/Uv
	 ct2THeoi+603nHbpKNnRhTaNtDWkVwxjjNAEMC2+Zim0/DA+DxWyxncbOnJl1F2LFwZhg
	 XgzJNYSRtKvdNt3BYRBtgbIRmJCgeR4D2HkMdedTo4DnFyf2yQ9O8o2B98IJKI6Vn3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=W4GGNtJPf8l8OgDO6fGjiGab2wJMZv+V0njnklr7Yb8=;
	b=et86Y8MzlgcUolf2jlTzBJH67G+6CESZIBDzp8jw2fcOYF3vPQZnUmrw5EUhRZp8z/Xo
	 uoY4w1upNKTh5V+XrnterQ0kJte261EYFdbyIb0YE158mbSBQ/nNDHPRP7DDpxO2e8Vpa
	 aGMgV45+Lbz1vNlODGajeK050J4STVo1juLwrRIXF7uT29jeN9CCPaUl+csdjpwODZnHI
	 TY5pMjVSpsOjoPpeY2X4SGhOLOC9v89LrpuYntAd2YFJtTfLObjyv+Vv6balSQN3imxaF
	 8LsP/YA5AmgJU4jnJxkPe8R4S1txVqr5tfuvHItWs2GBP6l1iBJLgZyW813W9Lnj0xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AjxnTdfx;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27C7606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C27C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AjxnTdfx
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so954678b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681732; x=1797286532; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W4GGNtJPf8l8OgDO6fGjiGab2wJMZv+V0njnklr7Yb8=;
        b=AjxnTdfxpmvJ0r5QkIQZj4aCcKsCLfiTORNK5LOpF9wh8hddW4UpV+A864j8mcQS3B
         LOyYwtbw2ZV/PGuRrmZIL2QaQ5MWJyt4DATLd9De1RLpjPNWJNw+G2qhB4HX1qvfEUK9
         e3s+hWpYakxl5gH8nHz9zF5QaSWPKdAU/i6dz5cimvSRxeT/elg+OzRXmQrWdfPzRWpp
         4Et29bYdRPZ8CuGAAg9IRtxxYig0jHFK0SKUXVzfRnYqsl5mpbdRFQ+ls1+HPQBH6Xi+
         IKjMrBo+5IFx2/DPGAWdUGZ2kfzXui3CRygfREl+FlAq9iwzCCIkRYkc00N5hBPXAfo0
         4/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681732; x=1797286532;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W4GGNtJPf8l8OgDO6fGjiGab2wJMZv+V0njnklr7Yb8=;
        b=bD7WwOhsyngaJXpuS2i2rhY0a252cjPw/euwcpVqBqNp8nswxhTPSH1N416aPShIWU
         E5aOb69Nj0r5Ox5jv32FqpNHWh/o3KGA/vQLn7srZMLQaNAJ5eB8hyCFn7e9uk9WxQRt
         wgb0Lk6+hiKzLHFOP2W6Sh/9yA3KqS8nb/v0s8a4IPAQzbNIIYNmm4tQxIl3x784T6dQ
         npx77xwyOP5fowoiB9qDJGSeVhhjK/aXoOpFkcYlSw4W+srgB6arTjKS7UD9WVg+swAe
         4WyymK1nQst5sf5lMnyHjCfnmXdNXHyBWJQtQiA0oTvCTJ5q8r4m6h3pBrbfiQrwnZw2
         W2rQ==
X-Forwarded-Encrypted: i=1; AL+hErEC8pfRwqwlNq8PzSpRtnTHMjIpkfM0qv412Byx9l2CEyN1508x6KiKvXMk/MdkPdV+ZEZvk07XxQ8PT3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQqZ6BUkx8DpKA+BGuCjA2En1IrcNMnhvuxqL42ig8vUao8Zdi
	gXiFSMsHxqifq0+xoZzoQuAXA4MB3QzdA5GDmFNHu7M82v9ibTa4f2GsqJiSh8JWnO5830jHjpD
	Xfzh2Ng==
X-Received: from pjbrr8.prod.google.com ([2002:a17:90b:2b48:b0:3b4:1351:6107])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:5910:b0:3b4:a63:d55c
 with SMTP id 98e67ed59e1d1-3b5e0652f8bmr10530338a91.30.1796681731980; Mon, 07
 Dec 2026 14:15:31 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:17 -0800
In-Reply-To: <20261022021227.295495-1-seanjc@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261022021227.295495-1-seanjc@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668143390.60479.6392032528441929357.b4-ty@b4>
Subject: Re: [PATCH] KVM: x86/hyperv: Explicitly reject VP Assist Page reads
 if cache was clobbered
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Content-Type: text/plain; charset="utf-8"

On Wed, 21 Oct 2026 19:12:27 -0700, Sean Christopherson wrote:
> Don't try to read the VP Assist Page if the shared PV EOI cache has been
> reconfigured via KVM's actual PV EOI MSR, as trying to read 624 bytes of
> info when the cache is setup for only 1 byte will trip the sanity check
> WARN in kvm_read_guest_offset_cached().  Ideally, KVM wouldn't use shared
> state to track the VP Assist Page, but in practice no sane guest enables
> both KVM's PV EOI and Hyper-V's Assist Page at different addresses, i.e.
> not allowing both to co-exist independently is "fine".
> 
> [...]

Applied to kvm-x86 misc, thanks!

[1/1] KVM: x86/hyperv: Explicitly reject VP Assist Page reads if cache was clobbered
      https://github.com/kvm-x86/linux/commit/44b02da64cb3

--
https://github.com/kvm-x86/linux/tree/next
