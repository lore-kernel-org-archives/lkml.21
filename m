Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366588;
	b=1vFUD2PE2UWtFcsuqzk5DM35M3tplVqoNmB70BREpl+2dNrYwNdb34kG2xEgJdamWXG1
	 Iz+AlVj6Yh8GhAwJadhkTnUJzktfMS1xTK2bDsSjwGrd8SwQFefcACLxUHn6qs1ehWSGF
	 FY8CxVqHJLcrvbn6Fg7bvRSG01LXw8kjTBmkcInnzX71Ar59FCdBb4Ac6hwZwECAybKnw
	 HAq4rDonZ4/n8JnH2MW73F4tXs3b8q/gc70ZcxhzZQcFowxL0F5KhTIornSJMawQjgAXk
	 nQfVSHQWrOKRzE5bBAHBAA8pCvCRj+fdjoGYcqgHRx1SffpRTtFG+tVYEeMJrqxJF6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=C6ryLzVlIFmItJGFS6PZm0bTdqpMfDhb1YAQvqyGikE=;
	b=m38R0/JJFbOCTmnuBwej18VhVIxJrvNej9AO7WXH4sDUEXMl99SQIzAOwKXRkkbbG3CK
	 eTdeQ1m6RVaAyiEATTNBhvIv/iHRwCUG3xQT+g55e7gGFU8VSE+VGA9Na1p//JdOpVqQ1
	 RRO7mn5CIigcN5/Vj+Wn+mzsiI6k2sFz2u8zoeCdaES+720n31UJVFGT1vMXdKZu3SsA/
	 PpXTRCWq6+LpwdhcpDeY/NYbkeqSgd69PRftnlDzkj4BJOhwaXLQfR/xtLVQ9aGNuPhgs
	 4ZCOvYHmeVMNkOD3Blj7zIHRywPqfYRUj+iL/xSx5pdHMfCy5iHEbhW6BsjX2DAcNFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f8r3NsTZ;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBDD606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBDD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f8r3NsTZ
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86445368e48so1370921a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797366587; x=1797971387; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C6ryLzVlIFmItJGFS6PZm0bTdqpMfDhb1YAQvqyGikE=;
        b=f8r3NsTZz0Y48VJT/nHgUoca2Bu6BMwI497hB6OuS5xnOEReqtuNUCUSjjXlGBHwAu
         pUkKLE2E7PduJPZSDHllhn9DwlzmF3CqXyDcrYT4FtEnd9CV9jw5B3oHXetqau1YaeoY
         PmXXLYs7K6P3ytiHTClIXDSlDgeML2X0BrEJ4Th0Ky/0MbLZmUJ2ynEyMsETgqT0txFk
         a/JzoedN0JZ03b1S8wSxFE1nWBZl/LqFmatkka6jcGgcM+HDC3Y9nAvc4Cr9kPBMKxgb
         Xk8fWac+0yilvhSYd13yoBss9VKNmm9ifvn/laS7eRBQILDsZwacMJf4OIBAFTz5eDHT
         U6pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366587; x=1797971387;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C6ryLzVlIFmItJGFS6PZm0bTdqpMfDhb1YAQvqyGikE=;
        b=ZZ+0eEkJ5vIO+BK/5gp3eu+KcFg5cWGeEuCDDwkQ5UHM0LlJh59c7iqCNS831RPSKk
         e9lvIME6ynsQqQzFOrSmgyor1xtYyx+eh1pI1tgvL+zkvi/3xQKCOKcQOtvLYgbsPYfO
         rgvhHjiNYvvS5R/lBp0N7/P4AJFG/jZ/enQgzz8N+R+8dci/+Lb6bkyjxou9ZmWULGD3
         Rl3qRPj5AIjOabiORLd0leZ1tgq4IFDjnzUJoE7QWYxFtf5LdQW9/iw8hFLiCHBlW3E7
         LbCjD9JvPeo6B+WglP7rofudDPWQsy/E3EMHZUlG7t+KiaFLWzH27ocjsq9Bji43mHiW
         FF/A==
X-Forwarded-Encrypted: i=1; AL+hErE9MS/u3pDR/QXyi1+DfZm84cWhzAZExFY+gvyi+k0GTwUGsjJtcrrmC8CU/TiHIkWRDUk4VO5vldVuVw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY0pEnH2ulH82MLvC0WtXZCoX8uG/Q5gVmMx1+bgGwgQw3tum8
	SDZyd2mIZEc5+TAn5TnYEsnCeqNi1PbbxrQbIdTbs6e3uTLZBRM7WjODoMOHAYZmSIgcn8JS0lv
	O8F9bCiP5rw4vMdXzOlvp81R0SQ==
X-Received: from ioit15-n2.prod.google.com ([2002:a05:6602:89cf:20b0:9eb:369f:34e7])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:2204:b0:6dc:7513:c06d with SMTP id 006d021491bc7-71dbae69803mr2634668eaf.50.1797366587074;
 Tue, 15 Dec 2026 12:29:47 -0800 (PST)
Date: Tue, 15 Dec 2026 20:29:46 +0000
In-Reply-To: <86cxr3ufm8.wl-maz@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214231716.2552730-1-coltonlewis@google.com> <86cxr3ufm8.wl-maz@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215202946.2364608-1-coltonlewis@google.com>
Subject: Re: [PATCH] KVM: arm64: nv: Use FEAT_PAuth2 XOR semantics in kvm_auth_eretax()
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Marc Zyngier <maz@kernel.org> writes:

> The architecture doesn't know what a kernel address is. I can run my
> kernel from TTBR0 if I so decide (and some do).

Fair point. I will reword the commit message to refer to addresses with
VA[55] == 1 instead.

> Please give an example. Please quote the existing pseudocode, and show
> that what is implemented doesn't match what is required.

I will quote the Auth() pseudocode and add a worked example.

> It needs to be. I've seen enough bugs in QEMU to not trust it. And to
> test it we need a selftest that compares an ERETAx at EL1 with one at
> EL2, both passing and failing.

I will test on bare-metal hardware and include a selftest.

> Is that deviation from the pseudocode comment still accurate?

No, I'll drop that comment.
