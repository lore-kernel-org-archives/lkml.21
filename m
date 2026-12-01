Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146395;
	b=VluH525jy80pbyjH/2yMgoloXgeQyaxaxNF+9wZ65AbgTRH64zKOQ3q/sVEfIJygMwEp
	 RIiypNAvFlEhMco+dG0QpEKbRyB/WQH0k42NLlVgDfg3gSYzBKfLsqvUTQ5IBvh/bFtOm
	 wjK0D2gaEo7Cxk9HR6v2AmnKQ8vRiepSsp/dh7WL0wFEktjQd5ropgyR+7SgAU183jnVx
	 22zPVxcoKn5r+iVO3267hACu2jEWnlj9xTMr33f/Lsg6Y9ECkdAbBzH+7SAOUjDE+2mjB
	 O8ut+QwH83sZBOfcgCtJWsnu5Q2LC3KbKfPge9CFFq80H4f9gs0fkv/cDVo6cJnOayA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146395;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=pAqRzrWUcvmLyIeM/f5+NC2/60LW5DJ9TQLKAz7E49w=;
	b=sRI8cdCn299L0RdBs1dqvdKttFCeY9fn5u9b+fvwTlwLmZB9pksIXo8F7Oy7GMmI0BZJ
	 /yjNnIFo2rUKhJl+jTxvj+caGQT0HPDWgifxwT0jxL067Xf3+WwXJBfs9YE/LzLH0lyH6
	 q4vhZ3vBsAqrZqccifBBISqDZAOgBWhbabTSs7ocur1UqeTSaaKQoXUHI2ukhV8UibKmM
	 OLjH/KGuhQBDpbiyqxQaHY+ZgErb8zvLgO8hkxpxpKJJYoIfFbAL6QWUdPtpDwl4l6khX
	 2bn30Tv1ISSDz51l7BJkRNXBAnvstQYlVsD8G9eqIJFPgGufwUq07Cfgxhivay4UMNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p864QHcI;
	arc=none smtp.remote-ip=95.215.58.180
Received: from mta1.migadu.com (out-180.mta1.migadu.com [95.215.58.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56063606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56063606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p864QHcI
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pAqRzrWUcvmLyIeM/f5+NC2/60LW5DJ9TQLKAz7E49w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796146392; v=1; x=1796751192;
 b=p864QHcI/PJ07pPmkEOSOoLOby4qJFI3GhQAIwL7h24t+OzynzWjdFP4wNu6mQFo1TplhUnK
 odoKGUugPv8FhhMR0sAKgZ34YoGDW+Kkg4LgGIkYwjuFZPrp3XhPsxH6Am/7cUlyanGXGAzA39+
 +lkeAMjgcbA/skvMrquWndSs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7861cec59207f709;
	Tue, 01 Dec 2026 17:33:12 +0000
X-Mizu-Trace-ID: 7861cec59207f709
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso25890e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:33:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG64vo2j3r5Omp2t9N0dFAQ0VVa0OKCkBTHbDesbrLsORG4gBHEwLrhe1zh0UsSsEG5DroYSDUnM+cuDv4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Lk2inzykgPPORxiQ6s8ajbrhTcCJu+FUtcmO47jai6ySdmkzZ
	fXP4QJxiMO1uHVIh8eV1RDvJefg8wfEHIk5WbWBDeq3o123GB2UxdlFe4MisNcXwS6FDka4ulLZ
	TpOcIPdVG4Dohs2Li50PUVvDIckj/zVfMQ9TgIXoQ
X-Received: by 2002:a05:6512:1325:b0:5c3:48ca:9591 with SMTP id
 2adb3069b0e04-5c348ca9617mr449610e87.8.1796146391027; Tue, 01 Dec 2026
 09:33:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com> <20261201-vgic-rdist-index-v1-2-1a2264239600@gmail.com>
In-Reply-To: <20261201-vgic-rdist-index-v1-2-1a2264239600@gmail.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 1 Dec 2026 17:32:34 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzvc6D43PkCBWAyo-X4W7=-WTK1VFJo9zdFncH7EaOLAA@mail.gmail.com>
X-Gm-Features: Aa3M54pN__OVCcjACT6HJpjXzOWbsfOaOmRWcsiQ-It60s4nXD_N3SkKwnxhUJI
Message-ID: <CA+EHjTzvc6D43PkCBWAyo-X4W7=-WTK1VFJo9zdFncH7EaOLAA@mail.gmail.com>
Subject: Re: [PATCH 2/2] KVM: arm64: selftests: Test redistributor region
 indices above 255
To: raffaele.tranfaglia@gmail.com
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Eric Auger <eric.auger@redhat.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Raffaele,

On Tue, 1 Dec 2026 at 08:30, Raffaele Tranfaglia via B4 Relay
<devnull+raffaele.tranfaglia.gmail.com@kernel.org> wrote:
>
> From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
>
> Check that KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION uses the whole 12-bit
> index field: registering the first region with index 256 must fail with
> -EINVAL, and reading the characteristics of the non-existent region 256
> must fail with -ENOENT. Before the fix, index 256 aliased index 0 in
> both cases.
>
> Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

nit: you could also test the third case in patch 1's message,
registering region 256 once regions 0 to 255 exist, which is the one a
VMM with more than 256 regions hits.

Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
