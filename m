Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975385;
	b=zVIBIzzyRuuKBqI5oUdVzE5+/63XpQTqbWwK1RtIo7AYYbmdsVxF394MKpmWPgHjX13W
	 SpzsHVufO2MO8RcgUXCuTNNSLpWfbsVnbZpqfxVvVJnYQdF1TZ60t6Crp9yvh13WxKqZd
	 lTRlNhiXYUHRu395ddNlJEy9v/H6d+EBONmQpffUwFLgUMuSIN9q5jMusi8kcc2ZWFqOj
	 JV9fnOl3hGEYDUGtRblls4p2kqvF9jwFRsNu6QHx+BFT9Uke220MWhYztghp5ks6RS3TN
	 +bQ3xVZxL1/TNp0eUs2cPmL0JahKCC333npI5C4haUU2Bnm2PpkG+now4l0ypXyWVEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wl4KVQRXS3o6Y4LwW4x90oKBMq8V38UvgdwR7X12dxA=;
	b=NwkvxJjZG9TRjuPtqfbylOqzBUtdvd4ofRl2xKjTcakDewsQhoUNb3WCG9gD1FlpN3/r
	 xZv2ZKC9MaYKZYaBHrb7SnwekcxMn8wHuUJsCtUat1nIB0zjAA2OWVTfWD4TZJkCpGXla
	 f4FNiwpgeDNYOFpXb/zcA8MRQVEIG3SWos0mdcrJUf++HTa5j3ew+m9mmlwHm/7zeF1pQ
	 uZlhik2FJsX5WNqqFnpEQyH7XhRk/Td7ZYPYJzfE+iVMQRHyXmciSanx8OM8p8CO4H3GZ
	 bCXfoasNyF6r9kTDBfMo5XZzj0H9FbUvhgQ5bQ5nbPwCik3QtxUYI0RQQhccqjHOdZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=py7UXBTX;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A62606A33E
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A62606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=py7UXBTX
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bba327a527so1678782a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797975384; x=1798580184; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wl4KVQRXS3o6Y4LwW4x90oKBMq8V38UvgdwR7X12dxA=;
        b=py7UXBTXPeJARm56AUtH5QFs/muSmV52VO+LT7+/7PqksDWjExwL+7q4EzzMVcqama
         zwSOm8TxRTJipdfJSR02YidCP2L7Ved7Frix7AepdcZsdULX0gkkNgEnnsPj6h1uAm4S
         dCW46VwqZGq51/5y72bsWVQBntB2hdBVoo3reuBkk/IXV70waVI6tstDEajrfwORr3HG
         ++adMd4nyzCpIWWAlAMgzyMbk4yR2gXOwCNfVhlQpNSMs4+z4hWrlAr+904QK0BU0gPz
         YAnpJfYHmEmJuMRanRtwOsQF8aMRklR463D5lQrQmqW8xI8u9DXWGgM+8yCbt9ppgTco
         wVeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975384; x=1798580184;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wl4KVQRXS3o6Y4LwW4x90oKBMq8V38UvgdwR7X12dxA=;
        b=ZWwNNLZRCeih88UkX71kpIgV6VcIrhOTXn3xisQsREVMlykDDOk9OEF43QZT409aEf
         QYwzVRaAoFp/MwdFBM/eIIfnfBlGeqYasQge2i+vu7Me8fA4oSWmj5SH3BFX0QuGFqGe
         Tx3uBct4OidhCujsUkT5YtIcMmzKpb4irYtaHc32+AhbpXdO1e9DO8J6qDfRUmnOBnk+
         M0Xdsklvw//JvzUQsCJ2SlJWrNhOFJeKQ/paa3lpRqvZzhn62laCFf7zvcEgnKwBgTWx
         ADUctuXNroCPHC39Tq9sxqwytDQj3AOM5M3evSe59R5PcxMalE3wOHxS1HxwZY/2yQwj
         GkJQ==
X-Forwarded-Encrypted: i=1; AL+hErHCJ09iVkYUeOx4e8N2zM/aTCgCeJVwRRexwp0SGhuBERMXPuZX16Bqpu7x1RxwnRQzgAvIagtMmi6Jpic=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2n5CVTs/OAxJHTmyCdieK7NN8efs6zZ8uS5legvAZ+SE9l596
	D+nDUOBTj+UiNezjK5EuMNaeE8nkDlt8H8HsVfqxC2f/zSOTJIZikaEC53wOxXWV5ixMksady9E
	BJ8C+cw==
X-Received: from pjbgg13.prod.google.com ([2002:a17:90b:a0d:b0:3bb:9f07:1f23])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3849:b0:3bb:9967:dda3
 with SMTP id 98e67ed59e1d1-3bbbb7dc7f8mr3524564a91.47.1797975383988; Tue, 22
 Dec 2026 13:36:23 -0800 (PST)
Date: Tue, 22 Dec 2026 13:36:23 -0800
In-Reply-To: <20261222151431.2706998-1-amirmohammad.eftekhar@cispa.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222151431.2706998-1-amirmohammad.eftekhar@cispa.de>
Message-ID: <ayrtVxVdEcRNoHWx@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: SEV: Don't trip the kvm->lock assertion if VM
 creation fails
From: Sean Christopherson <seanjc@google.com>
To: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Cc: pbonzini@redhat.com, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, amirmohammadeftekhar@gmail.com
Content-Type: text/plain; charset="us-ascii"

On Tue, Dec 22, 2026, Amirmohammad Eftekhar wrote:
> sev_guest() asserts that kvm->lock is held, with a waiver for VMs that are
> being torn down, i.e. whose users_count is zero.  That waiver doesn't
> cover a VM that is torn down because its creation failed.  If
> KVM_CREATE_VM fails after kvm_arch_init_vm(), kvm_create_vm() calls
> kvm_arch_destroy_vm() without kvm->lock and before it drops users_count,
> so sev_vm_destroy() triggers a false positive with CONFIG_PROVE_LOCKING=y:

Well that's just silly.  I can't think of any reason why the refcount needs to
be initialized prior to calling into arch code.  Handing out references at that
stage *can't* be safe, as the VM is still not ready.  KVM needs to initialize
the refcount before adding the VM to vm_list, but AFAICT that's it.  I.e.  

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 93bd8526ba8e..6c863274404a 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -1238,8 +1238,6 @@ static struct kvm *kvm_create_vm(unsigned long type, const char *fdname)
 	if (r)
 		goto out_err_no_irq_routing;

-	refcount_set(&kvm->users_count, 1);
-
 	for (i = 0; i < kvm_arch_nr_memslot_as_ids(kvm); i++) {
 		for (j = 0; j < 2; j++) {
 			slots = &kvm->__memslots[i][j];
@@ -1289,6 +1287,8 @@ static struct kvm *kvm_create_vm(unsigned long type, const char *fdname)
 	if (r)
 		goto out_err_no_debugfs;

+	refcount_set(&kvm->users_count, 1);
+
 	mutex_lock(&kvm_lock);
 	list_add(&kvm->vm_list, &vm_list);
 	mutex_unlock(&kvm_lock);
@@ -1308,7 +1308,6 @@ static struct kvm *kvm_create_vm(unsigned long type, const char *fdname)
 out_err_no_disable:
 	kvm_arch_destroy_vm(kvm);
 out_err_no_arch_destroy_vm:
-	WARN_ON_ONCE(!refcount_dec_and_test(&kvm->users_count));
 	for (i = 0; i < KVM_NR_BUSES; i++)
 		kfree(kvm_get_bus_for_destruction(kvm, i));
 	kvm_free_irq_routing(kvm);
