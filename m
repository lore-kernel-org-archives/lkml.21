Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681923;
	b=Yf6FD9DCF6Fdn4Idkjb+UuK9wsi1zXTHe114xCdbGeFjREv4vK3kOFTgKfOk6G/OKKMV
	 hXHRPfu6DZZMnektaxACC7qqToEGFpY8C4dnLUG8KvfRrkxWkoncTNdMazbqq+ihyl98L
	 eSUWXRs/r2kZbGqymgs0H0W+E8JMkWP3KH5qCDcaQEHrNV48O6AsqB0yFX6c1o4g+ZefK
	 z6mkDQ/Ym41Py+wVoou5XekE5cLRnoHx5mVE4PrUMJZSaTjvrK2nkWnc4yAuo2dg0lLIh
	 d2oJQIAN90ZMsSJjz0c3PsUoTPURyejNMqf4g82SY76DeD9kx+LXDJcSsIW/2qkYByQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TUg0DtVTR/7lfW1W9C6MSXsIWaSw4FTdYA1VZVQmeQQ=;
	b=3pzX5ceqF9jJ/wf3njgRnBD8xdahAJSjqVDuYdKJh6sES4eXr2jPRyCzMnopvxIz62M7
	 gA4XRsRhXrzHBVi82KVbKU53Z79FvfFF9HWmTRykQrmIsJLmlGBKYuu6m6yDFO+Ml+0ZR
	 FkrYXyLZ/HI4wln22wmMIasabHG4IxLnW0GLpx7VXjbe2T+xPvnCHNVg3ygp6k3kjIsGw
	 3MRvF4UUjMpefTijsM9QnHVJQUyuKkzfgPjh8qaj3K8+Zp8xB40JDVb5Is/AyGV6QTQyk
	 X1ryG2E+BuxcXuCQ13A79Oxxg/zRovRfxfLDsPHAFRMrc3iGHU8iqQ4cwaRbTzOto0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jaJloo6u;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2B7606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A2B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jaJloo6u
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e009724a28so2189292b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681922; x=1797286722; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TUg0DtVTR/7lfW1W9C6MSXsIWaSw4FTdYA1VZVQmeQQ=;
        b=jaJloo6uK7OQYusOtIEF4vpQRKb1Qx+G2GFRJ+xFs0RA2oTO2JRNuzUfO1CAx3CHWU
         1g2UOKNz0TW9vMyjxfKYA+yB2c9yk9De+PkSe3UbE7GbjcrnvWrwONpu9ztdoQNu7omt
         hzUKJFgDvnC6W25WykEA3EOIykl9LbdgvWlzpobYSVF73FfJxe2Gad3XFXLs9cduji2F
         Uw4MCes6ihWad04QTq90fYu10Vh0MPEk4bsotWsh6BK7QTu0EXdnpNzM5pPxtReWp4cg
         DbjPZ/VDbes1y43MmoCX61DjjbAMECxcmbYNY+v/hx2jrZYjJI7tOxCdXHjFjZUd9VUj
         UEsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681922; x=1797286722;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TUg0DtVTR/7lfW1W9C6MSXsIWaSw4FTdYA1VZVQmeQQ=;
        b=XZhRT2fqUoVfek+CXClBHvtaOIzDBKkamKEs04R/U31tkwoEATLdf7Kt936uOBq1/w
         dvA5xdpKXS51E5gnRDq4Q+VgRzqbZ9zVoAU8NwGjs2QriujX8E5Xiunj+3zXv2bjSZFX
         UO+Pr02/VVY114ZNSOWLme4bMtOUOi0KRNckvtdngHWAfJgWRqDHekCRRzfmqoZQ2GTb
         RpT+9VN6JnVhJK5fd3EiijwQLc8eqe8mIF257+bHoJFBuNBooYX8Ons34slNcB+iHtKn
         OLSPyt2XK/6Hu/2Simn0Ph5R6FFgfpt0mrkZk/TO4+KKXBASeDtB12+YiSgZIcws3PE5
         kg+w==
X-Forwarded-Encrypted: i=1; AL+hErEx/lXqjQSSTrSZGZglnkiDkPJ0tuO5+OCynY3ku6Gi/y9ciV2JEgI/2jKk5rh9rJ42QBjhAFZ8jNKO+0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIJZ+SK5Y3F//NvpB+QGfo89A8u3Kwj0Mwo5svNjFVCmmL5KcL
	2wF7YMmTBTateU9GXUbXgjwq7nAQJ0Uciroke6PdPt9nWnAuuyhihkCU/X9kNiKEm84z57reC4M
	exlP9uw==
X-Received: from pjyf14.prod.google.com ([2002:a17:90a:ec8e:b0:3b5:438e:68ed])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3c87:b0:3b1:3598:f881
 with SMTP id 98e67ed59e1d1-3b5e06a271bmr11862380a91.53.1796681921789; Mon, 07
 Dec 2026 14:18:41 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:37 -0800
In-Reply-To: <20261117011513.39419-1-seanjc@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261117011513.39419-1-seanjc@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668120168.58728.15941311817711565882.b4-ty@b4>
Subject: Re: [PATCH v4 0/2] KVM: Skip mmu_notifier invalidations for gmem-only slots
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sashiko Bot <sashiko-bot@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Naveen N Rao <naveen@kernel.org>, Alexandru Elisei <alexandru.elisei@arm.com>
Content-Type: text/plain; charset="utf-8"

On Mon, 16 Nov 2026 17:15:11 -0800, Sean Christopherson wrote:
> Fix a lurking bug where KVM incorrectly prefetches SPTEs for gmem-only memslots
> using fast GUP, i.e. VMAs, and then skip mmu_notifier invalidations for
> gmem-only memslots (because as the name suggests, KVM MMUs are supposed to
> only get PFNs for gmem-only memslots straight from guest_memfd).
> 
> v4:
>  - Tack on a patch to disallow prefetching gmem-only memslots using a VMA.
>    [Sashiko, Lorenzo]
> 
> [...]

Applied to kvm-x86 generic, thanks!

[1/2] KVM: Disallow prefetching PFNs (for SPTEs) via VMAs for gmem-only memslots
      https://github.com/kvm-x86/linux/commit/0ef259b7e9eb
[2/2] KVM: Skip gfn-based MMU notifier invalidations for guest_memfd-only memslots
      https://github.com/kvm-x86/linux/commit/4ba92b68ed11

--
https://github.com/kvm-x86/linux/tree/next
