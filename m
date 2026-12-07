Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681848;
	b=SZ8QRBvkqPcHVbQXi/m4Q1n0v0QS5MPbyR9LGEJr+p1GdIE6XRfzv6li8yWB2dvKhrv5
	 wpIlm/pFCOxDGdb0k56Yma5rVq2DwwtoUbwglcWTOwrt2Yl/+2R5tr6N5tAHuM8dWbDbC
	 YsZfE5fQC843UxkxLgwJhBCQAGK1sGMlybsUTwyuBvJs0bXZj+XsdhNSWQzlx3WGOrczk
	 d+jCtBEGUQuuwv8NU7NZDXQG3rOdN5HXoUK4Nmzekz2+TjO+jD1k/uQmGEKB61kYduH5W
	 fbWu7Usfi03HCtMcxiDA37+p8mActHTgd427HrPlQ/O2rJIsdmSeLUeN278RMNDgI2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jW+ubkN3C5QU/6sflnZ++Ecsj2Amer/gXARVmmABMzo=;
	b=JunWqu5k/uf8JZJVUU+VnRDrpatCNfxmHp8U/8eNfV958tD2holMF6Npc3CDG2YH3r+p
	 jys2rAE/1j/5lDsGkJYO2W4k60VSynv8MqwqvHeCkPc8qWaQNIAq20eeFqW+yXLGBqn8p
	 aevFLOaFyopXtX3yy1GQI8oW1MHKTKYdUBPRabwY/EIj0Rs6IzJdCUxOb7neO6ZTallRl
	 J1ATFYRP55xuZEHqmsCy+WYgWmjz9AH7NgEre88dvzFuhFML8FyUOkRcQ2O/ZLTa++1hk
	 Nde0ZAwGwpoLjutY6mqp4GP9iMoX6ML6g5em+C24Nol5RAllLy6wGF1wZh1GCiK9QxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l1symCr8;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576AB606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 576AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l1symCr8
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so53217975ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681848; x=1797286648; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jW+ubkN3C5QU/6sflnZ++Ecsj2Amer/gXARVmmABMzo=;
        b=l1symCr88oLR+MDzkQBO4bHggBZPjGGDrl70rGOZ05j0tf8O2OgiL9rOHpdhb0b0wF
         17Sq5y+19klOQd1dtlQqb2naws9brbg5xxpvPD8cEmnSV6Rv/EiZD3dy+YOQiQdmZQsP
         A4rMIfw+c8KYvL4KjPdvV6EXZs22oI1ahdEmUsRXyQxB+Hzlm7zitOFqGiz1SdTsFCVt
         m2yne8mnO0v+P0AIq41jFwRU4zma7zO3HdsckXmv4FUUykE/4UYeJO4EdZxGJPga0oQi
         W1xTTA38oIFp/brSKe/bQ+ZzsW1HE6aQYIiFlhgXOz387k1RYAYTiG4NmwwLSynizn1h
         3kHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681848; x=1797286648;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jW+ubkN3C5QU/6sflnZ++Ecsj2Amer/gXARVmmABMzo=;
        b=QLugtP1/5c3BcqPi92RsFDqy1UISEqN1cdxlQHNlODagnFKBJs0y3snA7YI3cxynXz
         z/17ZvGSf7bD76nGgYt0YvWHO1xwIsNzOGANQG6tK2Dypn3a4cEZ4OM2BNkNbJ/v3Cnz
         txETTtDjdNlatbgriAS00ztFijVPb97XyT5N1FWDId22dO8LYJ5Z8O8U7qCMcGYvLeWE
         1F9llh6S6b+VHuQB1cB8VxD7v2Jgzh9JKO1klAkV6XU136IzqhRBiHf44COcT3BKHUZL
         8wGpyWhI8hK3s122pEZQiTw6zv7Aohe4/LkLGj/S2O3DHzrjvvC/P/ZSyaIrovih4yXC
         NT8Q==
X-Forwarded-Encrypted: i=1; AL+hErHV2A71uFf1E2OayODwjX1Md0NQKb9OVjzIH1Pn0AY/mRD8z12TnCWHpdHxlUgj89htae464juiYwz1kQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVyyzgOEwZQDzr1Es3fAW3rxg6xFuCqv3yUF5DeVOD+2tuD4ai
	6KuS9nhXg5rkXL6ZpwnC4dGQeM9w6WInpeqaS2Xy7cihvPjzw0Tztvx52Tev5b6c6XnALwD6wGG
	9sags2Q==
X-Received: from ploh16.prod.google.com ([2002:a17:902:f710:b0:2f1:176b:b7ae])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:908:b0:2e9:8505:5471
 with SMTP id d9443c01a7336-2f1b9eabbcbmr118856605ad.7.1796681847510; Mon, 07
 Dec 2026 14:17:27 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:26 -0800
In-Reply-To: <20261120-gmem-fix-gmem-max-mapping-level-v1-1-108788914fe8@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261120-gmem-fix-gmem-max-mapping-level-v1-1-108788914fe8@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668107032.57529.15363374752390283607.b4-ty@b4>
Subject: Re: [PATCH] KVM: x86/mmu: Prevent hugepage recovery on
 non-guest_memfd private GFNs
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Ackerley Tng <ackerleytng@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Fri, 20 Nov 2026 13:07:12 -0800, Ackerley Tng wrote:
> When determining the maximum mapping level outside of a page fault
> (such as when disabling dirty logging), KVM queries the VM memory
> attributes to determine whether a GFN is private. Userspace can mark a
> GFN as private in the VM attributes even when the covering memslot is
> not backed by guest_memfd.
> 
> Previously, this caused the mapping level calculation to fall into
> kvm_gmem_max_mapping_level(), triggering a kernel warning.
> 
> [...]

Applied to kvm-x86 mmu, with the WARN.  Thanks!

[1/1] KVM: x86/mmu: Prevent hugepage recovery on non-guest_memfd private GFNs
      https://github.com/kvm-x86/linux/commit/901d3dd2c4a4

--
https://github.com/kvm-x86/linux/tree/next
