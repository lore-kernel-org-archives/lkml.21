Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681932;
	b=wQiMIHA+asIVNIyVmDgQyw+5h9gXfIhEcCV/z+SVVE6iqVVlzSbJUCdFt7pavqFMk3QM
	 vMeHUmS12fnl5WDR24oznbjyaFp08MJzzEk8zYzJHRIpO9di1bx0nIBbUjBpgK/X7EHz6
	 o+zKHkuWOD5r8WViqaVBqJxkOWL+oX+DtA+csOYhuKKLD5/U/k2hpsU13CqzHMDUDmvhX
	 zq9VuR/YY3DOna6y9NgJQx8h28Du8ErGpFWf98ysp+YV3u7vUghVqch9LMvUeUqqnwKU9
	 BWguLpJ8fOEDhUG6sQvEzqeoYyw6uz6b3UBrUhPhe7QOEX4bNu30fehTezX/yDMvDlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FX6vhVKTQ2g9Md5Nc9yplibx+os7mSVql4KiA4m/TwE=;
	b=qCF+oJMCTydaYP1TdIf/WSrERgHxFwvpB2PzsSu6RX9ijEQ9cnVP5CpdkEUInmLty85x
	 ETlO425ok6jHJTcu3oQ8C4iYhSWmKmmeajZIECR1gCf7jT06v68WKbnKmI8lMRUpNTggS
	 SbX09XS7VvRFuw9coUnK5UlNhZUf+iP73mpVLdab1+FKC6ipQ/5aVgii4sJNlK9H8aqOu
	 /0GsSnj4OxAHEsargSbkAewetG8rdWu2GemeSskFGpnPbZh+OdYvkJw/CquoSSqJwJdJ4
	 5+HAXIhOlRdfKSrVCqX9u9MX2+zpisvMM2QElbTcCJm07526dWnlSlD8uFEQGcdeNAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nuNMnh54;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C925D606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C925D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nuNMnh54
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so73038a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681931; x=1797286731; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FX6vhVKTQ2g9Md5Nc9yplibx+os7mSVql4KiA4m/TwE=;
        b=nuNMnh54IsnUedTtqHVp3PWmioYuYE8UTrLrLTHLuqec4FHt02SJFA7BxjpmQ3DqoE
         pf3fuOdmq8M61XVoVAE5RXx9EYQ7gsFA4OQS8xitHP60IT+l2awCvkZDT7qvsQZOV0si
         wiVIFSZq32Up4fk1EcTRHR0lcSBLJbaLreaxJXNseODsMuEohmkjNadWTr7kUdHPluWS
         ziHROjV6dVVP3T/BLPhmfnulRd5+8lam3G4BUfdGn+p4I5JFdEvzmuDN/8aBzB4c5ZZf
         c+5Jr9rOIhvV3vf/pmFfoEA01WgN9UZfvhc27A0MG7nKiDBxvHtWeWcR0UmerhWh32tP
         3yJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681931; x=1797286731;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FX6vhVKTQ2g9Md5Nc9yplibx+os7mSVql4KiA4m/TwE=;
        b=DiNCUKk/Yn+2DCvComrqsoiq1OfvTUu1U6bMJVIkUIMyLBYdibNb6Vbyq0AC2kTATb
         DepwTcU618KOJCI12IWmFmmCMQKiNfMdY4jqu7pI8clNp1Xa/GmQmoh6IYXjBWGAi88A
         0H12k0TIAPcK9Wlxk4IfJVNjJ3oJEJTfyFXEIh9PNKDkihGg2ftAL2fXBkah9tCpJ1Uv
         /30U29HxYZH5gibL/ANQLnhtqL1NgZH1TztBhXlI7ZcukZV78R3QQLVVWMgLpgqZLVII
         X5AMqM5wWv7SKo9bB36+GCbzgm9YXCrlc2hVp/smdxZLEcBsVeIpm2gz2ziRWrsB/PPU
         A7xg==
X-Forwarded-Encrypted: i=1; AL+hErFkLKmAJqMIWaf1eajw8vWG6/kIGMFRSW4JEgeeqXssj7uUCZNZuwtnrjm6zfIx3JoWYlOfOp0+ppsoKHE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gf7TBiD8YOzbWcVQOvsnAegl5QOJ7Ol4NlyJ4/2mQiMapApkR
	oUTY7Fefijud2vdkT96CK/k7qlbQ62nyeOEB9pa/eDeaatePIDVfv4Bk1j4pKvFZbmLuPuqIjG6
	hRBRL8w==
X-Received: from pgjg7-n1.prod.google.com ([2002:a05:6a02:8147:10b0:cdb:928c:57fa])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:a87:b0:3fb:6e73:ce4e
 with SMTP id adf61e73a8af0-41561431985mr11900063637.23.1796681931034; Mon, 07
 Dec 2026 14:18:51 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:41 -0800
In-Reply-To: <20261112190158.103091-1-jmattson@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261112190158.103091-1-jmattson@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668145836.60961.406966801637201598.b4-ty@b4>
Subject: Re: [PATCH] KVM: nSVM: Add CET shadow stack MSRs to merge_msrs[]
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>
Cc: Yosry Ahmed <yosry@kernel.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Thu, 12 Nov 2026 11:01:58 -0800, Jim Mattson wrote:
> When shadow stack is enabled for a vCPU, svm_recalc_msr_intercepts()
> disables interception of MSR_IA32_U_CET, MSR_IA32_S_CET, and
> MSR_IA32_PL{0..3}_SSP in vmcb01's MSRPM. However, because these MSRs are
> missing from merge_msrs[] in nested_svm_init_msrpm_merge_offsets(),
> their MSRPM bits are never merged into vmcb02's MSRPM, and L0 continues
> to intercept L2 accesses to them even when L1 disables interception.
> 
> [...]

Applied to kvm-x86 svm, thanks!

[1/1] KVM: nSVM: Add CET shadow stack MSRs to merge_msrs[]
      https://github.com/kvm-x86/linux/commit/1046a8f82f0f

--
https://github.com/kvm-x86/linux/tree/next
