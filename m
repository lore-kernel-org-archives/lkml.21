Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616515;
	b=w9kFs0HKkLlSX3H0rvHm1zzV6I0aCMLSwuL/1GpGOGXoMgZVqdsMMFfEI+/bfeW8BRUf
	 7YOUrWw4NRsU2H5KSvavyVBX4I1T1WsgClImuVIUcSdD47oLmfrIXxOgdGOUMhT0I114S
	 jfE7q2gadYn2ThARkXvP0h8b9nWNt8ySTcgZyy7iYd2JOkyauvN/SQw/byHzDYI0hdKMg
	 nHZyqHd8EQzGywi/Me4RayT+jfLTh5kpUlaVOhjZsveL6EnWB5zQIT7bNPo9KnOU/RJEx
	 EjxWSbCIJMdB+i6DcOFQENsosbIJskzeKj3dzFRuF4Ed/Kvn2yGNMehftixnz5DQx6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616515;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=sutmErE7YHSeVWp/bSc33GUqno0RCh/eniNv7vPub0s=;
	b=RSecbK0auVed05o9PBI5Qcnm8wU/6FDMFhiWnjyR17Y7zIYIyn/8pcfFavprFjoRdz9l
	 jszgLrpNMf6TkK4n2nybujs1ELGGUCAR0AIJoOvJJq9lD1RGmp1217HICdCnxZCWsZfQZ
	 /1GVBtBYkwvbNu+bpLuAkJoVn0nskPmcZo3a7yggQXqRfXv+QNwZp117yxiYw0X/MwKc4
	 glSfBRemOZBSXD+mR/wIpHmFbhSwcHkNGhT+cU0jKxD0/A98AE3eGTZJr2QbEEprIAnqf
	 8vMe9zHqHxAFe4s+tI5qiDicSPtFMUIdsBeyNK6y90XCxajh57p50nHrRl4wDzKFYwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Oj7J/sI6";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ECA2606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ECA2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Oj7J/sI6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616514;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sutmErE7YHSeVWp/bSc33GUqno0RCh/eniNv7vPub0s=;
	b=Oj7J/sI6t+sYOcNCht93oTtqU8Uv/eSve2OPag+/ZqQKMxGUNmJOZ2j4oHriwMpqYojmCA
	8VbG19L5/4jJJ4rCMC4rJwd83VQfiPKfZaWx6LkZ1l4FaMdRuHpAdJ+r0UczDyYT/E9X0t
	MjjtX8CjUkv+nKvyEJxMtbM3tadrMkk=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-624-jBSG3uQqMTSEhoKxf_fDeQ-1; Fri,
 18 Dec 2026 17:55:10 +0000
X-MC-Unique: jBSG3uQqMTSEhoKxf_fDeQ-1
X-Mimecast-MFC-AGG-ID: jBSG3uQqMTSEhoKxf_fDeQ_1797616509
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 25E5A195608C;
	Fri, 18 Dec 2026 17:55:09 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 461A91956088;
	Fri, 18 Dec 2026 17:55:05 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	Sean Christopherson <seanjc@google.com>,
	Hillf Danton <hdanton@sina.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Harry Yoo <harry@kernel.org>
Subject: Re: [PATCH v2 0/5] KVM: remove the dummy allocation case from async page fault handling
Date: Fri, 18 Dec 2026 18:55:04 +0100
Message-ID: <20261218175504.326242-1-pbonzini@redhat.com>
In-Reply-To: <20261105164531.313849-1-pbonzini@redhat.com>
References: <20261105164531.313849-1-pbonzini@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On Thu, 05 Nov 2026 17:45:26 +0100, Paolo Bonzini wrote:
> Asynchronous page fault handling is supposedly able to detect page
> ready notifications that are sent before the waiter is registered,
> but this code is broken for PREEMPT_RT because it tries to allocate in
> hardirq-disabled context.
>
> This code however is almost dead, because page ready notification will
> happen on the same vCPU as the waiter and not until after the waiter
> enables interrupts.  Outside guest mode, interrupts are only enabled once
> the waiter has registered itself, and this guarantees that an outstanding
> (non-spurious) waiter will always be found.  This unfortunately is not
> the case for asynchronous page faults that are delivered while in guest
> mode, but that can be fixed and the dubious code removed.
>
> On top of this I have rebased Sean's attempt at moving asynchronous
> page fault handling to vcpu_enter_guest(), rebased on top of the new
> code that splits registration for wait.

Sean,

this fell through the cracks but I'd like to have it in 7.5 since it's
a bugfix (and since I hate the dummy allocation).

Should I resend v3 (with 1-4 identical, and a fixed 5)?  Or even apply
1-4 to kvm/next and delay the rest to -rc?

I don't really believe you'll say okay to the latter but I can try. :)

Paolo

> Paolo Bonzini (5):
>   x86: KVM: take b->lock around wait
>   KVM: x86: register asynchronous page fault waits with interrupts disabled
>   x86: KVM: remove the dummy allocation case from async page fault handling
>   KVM: x86: allow handle_exit_irqoff to return EXIT_FASTPATH_*
>   KVM: x86: move asynchronous page fault handling to vcpu_enter_guest()
>
>  arch/x86/include/asm/kvm_host.h |   5 +-
>  arch/x86/include/asm/kvm_para.h |  20 ++++++-
>  arch/x86/kernel/kvm.c           | 103 ++++++++++----------------------
>  arch/x86/kvm/mmu.h              |  17 ++++++
>  arch/x86/kvm/mmu/mmu.c          |  19 +-----
>  arch/x86/kvm/svm/nested.c       |   4 --
>  arch/x86/kvm/svm/svm.c          |  17 +++---
>  arch/x86/kvm/vmx/main.c         |  24 ++++----
>  arch/x86/kvm/vmx/nested.c       |   3 +-
>  arch/x86/kvm/vmx/vmx.c          |   6 +-
>  arch/x86/kvm/x86.c              |  18 +++++-
>  11 files changed, 114 insertions(+), 122 deletions(-)
>
> -- 
> 2.56.0

