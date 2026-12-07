Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681860;
	b=NTYob5Z5pYxzIYKxE6G8PBkbWDIAaJWAt7SVfdbOtjtflGvgvqn0Mws7BM4gEID8SC4o
	 HricS/idZopTxY5r+p6+VZ1bot5rxq8gt6BYr7C8EK9ttmpAWGomQIf2xPSC2Vi3RqsHn
	 JyIdGaEaF4grpExhrBMSuibDLP3CEu/lOfvcn2kK9Rc0mBQMC2Gh+VHItNCNaIE11F/zX
	 ZEjl+Bb/jQG8ZfNgNbYUXHBkgEHe/+uPML8tBmiSF9NTEFuPd/sgdV5MH9PWY5mTJSEcL
	 pywD135NIa6HKzIK6lfxvcJTY+JSAN936SfWCK2BCgZvetZKj4DyzULtYXsUxgvRDIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ydnP/Nn6tnRgqLbm6iGcLlFzglT4x8Kf13n2HFKuraI=;
	b=kc5b0KBiHfGN6XJ4qZXOu0McAaXpqIhCSLkljbOaLTKHr7g0ZdP7DkiZ01F3tL3uncfv
	 rejSYa1Bnm3m4dAx7JrAe7ktFeaavXKMxVaJW3MyGQMgEIB3+UziJNNpgVw/Q82RNYkrj
	 xdQ7outJQ8Lo6+QcZbkjyNWZS806XuCePcTikwmtZFydQ9p55J9+7/PuQ4xhanX3okore
	 Rd3GUFJmnQkxVfugzl0Vo9AJdX6LLkWxtCyVVkorAFsGyYK09yn2fFNgD+S2/ez9GJ0Di
	 p3pEgB3k6na7QfkXsm4Ej3OO1wHN29npMg6Zk8MhXKykrhu6ts+rdnRabSLY1XpI2Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cBh4CRzi;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67536606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67536606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cBh4CRzi
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so2208800a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681859; x=1797286659; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ydnP/Nn6tnRgqLbm6iGcLlFzglT4x8Kf13n2HFKuraI=;
        b=cBh4CRzibVoZ6+tf0a5AQYIzQM7pRA1/v6TxNv/dSU8q6yq7B8Aw1VohiGMDqLQLqS
         XssRdF9ssOa8xyq5Tq/CoG63PpM8AVclrWc7b2viguyZMfeHDv74W1BRvwn9ePeJQYXK
         EV0DROWFo7ZO6I8vPDgLptb7vi/89kDu3afhBJsPfRDikiCIaGn6BlZTQZQNx3CzZLRg
         CamL2q3PZ3/3WuC2IN1Y2O9LM7/6D3f6v3acf0DLE8u2Hr7BVjyuALUAjxEkkipwYGVl
         fQgrmRuZ4u45zhpCgBWilhiqgAFmjPJL2DGo/J84vBOWdgJ4ayFlhCZDcUTE/oituJJh
         t9GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681859; x=1797286659;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydnP/Nn6tnRgqLbm6iGcLlFzglT4x8Kf13n2HFKuraI=;
        b=o3dhYfwL03yOkRAizU6kWdpwVrsJBZPCJGufwlrdU35w16/p8P371HjIndZ/SWhy65
         kDZegnAVR9gzXrRa1euKZN5cBRYApPY9OYmMmy/Sl/r53TwyrbYwHP+6iTmjqAC/zh+Y
         gDASpJgY+jWnWKVn0vKCjs2Lh2IbvSVTPO0uSjzD9seEcNPniGUc1O0OLucdmZfhZ/3d
         umDrnGE2LEtAbpRF+tkaF/AlVuIicKyjv5sPWK0Y8iPPzFgsaxaTU2PFLIzYL9jxBq1f
         VXeTXyc0on0pRYLpXoX+LtEohHITivrOYEztojGzSvBp6Pz0cly6BJad3yN2CaN2bdNy
         Ku6g==
X-Forwarded-Encrypted: i=1; AL+hErGwBWhd8PVhqopwiczyKj7pmuIpSyUGJaY13n5O36r3p6RZ/7bKoR6CKSqY+zVbAjl00c5VIk3YlWEWgTI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Xma7UUfHOthpjoR4mt+l059jLYR4AhFXW48SOkTdSwZTxL5Ws
	E1HCrXlo0lEch25NRdeccEQ1x5YhnqMoUNYSqAdbS3XjTWCd4oHUFY76Re4OwrD0ZbRSG/MH0WF
	gpPGRVw==
X-Received: from pgbm1-n2.prod.google.com ([2002:a05:6a02:6181:20b0:cc7:492f:3ac1])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:7010:b0:3f8:c7b1:6899
 with SMTP id adf61e73a8af0-41561f3275amr12088714637.42.1796681858627; Mon, 07
 Dec 2026 14:17:38 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:30 -0800
In-Reply-To: <20261013231728.883001-1-yosry@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261013231728.883001-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668078357.56766.7098331039871083118.b4-ty@b4>
Subject: Re: [PATCH 0/4] KVM: x86/mmu: Don't sync cached roots created for a
 different MMU context
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Tue, 13 Oct 2026 23:17:24 +0000, Yosry Ahmed wrote:
> When invalidating an address, KVM walks and syncs cached roots using the
> current MMU context, but cached roots may have been created for a
> different context after a nested transition.  With TDP disabled, this
> lets a guest trigger a BUG_ON() and crash the host (see patch 3 for
> details).
> 
> Patch 1 downgrades the BUG_ON() to a WARN_ON_ONCE(), patch 2 is prep
> work, patch 3 is the fix, and patch 4 drops a TODO that isn't worth
> pursuing.
> 
> [...]

Applied to kvm-x86 mmu, with the tweaked comment in patch 1.  Thanks!

[1/4] KVM: x86/mmu: WARN, don't BUG, when walking a cached root with a PAE MMU
      https://github.com/kvm-x86/linux/commit/00f2a8e4738e
[2/4] KVM: x86/mmu: Drop for_each_shadow_entry_using_root()
      https://github.com/kvm-x86/linux/commit/99ac827037c3
[3/4] KVM: x86/mmu: Don't sync cached roots created for a different MMU context
      https://github.com/kvm-x86/linux/commit/2247795ea6ae
[4/4] KVM: nVMX: Drop the TODO to sync only the affected SPTEs for INVVPID
      https://github.com/kvm-x86/linux/commit/8f72243a291d

--
https://github.com/kvm-x86/linux/tree/next
