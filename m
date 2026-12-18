Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612583;
	b=ier0ZEFB74p05R+GAo+QQG2dEBeCiQb2ymLb8S8nxCXGrBQa9JNxH2kOlTmODrlClJbj
	 bqSyys6UQDk1U0QzdkF0JyCXVU9e8cAK0r4R2a8rkXYMNdI31xeus9UoeCv97HoM5fzbZ
	 F2+BLrkNGZ79kRGAotiwtpHcRci1T0bkyHUTD6PZ/S6ozND87tDC7nKkh9dqgGiGCzU/a
	 JWI4DmDxo80TATKhHGUUUacMq4HrLD3jMsatMhQVhSChzTXwVEpQcfqoijJ7qkdHAuAPd
	 60f6YPim1YFakDWOqfkpFPmdYo+Nk+NcUtFEYlipJqcURznS6Hjn5SzFf94CJPDKQbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612583;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=5QMxeE5KrWtOxGiTCJ5ORmxaBX6T2FYjJBtJ88/Dtgo=;
	b=xQnwYfTjBSvueGp75xKLug+l7L4VzGGqcamXMEQ7rAoE9v+R2SqbzLtwlGgZfVMWZRyn
	 3oCpZh8s6EAXNqvEL/3CVfXRysp36Emiu33GN2umqO4VF2OhD0HO7n7qeq5zBNYRcj6fu
	 tjF39SWOIUxSyUdzZfv51UMtHTJF7CX5P98/4I0aH4IbT3PV+PXAwgBsv6uyF0MHUz2fc
	 4BN0ex4LZ3Uo+idEUZiyjPmaMFY5udeW6lK3izyYSbuDSmpa+x+2DkKhzRJ8DP9G0r3mv
	 hhm1U2UV5fn/Y/Pd+oN5dAbbKGauBz7fHUOhjBQMSDYfS/TWlLZdiFcYU5RFERbMC0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mr4+hk6h;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sss63fbl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BCF606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8BCF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mr4+hk6h;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sss63fbl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797612581;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5QMxeE5KrWtOxGiTCJ5ORmxaBX6T2FYjJBtJ88/Dtgo=;
	b=Mr4+hk6hldvLg6mxax1N8837iwblJKOu+3DHTwOkgiK3X0u6LgqlWNRR0Z7PpfcwfNwIip
	XutenrzJFGw4r2smyhHOwlQGbb9MEJ2SwUokx2ZGnVngVRC3xhWCc8+h/0fh7NVDybrnmE
	O0vkj312aoJKGIwNPkI5xP/mKpqtx+A=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-167-JBy0RZRLNxOAUKFYNoAoZQ-1; Fri, 18 Dec 2026 16:49:38 +0000
X-MC-Unique: JBy0RZRLNxOAUKFYNoAoZQ-1
X-Mimecast-MFC-AGG-ID: JBy0RZRLNxOAUKFYNoAoZQ_1797612578
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53a47041bso17780595ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:49:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612578; cv=none;
        d=google.com; s=arc-20260327;
        b=jnI55XvSc12m/9yNRVOQBJK4crFDpkzs23Vt6U9QmMZrKUkwAxedoBbeTeS41t3H1t
         gf6Rg+6ulQMDV1JQ3HNNQEYqkCrnZnT6crGof/U4O5TiGPUFfYyTV2yeoIy6cbboGCVX
         kJ531WbOJhz0XXXGbjLrYwSgZde2iSYx//75JXR+8H6fdbIX2g3LZ170xrTKRt9Qp6p8
         Mdq0BfnmsS9mz3jHD5tYzMGCSMy5YdONhnL7h+4+S7x5QKfhz7odhEe8Thfx66r9jrAG
         VNFpjeXkO27By6OCqkutOoMUS5vvSojphqABpNmpIACH6IfTopY7uXC1WuYIOOohMP/L
         FexQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5QMxeE5KrWtOxGiTCJ5ORmxaBX6T2FYjJBtJ88/Dtgo=;
        fh=ly/SuXSS7cL63UfLPc/szDxj+6LDgnbHw2bV7xKgsy4=;
        b=HJQAYqdu1Kj5EhSTxBBIOLG/8wjxV91/Tb/sLOGNN2krm6vs3gF+yg6mKxqMGLLBfg
         21BiVuUtTf13faWQM6wK1qtZpK2MiYpmSJLwwGmdWruJIPB2dyvzJWEBoyLdMGSnbKsu
         XMWvwdptObXrCVbamW9dDHBtcsvabqdMwF3KhQo65hGrYrD92rIjHUsl6IQuF13symcL
         7hRtsAKo5PrU4NZsEcCUMGf0+UDImez0qnG8zNU6W4MFbVZ9SaTe8rM4Sox8xuPtj5gc
         kbhsHxjnT66iWk2vRqwteY6/88MsD8WsA+TJ1ISgDDrjycra7PtQZOhknigkhKK7a99k
         oB8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797612578; x=1798217378; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5QMxeE5KrWtOxGiTCJ5ORmxaBX6T2FYjJBtJ88/Dtgo=;
        b=sss63fblXOhFXmc+UX46Q45QoV+7rf1NY+PJjASZclf3H0fH/8Osv61dk8gCKdhuQ3
         d3LEI9xCuNb/F2iBT+e5BRI1rk9KNnk/HHelj6IRGWcVsd1aDimOpcD9Y8k/QYlU+Yxc
         6ptQCBiSaLgWKhyk2O8YKZhwmp1QY7cwdzTByaEhFyX4uykowVwbVAk+wQsQKFS2ag3e
         xfPTf6B3V9qE+1Abn8OY3C1tlPrFsqFxQdMicKPKdpSbYHgx3kdu+2AF+MI4h/ftPPz2
         P7sbNo9CahLGVF4+JgSlJVrvuNctbctKe65Gd8KnvB9w48ZLwXZN3eBeEhljZLvvvwP6
         MgoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612578; x=1798217378;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5QMxeE5KrWtOxGiTCJ5ORmxaBX6T2FYjJBtJ88/Dtgo=;
        b=pxMsasDHFA2QJFGExfhNMNf3pqYUke5AsdG6hN4HEnETT9EBf7nuh8W2A6sDDnDy98
         Vyf9d9/2mac7LV8Cg6QZnJBkVKUVp8tm8m59uSvmPXg54NnDQ36QmvkogUqtQ56S/M3f
         jycndkonSytHcOnLqdQXA4oHsuBUMD+4/XmN83x2S911u70EYKeWiMUi+3/drk49vwM8
         fik6bYpYKYJDmH4CoFx1qH5oVZR1EEDaPs+9dLegjm+nvz6huZW5wQjUUMxfzWgKPh0Z
         /UlvhocSTtH59/dZzI15o9b5aIxCXyfpFAczZI5qzgmB/7+/iCd5wohUB42YAJ9cX4hp
         7MnQ==
X-Forwarded-Encrypted: i=1; AL+hErF88yhiIkgsC6v/WwpuMvABXyMSp1ZPUtp210kdYYu2DIHKiZcxUp6Fj70KDyniDAOaCJaflri8s7aONTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpDAlKZYjr/WKNq2bjvcwYnDSXBWBMIu6YPCqKt+qQeP6oK1mA
	dZRL/hsyF3LuUQ6K0g8WKreREAT+RpxeRrWjd8ZLPbOFOMao68ZwtKJEecno6vZN4oGZcI4AffA
	TdRpKYcuwxg74qDTfDtwOAC0hmOcPSlLwAUtKKfdJiqgsSvdHkniQJRyvcUyPK7xFV6G6RgySJn
	X2+34usJJoL68Aatm3VBz5kCWbi+i1A6IRGpFWBIct
X-Gm-Gg: AZFdTZezc8a4KqOgeGL0H+E2ZLWSjzcCdAylqYRpjfDZTi2CAIN11lbe1ReH0DDUPR8
	+v1/PFF2i5+ySmFBAaLdCCy2Ov0pP9dFYxoWjD9Z76hzExTTzUdwusBzxS3pHI/8SN09OMEHDk8
	tBWXMzooxSaDk4WXAgd87TyMckA7Ldghpl18aVw7ucSVgjthd0yZXOZnF80p7E05i5TBuPqZmRX
	DpLdDwq8XpfPslxb+RpCxN0FO4FbYBquoVQ+CvJyYzx2n/wIwP5/SO30P5a+hc+WWKLQsxNCya/
	fC7jj+XEBMuOdX80a6AbYs3VxTCOrtU=
X-Received: by 2002:a17:903:3245:b0:2e9:9a19:c5b with SMTP id d9443c01a7336-2f548ca1c3bmr53282225ad.47.1797612577616;
        Fri, 18 Dec 2026 08:49:37 -0800 (PST)
X-Received: by 2002:a17:903:3245:b0:2e9:9a19:c5b with SMTP id
 d9443c01a7336-2f548ca1c3bmr53282095ad.47.1797612577142; Fri, 18 Dec 2026
 08:49:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com> <20261216042525.65520-6-seanjc@google.com>
In-Reply-To: <20261216042525.65520-6-seanjc@google.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:49:25 +0100
X-Gm-Features: Aa3M54opZTKt3UQ5zwfYNc5eAnsbVwtJoWD45m3iWcmTKbKS92yPTjsIVwA0dAE
Message-ID: <CABgObfbbdPhRpOS7AGR4aZwrbG1wiAGd_4=pJD3JV55OAdjsqw@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: x86: SVM changes for 7.5
To: Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> Jim found himself a good AI model (and a few fix from others as well).
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/kvm-x86/linux.git tags/kvm-x86-svm-7.5
>
> for you to fetch changes up to 985f2fff3ee540d9faec6ddf1385eaed11620533:
>
>   KVM: SVM: Set V_IGN_TPR when enabling a dummy V_IRQ for an IRQ window (=
2026-12-03 08:41:08 -0800)

Pulled, thanks.

Paolo

> ----------------------------------------------------------------
> KVM SVM changes for 7.5
>
>  - Drop KVM's completely broken emulation of MSR_VM_CR and simply treat i=
t as
>    locked at all times.
>
>  - Sync CR8 from the VMCB to the local APIC after marking the VMCB clean =
so
>    that KVM doesn't clobber the dirty bit if the sync itself updates the =
VMCB.
>
>  - Add missing VMRUN consistency checks for CET, and actually disable
>    interception of CET shadow stack MSRs for L2 (when appropriate/safe).
>
>  - Fix a number of minor bugs.
>
> ----------------------------------------------------------------
> Chris Oo (1):
>       KVM: SVM: Sync CR8 to the local APIC after marking the VMCB clean
>
> Jim Mattson (9):
>       KVM: SVM: Stub out MSR_VM_CR to return VM_CR.LOCK and ignore writes
>       KVM: nSVM: Mark all of vmcb01 dirty when restoring nested state
>       KVM: nSVM: Set NMI_VECTOR in synthesized NMI exit_int_info
>       KVM: SVM: Set NMI_VECTOR in event_inj in svm_inject_nmi()
>       KVM: nSVM: Gate CET state copy in svm_copy_vmrun_state() on guest S=
HSTK
>       KVM: nSVM: Mark VMCB_CET dirty on active VMCB in svm_set_msr()
>       KVM: nSVM: Add CET shadow stack MSRs to merge_msrs[]
>       KVM: nSVM: Add missing CET VMRUN consistency checks
>       KVM: SVM: Set V_IGN_TPR when enabling a dummy V_IRQ for an IRQ wind=
ow
>
> Priyanka Mani (1):
>       KVM: nSVM: Check full nested state size before writing to user buff=
er
>
> Sean Christopherson (1):
>       KVM: SEV: Ratelimit all #VMGEXIT-induced info and error messages
>
>  Documentation/virt/kvm/x86/errata.rst |  9 ++++++-
>  arch/x86/kvm/svm/nested.c             | 35 ++++++++++++++++++++-----
>  arch/x86/kvm/svm/sev.c                | 28 ++++++++++----------
>  arch/x86/kvm/svm/svm.c                | 49 ++++++++++-------------------=
------
>  arch/x86/kvm/svm/svm.h                |  1 -
>  5 files changed, 64 insertions(+), 58 deletions(-)
>
