Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797622975;
	b=YOiCWTvoXRnyHnAnSxl6tu4ymKbunpCov1QtCbWkR6xsi74E3/QQijQAziSdvx+aMhVn
	 GRbGlzfNWBSM96n/25nL6KyuahjT9m0CNotzZpC5MY3gAEvout4+ATR4pNkkOm8efG2QU
	 4qM+4u5jhv01eA8BVXSf03cmmQUdYg2XP9fgmtANFsOGfwcy/QZcUig2JCJMjBHpIyM3u
	 96PVjJAL2nMWZo5TxboxrXr3XDv45H2fvwXebHDkU/nakWV1S//NTdaUQi6peq1fuuDQb
	 3mvxNbdJxi3ZqfgK+GOHQrXVds2f7wpIz0/WXY0WA5yhaOVxEAE624poB22IqFK6SnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622975;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=qCqhko+qdAwPRzRTvolLKS2YlnR5MTpZ+nfAAnRHOKw=;
	b=H4d9x8QfP0SdYZ5mz5vlI53zutMlcGeE5wS16HsY5FchFDg4pPKGU/EpKVEg06c5k7CZ
	 AygOGmhYbU45YiV+9DV1cHbD5BbYZsR3LIcfKjgnDrg6//eWvQNqCLkSEoFRudK5GRJ8g
	 0pw8OS194MPxR9MZPQnS3xz8SBOhVcittQE84B9IXi1UmUkKa41dI27gjwYBtGIStrMrh
	 8gEz1BSbXk8IhV/zbrA+dzLRpxipvfj8UZa8yZ/Mxc9ziopqADqy+6DZe+FC2mMEFwITx
	 Ko4A0Uu7/Ai/y7CSbsA6EzCro88jD/2Li55ijqxBS7ZBxnoByj6F6U6GjfdJopEgi2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="c/p/kPF1";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EdeKLWYh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AA7606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47AA7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c/p/kPF1;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EdeKLWYh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797622974;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qCqhko+qdAwPRzRTvolLKS2YlnR5MTpZ+nfAAnRHOKw=;
	b=c/p/kPF12MXBrncyqPD5pB1JF4xqBksMDkdfS1qys4ejO0pfbdJSgRLWQWf7aZZr91IBw7
	iWIwkV0Kizi9MRGroptrMiHF18/Gl34+DTEsAKvp7EuFgSGgWbOBlzTCznBrVrBIPvkT1i
	1Ak+LRFPGXfrye7sXKcYvtbYj8Bxkv0=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-638-D82AHvQ7PrKW-A448CZW7g-1; Fri, 18 Dec 2026 19:42:52 +0000
X-MC-Unique: D82AHvQ7PrKW-A448CZW7g-1
X-Mimecast-MFC-AGG-ID: D82AHvQ7PrKW-A448CZW7g_1797622971
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b959e3574aso1863703a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:42:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797622971; cv=none;
        d=google.com; s=arc-20260327;
        b=YpjqzhMTw7+0yd92YDilEk+ippps5TyrPfkjCsaJDfX3QJ0370TMPUbcGFLYTtoS5V
         BZEnfGg1uzKfn90/Mt0wc1YtYaQO80OroRhR2VZfYRXU2o1YRwEFKu6yDOcoilACLXWF
         b0C3qjLM0lZ+Y0c/tW/cvd0odVM9EjMpWPZWReSTDQJh/Sn5L6KOHybn5w+auhEpJDIk
         e7z2t/VqW1+PkZH+fCg2m5Nk3fgxliSEis4O8zeKQaTSoMg2I1BLl9Mb7h8q0qTO2EML
         LZsT+cE1DlxPxhbqJIKhyJNuObrXJEiE9iJbgunT7N2i8RhhTRFnMwQURBnQSAeBSzSh
         4q/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qCqhko+qdAwPRzRTvolLKS2YlnR5MTpZ+nfAAnRHOKw=;
        fh=GtfhRaEQB6f7ikGloKzoXWRjyJStoVKS+JjtuP5hjdg=;
        b=MPOrIYoSfgrB0E641VNSvg3QR0Ial+WI8oh0MaPzCTv8QEWKCZQI6ie8VZhETjB/qS
         ZhSTUr91fGYv7gbq1RcYZNhEb5Y5MyYTs/twxUzfBsweIcPA+huUcqSSwlgFss25RIYI
         K5dcX4hXs4csxnXw318orO3axpqM+xGWK+DswN21YEgUxWTn2Pf6N8ONPbIyXoxoiuYa
         /kjyCdcKv3Ic66iCmb5yK6ty7Xzn3gvGgAcdZydEOPksnBD+QWnjzpaZf1a3LzjSUZjF
         KLGBA7kTU/m3jvZhCa2AEZBZPL3sd1vkWK4nMrVjXXgV1Qg79sRsfJ4d/CKdwKFEIH7U
         gMrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797622971; x=1798227771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qCqhko+qdAwPRzRTvolLKS2YlnR5MTpZ+nfAAnRHOKw=;
        b=EdeKLWYh1lXLTCh5wwAWhsUqJxw/hdsKfm1QIW6KqQIH5kKqhwSuCK6ElmwK8U6Rnk
         drMOesBxWkh1hIz0RUF4QIUi/f3RiLlqgeJNjAwDIMmfp0GE6xm3174M4IfOK5YrdM4a
         0QfPu+lcTYVMtmTV5ZG4OWcQYXgYUEXAAjuNUX5DD6hX61W+DBgyhcqd9KeGhO9osnEn
         k/OfWkdGipwZ5Sdyt/p6e75nt+eHtqRLBurwiJxKtWc2s3HqwgAna7W5lTd2wV7D4amP
         AdOVLC9xmprP8ahHFYuZKFMYTXAZLlG1FokpJ/csuOmlGzNpAxaxpFuuy6G8Q2pLMFbG
         BQGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622971; x=1798227771;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qCqhko+qdAwPRzRTvolLKS2YlnR5MTpZ+nfAAnRHOKw=;
        b=P8ocR2xKuKMqm8TNZg6eVSpGXwHCT/vpplusV58Qkv39MpFNAhmrI9Np4Ij2NZKlf5
         yT59YkjvJLihKXna5DhN9ZP4zsc882VL6vNc8YyKmxBTQ1KQIYC8D7BcpjPiX9TaaZdV
         duK3FTfgx6rYkTIq3E3R5GL7QsLunAv6jHENlw/JDe5ETxWIyQUw6GEP94DGUmzgjcw6
         n2SInjTeAq/4hk8w1Z7eBnbJLKU+b/LoamlDHMLDGuIZdeBsY+VouyLwg53ZVj/oy7tZ
         gX5xFnzC7EFxhs9q6dHpk3qBvSTE40wGpiULRU4FhumHsm35sgI5UVq1ljhLsk3nDBtY
         S+Dw==
X-Forwarded-Encrypted: i=1; AL+hErFvEcidwhiGGX4n6yyLyJnU1g2Xk2am1elkPNjnCsXw6skHn/dm4EbDpHh2BXokM4HqbIFCgFSAgm+Hy+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEr4jf3iWkS+YdTEZZQc4K8i5UyOF6nCm2poGEDgIKiXFRCyxwA
	EewAWPK7mCxqeEnVgxpgaxDvnBtJ8LFSRkNbhJ/kFiwUVFyBa18D/jGeL2SBp0htxkO3W6w6HHz
	Fzo9s/aEmzimCkjBRFys3Cs+w4n/Co4HWMThPxJ6z3Z+w4ZVrofESLaU6L75VCqmsoFlRKf1dkr
	JvKg1OA8VVZD2b4TFL5NIYvBSWgd5BZXnVdD4Caxfz
X-Gm-Gg: AZFdTZct3/+3T3fsjLDnGyPcJeqkdWQyDH5frYAPFSkkPZYmPWGNxYKTqYDzJlv1ckf
	nHfw8/kkEVz/nVydnYwNqqq33cvlbRpNdBMLjCynxhdZeZ3Px7D9YJmBWajYyQlWlAT4bpFnXio
	1QMEJilC8S7qsJU0t7JT6pairn0BcsHb06965xWlFhVQqJKc2skSw6AXH6Uj5rUyNCnNrUtwx1q
	CkkswTOsbbfj4epNapc83adn5dPCiKE//3NsB37YVCY2IylLwa6SkLCd6B7s+gxzubvnhFtf2WA
	nDQntutMKDo+u7mW70zXS9ndWALEC1A=
X-Received: by 2002:a17:90b:48ca:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3b9701ec308mr4572740a91.61.1797622970946;
        Fri, 18 Dec 2026 11:42:50 -0800 (PST)
X-Received: by 2002:a17:90b:48ca:b0:3ac:9e5e:d195 with SMTP id
 98e67ed59e1d1-3b9701ec308mr4572732a91.61.1797622970368; Fri, 18 Dec 2026
 11:42:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com> <20261216042525.65520-7-seanjc@google.com>
In-Reply-To: <20261216042525.65520-7-seanjc@google.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 20:42:39 +0100
X-Gm-Features: Aa3M54pjPvNpMIFwp3OJvftNhQLBUPhJBp-iCf_sISlMyJjT4gr_llB50eSwH7o
Message-ID: <CABgObfYcFxejfqmJ7WT457b5_iLgFNqKggrEBe9_fLmeCKZYYg@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: Uaccess hardening for 7.5
To: Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> Fix the underlying bugs/messes that contributed to the now-fixed bugs whe=
re KVM
> would perform uaccesses using the wrong address space, and add more harde=
ning
> to try and prevent such bugs from being introduced in the future.
>
> This will conflict with Linus' tree (KVM fixes that already landed).  The
> resolution from linux-next is right (or both Mark and I got it wrong; hop=
efully
> it's the former).
>
> https://lore.kernel.org/all/axbN3eKahCVhnErQ@sirena.org.uk
>
> The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa752=
44:
>
>   Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/kvm-x86/linux.git tags/kvm-x86-uaccess-7.5
>
> for you to fetch changes up to 26efe7b31b60aca005a6bfef37b494820f675ea7:
>
>   KVM: x86: Rename __x86_set_memory_region() =3D> x86_set_internal_memslo=
t() (2026-12-03 08:39:15 -0800)

Pulled, thanks.

Paolo

> ----------------------------------------------------------------
> KVM uaccess hardening for 7.5
>
> Continue hardening KVM against rogue uaccesses in a dead/dying VM/process=
.
>
> When destroying a VM, nuke the memslots before calling kvm_arch_destroy_v=
m(),
> e.g. to guard against writing to guest memory during kvm_arch_destroy_vm(=
)
> without going through uaccess, and disallow updating memslots from that p=
oint
> forward.
>
> Then, to regain the detection (via WARNs) that is effectively lost by nuk=
ing
> the memslots (which will short-circuit most bad uaccess calls), add check=
s on
> the validity of accessed *before* the memslot check, e.g. to help detect =
KVM
> bugs that might otherwise go silently unnoticed.
>
> Double down on open coding nVMX's vCPU teardown by tearing down the vCPU
> "as-is", instead of forcing a switch to L1 and then doing teardown.  The
> forced switch is quite heinous, as it requires KVM to *load* the vCPU whe=
n
> it's dying due to architectural constraints for active VMCSes.  Not only =
is
> that gross, it was also papering over a bug (hopefully just the one) wher=
e
> KVM was relying on the vCPU load for nested VMX to take vCPUs off the
> posted interrupts wakeup list.
>
> ----------------------------------------------------------------
> Sean Christopherson (20):
>       KVM: x86: Drop dead check on an existing memslot not having any pag=
es
>       KVM: WARN and error out if memslot update encounters existing slot =
with no pages
>       KVM: x86: Unmap VMAs for KVM-internal memslots when the memslot is =
freed
>       KVM: x86: Delete non-SMM internal memslot if creating SMM memslot f=
ails
>       KVM: x86: Process all address spaces when deleting internal memslot
>       KVM: x86: Re-queue APICv update request if inhibiting APIC access p=
age fails
>       KVM: x86: Map a separate VMA for each address space for internal me=
mslots
>       KVM: Disallow setting memslots when the VM is being destroyed
>       KVM: Destroy memslots immediately after mmu_notifiers are unregiste=
red
>       KVM: WARN if KVM attempts to do guest-related uaccess with "wrong" =
process
>       KVM: WARN and reject guest-based uaccess if VM is dying
>       KVM: Pre-check uaccesses in KVM's APIs to read/write guest memory
>       KVM: VMX: Explicility free vmcs01, not the current VMCS, in vCPU fr=
ee paths
>       KVM: nVMX: Don't explicitly VMCLEAR+free() vmcs01's shadow VMCS whe=
n freeing vCPU
>       KVM: nVMX: Cancel the nested VMX Preemption Timer's hrtimer in free=
_nested()
>       KVM: Add lockdep-only APIs to query and assert that a vCPU is unrea=
chable
>       KVM: VMX: Explicitly remove dying vCPUs from the PI wakeup list
>       KVM: nVMX: Don't switch to vmcs01 when freeing a vCPU
>       KVM: nVMX: Don't load+put the vCPU when freeing nested state for a =
dying vCPU
>       KVM: x86: Rename __x86_set_memory_region() =3D> x86_set_internal_me=
mslot()
>
>  arch/x86/kvm/lapic.c           |  42 ++++++++++++++++++++++++-----------=
-------
>  arch/x86/kvm/vmx/nested.c      |  76 +++++++++++++++++++++++++++++++++++=
+----------------------------------------
>  arch/x86/kvm/vmx/posted_intr.c |  68 +++++++++++++++++++++++++++++++++++=
+++++++--------------------------
>  arch/x86/kvm/vmx/posted_intr.h |   1 +
>  arch/x86/kvm/vmx/vmx.c         |  23 ++++++++++++++---------
>  arch/x86/kvm/x86.c             | 110 +++++++++++++++++++++++++++++++++++=
++++++++++++++++++++++++++-------------------------------------------------
>  arch/x86/kvm/x86.h             |   4 ++--
>  include/linux/kvm_host.h       |  22 +++++++++++++++++++---
>  virt/kvm/kvm_main.c            |  70 +++++++++++++++++++++++++++++++++++=
++++++++++++++---------------------
>  9 files changed, 248 insertions(+), 168 deletions(-)
>
