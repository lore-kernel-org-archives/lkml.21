Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681758;
	b=0EIxclWbb2HmongMocUELJfdTFo+D4AkYMPUsl6fd+gYO5pyUqmtXacpqsBVpzmQr3/Y
	 56DekLyjuc175286IBm7CjK2atyQY5CCTR+u4rO1npV4ope1wFbdl1qFkzIS8nmJHqLDg
	 b6ZRysXXZeNqZMtmzpTgZawb+JVytqLr9L4zlnznCRAOosy2PfIaJYGxQiwmB4FfVXksL
	 LW/adl8EkbP+g4Af4Xc5fVnC49/u6oCYT3xUCTJ9Jp4oAHx25kJAAd7lf8tpuwWgiSYBh
	 LElmyEljGn31SSqIo/iIEs7uW467RkwF5+nn6mxcvMY/I6kp5RsaLcZICmeBiZ5O39g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/2XmFL33h5wxj6vvciw+a0SlVIi2lhAKQxdMY5gWYM0=;
	b=vxo7MY2xjIM9yOv+mW9IOVylFpD7EeINZYcxZsMAxt+kYDNLUuKqK2a1Y8F8QOSZZC35
	 44zbWx6bx348aA7OjyuieC5jzQVq0AhlNaD4wxEEp49feLND1kyTrz7rQ7p57PUaB0jKZ
	 Mk6gFHEx4RUjUybXEIsse9JDT4IJjDd8mjdMhMBsZnNGzOtT6sobppRmFQuzqGPGJV49D
	 dWnQ+uHjinVctJjabi+wzSIqWizm0VIVLW6U9xtfxsSN2q1m2WDUU/yiZk35/B5nTUp4J
	 FHPyod/BfRkNg1Qp27bT7CQaJt9FuD/Jr8G7ssRv6ahnCy5JZohO9iXORl03HU9fvFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="lZSPD/30";
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4580E606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4580E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lZSPD/30
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso124457b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681757; x=1797286557; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2XmFL33h5wxj6vvciw+a0SlVIi2lhAKQxdMY5gWYM0=;
        b=lZSPD/30A4cr/ox58TZni8VT5Uaw3liskBZL9SYdrHUHF3y0iZWfICLnS3kEliPDsB
         XpUwFg0QTWRGDG5n++9CPGuFzoQf2XZZPCzw1it3lHfDiH9aYP9hN+xRs7xzvtj/vgjA
         2EdL0hepeiCd80uMkbhl3fuF4LcrKcpcO42xFiZlP14rQ72FZmaM3LNUY4GfG626Olmf
         SHN3RGnnYqaMz9LUcVTkfZoXHHL6C3wDWdWhhGg253y5IjIM0hIKtLczlP3ML+OE5btq
         NhQjiT3bc7HIlsG9cFLaemyFkE14viEhf9rD9kbKAi4AbQ+bqnZ6JkVrlRwPKTq4LZD5
         vRdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681757; x=1797286557;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/2XmFL33h5wxj6vvciw+a0SlVIi2lhAKQxdMY5gWYM0=;
        b=mesU5lcfTsXyXj4NXK0MSlPUg9frk2a/183vz8ehq18WsYyypUUJSOmJe4hUobmL+p
         CGJhssgYd0h6bvzfFOEt0KFgIuODfCEQjy8PHctSwo1ND6oJiTO2UxwQKK3XsGKueJXv
         KmoUHTgaXGZdnmCMY1hKdireyEUftxns+3Bwz/GXhTDqssQ35pZW54QaBdLP3yp0wHAJ
         JJNwzBwG8D6r1qSwysoHCxmVhJMmOQNwEI6rgieDpIoCIuKy4Gzty5EASLCulDgmXb7g
         8/rYo8ReObAgawDXlv2v9W6DHV8YdSkRLnTfM+ckGl69q8LvLiM0876toMn0T/KzlqYp
         tLUg==
X-Forwarded-Encrypted: i=1; AL+hErFQwHiypgqzKWCmXrtX5kFM/ttVZ53tdBE7mxXmB6uYcjqqk93fl9DyM1Gu8cPuBdkzI/UXsMnKpRFp67s=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7ZFey9VQ8C4ZIrePHLUvUUFErkItREfaFKNSsRs0PVnrgkTAc
	JgDN/QVqoYskkSxB7klxNDqYwSNVUytfq/OiO1fPHgsfMIx3HRugsOa3XoQj1432MgdiVBJoxGr
	KGJcraA==
X-Received: from pjyv15.prod.google.com ([2002:a17:90a:e98f:b0:3b3:aa49:9102])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2516:b0:3b7:e5f1:5d04
 with SMTP id 98e67ed59e1d1-3b7e5f1605dmr3713752a91.16.1796681757400; Mon, 07
 Dec 2026 14:15:57 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:20 -0800
In-Reply-To: <20261117210934.7765-1-seanjc@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261117210934.7765-1-seanjc@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668124265.59141.16460628162218384444.b4-ty@b4>
Subject: Re: [PATCH v2 0/5] KVM: x86: Fix nested CR3 load bugs
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Stefan Teodorescu <fane@google.com>, Sashiko Bot <sashiko-bot@kernel.org>, 
	syzbot@syzkaller.appspotmail.com, Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="utf-8"

On Tue, 17 Nov 2026 13:09:29 -0800, Sean Christopherson wrote:
> Fix a variety of bugs related to KVM's handling of CR3 loads during nested
> transitions.  I originally tried to fix a svm_set_nested_state() bug by
> forcing the vCPU back into L1 if a late CR3 load fails, but Sashiko rightly
> hated on that patch because forcing the vCPU from L2=>L1 would still leave
> vCPU state in a half-baked state.
> 
> I finally realized that Paolo's patch to always check CR3 validity is the way
> to go, svm_set_nested_state() just needs to also pre-check the current CR3
> (because userspace could theoretically stuff a then-legal CR3 and then swizzle
> CPUID to make CR3 illegal).
> 
> [...]

Applied to kvm-x86 misc, with the fixups Yosry suggested.

[1/5] KVM: nSVM: Pre-check current (L2's) CR3 during KVM_SET_NESTED_STATE
      https://github.com/kvm-x86/linux/commit/10667a68c8a1
[2/5] KVM: nVMX/nSVM: check unconditionally whether CR3 is valid
      https://github.com/kvm-x86/linux/commit/de6b3babc8f1
[3/5] KVM: nSVM: Mark CR3 as dirty when loading CR3 on nested transitions
      https://github.com/kvm-x86/linux/commit/9601a2eb55d4
[4/5] KVM: x86: Consolidate nVMX vs. nSVM logic for loading CR3 on nested xfer
      https://github.com/kvm-x86/linux/commit/d03d80ef18f6
[5/5] KVM: x86: Initialize MMU+PGD before loading PDPTRs on nested transitions
      https://github.com/kvm-x86/linux/commit/ce62464492dc

--
https://github.com/kvm-x86/linux/tree/next
