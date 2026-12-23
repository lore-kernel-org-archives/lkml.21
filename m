Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037492;
	b=eyycEvnzINwb8qaWrH+McwaoZtemQgoXXhIkThiqHMNIqqMiL86R/v27AdodrF5dgXU6
	 ShxZDi8pRD0eeEn8VcJypJ0U45r6UAOKi6eEIITal/XeH20ugJ6ZWtN5/3WnSei45c4mK
	 nnoxpytfYlmZ/t30NXW5wvumUAqrQ40YUCTm75quAk6msgDqeT7Wii8D0rpKg6ERLAwoW
	 SGryGpvMzxHD+Q2z3BGiHjVSNXauZmVuXUJ1jhPWMDi5foap8F0gn8UgjpaGwU7XClxc4
	 6cf505yIpBdXnNvw3hxjp/bV8N/mwqzBTimjVjZn629nAUIxxtLbohkAOaeH0SJFcrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=p0b8sF/z+aBljN/0/mZjoM/CguiCdPjHcnMWZOq3cYU=;
	b=Jdrixr0C1288Nh3yWDnLBM7/MbOPvjeTcRKWMT5JbKV/hYxogPAq7UKzpDZDGmMQAxhi
	 /OK/VTfzlKVppu42MOkM95Y07LPwXvhiRViAyQtQUDX1Kn2JXmDapeNJmghtJQPxxwGAn
	 4FrNAvY1SfQo0aIZIaZDFsX9HGkQLGsHIoGjDw1COcGpKaL3Zi/ABXoP8uHc/t4JY5bBj
	 FE46dlf0T8D2FJK9vQiiO9trtNGFok0J81ri7/MqVMi//Tj8m1rmpJszGkh8BtdLoQZlG
	 0BjARo8PljXOO3Gaqoh+KQm1oo+27Tzq0iC7Og1B/VfhC5RmZvbtxTDdRgLbchz0KTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EQR9zQx6;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE69606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE69606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EQR9zQx6
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce3e8479190so1884797a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798037492; x=1798642292; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0b8sF/z+aBljN/0/mZjoM/CguiCdPjHcnMWZOq3cYU=;
        b=EQR9zQx6onrvFd8glgBgyCVad4eg2fHr0HdKPiIVJiOxFPzJl3XkHCR+Bjchnk99jz
         apggrJKc+rNllj4Fp/HS2aj63w7eZjsd7ryMhccjXhVnMK8TPlTZvqZORpoNAZ83aExa
         z0UrX1I0sad0PRnAyaXa4ZoJ0V17T9QS1m6xf/Ddn9BNYEvtV/Yijnn3DvUC2isW2LcR
         ZHUBIIP/Qbcg7IMQOaNQUkeN1ihDrtmxHx1HqBJZwMAlNubuIBx6/SiEjnaKKa9NAQm1
         8cp1P3ZAVZyZO2gstsHs0fwJ9QaMkDaTytWlQBLy5Tng4Ig6Tsfn2INlmldgn0ebaki4
         nxBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798037492; x=1798642292;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0b8sF/z+aBljN/0/mZjoM/CguiCdPjHcnMWZOq3cYU=;
        b=fCCaBGSP9R4I/eiFQOcCJyF9JC71pY7Qr2vILm5YIRnmE8dqmPRo0D2I9zBH8Xot+o
         PLW0LzaSGJ22MLJQSuIPsY3kCk2PVXVSaoXzU8DLGROhMDfnaN4UwD9XEkdK7+xuhzRu
         l1tOTd43DujSaRlBkeVIiUdywW0cUmHtFhLYe9tPur6+/tg8HEzXBkkVTiYG4nE/1DQ3
         MXRet7iskSRsHNiyI1xFh2vHXfM846c8PbrQaWJ+7ySXQ0hS+Z6XalrUpg3w0phfp4l8
         8SxVbc0ZZtgFfcDtd3oTDYB0ZAxzzeaywtO7CQqs724hrZ88gPuy9bmf7OZOrePD1Z80
         Qg4w==
X-Forwarded-Encrypted: i=1; AL+hErFTgTeG9kxI65NpoWQ4oGLorlSJ/qQJZtGfx9xENZHPmJvAqA/iS1iasas9MrdhWx2p1FUKHoJnUsk5SVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9GxA1jlI2gsRn33SfyyHvsnjM+g9sSrVr0bAw3WoxM0di+Bbv
	qGBKKFh7pHF1Z+v1e/w0VlWp2FH1BwL4Rdf19+iFL3pb7TF7P+skGcck/9jYKPU9AIBPBy1cnWh
	ClFjqVw==
X-Received: from pgvo7.prod.google.com ([2002:a65:6147:0:b0:ce1:67b4:e6bd])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6372:45a4:b0:42d:2b03:e7e6
 with SMTP id adf61e73a8af0-430dadded6amr5546120637.8.1798037491397; Wed, 23
 Dec 2026 06:51:31 -0800 (PST)
Date: Wed, 23 Dec 2026 06:51:30 -0800
In-Reply-To: <20261223143206.390740-1-holyting07@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223143206.390740-1-holyting07@gmail.com>
Message-ID: <ayvf8hQYztBIo4Hn@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86: Read YMM registers only after checking that AVX
 is usable
From: Sean Christopherson <seanjc@google.com>
To: Kyungjae Lee <holyting07@gmail.com>
Cc: pbonzini@redhat.com, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, hpa@zytor.com, kbusch@kernel.org, x86@kernel.org, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 23, 2026, Kyungjae Lee wrote:
> Fetch YMM operands in x86_emulate_insn(), after the CR0, CR4.OSXSAVE and
> XCR0 checks, instead of in __decode_register_operand().
> 
> KVM reads YMM registers with VMOVDQA, which takes a #UD if AVX isn't
> enabled on the host.  The guest can set XCR0.YMM only if the host supports
> it, i.e. the XCR0 check in x86_emulate_insn() also protects the host, but
> KVM reads the registers while decoding, before that check.  As a result,
> decoding a VEX.256 instruction on a host without AVX takes a #UD in the
> host kernel.  And because kvm_fpu_get() disables softirqs on non-RT
> kernels, the oops panics the host even with panic_on_oops=0:
> 
>   Oops: invalid opcode: 0000 [#1] SMP
>   RIP: 0010:__decode_register_operand+0x2ef/0x350 [kvm]
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> This affects CPUs that don't support AVX, and CPUs where the kernel
> disables AVX, e.g. with gather_data_sampling=force on a CPU that doesn't
> have the updated microcode.
> 
> Follow the approach used for MMX operands, which are also fetched only
> once it's known to be safe.  XMM operands aren't affected, KVM reads them
> with MOVDQA.

Paolo, is this the fix you had in mind?  Or were you envisioning something more
comprehensive?

> Fixes: 4cb21be4c3b0 ("KVM: x86: Add AVX support to the emulator's register fetch and writeback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
> ---
> Tested in VMs: without usable AVX the host panics without the patch and
> survives with it (kvm_intel, and kvm_amd under QEMU TCG).  On a CPU with AVX,
> the kvm-unit-tests xsave test passes and KVM selftests show no new failures.
> 
> I used an AI assistant to find the bug and to write the fix and the changelog.
> I'll send a reproducer to the maintainers privately.
> 
>  arch/x86/kvm/emulate.c | 18 +++++++++++++++++-
>  1 file changed, 17 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/kvm/emulate.c b/arch/x86/kvm/emulate.c
> index e071b1de1dac..2b07f30b9450 100644
> --- a/arch/x86/kvm/emulate.c
> +++ b/arch/x86/kvm/emulate.c
> @@ -1086,7 +1086,6 @@ static void __decode_register_operand(struct x86_emulate_ctxt *ctxt,
>  		op->type = OP_YMM;
>  		op->bytes = 32;
>  		op->addr.xmm = reg;
> -		kvm_read_avx_reg(reg, &op->vec_val2);
>  		return;
>  	}
>  	if (ctxt->d & (Avx|Sse)) {
> @@ -5271,6 +5270,12 @@ static void fetch_possible_mmx_operand(struct operand *op)
>  		kvm_read_mmx_reg(op->addr.mm, &op->mm_val);
>  }
>  
> +static void fetch_possible_avx_operand(struct operand *op)
> +{
> +	if (op->type == OP_YMM)
> +		kvm_read_avx_reg(op->addr.xmm, &op->vec_val2);
> +}
> +
>  void init_decode_cache(struct x86_emulate_ctxt *ctxt)
>  {
>  	/* Clear fields that are set conditionally but read without a guard. */
> @@ -5340,6 +5345,17 @@ int x86_emulate_insn(struct x86_emulate_ctxt *ctxt, bool check_intercepts)
>  			goto done;
>  		}
>  
> +		if (ctxt->d & Avx) {
> +			/*
> +			 * The host has AVX enabled if the guest does, i.e. it is
> +			 * safe to access YMM registers only after checking XCR0.
> +			 */
> +			fetch_possible_avx_operand(&ctxt->src);
> +			fetch_possible_avx_operand(&ctxt->src2);
> +			if (!(ctxt->d & Mov))
> +				fetch_possible_avx_operand(&ctxt->dst);
> +		}
> +
>  		if (ctxt->d & Mmx) {
>  			rc = flush_pending_x87_faults(ctxt);
>  			if (rc != X86EMUL_CONTINUE)
> 
> base-commit: 692aec42b44998269c8c70b6160b127308bc9114
> -- 
> 2.43.0
> 
> 
