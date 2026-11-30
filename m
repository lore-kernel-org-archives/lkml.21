Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796012908;
	b=qtgGWjTwIOXS17V8WwEhDZ61PXyGMgvCVJvQIXFqBeJv0NmRpbgjR3WqvZa0x1GBJpAd
	 zCCaCtKn5nFKk9++ZnMCjPLzdb1bS8SRCAgbAc9ELkJqHgMq4I5esfwNigc4eVyZYGmZ8
	 +voETeKDeF51wQSlAqzr1JT/YLZQqonyipLLnH896u+qmTo1RFyucRZsRETIi0Tcw/BM7
	 GhWYhONcpvM/De0V4Mw2tpM1L04PW9fE1tyyVcXvO5y/9k9qBgOA6Yax2htGX1u8cGZmr
	 VUD89r4F3Y3aP8CAv4rj6B1UeOxr24cQEGLa43VcJhRR6Z5JqLsubGV0jiqAAKLVcbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
	b=fB+EMqzkZhd8FhXvOTsv8ab3I3KIRrYo1SKHysnocoHvs44dDh5TVwaUqj+vIz8NmAFO
	 MPqqPJFsnkTFk6RY1F8H37X/20hrU0rXHjnkEjq6+Ji7/gxweBCf+5kVQBdy1utvgGtgr
	 uPNvNyUU8RgyWpaf85HiRcqYxQTpWmriU69RAKE+vARD4sCdB/RVVCiym/J65i507arVX
	 0XOssAF4hPg6iQEfusLJyipOKxFequjSdwjgbNnZar8LKxScUOSh8O7CVP9lrtnrcEb2I
	 Yb6ua8Qdgl06iEeOqhAMmheSTMcC1Wkr/TaisXei1RlOiGyWM1k2GDkENLbl926/3oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=VrnemGUR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64384606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64384606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=VrnemGUR
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so40923625e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:28:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796012906; cv=none;
        d=google.com; s=arc-20260327;
        b=ADjqBFuhye9X1ijdw3Qvw/M2ER3O5TQCwxmpEcMMy19D7+ERB5+uKKKWEYDIkir2x+
         kxGZ3njqR0sXMlYUrbsKhJlgG+PJyOTRQnq1OJgTvIa/gF925mfb2GdlqNNFzWqyGsZQ
         WEfHLvpvI1ScZBGltREg/FXPW/rbMg0UWjqSccpXCDPAYyasIfF9bmTwlyYG87vFkCUL
         HkCYTxM8kGwbfhqId11hBeXYo4NAkFGZWVkW+ZCcs6nusx9Ro0iybgOYlW2EFiDWbV0d
         aSnLMNBwxSTaP8ROhs3cjQmuzC7mguDOJwb5EuhIMa1N6SPiw5W3LKJe1G10PjE/vhCI
         Aqog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        fh=9rzryaoUTVbgcbZ2BeVZ+/tT5XFVjbjbs7bAL+h4yuo=;
        b=knY42Pe3BR2u+ALnoOl5+0ePGOwu8QD0Y1svGBZnSB/+IYXSVR/L4g/59Wu4r3rCeV
         3PUUvYe/ZWR3iXVw5Y6StzJNjbqB7Aj9beZkkQ78XVzbIU9uMl/gn9e8S10g+gz36bFY
         +xgfVg99FUCxiVe3+yAYYm/A2RK3ckGFqlbphumcHYA/yG1YknUoG/NfI1jr7o45k0pX
         U55zlGXhjqYPJdQlvEq7B2bLUYRStZBftsbZt6mfCE16/6KmU9Hgff2hONCP3heBdi6N
         zF2PrWRNKKDeFZrNEK2gCLx/cqX2xePibWu9KbgoShgOvcMUciruWKfkOCtqSgZo6dVd
         igOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796012906; x=1796617706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        b=VrnemGURj8LkksRVP6uHhXVC0EjeDecNDKEcTO4OZUIkW2IjJQn3kxlZV0cZRibGqZ
         NKvlu/6/4x24DvMrIpelg2LkLJALNWZXiBIod0B2Wijf8QX/ZPeBi47FFAUvUJuIgAkA
         AYHQhxp+jY+iKEglXsmPz11cvb65Ok8YraXtOcFoQnCRyfQacQ4r0Nwbb8YvHYOQmlui
         d/dWY9xxnlqe1ZJWhXYJi0u1p6tfnL2sqwKx3PkBDKG89OEVrqq59HfVygSYvMMOGvle
         hOJIKn5X2FbczlXY38k8B4/48jLuJeTnRsDIgHilmYiMRH8xGiMPMPLb2T/NgMD1cesH
         k8kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012906; x=1796617706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        b=pfYOIMao/hSznr0i/CtfJXLNK6/7m2SC0zFOa5EUTUpMYV5MaijzBI1jAoat42BTP+
         1/YVMvK45xEoe+IcCECJ/vg8MOWclCYVhAtaavvlfJBZctePLNIFaCWwC4o7KuOCAHmb
         XjpjfGXbnd2Xg2AhkvUHb0wWDmiGtFSwyVj7G1rmk91rC2h5EHd9WF4SPA6zrrVu2eqJ
         oEFdUA79DazE1OxZAItrsgM0ZJYkRwiEvEd4Kjnx0hbqDF8G/5+bdIhNSu8SOk7GqQQ4
         2RcFx4iR2dRvq6aiubP8bhpyZPzfsPUYF34VyprLbuj63XIM92t+Dgbp4QQLMoWx7rdK
         /alg==
X-Forwarded-Encrypted: i=1; AL+hErGBV8I4lB3pLfTUr93seoNZ6cmHFJR/I+qDNukLHSdLwNo05p02veW6qoYSwqpbEJvWOGS5zqW3SDUQNWw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fMMe9cnvVWyZfRalgNPP3P1CsvO0M1WXO+XbNIQnnDADulAPW
	bzQCWI91klpgXsKXLNJeXw/f60aNbXJA/6rjX/LFXnceOvXK8Wds3oHOph3QQDVWY/mzUSfG4tm
	BiWrjWmZeC2UQ93ml3nX4whZaJhLbtz7l0TPBRdD94g==
X-Gm-Gg: AZFdTZelixOibgiHjkl5UQyTjtzmaF5xXbxBAhfCCbgbThTm1qWDGLuUgLNkwepJvX8
	7x7+30Cel9D2F3NvLmGTuhKl+2/Z+RzRZNDoZrHiPxogTHO4bFvPRee7h3ARDVQIawaFh4Vl04R
	FwVHKgY4fu19/OE5wyQ5Kj3QHVEAl8bYPidjf4uaQ4T2g/XvLdP2eW5gyAHs/SJhWbi4sV+s8yj
	vb12kJZ6uWIzUbGF01nKLc6dC15wUJnYfq7TUQjvAldXPMLsN/GcXa6AjCgF3caq80ciS2YLTGB
	A35Eeur+Z2oh7aOohEkEF0AmOQyJCqgw3EmPjGMJdskIaMf+56beyHg0zIS7bCRXJyAzHmzlWkh
	UtMbfxAL+cUVhYsqz4LWXHpUSI1fXqQzJ5YeWt4dewXvwaiQmFF78Q1EbsR6rys+SgRADYdWfnK
	VR7VWayOHQ4JrB+Tz55T/tlSesPkw9J9TvTc11Y+5gKDa/7bknHPQkglGk
X-Received: by 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id
 5b1f17b1804b1-4bb887e220emr640715255e9.2.1796012906566; Sun, 29 Nov 2026
 20:28:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118062104.2912910-1-den@valinux.co.jp>
In-Reply-To: <20261118062104.2912910-1-den@valinux.co.jp>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 30 Nov 2026 09:58:15 +0530
X-Gm-Features: Aa3M54qqFvFmFNjmocDsPDAQ3XqFDdKuyQLTXkZzJ2f9pyxQ5TyaI17e1QF_Kfw
Message-ID: <CAAhSdy1RgEj1MwuiCz1e+-i5-ssT4hJQuWWgiOkvU9W33a4Zcg@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Run vCPU timer callbacks in hardirq context
 on RT
To: Koichiro Den <den@valinux.co.jp>
Cc: Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 11:51=E2=80=AFAM Koichiro Den <den@valinux.co.jp> w=
rote:
>
> On hosts with Sstc, kvm_arch_vcpu_load() cancels the vCPU wakeup hrtimer
> with preemption disabled, including when called from sched-in preemption
> notifier. The vCPU reset path also cancels the timer under get_cpu(),
> with or without Sstc.
>
> On PREEMPT_RT, these callbacks run in softirq thread context, so
> hrtimer_cancel() may sleep waiting for a running callback, which is
> invalid with preemption disabled.
>
> Let the callbacks run in hardirq context on -RT. They only rearm the
> timer, update interrupt state under a raw spinlock, and kick the vCPU.
> Similar to commit 9090825fa997 ("KVM: arm/arm64: Let the timer expire in
> hardirq context on RT").
>
> Cc: stable@vger.kernel.org
> Fixes: 3e1d86569c21 ("RISC-V: KVM: Add SBI HSM extension in KVM")
> Fixes: 8f5cb44b1bae ("RISC-V: KVM: Support sstc extension")
> Signed-off-by: Koichiro Den <den@valinux.co.jp>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Queued this patch for Linux-7.5

Thanks,
Anup

> ---
> Tested on SpacemiT K3 (which has Sstc) with an -RT host kernel.
> - Without this patch, with the vCPU thread running at say SCHED_FIFO/50,
>   just booting a Linux guest triggered "scheduling while atomic" splats.
> - With this patch, the issue disappeared.
> ---
>  arch/riscv/kvm/vcpu_timer.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/arch/riscv/kvm/vcpu_timer.c b/arch/riscv/kvm/vcpu_timer.c
> index adbd1617b78a..79500aa61130 100644
> --- a/arch/riscv/kvm/vcpu_timer.c
> +++ b/arch/riscv/kvm/vcpu_timer.c
> @@ -98,7 +98,7 @@ static int kvm_riscv_vcpu_update_hrtimer(struct kvm_vcp=
u *vcpu, u64 ncycles)
>
>         delta_ns =3D kvm_riscv_delta_cycles2ns(ncycles, gt, t);
>         t->next_cycles =3D ncycles;
> -       hrtimer_start(&t->hrt, ktime_set(0, delta_ns), HRTIMER_MODE_REL);
> +       hrtimer_start(&t->hrt, ktime_set(0, delta_ns), HRTIMER_MODE_REL_H=
ARD);
>         t->next_set =3D true;
>
>         return 0;
> @@ -148,7 +148,7 @@ static void kvm_riscv_vcpu_timer_blocking(struct kvm_=
vcpu *vcpu)
>                 return;
>
>         delta_ns =3D kvm_riscv_delta_cycles2ns(t->next_cycles, gt, t);
> -       hrtimer_start(&t->hrt, ktime_set(0, delta_ns), HRTIMER_MODE_REL);
> +       hrtimer_start(&t->hrt, ktime_set(0, delta_ns), HRTIMER_MODE_REL_H=
ARD);
>         t->next_set =3D true;
>  }
>
> @@ -256,12 +256,12 @@ int kvm_riscv_vcpu_timer_init(struct kvm_vcpu *vcpu=
)
>         if (!kvm_riscv_isa_check_host(SSTC)) {
>                 t->sstc_enabled =3D true;
>                 hrtimer_setup(&t->hrt, kvm_riscv_vcpu_vstimer_expired, CL=
OCK_MONOTONIC,
> -                             HRTIMER_MODE_REL);
> +                             HRTIMER_MODE_REL_HARD);
>                 t->timer_next_event =3D kvm_riscv_vcpu_update_vstimecmp;
>         } else {
>                 t->sstc_enabled =3D false;
>                 hrtimer_setup(&t->hrt, kvm_riscv_vcpu_hrtimer_expired, CL=
OCK_MONOTONIC,
> -                             HRTIMER_MODE_REL);
> +                             HRTIMER_MODE_REL_HARD);
>                 t->timer_next_event =3D kvm_riscv_vcpu_update_hrtimer;
>         }
>
>
> base-commit: e9bf49bbc4227048685c78f97e1446845760df4f
> --
> 2.54.0
>
