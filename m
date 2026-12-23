Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052984;
	b=O2iLc+KNtCfzVT7C6Ytj+cOpoQrVe7fjqgb8qJmLgS3O7JJkdC3+6H7qMlkGZ0+iJZ9L
	 7Kpoqbt7jNXusuCG/ZJf1PL/BR0OIk8Z1UKx31fE7TMop93xCw/HUYjAPAGOCrUah2tEr
	 c/M1z87ExbmtUgRwpiOQ91k2zPcWSWEvGchuApYW5r0y5Pa+YDLVj4WBcPAwN/tmfzYKR
	 zuLLT+15ePllcFD3uQ5sV1LH52adsti05/FHFwHQkXfMx7PQzkkFm6xegre0SBSbMvMDF
	 STgEu4ASGzvcngNMuRn+cSfhTb+MGnV5j8HWUIxYZkz5dQuWHfBaE5imv3mtXHg9nLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052984;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7jnJPUN3SFn1axZuPKPg9W+XDD6aP8PAYmfIMA1xuIg=;
	b=bqCNtV38N8Hmf5w8y6BKDY/vQgx45CCk9g7Sxq1A5IYJWJ9+shcnrMiRi1buH3CYnibG
	 6wlukJjGjC30MS1ftrkLOW5o104z96qR0tVuhBsjlB8EIFRt3MXi1Fjvq+fnqFu25N8Pr
	 g6RrthmzzvVv5TWI+9c+eRJvlIJkuVL/Z3R2o/Jh8bsYNhMcaoayUgIi7M7ALFeAneEJF
	 ezDTw8NDmt2gVUEWbNKDuxktoFbKZKsLuMbcT9eZZC71EMeuyyehzJxkIFPO5QAOtFiNt
	 fvPfjtNcgOrczh3Df5pHhXjbwUA7OWBpzwG3cJbPVSHPdD4ncBJnWb2VstLpa7ORZOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmnaBrfj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1336606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmnaBrfj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96E9A1F000DA
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798052984;
	bh=7jnJPUN3SFn1axZuPKPg9W+XDD6aP8PAYmfIMA1xuIg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WmnaBrfjPL66jnnLHcBIpO4g240vEUfIHrocfd9SrSmXrSVt6L08OAH0YFJtPsq0A
	 OxwN8PoYWB+ujmkQ28onLPN7bb3HMXTWTGIUsL/uD50+9R95wFxav+VK00s1hRG0Lu
	 Je+sxvNTEWdDCIPNdRLsc94gUFOkRclffJOZqDDCk2P4BQHT4BVK/X2i07hQo/dUnV
	 DRUKColZs6AydXw+vL8rzyLFiYWy+cK8Uy8z6eSJtkBJUNqEdQq57krZxRsX21oqJc
	 cm9w/4Fcwl1DKdhQ/tGlIxWmaX5awgmGCqRakocAFlhwDdMkgoWJK7Ahy1ZifUXDgJ
	 /feMZ12cdqS0g==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55ca0025c1so352796166b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:09:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHPEFBK43nvoflx8E/j8qHrUQi4MkdE3b82kzmiIpVFTZVKE3uH+y/Q/6enmrS51atNjbz9y0SDRwNfM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIPAwMk/sysggz8LyurA4hcTbkfsOS5G68qo/U1B54Swx41/x5
	1XqrH6x7vE8dVc3BAeadILqzWD62TJjQlZUfa4+SbBXQ5PGOB6tQ5mN6AUwnDbFNMACqfBTH/1G
	8ytzjITMZ+dpxik+M4xx/DpkpJBU0KrI=
X-Received: by 2002:a17:907:94cd:b0:c55:699d:1b19 with SMTP id
 a640c23a62f3a-c59ea80529emr548894666b.21.1798052983575; Wed, 23 Dec 2026
 11:09:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6b2bdda6.17e21be8.380889.04d1.GAE@google.com> <ayvi1se3RJa6sm3_@seanjc-mac.roam.internal>
In-Reply-To: <ayvi1se3RJa6sm3_@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 23 Dec 2026 11:09:30 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNG5Q4Kih18izR5h0zM0+C64umyQKUU-VGy_ifKtsXoXQ@mail.gmail.com>
X-Gm-Features: Aa3M54oXg9cCegSIxgUbA4sdAg2f0v3VnChwF90OKaHXmiXZouTALvvWHHroN9o
Message-ID: <CAO9r8zNG5Q4Kih18izR5h0zM0+C64umyQKUU-VGy_ifKtsXoXQ@mail.gmail.com>
Subject: Re: [syzbot] [kvm-x86?] WARNING in kvm_requeue_exception
To: Sean Christopherson <seanjc@google.com>
Cc: syzbot <syzbot+cc90293880defa8c5eec@syzkaller.appspotmail.com>, bp@alien8.de, 
	dave.hansen@linux.intel.com, hpa@zytor.com, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mingo@redhat.com, pbonzini@redhat.com, 
	syzkaller-bugs@googlegroups.com, tglx@kernel.org, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 7:03=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> On Wed, Dec 23, 2026, syzbot wrote:
> > Hello,
> >
> > syzbot found the following issue on:
> >
> > HEAD commit:    64d0b2eb8742 Merge branch 'wait-tail-only'
> > git tree:       upstream
> > console+strace: https://syzkaller.appspot.com/x/log.txt?x=3D14009983580=
000
> > kernel config:  https://syzkaller.appspot.com/x/.config?x=3D745ec80abea=
45127
> > dashboard link: https://syzkaller.appspot.com/bug?extid=3Dcc90293880def=
a8c5eec
> > compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.=
1.8
> > syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=3D120099835=
80000
> > C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=3D145e1773580=
000
> >
> > Downloadable assets:
> > disk image: https://storage.googleapis.com/syzbot-assets/76ed17387ef5/d=
isk-64d0b2eb.raw.xz
> > vmlinux: https://storage.googleapis.com/syzbot-assets/1cb98baf26aa/vmli=
nux-64d0b2eb.xz
> > kernel image: https://storage.googleapis.com/syzbot-assets/ed70458a0862=
/bzImage-64d0b2eb.xz
> >
> > The issue was bisected by AI to:
> >
> > commit 1b30e7551767cb95b3e49bb169c72bbd76b56e05
> > Author: Yosry Ahmed <yosry@kernel.org>
> > Date:   Tue Mar 3 00:34:02 2026 +0000
> >
> >     KVM: nSVM: Triple fault if mapping VMCB12 fails on nested #VMEXIT
> >
> > reasoning:      https://syzkaller.appspot.com/ai_job?id=3D56ebdc3b-0fef=
-47fc-964d-c4a28c3486b0
> >
> > AI-generated root cause summary:
> > kvm_requeue_exception() triggers WARN_ON_ONCE(kvm_is_exception_pending(=
vcpu))
> > because cancel_injection (svm_cancel_injection -> svm_complete_interrup=
ts)
> > clears exception.pending, exception.injected, and exception_vmexit.pend=
ing via
> > kvm_clear_exception_queue(), but does not clear KVM_REQ_TRIPLE_FAULT, w=
hich
> > kvm_is_exception_pending() also checks. During nested VM-Exit on SVM,
> > nested_svm_vmexit() can request KVM_REQ_TRIPLE_FAULT (if
> > nested_svm_vmexit_update_vmcb12() or nested_svm_load_cr3() fails) and s=
till
> > queue a pending #DB when vmcb01->save.rflags has X86_EFLAGS_TF set
>
> Nice.  That explains why nVMX doesn't hit this.  Needs a comment, but I t=
hink
> this is what we want:

Admittedly I didn't spend a lot of time analyzing this, but this feels
like fixing the symptom. I think there might be other ways to end up
with L1 events and a raised KVM_REQ_TRIPLE_FAULT. My LLM tells me
there are, but the scenarios are too complex for me to digest right
now (nested_vmx_abort() raising KVM_REQ_TRIPLE_FAULT and
kvm_check_and_inject_events() still handling an SMI/NMI?). Those won't
trip the WARN but it is still corrupting state after a shutdown is in
progress?

Why not prevent injecting events if there is a pending triple fault,
which is probably the right thing to do from an architectural
perspective?

Something like:

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index d99ba2cb239ea..dee44e5ec58b7 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -7654,6 +7654,16 @@ static int kvm_check_and_inject_events(struct
kvm_vcpu *vcpu,
        else
                r =3D 0;

+       /*
+        * Bail if a triple fault is pending, e.g. due to a failed nested
+        * VM-Exit.  vcpu_enter_guest() will abort VM-Entry anyway, and
+        * injecting events can corrupt vCPU state (e.g. enter SMM or deliv=
er
+        * exception payloads that cancel_injection won't undo) and trigger=
 a
+        * WARN in kvm_requeue_exception() when canceling injection.
+        */
+       if (kvm_test_request(KVM_REQ_TRIPLE_FAULT, vcpu))
+               return 0;
+
        /*
         * Re-inject exceptions and events *especially* if immediate entry+=
exit
         * to/from L2 is needed, as any event that has already been injecte=
d

>
> diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
> index 81d768ec8241..d5470919919d 100644
> --- a/arch/x86/kvm/svm/nested.c
> +++ b/arch/x86/kvm/svm/nested.c
> @@ -1459,7 +1459,8 @@ void nested_svm_vmexit(struct vcpu_svm *svm)
>          * right now so that it an be accounted for before we execute
>          * L1's next instruction.
>          */
> -       if (unlikely(vmcb01->save.rflags & X86_EFLAGS_TF))
> +       if (unlikely(vmcb01->save.rflags & X86_EFLAGS_TF) &&
> +           !kvm_test_request(KVM_REQ_TRIPLE_FAULT, vcpu))
>                 kvm_queue_exception(&(svm->vcpu), DB_VECTOR);
>
>         /*
