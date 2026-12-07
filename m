Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681855;
	b=eQThwAa17IiJYUBvziB2wHdPVeCwryKertLXs053eIVn6ey4/pf7irNGXpqGqwGL+FOD
	 2FB7tfp4UrkLKXegtff5SfEjsHZodBEQgtW2aluC5gg17fdY06ij55aiqAsyWGg5N2Fec
	 mVPctfHmI8c413WJmHXOHVe3Z7ozNMvpViKVZUJntg/xlK1T7kJh5ax3nY+/WasL1h/dg
	 B87hprjcTPRmaOdxMBPG1v3dObAmCGjAycEZfdMCjABJEsavDN0oAbwE0nFeb3SmS54DC
	 vvj+2URBKdhI3jDb6r+c2hR0ambvUOq4L2n+UaFLyZ147BQwhbh8Ejq2fyPRRyF34jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dLjSfxpNPTLCrgknZ2mPStqMi1uXR4tOeC5Npz8W5Z0=;
	b=LcvuXBpEIy/vuegfM68l20RcuQqWXNVq1HfYOtmf9URp8k15/aFe1MzC4IqoAmE5E5pN
	 O4Q47r7rfNekBd6vtJKHy/63Ic2OFe139NgaoxRWwwp51EMWblRkCHzHeJ4PP595rz2B0
	 YsLUFN1qE2OE0vNTwLHT9gbF6JODhYQojlGvDWuEQjDx+em8LF8Kcr7U9+vMF6NciFIX+
	 mqBDIeAFwEPP8FZOWjF4YfO9pvAiFR8RW1RUwN9K5TuEFmCrkt3TQhu83xujVKgA3a3is
	 /O7ZeWn0z3w79xqRwutEjqzPnN8PXHhvpwCJpQST+GwKl9lEq9M/ZqDFl98LIVayLCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mnsexmm4;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D56606A33C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D56606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mnsexmm4
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so32945805ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681854; x=1797286654; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dLjSfxpNPTLCrgknZ2mPStqMi1uXR4tOeC5Npz8W5Z0=;
        b=Mnsexmm4Gn7TGS8nOS7AiKlTCIMTua8jaRdaDKhhjqa3ekUTOx0OtIpGt+8+skAxPs
         4gTO2/6M1RytEFiPNc7tfNixwTOQIHpZtTiYjZTYW+Uk9iP49RUv0jMEMeNB0ZPpGhOC
         wpMi3Zcd9WpcOI2RfsLu5KVefnSvXhn13tqNnimGoEQJ7LV9gFAk2ophqy0vz5LYxmPQ
         TqNeH/g83fJ8cRRgburzQ3wuIDPdkqGTCPWGc33R3WDOSMLMZnfxCCLwewnW8buN2lqv
         9h9ykVVCasqrWGKJsPT6HT+3ttBew2elx6zZ/rJI9w+KmZA8wwD/CYLckNrLCvhX2J67
         vitw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681854; x=1797286654;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dLjSfxpNPTLCrgknZ2mPStqMi1uXR4tOeC5Npz8W5Z0=;
        b=LbX1Dh15QL5dRJ/G0mZ2pKDtZpInYRGu8U7ZkWDgoRcg4lVofNPn0g6Ls9Gx/36T57
         EZPT8pY1/XGnCATUJhxdUhZRKMZTHv8MPRuQ/+oz4ycOCKAoIoTbA7y/9QsklnggFzl+
         YKHlwP2lXOKlDLQLNh3xTx1h7npZ9oaO8v7O3oDTG9BA7MAQxUO1CU8gbYyggi3NRa+r
         jLO0CeQvmPtgPYjuzPh1SeU9a2dyx4J1bh5a95cOq9Q5v0WzkgiDmY3rMn6xsZidBOmf
         LCXuS0ow7Gkr/0W53JsTeJ6dO6cRaCr9Lm9iTBqxC9RWhC+lUomgOEa4fi1YBf0Pt/Kd
         0D6g==
X-Forwarded-Encrypted: i=1; AL+hErGzRpqBKtMBJhsoENIEP11VCFG7tKNL7IUZ/wrNuawzXDvHPI1VPFOStmyQfiUfNF9yupzWsvcKrxSPhzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfU/6wGaxHDJ58lbUITRr/hr11XAfx7ANYE5cRZm0MVvE8PoJU
	/zJUwmazpVwVBk7f/TFXncErXmjSUkmwMs8BWz1dLD1ZHhcsoOEwiSiISQYXv7UzTIQR4YgAYfd
	ixQa55w==
X-Received: from plbjl18.prod.google.com ([2002:a17:903:1352:b0:2f0:2039:7919])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:dacf:b0:2eb:3522:99f9
 with SMTP id d9443c01a7336-2f1ba12d041mr115666175ad.17.1796681854382; Mon, 07
 Dec 2026 14:17:34 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:28 -0800
In-Reply-To: <20261118-feat-kvm-tdp-mmu-rcu-barrier-v1-1-24106947c616@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261118-feat-kvm-tdp-mmu-rcu-barrier-v1-1-24106947c616@linux.dev>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668131816.59533.17239506733088331035.b4-ty@b4>
Subject: Re: [PATCH] KVM: x86/mmu: Wait for freed TDP MMU pages only before
 destroying caches
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Wed, 18 Nov 2026 10:44:51 -0500, Qiliang Yuan wrote:
> The TDP MMU frees page table pages from RCU callbacks, so that lockless
> walkers never see a freed table. kvm_mmu_uninit_tdp_mmu() ends with
> rcu_barrier(), which commit 7cca2d0b7e7d ("KVM: x86/mmu: Protect TDP MMU
> page table memory with RCU") added so that these callbacks run before
> the VM is torn down.
> 
> The callbacks only free the page table page and return its kvm_mmu_page
> to mmu_page_header_cache; they do not touch the VM. Still, destroying
> any VM waits for the RCU callbacks pending on every CPU, which accounts
> for most of the time it takes to destroy a small VM and limits how fast
> sandboxes that run one short-lived VM per task can be recycled.
> 
> [...]

Applied to kvm-x86 mmu, thanks!

[1/1] KVM: x86/mmu: Wait for freed TDP MMU pages only before destroying caches
      https://github.com/kvm-x86/linux/commit/288395b4d6b8

--
https://github.com/kvm-x86/linux/tree/next
