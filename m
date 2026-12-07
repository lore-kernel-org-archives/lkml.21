Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682597;
	b=3W9LAIb+9U/bAgivsEODIubQy3PQburVvt2YI0OKKzy5CYemhRnhX0jNtf7upRaKJs9X
	 3eBf2mrB89uI14JyQmzdTl80eGxSKq7k7n+ZS6k3BhJo++ncp/CIfTx6beqKni7dlanIN
	 G2GjX5GYaSbkkksebeT5GmQQ03ABhtI3yVlKq4+Y7UixctMxnoftY3Vcj2WZgiNYGX9PL
	 SX4yyNAA/kq+XApfYKGdqL4B/CZJ6M1DUEN4b2t3ze9hj0D3UlHBe+q41yxehM7BWglxn
	 7obRg8FsA47UO5KVXEKZ8Ycn3o8Wj2fVKjwsZ6s1oN2MTSdLlSn6Q1mHK5ZBQJdShLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aYv7bQyG8ipBMXT/IwpmIe9zGR0ZyVf0Cg55uqoGSYo=;
	b=zTQAA/AiBIvRBvgEB9FHUl7pD0uMdOoaaM7Dgsjlh8jYZ7TvjIP8x6XKSjywiXmUbYDg
	 BlevgdaWsScA1+ZLEQf/DHX26i1bh5BQZdoJua7Vre5g4ksd2Ya4nRT7mA5UPAYQsa4Cn
	 yWG/fAyATzBNWl8FTjjuJLyksEJVPc8hpJv+FNn76ahlRaNMc5LNMUGmR2/b0wZCkOoqI
	 P4/FnGy57Hcrgfs+HCynB0Tv4xiZ85QYVKKEuA/wUp4uRLDtVzfSWVeeRSbERdPjDBp7j
	 o9aySIsWJUO6jbDzj3j7y2IxF6UgQNdlmFSWAdGcR8iTiMYYxQc4NFuJQzSvrDe8IOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I803KfJs;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B41606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B41606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I803KfJs
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c7f887ac6bso6908459b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796682594; x=1797287394; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aYv7bQyG8ipBMXT/IwpmIe9zGR0ZyVf0Cg55uqoGSYo=;
        b=I803KfJsjGBuGX7r6EjtWlWZ3Cbpvw4ECuxnmgADPSXtKUXHz1/b1M3mJBFSIwu+dU
         W8zce4Rd42qCzblJBOl2NrtclkTevNk4jagXcry5gtyAXwj1BCYgzgA3GrGMJXfo+UEB
         ZPgGiNISln9ZqZh9d2HkwS8s693J+5LaLcz/eyWpaFVO/RBdZynSNI+iuVHDrOayjr6E
         CTLelnaVxBC48tkibVWXxJyBdOFGzU95E2O0hEwNsx6KyIyDd/RbUDqADZ8BhshtA1f4
         2Nzw6f2vEsiZsQGbxbOsHfsQ/Qic0m+zhy99ckh94iTJqlNk13nCbkCABQVbmvuV8ijs
         GNuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682594; x=1797287394;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aYv7bQyG8ipBMXT/IwpmIe9zGR0ZyVf0Cg55uqoGSYo=;
        b=UAzNKDSwnii6+PpnWIMgNY7n9xqgd13+qRmEi1JzAyXJSak7Hh6W3bfBjEWZZsDcMF
         BZbKYVckKwOqHWmv2ZSU+4PxCYkqYR5DSYHhSm2jgd2xu0LvQsC9VcmPonf1rpiAmMq5
         dEmMjUfc5bzPEYcnUIRa39kR3kb8rmGSszjs8+b6PLhci3t6iYhOHwtCXbmOpb5k02+s
         T9IzucPWWk5VvqEIRhMTQICnLWbR3eaTrn1zhKUA3XXATNND/aRDGSo/RkBcNcSM8381
         qYucM5jcIrE/Orui4B50Yqy6fjTpX0w6nAVpIdJnbBpEh6Xe5CaAvEI4gzSmoYVR+GNL
         95Vg==
X-Forwarded-Encrypted: i=1; AL+hErEFC0iIwtrL108RGSE7nph2pn3XxZjQKc7BGFOw7n/fGlxSpWa2DR5bKKwwcbqQZmVYAn9iKmIKeShFpN4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/C9d+SoV8fk7EGFo87fbKMlxTdRuw/Cqr1WK03vdA/9MU/n3R
	qwvGkxPBxdIq0/y4DbcMTnmN34YKpuxrePckSWAJff1WjhtYiKQJgTkEEnDKXoE733gK5jUmMEE
	Xb/OGiw==
X-Received: from iodw25.prod.google.com ([2002:a5d:8179:0:b0:9c7:67b2:21c8])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:150b:b0:4e7:dc61:f4fe
 with SMTP id 5614622812f47-57f208adb1bmr10332818b6e.55.1796682593937; Mon, 07
 Dec 2026 14:29:53 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:47 -0800
In-Reply-To: <20261112000841.3013324-1-jmattson@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261112000841.3013324-1-jmattson@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668145277.60882.9517347274722168350.b4-ty@b4>
Subject: Re: [PATCH v2] KVM: nSVM: Add missing CET VMRUN consistency checks
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>
Cc: Yosry Ahmed <yosry@kernel.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Wed, 11 Nov 2026 16:08:41 -0800, Jim Mattson wrote:
> Per the APM, "Canonicalization and Consistency Checks,"
> 
>   [t]he following conditions are considered illegal state combinations:
> 
>    - CR4.CET=1 when CR0.WP=0
>    - Any reserved bit set in S_CET
>    - CR4.CET=1 and U_CET.SS=1 when EFLAGS.VM=1
> 
> [...]

Applied to kvm-x86 svm, thanks!

[1/1] KVM: nSVM: Add missing CET VMRUN consistency checks
      https://github.com/kvm-x86/linux/commit/6ecee56fca10

--
https://github.com/kvm-x86/linux/tree/next
