Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798750628;
	b=ZntLqS7UbXvim2s6jX/BHtugJceWbL0f0U92f8WQnGgVVHO8CTFWeHeWWJ3bngLzhCrq
	 d+bDNN9NbDCy992IbCVd3Ocf8TuUT7w9rZy7dLVhc16A+JJHJlhuFD9V1swiuvwTcbVxF
	 yclLkBvyXpLWvCyph1uoaBJGVLDJ4p42NyXvB3AFtgEWDmSSUvgA72h7K4XInSCeOkvyI
	 R1nDn34oKb+0J8TqAtZqG3fDhgGmhFUUCmrQUakIGlqxK3Dk7vFfHFQpj+Hhz8tE95yZN
	 ADXCMkT0YPOre5+FTzaI4VnpwEm6oXxwPiA0R1mZ67SILi7L4bqDdJrhzzL9IkPoE0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=lu0ESmoEirAGPTKwgpLfwGWdXaYghPzLiSl4J7RZpoY=;
	b=qT107laEUqKiewkjzGOS7ptI5LaD3Jx6xOH07JW4baebBTywhHmw3GyTiYnUmH2+neSR
	 xR8DhtS+kp4a0dvLqknVqdFigRjDIaaChLWbppeWs4cqQz6unQeoO3lhdyka3mVCfYj/D
	 CRxG8hH0QPap1u84gC3M1uhVE106hQPyT4ToxhFrc1OqvUIu/mnoQrcVrAY21BRduLU8j
	 V4NGy4TvLeYk8Fuonpu7z1dnXqtlV7N0+kiGdNSM05jyVsGQtxwD7cc7pU93uCr8VUzyN
	 5XYxw+KIzTKnnoEztq71CJB3RtS3eXnAjMNj0vTTyT0HXTs9mNqxeRU9qUXr/duKrvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAShTmqg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBF8606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBF8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAShTmqg
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68384439301so1350912d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:57:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798750625; cv=none;
        d=google.com; s=arc-20260327;
        b=pbO52K6V7hAdm7AD/jLE2yhcMZ/kwFeQOnGPxYlDlfq68GMrZ27kS9dNTweBGrn1Az
         7JGYyWkfupzSIkzGeCcz/5HiktuMsydOE0u8uzsUEuScH/VbPCGitQX0zpt7SJnjmOO8
         ZxKjFSwnW3fz8jZy7E8OURpMZp358407oBo17ASYV5JaitHhzSzJHd0ED/Uvsig33P3e
         8s0/IddBHVgouaiPV3D6EMJasnPht/m5URLhS4k3BaNNQNLGPAR9hSH3360FZuZkWTh1
         XzxxIww4gh7bU7XvUZJG+357SH59oj9crJevMdn97qKxD6fkiEuAjAEbcS3eBBNXBRae
         DDlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=lu0ESmoEirAGPTKwgpLfwGWdXaYghPzLiSl4J7RZpoY=;
        fh=bAatEN35BiJ+z6da2BF7LWkFn8iwaieDuP9vLH7Qjw8=;
        b=JOEBjMVLFhgd9MNTZsAWE7Kr08xHAfWJSm8eQivqAIrWY5dTzcBM2THuP0zPWrMF42
         7Rq4q1AKo5FQCS6bpl9BpHZYY+as83D/rYHsylKKSpO9Z2vBiYJ12CFABM3CXEnRqbXu
         /mbeG0HqlND6I0VP+oiY4QgR9u9CWmJfnSrpkbXQqjMIYyYmXSXLBCJclxVSmJIYkQ4u
         wXUAMR1MG2ObSyLAJRRmc4S5pTB7HzNWEAKU31EIKo1VACR9WB11Az38uuf9GZ9Wvi1x
         janIoK9ThYwN3tJ1FPDnalz8rWsLTE8S0Up4uM53W5s5Rn5Vs5yQYIhWFsMz7K1MRCsd
         fvMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750625; x=1799355425; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lu0ESmoEirAGPTKwgpLfwGWdXaYghPzLiSl4J7RZpoY=;
        b=WAShTmqg+MBET4dwRFTqUWkXLunUiat6V1n/gQ/ZlLJmLZJf2KUNnKFMO/fgNVER8p
         i6qnm5oGyC7NsRNt6kYpAANNiugGC+BbvHWEzRQFK15be2zWIBNJJ/T5vHaGq5Ugfl/f
         x7tRmxH2PAeGgAYax2i33wnk1iQ54xApK1atqxZQ7OUQotvLuuRsvm/i+kfbzEsGdDYP
         o/qox/Oi+Z167CJM05FmLFGYdmnNZv7G8V9LQKprZb6v1maRy5Ql/8IDqU1B2qrsX+HA
         le7g4jG+8i3cdl5r+UjcjO46i3lCabn+FxpkkxWCcxhSdJJREyFuQyyags690ii4Awhv
         sQcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750625; x=1799355425;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lu0ESmoEirAGPTKwgpLfwGWdXaYghPzLiSl4J7RZpoY=;
        b=ZPzKWkF759v1g0dkI+Y0W4OhFXqGsYfAQcoUBx3HBW/zXDbdz9df8b73fpFSo5KqGO
         uvoAEzKoxc4NF5IZCo3W1sUpyRecGk5ykFJsYJKu28+EuRGIF1Il+snFJwbazl9SwpIT
         s1LYKUVotG/CP2azIGNgLtmalxGuHoWo29t7B4RjnH6p44PxrfYkh86uIaVi147ecQqb
         V23aqil1DUtrRfdTX6pdy3SReEF+2Rqp+Z+lVBmvkQJxvxbB6sfLRPaTWEE+wwICWKJ6
         m6OHfRrpHtn9WN7uhdN2EB06VKPMtvdPS/3rVE5m4GHeVHpKQzoq1fv7FfR7SBZtdSaM
         ZdlA==
X-Forwarded-Encrypted: i=1; AL+hErGFrJPjkWC+4CEQLaaofcrXy3zJXxNOR5I0LmuejDFxKr93s5gSA78bQpNDIkwf8scTRFSUNEaigwMJY9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJLQ2GT6ns2lZaH4BWY4PA+LqN0/56xUYqXqLdVzcWLciwgZQu
	fgdw8mt1ig0es2M+GEH5ZaubfEJPwLCiRmtBsvOEtTejqt4dlCfMmRMQiVbfzTAadKCQx58D1wc
	Mc2EifksdxBU9byqqC9sLiKMTiHjUiPU=
X-Gm-Gg: AZFdTZfhMUQydirDkSf01bVqP9gTapcxYLHJL18C3C19Tb7aufQGG/AsO7yPOLI4OUq
	VAgeBOgHdCN5ZSrNh1BL4J7WXLHoktktCY5q/3Ud7yIbSnEBh+CKlcOgD5sVCgnaoRpYRC2ekN0
	GdJwZwcvN0fKt90ifzVM9y3ZdVpMsVpuxryTY0ly5y2IxQGPsqLPARgQ/+b3J9MA7bQ9YqyHoiU
	kFQm5mEL8ujx2R8Flkk6Yj58nY7nOFq2l/i6dru4zNLDhe4hqPsG+0b9kVeCuqrNtdPefpsD2ri
	ua4Iq5dqmrvwZlfgFeAjGU4tioxfRwiAOayru5vYrPA3qEHhv9TauYsCenojsuxIZAcePpuywsP
	fzu8pFKwrkLiFNsW0nNKk8YFpY9ygjli3ZFO06eKyjoKEI0oOAAfUiR8/v/CuOeFcqO1jDyLx5O
	ig/4JmvWzX2xhbslEdjTwLmJJzx8w/p2j5DNBBfKranrelK7Cs7Pfz7QRa/GVuei3XMI35gqgAE
	Fgkxf1qHU206Acu6zQcT8NJ6ugwy6zjVCs=
X-Received: by 2002:a05:690e:1489:b0:681:e6d2:be0b with SMTP id
 956f58d0204a3-6820eb89680mr7899089d50.116.1798750625036; Thu, 31 Dec 2026
 12:57:05 -0800 (PST)
Received: from 797543243927 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 14:57:04 -0600
From: EJ Campbell <ej.campbell@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 14:57:04 -0600
X-Gm-Features: Aa3M54pR29dd_9ARI8rU1lwmTeqJYVFOsQYUSRIwNibQu89OQeI6cEvaetyPeHc
Message-ID: <CABXAF11EZz-DpuSU1Va5ZcSMVAWO+VT1MkeQsabvPV+5qEnWkg@mail.gmail.com>
Subject: [PATCH 1/2] KVM: x86: Keep a pending PV kick across an async
 page-ready completion
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, x86@kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Jim Mattson <jmattson@google.com>, Shuah Khan <shuah@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Don't call kvm_set_mp_state() from kvm_arch_async_page_present() if the
vCPU is already runnable. The call also clears pv_unhalted, which drops a
PV kick (KVM_HC_KICK_CPU) that the vCPU has not used yet.

A PV spinlock waiter checks the lock and then executes HLT. If the lock
holder kicks it in between, pv_unhalted remembers the kick and the HLT
does not block.

If KVM handles the completion of an async page fault after the kick but
before the HLT, it clears pv_unhalted and the HLT blocks. With interrupts
disabled, the waiter can't be woken by a maskable interrupt, and a CPU
that waits for it to handle an IPI can spin forever.

This also affects guests that have not enabled async page faults. KVM
blocks their vCPU through apf.halted while the page is missing, with
mp_state still RUNNABLE, and handles the completion in the same function.

During KVM_RUN, the vCPU is always runnable at this point, so the call
only clears pv_unhalted. Keep it for a write to MSR_KVM_ASYNC_PF_ACK from
userspace, which can find a vCPU that isn't runnable.

This happened on an oversubscribed host, with guests restored from a
snapshot through userfaultfd. They take many async page faults right after
the restore, and 26 of 900 guests with two vCPUs hung. This is the trace of
a guest that hung:

  vcpu0 kvm_hypercall       nr 0x5 a0 0x0 a1 0x1      (KVM_HC_KICK_CPU)
  vcpu0 kvm_apic_accept_irq apicid 1 vec 0 (Res3|edge)
  vcpu1 kvm_async_pf_ready  token 0xe9001 gva 0x4e4cd20
  vcpu1 kvm_exit            reason HLT
  (no kvm_vcpu_wakeup for vcpu1)

The next patch adds a selftest, which fails without this change.

A kick now stays pending until the next HLT, as it did before the commit
below. Until then, KVM retries an access to a missing page instead of
blocking the vCPU.

Fixes: e9cb61055fee ("KVM: x86: Clear pv_unhalted on all transitions
to KVM_MP_STATE_RUNNABLE")
Cc: stable@vger.kernel.org
Signed-off-by: EJ Campbell <ej.campbell@gmail.com>
---
Claude found the cause, and wrote and tested this patch. I reviewed all of
it.

I tested the series on bare metal, on an Intel Xeon Platinum 8259CL running
the kernel it applies to, with and without the patch:
- The selftest in 2/2 fails 10/10 without the patch and passes 10/10 with
  it.
- I restored 900 guests with two vCPUs, 100 at a time, while all 96 CPUs
  were busy. Without the patch, 26 of them hung. With it, none did.
- The 114 other KVM selftests I ran give the same results with and without
  the patch: 90 pass and 24 are skipped.
- KVM-unit-tests also gives the same results: 64 pass and 24 are skipped.

With NUMA balancing on, mmu_stress_test took longer than the 2 minutes I
gave it, with and without the patch, and it held up the tests after it. I
ran those tests again with NUMA balancing off, and all of them passed. The
numbers above include that.

I also tested an earlier version of the series on an AMD EPYC 9R45 with
Ubuntu's 7.0.0-1021-aws kernel. The new selftest fails 10/10 without the
patch and passes 10/10 with it. The 114 other KVM selftests and
KVM-unit-tests give the same results with and without the patch.

 arch/x86/kvm/x86.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 8633f92d4d64..10ba5be5bd5c 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -10675,7 +10675,13 @@ void kvm_arch_async_page_present(struct kvm_vcpu *vcpu,
 	}

 	vcpu->arch.apf.halted = false;
-	kvm_set_mp_state(vcpu, KVM_MP_STATE_RUNNABLE);
+
+	/*
+	 * Don't touch an already runnable vCPU: kvm_set_mp_state() would clear
+	 * pv_unhalted and drop a PV kick meant for the vCPU's next HLT.
+	 */
+	if (vcpu->arch.mp_state != KVM_MP_STATE_RUNNABLE)
+		kvm_set_mp_state(vcpu, KVM_MP_STATE_RUNNABLE);
 }

 void kvm_arch_async_page_present_queued(struct kvm_vcpu *vcpu)

base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.43.0
